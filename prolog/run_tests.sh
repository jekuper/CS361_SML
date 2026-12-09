#!/bin/sh
# Runs the tests in every .pl file and saves the results in outputs/
cd "$(dirname "$0")"
mkdir -p outputs
for f in [0-9]*.pl; do
    out="outputs/${f%.pl}_output.txt"
    {
        swipl --version
        echo "File: $f"
        swipl -q -g "set_test_options([format(log)]),run_tests" -t halt "$f" 2>&1
        echo "Exit code: $?"
    } > "$out"
    echo "$f: $(grep -c passed "$out") passed, $(grep -c -i failed "$out") failed"
done
