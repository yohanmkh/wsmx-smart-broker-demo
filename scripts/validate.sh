#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HTML_FILE="$ROOT_DIR/smart-broker.html"
MERMAID_FILE="$ROOT_DIR/ontology-bridge.mmd"
SCRIPT_FILE="$ROOT_DIR/slides-15-21-script.md"

require_file() {
  local f="$1"
  if [[ ! -f "$f" ]]; then
    echo "Missing required file: $f"
    exit 1
  fi
}

check_contains() {
  local f="$1"
  local pattern="$2"
  if ! grep -q "$pattern" "$f"; then
    echo "Validation failed: '$pattern' not found in $f"
    exit 1
  fi
}

require_file "$HTML_FILE"
require_file "$MERMAID_FILE"
require_file "$SCRIPT_FILE"

check_contains "$HTML_FILE" "Discovery"
check_contains "$HTML_FILE" "Selection"
check_contains "$HTML_FILE" "Mediation"
check_contains "$HTML_FILE" "Execution"
check_contains "$HTML_FILE" "Price × 0.7 + Duration × 0.3"
check_contains "$HTML_FILE" "Success:"

check_contains "$MERMAID_FILE" "Shipping Ontology"
check_contains "$MERMAID_FILE" "Address"
check_contains "$MERMAID_FILE" "City"
check_contains "$MERMAID_FILE" "Currency"
check_contains "$MERMAID_FILE" "SAR"
check_contains "$MERMAID_FILE" "USD"
check_contains "$MERMAID_FILE" "Mediation Bridge"

check_contains "$SCRIPT_FILE" "Slide 15"
check_contains "$SCRIPT_FILE" "Slide 16"
check_contains "$SCRIPT_FILE" "Slide 18"
check_contains "$SCRIPT_FILE" "Slide 19"
check_contains "$SCRIPT_FILE" "Slide 20"

printf "Validation passed: all required artifacts and key content are present.\n"
