package.loaded["snip_utils.header"] = nil -- 공통 모듈 수정 시 즉시 반영 (선택)
local h = require "snip_utils.header"

return {
  h.oj_header {
    tag = "TypeScript",
    body = [[

import * as fs from "fs";

/* 📥 Input */
const filePath: string = fs.existsSync("./input_test.txt")
  ? "./input_test.txt"
  : "/dev/stdin";

const input: string[] = fs
  .readFileSync(filePath, "utf-8")
  .trim()
  .split(/\r?\n+/);

type InputData = {};

const getInputData = (lines: string[]): InputData =>> {
  return {};
};

/* ⚙️ Logic */
const solution = (data: InputData): string =>> {
  return "";
};

/* 📤 Output */
const printResult = (result: unknown): void =>> {
  console.log(result);
};

/* 🚀 Run Program */
(() =>> {
  const data = getInputData(input);
  const result = solution(data);
  printResult(result);
})();

]],
  },
  h.file_header(),
}
