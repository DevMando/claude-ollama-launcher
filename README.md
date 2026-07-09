# Claude Ollama Launcher
# !!!UPDATE - Claude Code now natively allows you to launch Claude Code with Ollama models. This script is deprecated now. 
`ollama launch claude --model glm-5.2:cloud`

A simple launcher script that lets you switch between Claude Code with Anthropic's API or local Ollama models.

## Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed
- [Ollama](https://ollama.com/) installed (for local model support)
- At least one Ollama model pulled (e.g., `ollama pull qwen3-coder`)

## Recommended Ollama Models

For best results with Claude Code, use models with large context windows (64k+ tokens):

- `qwen3-coder`
- `glm-4.7`
- `gpt-oss:20b`
- `gpt-oss:120b`

## Usage

### Linux / WSL / macOS

```bash
# Download the script
curl -o ~/ollama-claude.sh https://raw.githubusercontent.com/DevMando/claude-ollama-launcher/main/ollama-claude.sh

# Run it
source ~/ollama-claude.sh
```

### Windows (PowerShell)

```powershell
# Allow script execution (one-time setup)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Download and run
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/DevMando/claude-ollama-launcher/main/ollama-claude.ps1" -OutFile "$HOME\ollama-claude.ps1"

# Run it
. $HOME\ollama-claude.ps1
```

## What It Does

1. Prompts you to select a mode:
   - **Claude (Anthropic API)** - Uses your existing Claude Code authentication
   - **Ollama (Local models)** - Connects to your local Ollama instance

2. If you select Ollama mode:
   - Lists all your installed Ollama models
   - Lets you pick which model to use
   - Launches Claude Code with that model

## How It Works

The script sets these environment variables for Ollama mode:

```bash
ANTHROPIC_AUTH_TOKEN=ollama
ANTHROPIC_API_KEY=""
ANTHROPIC_BASE_URL=http://localhost:11434
```

For Claude mode, it unsets these variables so Claude Code uses your normal authentication.

## License

MIT
