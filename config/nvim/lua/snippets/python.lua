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
def read_lines() ->> list[bytes]:
    path = "./input_test.txt"
    if os.path.exists(path):
        with open(path, "rb") as f:
            return f.read().splitlines()
    return sys.stdin.buffer.read().splitlines()


def get_input_data() ->> tuple:
    lines = read_lines()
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
    result = solution(data)
    print_result(result)
]],
  },
  h.file_header { comment = "hash" },
}
