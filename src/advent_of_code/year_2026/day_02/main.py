from advent_of_code.utility import open_input_file
from advent_of_code.year_2026.day_02 import part_1, part_2


def main():
    with open_input_file() as f:
        part1_ans = part_1(f)
        print(f"Part 1: {part1_ans}")

        f.seek(0)
        part2_ans = part_2(f)
        print(f"Part 2: {part2_ans}")


if __name__ == "__main__":
    main()
