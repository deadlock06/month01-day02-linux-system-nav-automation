#!/usr/bin/env bash
set -euo pipefail
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_ROOT"

# ensure script runs and produces expected keywords
mkdir -p reports
./scripts/system_report.sh > reports/latest_report.txt

# simple checks
grep -q "SYSTEM HEALTH REPORT" reports/latest_report.txt
grep -q "Hostname:" reports/latest_report.txt
grep -q "Uptime:" reports/latest_report.txt
grep -q "Top 5 memory-consuming processes" reports/latest_report.txt

echo "PASS: system report validation"
