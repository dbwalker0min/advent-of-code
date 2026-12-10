from io import TextIOBase

# This is the state table from the present state and input state to
# the number of steps required

state_table: dict[str, dict[str, int]] = {
    "r": {"r": 6, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5},
    "o": {"r": 5, "o": 6, "y": 1, "g": 2, "b": 3, "v": 4},
    "y": {"r": 4, "o": 5, "y": 6, "g": 1, "b": 2, "v": 3},
    "g": {"r": 3, "o": 4, "y": 5, "g": 6, "b": 1, "v": 2},
    "b": {"r": 2, "o": 3, "y": 4, "g": 5, "b": 6, "v": 1},
    "v": {"r": 1, "o": 2, "y": 3, "g": 4, "b": 5, "v": 6},
}


def part_1(inp: TextIOBase) -> int:
    program = inp.read()

    present_state = "r"
    steps = 0

    for p in program:
        steps += state_table[present_state][p]
        present_state = p

    return steps


def part_2(inp: TextIOBase) -> int:
    program: str = inp.read()

    dist = {}
    for p in program:
        dist[p] = dist.get(p, 0) + 1

    print(dist)

    # This is the order I need to take them from to get the longest length
    order = "roygbv"
    order = order[0] + order[:0:-1]

    steps = 0
    current_state = "r"
    for o in order:
        if cnt := dist.get(o):
            steps += state_table[current_state][o] + (cnt - 1) * 6
            current_state = o

    return steps
