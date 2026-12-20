package.loaded["snip_utils.header"] = nil -- 공통 모듈 수정 시 즉시 반영 (선택)
local h = require "snip_utils.header"

return {
  h.oj_header {
    tag = "JS",
    body = [[

const fs = require("fs");

/* 📥 Input */
const filePath = "./input1.txt";
const path = fs.existsSync(filePath) ? filePath : 0;
const inputLines = fs.readFileSync(path, "utf-8")

const getInputData = () =>> {
  let lines = inputLines.trim().split(/\r?\n+/);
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
  const data = getInputData(inputLines);
  printResult(solution(data));
})();

]],
  },
  h.file_header(),
}
