#!/usr/bin/env bash

# Colors
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
RESET='\033[0m'
BOLD='\033[1m'

print_header() {
    clear
    echo -e "${CYAN}"
    cat << 'ART'
  ██████╗  ██╗      ██╗       █████╗  ███╗   ███╗  █████╗
 ██╔═══██╗ ██║      ██║      ██╔══██╗ ████╗ ████║ ██╔══██╗
 ██║   ██║ ██║      ██║      ███████║ ██╔████╔██║ ███████║
 ██║   ██║ ██║      ██║      ██╔══██║ ██║╚██╔╝██║ ██╔══██║
 ╚██████╔╝ ███████╗ ███████╗ ██║  ██║ ██║ ╚═╝ ██║ ██║  ██║
  ╚═════╝  ╚══════╝ ╚══════╝ ╚═╝  ╚═╝ ╚═╝     ╚═╝ ╚═╝  ╚═╝
ART
    echo -e "${RESET}"
    echo -e "${BOLD}${GREEN}        ╔══════════════════════════╗${RESET}"
    echo -e "${BOLD}${GREEN}        ║    OLLAMA Model Selector  ║${RESET}"
    echo -e "${BOLD}${GREEN}        ╚══════════════════════════╝${RESET}"
    echo ""
}

check_ollama() {
    if ! command -v ollama &>/dev/null; then
        echo -e "${RED}[!] ollama not found.${RESET}"
        echo -e "    Install from: https://ollama.com/download"
        echo ""
        read -rp "Press Enter to exit..." _
        exit 1
    fi

    # Check if ollama is running by attempting a list
    if ! ollama list &>/dev/null 2>&1; then
        echo -e "${YELLOW}[!] ollama server not running. Attempting to start...${RESET}"
        ollama serve &>/dev/null &
        sleep 2
        if ! ollama list &>/dev/null 2>&1; then
            echo -e "${RED}[!] Could not connect to ollama.${RESET}"
            echo -e "    Try running: ${CYAN}ollama serve${RESET} in another terminal."
            echo ""
            read -rp "Press Enter to exit..." _
            exit 1
        fi
        echo -e "${GREEN}[+] ollama started.${RESET}"
        echo ""
    fi
}

select_model() {
    # Parse model names from ollama list (skip header line)
    mapfile -t models < <(ollama list 2>/dev/null | tail -n +2 | awk '{print $1}' | grep -v '^$')

    if [[ ${#models[@]} -eq 0 ]]; then
        echo -e "${YELLOW}No models installed.${RESET}"
        echo -e "Pull a model with: ${CYAN}ollama pull llama3${RESET}"
        echo ""
        read -rp "Press Enter to exit..." _
        exit 0
    fi

    echo -e "${GREEN}Available models:${RESET}"
    echo ""
    for i in "${!models[@]}"; do
        echo -e "  ${YELLOW}$((i+1)))${RESET} ${models[$i]}"
    done
    echo ""
    echo -e "  ${YELLOW}0)${RESET} Quit"
    echo ""
    read -rp "$(echo -e "${BOLD}Select model [0-${#models[@]}]: ${RESET}")" choice

    # Validate input
    if [[ "$choice" == "0" ]]; then
        echo -e "${GREEN}Goodbye!${RESET}"
        exit 0
    fi

    if [[ "$choice" =~ ^[0-9]+$ ]] && [[ "$choice" -ge 1 ]] && [[ "$choice" -le ${#models[@]} ]]; then
        local selected="${models[$((choice-1))]}"
        echo ""
        echo -e "${GREEN}Starting ${CYAN}${selected}${GREEN}...${RESET}"
        echo -e "${YELLOW}(Type /bye or press Ctrl+D to return to the menu)${RESET}"
        echo ""
        ollama run "$selected"
    else
        echo -e "${RED}Invalid selection: ${choice}${RESET}"
        sleep 1
    fi
}

# Main loop
check_ollama
while true; do
    print_header
    select_model
done
