# Runpod AI Studio

<p align="center">
  <img src="screenshot.png" alt="Runpod AI Studio Web UI" width="100%" style="border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.5);">
</p>

A sleek, modern chat UI in an Obsidian dark theme for direct interaction with **Large Language Models (LLMs)** on Runpod — including a practical emergency stop for active instances to keep GPU costs under control.

Built for smooth token streaming, flexible model usage (Chat mode as well as Completion mode for GGUF/Ollama), and instant shutdown of running pods.

> **Language Note:** The web UI is currently available in **German only** (an English localization may be added in the future).

---

## 🌟 Highlights & Features

- **Real-Time Streaming:** Fast responses with token streaming, generation abort (`Stop`), and regeneration.
- **Cost Control (Emergency Stop):**
  - Inspect active pods and serverless endpoints directly in the sidebar.
  - Stop running instances with a single click to prevent unexpected GPU charges.
- **Dual Mode (Chat & Completion):**
  - **Chat Mode:** Ideal for instruct/chat models with a dynamic system prompt.
  - **Completion Mode (Base Models):** Sends raw text without chat templates directly to GGUF/base models (e.g., for storytelling or code completion).
- **100% Private & Local:**
  - Your Runpod API key is stored **exclusively in local browser storage (`localStorage`)**.
  - Never written to server disk or shared with third parties.
- **One-Click Launch:** Preconfigured starter scripts for Linux (`./start.sh`) and Windows (`start.bat`).

---

## 🚀 Quick Start

### 1. Clone the repository
```bash
git clone git@github.com:qualia-zero/runpod-ai-studio.git
cd runpod-ai-studio
```

### 2. Launch the application

#### On Linux:
```bash
chmod +x start.sh
./start.sh
```

#### On Windows:
Double-click `start.bat` or run it from a terminal:
```cmd
start.bat
```

*(On first run, the starter script automatically installs dependencies, builds the frontend, and opens your browser.)*

#### Or manually via npm:
```bash
npm install
npm run dev
```

The app will then be available at **`http://localhost:5173`**.

---

## ⚙️ Configuration

1. Open Studio Settings (gear icon in the top-right corner).
2. Enter your personal **Runpod API key** (`rpd_...` or `rpa_...`).
3. Tune generation parameters as needed:
   - **Temperature:** Control creativity (`0.0` = precise/code, `0.7` = balanced, `1.5+` = creative)
   - **Max Output Tokens:** Maximum response length (`64` to `8192` tokens)
   - **System Prompt:** Global behavioral instructions for the model

---

## 🛠️ Tech Stack

- **Frontend:** React 19, Vite, Lucide Icons, React Markdown (GitHub Flavored Markdown)
- **Backend / Proxy:** Node.js, Express, Runpod REST v2 & GraphQL API
- **Design:** Modern Glassmorphism / Obsidian Dark Theme

---

## 📄 License

This project is licensed under the [GNU General Public License v3.0](LICENSE).
