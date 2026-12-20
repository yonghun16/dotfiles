package.loaded["snip_utils.header"] = nil -- 공통 모듈 수정 시 즉시 반영 (선택)
local h = require "snip_utils.header"

return {
  h.oj_header {
    tag = "TS",
    body = [[

declare const require: (name: string) =>> any;
const fs: any = require("fs");

/* 📥 Input */
const filePath: string = "./input1.txt";
const path: string | number = fs.existsSync(filePath) ? filePath : 0;
const inputLines: string = fs.readFileSync(path, "utf-8");

type InputData = {};

const getInputData = (inputLines: string): InputData =>> {
  const lines: string[] = inputLines.trim().split(/\r?\n+/);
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
  const data = getInputData(inputLines);
  printResult(solution(data));
})();

]],
  },
  h.file_header(),
}
