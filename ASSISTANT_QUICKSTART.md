# OpenJarvis — Unified Assistant (Quickstart)

A single chat interface that connects to **any** AI backend — Claude, OpenAI
(GPT), Google Gemini, OpenRouter, or a fully local model via Ollama — with
built-in tools (web search, file read/write, run Python) and optional voice.

## 1. Add your API key

Copy `.env.example` to `.env` and fill in the key for the provider you want:

```
ANTHROPIC_API_KEY=sk-ant-...      # for Claude
# OPENAI_API_KEY=sk-...           # for GPT
# GEMINI_API_KEY=...              # for Gemini
# OPENROUTER_API_KEY=...          # for OpenRouter
```

Local (Ollama) needs no key — install Ollama and run `ollama pull llama3.2`.

## 2. Run it

**Terminal chat** (double-click or run):

```
chat.bat
```

**Browser chat UI** at http://127.0.0.1:8080 :

```
web.bat
```

Or directly:

```
set PYTHONPATH=src
.venv\Scripts\python.exe -m openjarvis.assistant chat --provider claude
.venv\Scripts\python.exe -m openjarvis.assistant web
```

## 3. In-chat commands (terminal)

| Command | Effect |
|---|---|
| `/provider claude\|openai\|gemini\|openrouter\|local` | switch AI backend mid-chat |
| `/model <id>` | change the model |
| `/tools on\|off` | enable/disable tools |
| `/voice on\|off` | speak replies aloud (Windows SAPI) |
| `/mic` | dictate your next message with the microphone* |
| `/save <name>` | save this conversation to disk |
| `/load <name>` | resume a saved conversation |
| `/sessions` | list saved conversations |
| `/providers` | list backends and which are ready |
| `/reset` | clear the conversation |
| `/quit` | exit |

\* Microphone input is optional. Enable it with:
`.venv\Scripts\python.exe -m pip install SpeechRecognition pyaudio`

Saved conversations live in `~/.openjarvis/assistant_sessions/`.

## Tools available to the AI

`web_search`, `read_file`, `write_file`, `list_dir`, `run_python`,
`current_time`. The model calls them automatically when useful.

## What was added

New package `src/openjarvis/assistant/`:
- `providers.py` — provider switching (reuses OpenJarvis `CloudEngine` / `OllamaEngine`)
- `tools.py` — self-contained tool set
- `core.py` — `Assistant` with the agentic tool-calling loop + streaming
- `cli.py` — terminal chat
- `web.py` — FastAPI web UI with streaming
- `voice.py` — cross-platform text-to-speech
- `listen.py` — optional microphone speech-to-text
- `memory.py` — save/load/list conversations
- `_env.py` — `.env` loader
