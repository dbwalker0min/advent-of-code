from io import StringIO

import pytest

from advent_of_code.year_2026.day_02 import part_1, part_2


@pytest.mark.parametrize(
    "data,expected",
    [
        ("roygbv", 11),
        ("vbgyor", 30),
        ("vvvvvv", 35),
    ],
)
def test_part1(data: str, expected: int):
    fid = StringIO(data)
    assert part_1(fid) == expected


@pytest.mark.parametrize(
    "data,expected",
    [("rybryb", 32), ("vrvbvg", 33), ("groovyyoyo", 55), ("roygbvroygbvroygbv", 103)],
)
def test_part2(data: str, expected: int):
    fid = StringIO(data)
    assert part_2(fid) == expected
