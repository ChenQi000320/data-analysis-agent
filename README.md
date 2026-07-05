# P1 Skeleton · Data Analysis Agent

One-liner: use a System Prompt to give the Agent a role and boundaries, and get a working multi-turn chat skeleton.

> Current theme: **DataSense**, a business/product data-analysis assistant (see `prompts.py`) — turns a business question + a dataset into a decision-ready finding, with a hard rule against fabricating numbers. This project started from a course skeleton whose original default theme was a job-hunt assistant (ResuMatch); that example and an optional stock-research example are kept for reference below.

## Files

| File | Purpose |
|------|------|
| `prompts.py` | Only the **System Prompt** (role / capabilities / boundaries / style / format). Current theme: **DataSense** data-analysis assistant. Edit only this file to tune the role. |
| `agent.py` | **Agent definition** (`name="DataSense"`), imports the prompt from `prompts.py`. |
| `main.py` | **CLI entry point**: multi-turn chat loop + `SQLiteSession` memory. |
| `prompts_resume.py` | Original course example: ResuMatch job-hunt assistant (full version), kept for reference. |
| `prompts_stock.py` | Original course example: EquityLens stock-research assistant, kept for reference. |

> Design principle: **prompt separated from logic**. Tuning the role doesn't touch the logic; adding tools doesn't touch the prompt.

## Run

```bash
bash setup.sh                # one-time: picks Python 3.10+, creates .venv, installs requirements.txt
source .venv/bin/activate
python main.py
```

## Iterating on the role

1. Edit `SYSTEM_PROMPT` in `prompts.py`, keeping the 5-block structure (role / capabilities / boundaries / style / format).
2. Run `python main.py`, chat a bit, and adjust `prompts.py` as you go.
3. No tools are wired in yet (that's a later lesson) — right now the agent can only reason in conversation about data you paste in or describe; it can't yet execute code, read files, or query a database itself. `prompts.py` is written assuming those tools land soon.
