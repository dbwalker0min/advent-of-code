from advent_of_code.year_2026.day_01.day_01 import solve_part1, solve_part2
from advent_of_code.utility import open_input_file


def main():
    data = []
    with open_input_file() as f:
         for line in f:
             data.append(int(line))

    print(data)
         
    ans = solve_part1(data)
    print(ans)

    print(solve_part2(data))



if __name__ == "__main__":
    main()
