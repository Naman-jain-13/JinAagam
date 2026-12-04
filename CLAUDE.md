# JinAagam — project instructions (read by every Claude session opened in this folder)

This repository builds a library of Hindi commentary books (ग्रन्थ-व्याख्या) on Digambar Jain texts.

**FIRST: read `granth/HANDOFF.md`** — it holds the full, current state of the work, the standing rules, how to resume, and the commands. Work state lives in files (not in chat history), so a new chat or another profile can continue from there.

Quick resume: `PYTHONIOENCODING=utf-8 PYTHONUTF8=1 python granth/shlokvartik/status.py`, then launch the missing WRITE / AUDIT / FIX agents using the briefs in `granth/shlokvartik/agent_prompts.md` (max 20 agents at once).

Hard rules: Digambar sources only; never write a sect name in any book text; no process language in book text; do not commit/release anything until the user says yes; the user's working language is Hindi/Hinglish — report to them in Hindi, briefly.
