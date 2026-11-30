#!/usr/bin/env bash
# Weekly reachability + price-page liveness sync for every endpoint in endpoints.json.
#
# Writes last_checked_at and reachable per entry, then regenerates the README
# table so a reader never has to open the JSON to see whether a lane is alive.
#
# Two files, one source of truth: endpoints.json is the data, README.md is the
# rendering. Run sync-json.sh after any edit to the JSON, and commit both.
set -euo pipefail
python3 - <<'PY'
import json, ssl, time, urllib.request

data = json.load(open("endpoints.json"))
ctx = ssl.create_default_context()
now = time.strftime("%Y-%m-%d", time.gmtime())

for e in data:
    url = "https://%s%s/models" % (e["host"], e["base_path"])
    status = None
    try:
        req = urllib.request.Request(
            url, headers={"User-Agent": "curl/8", "Authorization": "Bearer ping"})
        try:
            with urllib.request.urlopen(req, timeout=15, context=ctx) as r:
                status = r.status
        except urllib.error.HTTPError as he:
            status = he.code  # 401/403/404 all say the hostname is alive
    except Exception:
        status = None
    e["last_checked_at"] = now
    e["reachable"] = ("open" if status == 200 else
                      "auth-gated" if status in (401, 403) else
                      "not-found" if status == 404 else "down")

    # Dead-link policy (README rules): a pricing page that fails two weeks in a
    # row means the row is struck. The counter lives in the JSON so it survives
    # between runs without a database.
    # Pricing-page liveness. CRITICAL: only a 404/410 counts as dead.
    #
    # A Cloudflare-fronted page answers a bare urllib GET with a connection
    # reset, which looks identical to "site is gone". Counting that as dead
    # would strike providers whose pages are perfectly healthy, so anything
    # other than an explicit 404/410 is treated as inconclusive: the counter is
    # left alone rather than incremented.
    if e.get("pricing_url"):
        code = None
        try:
            req = urllib.request.Request(e["pricing_url"], headers={"User-Agent": "curl/8"})
            with urllib.request.urlopen(req, timeout=15, context=ctx) as r:
                code = r.status
        except urllib.error.HTTPError as he:
            code = he.code
        except Exception:
            code = None            # connection refused / reset / timeout
        e["pricing_http"] = code
        if code in (404, 410):
            e["pricing_dead_weeks"] = int(e.get("pricing_dead_weeks", 0)) + 1
        elif code is not None and 200 <= code < 400:
            e["pricing_dead_weeks"] = 0
        # else: inconclusive, leave the counter exactly as it was

json.dump(data, open("endpoints.json", "w"), indent=2, ensure_ascii=False)


def fmt_price(v):
    """0.20 prints as 0.20, not 0.2, so the table reads like a price list."""
    if v is None:
        return ""
    s = f"{float(v):.4f}".rstrip("0")
    return s + "0" if s.endswith(".") else (s if "." in s else s + ".00")


def money(v):
    """Two decimals where the value has them, up to four where it does not."""
    if v is None:
        return ""
    f = float(v)
    if f == round(f, 2):
        return f"${f:.2f}"
    return f"${f:.4f}".rstrip("0").rstrip(".") if f >= 0.001 else f"${f}"


lines = []
lines.append("| Provider | Endpoint | Region | Billing | DeepSeek models | Also on this endpoint | Verified | Checked |")
lines.append("|---|---|---|---|---|---|---|---|")
for e in data:
    deep, other = [], []
    for m in e.get("models", []):
        cell = m["id"]
        if m.get("in") is not None:
            cell += f" ({money(m['in'])}/{money(m['out'])} per 1M"
            if m.get("cached") is not None:
                cell += f", cached {money(m['cached'])}/M"
            if m.get("ctx"):
                cell += f", {m['ctx']//1024}K ctx" if m["ctx"] < 1024*1024 else ", 1M ctx"
            cell += ")"
        if m.get("p50_latency_ms"):
            cell += f", p50 {m['p50_latency_ms']/1000:.1f}s"
        if m.get("note"):
            cell += f" — {m['note']}"
        (deep if "deepseek" in m["id"].lower() else other).append(cell)
    lines.append("| [{p}]({u}) | https://{h}{b} | {r} | {bl} | {d} | {o} | {v} | {c} |".format(
        p=e["provider"], u=e.get("homepage") or e.get("pricing_url", "").split("/pricing")[0],
        h=e["host"], b=e["base_path"], r=e.get("region", ""),
        bl=e.get("billing", ""), d=", ".join(deep) or "—",
        o=", ".join(other) or "—", v=e.get("verified", ""),
        c=e.get("last_checked_at", "") + (" (" + e["reachable"] + ")" if e.get("reachable") else "")))

table = "\n".join(lines)
readme = open("README.md").read()
head, sep, rest = readme.partition("## Endpoints")
after = rest.split("\n## ", 1)
body_rest = ("\n## " + after[1]) if len(after) > 1 else ""
readme = head + sep + "\n\n" + table + "\n" + body_rest
open("README.md", "w").write(readme)
print("checked %d entries at %s and regenerated the README table" % (len(data), now))
PY
