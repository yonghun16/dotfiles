package.loaded["snip_utils.header"] = nil -- 공통 모듈 수정 시 즉시 반영 (선택)
local h = require "snip_utils.header"

return {
  h.oj_header {
    tag = "JS",
    body = [[

const fs = require("fs");

/* 📥 Input */
const filePath = fs.existsSync("./input1.txt") ? "./input1.txt" : 0;
const input = fs.readFileSync(filePath, "utf-8")

const getInputData = () =>> {
  let lines = input.trim().split(/\r?\n+/);
};

/* ⚙️ Logic */
  const solution = () =>> {
};

/* 📤 Output */
const printResult = (result) =>> {
  console.log(result);
};


/* 🚀 Run Program */
(() =>> {
  const data = getInputData(input);
  printResult(solution(data));
})();

]],
  },
  h.file_header(),
}
