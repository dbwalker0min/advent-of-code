from io import TextIOBase

from math import prod

def solve_part1(data):
    counts = {}

    for i in data:
        counts[i] = counts.get(i, 0) + 1

    items = list(counts.items())
    items.sort(key=lambda t: t[1], reverse=True)



    return prod([i[0] for i in items[0:3]])
    

def solve_part2(data):
    counts = {}

    for i in data:
        counts[i] = counts.get(i, 0) + 1

    items = list(counts.items())
    items.sort(key=lambda t: t[1], reverse=False)



    return prod([i[0] for i in items[0:3]])
    