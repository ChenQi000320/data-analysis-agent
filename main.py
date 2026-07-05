"""
main.py — the command-line entry point: multi-turn chat loop + session memory.
Run:    python main.py   (type exit to quit)

All the logic lives here; to change the role edit prompts.py, to change Agent assembly edit agent.py.
This is the P1 deliverable skeleton: prompt separated from logic, runs, and holds a conversation.
"""

import _local  # noqa: F401 — no key? auto-fallback to local Ollama (see _local.py)
from agents import Runner, SQLiteSession

from agent import agent


def main():
    # SQLiteSession remembers the multi-turn conversation history automatically (memory covered in depth in Unit 3)
    session = SQLiteSession("p1_session")
    print("=== Your Agent is running (DataSense, business/product data-analysis assistant; type exit to quit) ===")
    print("Try: describe a business question and a dataset, then ask a follow-up — see if it remembers.")

    while True:
        user = input("\nYou:      ").strip()
        if user in {"exit", "quit"}:
            print("Goodbye!")
            break
        if not user:
            continue
        # Pass the session along, and the Agent remembers what was discussed earlier
        result = Runner.run_sync(agent, user, session=session)
        print("Agent:", result.final_output)


if __name__ == "__main__":
    main()
