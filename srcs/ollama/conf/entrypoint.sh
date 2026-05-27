#!/bin/sh

# COLORS
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RESET='\033[0m'

main() {
    ollama serve &

    sleep 2

    local model_path="/root/.ollama/models/manifests/registry.ollama.ai/library/mistral/7b"

    if [ -f "$model_path" ]; then
        printf "${GREEN}MISTRAL:7B MODEL ALREADY INSTALLED${RESET}\n"
    else
        printf "${YELLOW}INSTALLING MISTRAL:7B MODEL${RESET}\n"
        ollama pull mistral:7b
        printf "${GREEN}MISTRAL:7B MODEL INSTALLED${RESET}\n"
    fi
    
    wait %1
}

main "$@"