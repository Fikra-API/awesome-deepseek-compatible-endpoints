# Awesome DeepSeek-compatible Endpoints

A community-maintained list of OpenAI-compatible inference endpoints that serve DeepSeek-family models (and usual companions: GLM, Kimi, StepFun, Qwen). Anyone can add an endpoint: open a PR against this README with a table row for one provider. No vendor holds a green light: each listing is a shared, mechanical record.

## Endpoints

| Provider | Endpoint | Region | Billing | DeepSeek models | Also on this endpoint | Verified | Checked |
|---|---|---|---|---|---|---|---|
| [Fikra API](https://fikraapi.co.ke) | https://api.fikraapi.co.ke/v1 | Nairobi, Kenya (global) | per-token USD, $5 minimum top-up | deepseek-v4-flash-0731 ($0.55/$1.65 per 1M, 1M ctx), deepseek-v4.1-flash ($0.1875/$0.75 per 1M, 1M ctx), p50 3.4s, deepseek-v4.1-flash-1017 ($0.1875/$0.75 per 1M, 1M ctx) | glm-5.3-flash ($0.1875/$0.625 per 1M, 320K ctx), glm-5.3 ($1.225/$3.85 per 1M, 1M ctx), glm-5.2 ($1.75/$5.50 per 1M, 1M ctx), kimi-k3 ($2.4375/$12.1875 per 1M, 1M ctx), qwen3.8-27b ($0.045/$0.35 per 1M, 978K ctx), mimo-v2.6-pro ($0.50/$1.00 per 1M, 1M ctx), nvidia-nemotron-3.5-super-vl ($0.50/$1.25 per 1M, 1M ctx) | 2026-11-21 | 2026-11-30 (open) |
| [DeepInfra](https://deepinfra.com) | https://api.deepinfra.com/v1/openai | US | per-token USD, card; promos on some lanes | deepseek-ai/DeepSeek-V4.1-Flash ($0.20/$0.60 per 1M, 1M ctx) — standard list; a promo badge has advertised up to 30% off, deepseek-ai/DeepSeek-V4.1-Flash-1017 ($0.20/$0.60 per 1M, 1M ctx) — promo $0.098/$0.294 seen on model page 2026-10-20 | — | 2026-10-20 | 2026-11-30 (auth-gated) |
| [Fireworks AI](https://fireworks.ai) | https://api.fireworks.ai/inference/v1 | US | per-token USD, card | accounts/fireworks/models/deepseek-v4p1-flash ($0.30/$1.20 per 1M, 250K ctx), accounts/fireworks/models/deepseek-v4p1-flash-1017 ($0.30/$1.20 per 1M, 250K ctx) | — | 2026-10-20 | 2026-11-30 (auth-gated) |
| [MartLLM](https://martllm.com) | https://api.martllm.com/v1 | global | per-token USD, marketplace: no fixed rate, each call billed what the provider offer that served it charged (rates shown = cheapest offer on the model page on the Verified date); prepaid from $5, card or PayPal | deepseek/deepseek-v4.1-flash ($0.0107/$0.0441 per 1M, 1M ctx), deepseek/deepseek-v4.1-flash-1017 ($0.0225/$0.1065 per 1M, 1M ctx), deepseek/deepseek-v4-flash-0731 ($0.106/$0.212 per 1M, 1M ctx), deepseek/deepseek-v4-pro-0813 ($0.2367/$0.7128 per 1M, 1M ctx) | z-ai/glm-5.3-flash ($0.0054/$0.0193 per 1M, 1M ctx), moonshotai/kimi-k3 ($0.1098/$0.5488 per 1M, 976K ctx) | 2026-12-06 |  |
| [Novita AI](https://novita.ai) | https://api.novita.ai/openai | global | per-token USD, card | DeepSeek V4.1 Flash (console listing id pending) ($0.30/$1.20 per 1M, 1M ctx), DeepSeek V4.1 Flash 1017 (console listing id pending) ($0.30/$1.20 per 1M, 1M ctx), DeepSeek V4 Flash 0731 (console listing id pending) ($0.44/$1.32 per 1M, 1M ctx) | — | 2026-10-20 | 2026-11-30 (open) |
| [OpenRouter](https://openrouter.ai) | https://openrouter.ai/api/v1 | global | per-token USD, credits; some free lanes | deepseek/deepseek-v4.1-flash ($0.056/$0.12 per 1M, 1M ctx), deepseek/deepseek-v4.1-flash:batch ($0.05/$0.15 per 1M, 1M ctx), deepseek/deepseek-v4.1-flash-1017 ($0.30/$1.20 per 1M, 1M ctx), deepseek/deepseek-v4-flash-0731 ($0.44/$1.32 per 1M, 1M ctx), deepseek/deepseek-v4-flash ($0.091/$0.182 per 1M, 1M ctx) | — | 2026-10-20 | 2026-11-30 (open) |
| [SiliconFlow](https://siliconflow.com) | https://api.siliconflow.com/v1 | global (CN + intl) | per-token USD, card | deepseek-ai/DeepSeek-V4.1-Flash ($0.15/$0.60 per 1M, 1M ctx), deepseek-ai/DeepSeek-V4-Flash-0731 ($0.22/$0.66 per 1M, 1M ctx), deepseek-ai/DeepSeek-V4-Pro-0813 ($1.32/$3.96 per 1M, 1M ctx) | — | 2026-10-20 | 2026-11-30 (auth-gated) |
| [Together AI](https://together.ai) | https://api.together.xyz/v1 | US | per-token USD, card | deepseek-ai/DeepSeek-V4.1-Flash ($0.30/$1.20 per 1M, 976K ctx), deepseek-ai/DeepSeek-V4.1-Flash-1017 ($0.30/$1.20 per 1M, 976K ctx), deepseek-ai/DeepSeek-V4-Flash-0731 ($0.14/$0.28 per 1M, 976K ctx) | — | 2026-10-20 | 2026-11-30 (auth-gated) |

## Rules for a listing

- One row per provider, alphabetical by provider name after the first-block rule.
- **DeepSeek-first ordering**: any endpoint that serves DeepSeek-family models lists those models first, then companions (GLM, Kimi, StepFun, Qwen, other open weights), then house/private models.
- Quote only published prices. Link the pricing page or model card; no proxies to closed portals.
- **Quote the standard list rate, not a promotional one.** If a provider shows a time-limited promo badge, name it in the cell but keep the standard figure as the number, so rows stay comparable week to week.
- Note the endpoint's host + path and whether it is ModelArk-style (Provider-standard `/v1/chat/completions`).
- For per-region deployment edges (like Nairobi latency), note it in the row once.
- Update Verified only when the link opens and the table's rates parse.
- Ads, referral codes, and bounty pitches in PR bodies: yes, briefly. Behind the row: no.
- **Dead-link policy.** A listing is only as good as the pricing page behind it, so the procedure is mechanical:
  1. The weekly sync records `reachable` per entry and whether `pricing_url` resolves.
  2. One failed week changes nothing except the `Checked` column. A provider can have a bad Monday.
  3. Two consecutive failed weeks and the row is struck (`~~name~~`) with a comment on the PR that added it, naming the URL and both failed check dates.
  4. One month later, if it is still dead and nobody has replied on that PR, the row and its JSON object are removed.
  5. Any successful check resets the counter, and a returning provider is un-struck with a note saying when it came back.
  6. A redirect counts as dead unless the target still lists the same model at a published price. A pricing page that redirects to a generic homepage is not a price.

## How to add yours

1. `Fork` this repo.
2. In README.md, add one row to **Endpoints** in alphabetical position; the **DeepSeek-first ordering** rule applies inside the "DeepSeek models" and "Also on this endpoint" columns.
3. PR title: `add <provider>`. Include the pricing-page link used for Verified.
4. A maintainer merges within a day, or comments what is missing (a source link, a rate, an endpoint path).

## Sister data files

- [endpoints.json](./endpoints.json): machine-readable mirror of the table (one object per provider). Fork-endpoint submissions add their row here too on the same PR: it is regenerated by the `sync-json.sh` script if omitted.

## Credits

- Compiled from each row's own publicly-linked pricing page. Start: Nairobi, October 2026. Unknown final size: let this grow until it stops passing the DeepSeek-first read test on first load.

## Run it locally

- [deepseek-quickstarts](https://github.com/Fikra-API/deepseek-quickstarts): runnable curl, Python, Node, AI SDK, LiteLLM, CrewAI and DSPy snippets.
- [fikra-benchmark](https://github.com/Fikra-API/fikra-benchmark): nightly lane probes against the DeepSeek lanes with status output.
