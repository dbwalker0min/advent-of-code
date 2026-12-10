
from advent_of_code.year_2026.day_01.day_01 import *

test_data = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76,
]


def test_part1():
    data = test_data
    assert solve_part1(data) == 186276
