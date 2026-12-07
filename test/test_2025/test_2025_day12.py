from io import StringIO

from advent_of_code.year_2025.day_12.day_12 import *

def test_part1():
    data = INPUT.read_text().strip().splitlines()
    assert solve_part1(data) is not None

