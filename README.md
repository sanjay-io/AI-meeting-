# PulseMeet — AI Meeting Intelligence

A beginner-friendly, full-stack **AI Meeting Intelligence** web app built with **FastAPI**, **SQLite**, **Google Gemini (`google-genai`)**, and vanilla HTML/CSS/JS (no Node.js or build step required!).

## What It Does

- **3 Ways to Add a Meeting:**
  - **Paste or upload a transcript** (`.txt`, `.md`, `.vtt`, `.srt`)
  - **Upload an audio recording** (`.mp3`, `.wav`, `.m4a`, `.ogg`, `.flac`, `.webm`, `.aac`) with speaker diarization via `gemini-transcribe-1`
  - **Record live from your microphone** directly in the browser
- **Structured Meeting Intelligence (`gemini-4-hydrogen`):**
  - Executive summary & overall tone
  - Key decisions with rationale
  - Tracked **action items** (owner, due date, priority, persistent checkboxes)
  - Topic chapters & open questions / risks
  - Ready-to-send **follow-up email draft**
- **Interactive Transcript & Talk Share:** Searchable, speaker-labeled transcript and word-share breakdown
- **Ask AI Q&A:** Multi-turn chat grounded in each meeting's transcript
- **Export:** Copy or download any meeting report as Markdown (`.md`)
- **Works Out of the Box (Demo Mode):** Starts with a pre-loaded sample meeting and offline transcript analyzer so you can explore everything before adding an API key.

---

## Project Structure

```text
e:\AI Meeting\
├── app\
│   ├── main.py            # FastAPI server & REST API endpoints
│   ├── config.py          # Loads .env settings (API key, models, port)
│   ├── schemas.py         # Pydantic models (also enforces Gemini JSON output)
│   ├── database.py        # SQLite storage (meetings, action items, Q&A)
│   ├── gemini_service.py  # Gemini API calls (transcription, analysis, Q&A)
│   ├── demo_data.py       # Sample meeting + offline Demo Mode analyzer
│   └── static\            # Frontend UI (index.html, styles.css, app.js)
├── .env.example           # Template for your GEMINI_API_KEY
├── requirements.txt       # Python packages
└── run.ps1                # One-command Windows launcher
```

---

## Easiest Way to Run (No Terminal Commands!)

1. Open the folder `e:\AI Meeting` in File Explorer.
2. **Double-click `Start PulseMeet.bat`.**
3. Your browser opens automatically to **http://127.0.0.1:8000**.
4. *(Optional)* To turn on full Gemini AI, click **Setup Guide** at the bottom-left of the app, paste your free API key from [Google AI Studio](https://aistudio.google.com/apikey), and click **Save & Enable AI** — no file editing or restart needed!
5. To stop the app, simply **close the black window**.

---

## Alternative: PowerShell One-Liner

Open **PowerShell** inside `e:\AI Meeting` and run:

```powershell
.\run.ps1
```

Then open your browser to: **http://127.0.0.1:8000**

---

### Option B: Manual Setup (Great for Learning!)

1. **Open PowerShell in the project folder:**
   ```powershell
   cd "e:\AI Meeting"
   ```

2. **Create and activate a virtual environment** (keeps packages isolated):
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```
   *(If you already have `.venv`, just run the second line.)*

3. **Install dependencies:**
   ```powershell
   pip install -r requirements.txt
   ```

4. **Create your `.env` file:**
   ```powershell
   Copy-Item .env.example .env
   ```

5. **Start the server:**
   ```powershell
   python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
   ```

6. **Open the app in your browser:**
   - Web UI: **http://127.0.0.1:8000**
   - Interactive API docs (Swagger): **http://127.0.0.1:8000/docs**

7. **Stop the server** anytime by pressing `Ctrl + C` in the terminal.

---

## How to Enable Full Gemini AI (Free Tier Available)

1. Go to [Google AI Studio](https://aistudio.google.com/apikey) and create an API key.
2. Open `e:\AI Meeting\.env` in any editor.
3. Replace `your_gemini_api_key_here` with your real key:
   ```env
   GEMINI_API_KEY=AIza...your_real_key...
   ```
4. Save `.env` and restart the server (`Ctrl + C`, then run it again).
5. The sidebar status card will turn green and show **Gemini AI Ready**.

> **Security tip:** Never share or commit your `.env` file. It is already listed in `.gitignore`.

---

## How to Use the App

1. **Explore the sample meeting** loaded automatically on first launch (`Q1 Mobile App Launch Readiness Sync`).
2. Check off action items in the **Action Items** tab — changes save automatically to SQLite (`data\meetings.db`).
3. Click **New Meeting**:
   - In **Demo Mode**, paste a transcript (or click **Insert Sample Text**) and click **Analyze Meeting**.
   - With **GEMINI_API_KEY** enabled, try **Upload Audio** or **Record Live** to experience full speaker diarization and Gemini 4 Hydrogen intelligence.
4. Use the **Ask AI** tab to ask follow-up questions about any saved meeting.
5. Export your notes anytime with **Copy Markdown** or **Download .md**.

---

## Troubleshooting

- **`running scripts is disabled` when activating `.venv`:** Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once, or run `.\.venv\Scripts\python.exe -m uvicorn app.main:app --reload` directly without activating.
- **`Address already in use` / port 8000 busy:** Run on another port: `python -m uvicorn app.main:app --reload --port 8001` and visit `http://127.0.0.1:8001`.
- **Reset all saved meetings:** Stop the server, delete `data\meetings.db`, and restart — the sample meeting will be re-seeded automatically.
