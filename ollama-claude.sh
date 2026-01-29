#!/bin/bash

echo "=== Claude Code Launcher ==="
echo ""
echo "Select mode:"
echo ""
echo "  1) Claude (Anthropic API)"
echo "  2) Ollama (Local models)"
echo ""
read -p "Select mode [1-2]: " mode

if [ "$mode" == "1" ]; then
    # Claude mode - unset Ollama variables
    unset ANTHROPIC_AUTH_TOKEN
    unset ANTHROPIC_API_KEY
    unset ANTHROPIC_BASE_URL
    echo ""
    echo "Launching Claude Code (Anthropic API)..."
    echo ""
    claude

elif [ "$mode" == "2" ]; then
    # Ollama mode - set environment variables
    export ANTHROPIC_AUTH_TOKEN=ollama
    export ANTHROPIC_API_KEY=""
    export ANTHROPIC_BASE_URL=http://localhost:11434

    echo ""
    echo "Available Ollama models:"
    echo ""

    # Get models and display numbered list
    models=($(ollama list | tail -n +2 | awk '{print $1}'))

    if [ ${#models[@]} -eq 0 ]; then
        echo "No models found. Run: ollama pull <model-name>"
        return 1
    fi

    for i in "${!models[@]}"; do
        echo "  $((i+1))) ${models[$i]}"
    done

    echo ""
    read -p "Select model [1-${#models[@]}]: " choice

    if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "${#models[@]}" ]; then
        selected="${models[$((choice-1))]}"
        echo ""
        echo "Launching Claude Code with: $selected"
        echo ""
        claude --model "$selected"
    else
        echo "Invalid selection"
        return 1
    fi

else
    echo "Invalid selection"
    return 1
fi
