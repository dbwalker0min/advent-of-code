
#!/usr/bin/env bash

set -euo pipefail

Year="${1:-}"
Day="${2:-}"

# Base directories
rootDir="$(pwd)"
codeRoot="$rootDir/src/advent_of_code"
testRoot="$rootDir/test"
inputRoot="$rootDir/problem_inputs"

mkdir -p "$codeRoot" "$testRoot" "$inputRoot"

#########################
# Resolve default year  #
#########################

if [[ -z "$Year" ]]; then
    for dir in "$codeRoot"/year_*; do
        [[ -d "$dir" ]] || continue

        if [[ "$(basename "$dir")" =~ ^year_([0-9]{4})$ ]]; then
            candidate="${BASH_REMATCH[1]}"

            if [[ -z "$Year" ]] || (( 10#$candidate > 10#$Year )); then
                Year="$candidate"
            fi
        fi
    done

    # Fall back to current year
    Year="${Year:-$(date +%Y)}"
fi

if [[ ! "$Year" =~ ^[0-9]{4}$ ]]; then
    echo "Year must be a four-digit number. Got: $Year" >&2
    exit 1
fi

#########################
# Ensure year directory #
#########################

yearDir="$codeRoot/year_$Year"

mkdir -p "$yearDir"

#########################
# Resolve default day   #
#########################

if [[ -z "$Day" ]]; then
    maxDay=0

    for dir in "$yearDir"/day_*; do
        [[ -d "$dir" ]] || continue

        if [[ "$(basename "$dir")" =~ ^day_([0-9]{2})$ ]]; then
            candidate=$((10#${BASH_REMATCH[1]}))

            if (( candidate > maxDay )); then
                maxDay=$candidate
            fi
        fi
    done

    Day=$((maxDay + 1))
fi

if [[ ! "$Day" =~ ^[0-9]{1,2}$ ]]; then
    echo "Invalid day: $Day" >&2
    exit 1
fi

# Normalize to decimal, including zero-padded arguments
Day=$((10#$Day))

if (( Day < 1 || Day > 25 )); then
    echo "Day must be between 1 and 25. Got: $Day" >&2
    exit 1
fi

printf -v dayStr '%02d' "$Day"

dayDir="$yearDir/day_$dayStr"
inputDir="$inputRoot/$Year"
testYearDir="$testRoot/test_$Year"

mkdir -p "$dayDir" "$inputDir" "$testYearDir"

#############################
# Create Python code files  #
#############################

initPath="$dayDir/__init__.py"
mainPath="$dayDir/main.py"
inputPath="$inputDir/day${dayDir}_input.txt"
dayModulePath="$dayDir/day_$dayStr.py"

# __init__.py
if [[ ! -e "$initPath" ]]; then
    touch "$initPath"
fi

# main.py template
if [[ ! -e "$mainPath" ]]; then
    cat > "$mainPath" <<EOF
from advent_of_code.year_$Year.day_$dayStr import entity
from advent_of_code.utility import open_input_file


def main():
    with open_input_file() as f:
        ...


if __name__ == "__main__":
    main()
EOF
fi

# Input file
if [[ ! -e "$inputPath" ]]; then
    touch "$inputPath"
fi

# day_XX.py template
if [[ ! -e "$dayModulePath" ]]; then
    cat > "$dayModulePath" <<EOF
from io import TextIOBase

EOF
fi

#############################
# Create test file          #
#############################

testFilePath="$testYearDir/test_${Year}_day${dayStr}.py"

if [[ ! -e "$testFilePath" ]]; then
    cat > "$testFilePath" <<EOF
from io import StringIO

from advent_of_code.year_$Year.day_$dayStr.day_$dayStr import *


def test_part1():
    data = INPUT.read_text().strip().splitlines()
    assert solve_part1(data) is not None
EOF
fi

echo "Created scaffolding for year $Year, day $dayStr."
echo "Code directory: $dayDir"
echo "Test file:      $testFilePath"
echo "Input file:     $inputPath"
