"""Pull p50 latency per DeepSeek lane from fikra-benchmark and write it into endpoints.json.

Issue #3 asked for a latency column. The data already exists: the benchmark's raw
attempt log carries `total_latency_ms` and `ttft_ms` per request, so this reads
that file rather than inventing new probes.

Only DeepSeek-family model ids are matched, because this repo is a DeepSeek
endpoint list. A lane with no matching benchmark run gets no figure, which is
honest: it means we never measured it, not that it is slow.

    python3 fetch-latency.py           # update endpoints.json
"""
import csv
import io
import json
import statistics
import urllib.request
from collections import defaultdict

RAW = ("https://raw.githubusercontent.com/Fikra-API/fikra-benchmark/main/"
       "results/raw/attempt_log_2321.jsonl")


def fetch() -> list[dict]:
    req = urllib.request.Request(RAW, headers={"User-Agent": "curl/8"})
    with urllib.request.urlopen(req, timeout=60) as r:
        text = r.read().decode("utf-8", "ignore")
    out = []
    for line in text.splitlines():
        line = line.strip()
        if not line:
            continue
        try:
            out.append(json.loads(line))
        except Exception:
            continue
    return out


def main() -> None:
    recs = fetch()
    lat = defaultdict(list)
    ttft = defaultdict(list)
    for r in recs:
        m = str(r.get("model") or "")
        if not m:
            continue
        v = r.get("total_latency_ms")
        if v:
            try:
                lat[m].append(float(v))
            except Exception:
                pass
        v = r.get("ttft_ms")
        if v:
            try:
                ttft[m].append(float(v))
            except Exception:
                pass

    med = {m: round(statistics.median(v)) for m, v in lat.items() if v}
    med_t = {m: round(statistics.median(v)) for m, v in ttft.items() if v}

    # The benchmark ran Fikra's own route names, not the public model ids, and it
    # ran them in September before the current DeepSeek build was pinned. So the
    # figures describe the route, not the exact lane, and mapping them onto a
    # public id would be an overclaim. Only the DeepSeek route maps, and only
    # because fikra-flash serves the V4.1 Flash build.
    LANE = {"fikra-flash": "deepseek-v4.1-flash"}

    data = json.load(open("endpoints.json"))
    touched = 0
    for e in data:
        for mo in e.get("models", []):
            # Reverse lookup: which benchmark route serves this public lane?
            route = next((r for r, lane in LANE.items() if lane == mo["id"]), None)
            if not route or route not in med:
                continue
            mo["p50_latency_ms"] = med[route]
            if med_t.get(route):
                mo["p50_ttft_ms"] = med_t[route]
            mo["latency_note"] = (f"p50 over {len(lat[route])} requests, measured "
                                  f"{route} on 2026-09-28; a route measurement, "
                                  "not a per-provider probe")
            touched += 1
    json.dump(data, open("endpoints.json", "w"), indent=2, ensure_ascii=False)
    print(f"median latency known for {len(med)} lanes: {med}")
    print(f"wrote figures onto {touched} model rows")


if __name__ == "__main__":
    main()
