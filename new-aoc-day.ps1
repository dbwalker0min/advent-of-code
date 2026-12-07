
param(
    [int]$Year,
    [int]$Day
)

$ErrorActionPreference = 'Stop'

# Base directories
$rootDir   = Get-Location
$codeRoot  = Join-Path $rootDir 'advent_of_code'
$testRoot  = Join-Path $rootDir 'test'
$inputRoot = Join-Path $rootDir 'problem_inputs'

New-Item -ItemType Directory -Force -Path @(
    $codeRoot
    $testRoot
    $inputRoot
) | Out-Null

#########################
# Resolve default year  #
#########################

if (-not $PSBoundParameters.ContainsKey('Year')) {
    $years = Get-ChildItem -Path $codeRoot -Directory |
        ForEach-Object {
            if ($_.Name -match '^year_(\d{4})$') {
                [int]$Matches[1]
            }
        }

    if ($years) {
        $Year = ($years | Measure-Object -Maximum).Maximum
    }
    else {
        $Year = (Get-Date).Year
    }
}

if ($Year -lt 1000 -or $Year -gt 9999) {
    throw "Year must be a four-digit number. Got: $Year"
}

#########################
# Ensure year directory #
#########################

$yearDir = Join-Path $codeRoot "year_$Year"

New-Item -ItemType Directory -Force -Path $yearDir |
    Out-Null

#########################
# Resolve default day   #
#########################

if (-not $PSBoundParameters.ContainsKey('Day')) {
    $days = Get-ChildItem -Path $yearDir -Directory |
        ForEach-Object {
            if ($_.Name -match '^day_(\d{2})$') {
                [int]$Matches[1]
            }
        }

    if ($days) {
        $Day = ($days | Measure-Object -Maximum).Maximum + 1
    }
    else {
        $Day = 1
    }
}

if ($Day -lt 1 -or $Day -gt 25) {
    throw "Day must be between 1 and 25. Got: $Day"
}

$dayStr      = "{0:D2}" -f $Day
$dayDir      = Join-Path $yearDir "day_$dayStr"
$inputDir    = Join-Path $inputRoot "$Year"
$testYearDir = Join-Path $testRoot "test_$Year"

New-Item -ItemType Directory -Force -Path @(
    $dayDir
    $inputDir
    $testYearDir
) | Out-Null

#############################
# Create Python code files  #
#############################

$initPath      = Join-Path $dayDir '__init__.py'
$mainPath      = Join-Path $dayDir 'main.py'
$inputPath     = Join-Path $inputDir "day${Day}_input.txt"
$dayModulePath = Join-Path $dayDir "day_$dayStr.py"

# __init__.py
if (-not (Test-Path $initPath)) {
    New-Item -ItemType File -Path $initPath | Out-Null
}

# main.py template
if (-not (Test-Path $mainPath)) {
    @"
from advent_of_code.year_$Year.day_$dayStr import entity
from advent_of_code.utility import open_input_file


def main():
    with open_input_file() as f:
        ...


if __name__ == "__main__":
    main()
"@ | Set-Content -Path $mainPath -Encoding UTF8
}

# Input file
if (-not (Test-Path $inputPath)) {
    New-Item -ItemType File -Path $inputPath | Out-Null
}

# day_XX.py template
if (-not (Test-Path $dayModulePath)) {
    @"
from io import TextIOBase

"@ | Set-Content -Path $dayModulePath -Encoding UTF8
}

#############################
# Create test file          #
#############################

$testFilePath = Join-Path $testYearDir "test_${Year}_day${dayStr}.py"

if (-not (Test-Path $testFilePath)) {
    @"
from io import StringIO

from advent_of_code.year_$Year.day_$dayStr.day_$dayStr import *


def test_part1():
    data = INPUT.read_text().strip().splitlines()
    assert solve_part1(data) is not None
"@ | Set-Content -Path $testFilePath -Encoding UTF8
}

Write-Host "Created scaffolding for year $Year, day $dayStr."
Write-Host "Code directory: $dayDir"
Write-Host "Test file:      $testFilePath"
Write-Host "Input file:     $inputPath"
