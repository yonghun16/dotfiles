package.loaded["snip_utils.header"] = nil
local h = require "snip_utils.header"

return {
  h.oj_header {
    tag = "Python",
    comment = "hash",
    body = [[

import os
import sys

sys.setrecursionlimit(10**6)


# 📥 Input
def read_input_lines() ->> list[str]:
    file_path = "./input1.txt"
    if os.path.exists(file_path):
        with open(file_path, "r", encoding="utf-8") as f:
            return f.read().splitlines()
    return sys.stdin.read().splitlines()


def get_input_data() ->> tuple:
    lines = read_input_lines()
    return ()


# ⚙️ Logic
def solution(data: tuple):
    pass


# 📤 Output
def print_result(result) ->> None:
    print(result)


# 🚀 Run Program
if __name__ == "__main__":
    data = get_input_data()
    print_result(solution(data))
]],
  },
  h.file_header { comment = "hash" },
}
