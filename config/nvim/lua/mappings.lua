require "nvchad.mappings"

-- ================================================================
-- Environment
-- ================================================================
local map = vim.keymap.set
local api = require "nvim-tree.api"
local del = vim.api.nvim_del_keymap
local osc52 = require "vim.ui.clipboard.osc52"
local dap = require "dap"
local dapui = require "dapui"

-- ================================================================
-- Remove NvChad Default Keymaps
-- ================================================================
del("n", "<A-i>")
del("n", "<A-h>")
del("n", "<A-v>")
del("t", "<A-i>")
del("t", "<A-h>")
del("t", "<A-v>")
del("n", "<leader>e") -- nvimtree focus window

-- ================================================================
-- Editor Mappings
-- ================================================================
-- Escape, Quit
map({ "n", "i", "v", "c" }, "<C-c>", "<ESC>")
map("t", "<ESC>", "<C-\\><C-n>")
map("n", "<leader>q", SafeQuitAll, { desc = "Safe Quit All", noremap = true, silent = true })

-- OSC52로 복사 (Y키 사용)
map("n", "Y", function()
  vim.cmd "normal! yy"
  local lines = { vim.fn.getreg '"' }
  local regtype = vim.fn.getregtype '"'
  osc52.copy "+"(lines, regtype)
end, { desc = "Yank line via OSC52 (system clipboard)" })

map("v", "Y", function()
  vim.cmd "normal! y"
  local lines = vim.fn.getreg('"', 1, true)
  local regtype = vim.fn.getregtype '"'
  osc52.copy "+"(lines, regtype)
end, { desc = "Yank selection via OSC52 (system clipboard)" })

-- Change root directory
map("n", "<leader>.", function()
  local path = vim.fn.expand "%:p:h"
  api.tree.change_root(path)
  vim.notify("NvimTree root changed to: " .. path, vim.log.levels.INFO)
end, { desc = "change root to current file dir" })

-- Run Code (All, Single)
map("n", "<leader>;", Compile, { desc = "Run Code" })
map("n", "<leader>:", CompileSingle, { desc = "Run Single Code" })

-- Highlight Current Word
map("n", "<C-_>", "*N")

-- Reload File
map("n", "<leader>rf", ReloadAndLSPRestart, { desc = "Reload File and LSP" })

-- Line Diagnostics
map("n", "gl", function()
  vim.diagnostic.open_float { border = "rounded" }
end, { desc = "See Diagnostics message" })

-- Signature
map("n", "gK", vim.lsp.buf.signature_help)

-- Toggle FoldColumn
map("n", "<leader>tf", ToggleFoldColumn, { desc = "toggle FoldColumn" })

-- Toggle Transparency
map(
  "n",
  "<leader>tt",
  ":lua require('base46').toggle_transparency()<CR>",
  { noremap = true, silent = true, desc = "toggle Transparency" }
)

-- Toggle line wrap
map("n", "<leader>tw", ToggleWrap, { desc = "Toggle line wrap" })

-- ================================================================
-- Apply Terminal Keybindings in INSERT Mode
-- ================================================================
map("i", "<C-h>", "<BS>")
map("i", "<C-f>", "<Right>")
map("i", "<C-b>", "<Left>")
map("i", "<C-a>", "<C-\\><C-o>^")
map("i", "<C-e>", "<C-\\><C-o>$")
map("i", "<C-d>", "<Del>")
map("i", "<C-u>", "<C-\\><C-o>d^")
map("i", "<C-w>", "<C-\\><C-o>dB")
map("i", "<C-k>", "<C-\\><C-o>d$")
map("i", "<C-CR>", "<Esc>o")
map("i", "<C-j>", "<CR>")
map("i", "<C-s>", "<Esc><C-s>")

-- ================================================================
-- Moving (Cursor, Screen, Block, Tab, Splits)
-- ================================================================
-- Cursor control
map({ "n", "v" }, "<C-j>", "3j")
map({ "n", "v" }, "<C-k>", "3k")
map({ "n", "v" }, "<C-h>", "{")
map({ "n", "v" }, "<C-l>", "}")
map("n", "n", "<cmd>lua SmartNextJump()<CR>", { desc = "Smart Next (Search or Illuminate)" })
map("n", "N", "<cmd>lua SmartPrevJump()<CR>", { desc = "Smart Prev (Search or Illuminate)" })
map({ "n", "v" }, "mm", function()
  vim.cmd.normal { "%" }
end, { desc = "Jump to matching pair" })

-- Screen control
map({ "n", "v" }, "<C-n>", "5<C-e>")
map({ "n", "v" }, "<C-p>", "5<C-y>")
map({ "n", "v" }, "<C-.>", "6zl")
map({ "n", "v" }, "<C-,>", "6zh")

-- Visual Block control
map("v", "<S-k>", ":m '<-2<CR>gv=gv")
map("v", "<S-j>", ":m '>+1<CR>gv=gv")
map("v", ">", ">gv")
map("v", "<", "<gv")

-- Tab control
map("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "New Tab" })
map("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Close Tab" })
map("n", "<leader>to", "<cmd>tabonly<CR>", { desc = "Only Tab" })
map("n", "<leader>tl", "<cmd>tabnext<CR>", { desc = "Next Tab" })
map("n", "<leader>th", "<cmd>tabprevious<CR>", { desc = "Previous Tab" })
map("n", "<leader>tm", "<cmd>tabmove<CR>", { desc = "Move Tab" })

-- Splits control
map("t", "<C-w>h", "<C-\\><C-n><C-w>h")
map("t", "<C-w>j", "<C-\\><C-n><C-w>j")
map("t", "<C-w>k", "<C-\\><C-n><C-w>k")
map("t", "<C-w>l", "<C-\\><C-n><C-w>l")

-- ================================================================
-- Editors
-- ================================================================
-- Neogen (Create Code Annotation)
map("n", "<leader>ca", ":Neogen<CR>", { desc = "Create code Annotation", silent = true })

-- which-key (Mapping Overview)
map("n", "<leader>m", function()
  vim.cmd "WhichKey <leader>"
end, { desc = "mapping overview (which-key)" })

-- Markdown Preview
map("n", "<leader>tm", "<cmd>RenderMarkdown toggle<CR>", {
  desc = "Toggle Markdown Render",
})

-- ================================================================
-- Sidebars & Editors
-- ================================================================
-- Nvimtree
map("n", "<leader>h", function()
  vim.cmd "OutlineClose"
  vim.cmd "NvimTreeToggle"
end, { desc = "toggle Explorer (NvimTree)" })

-- Nvimtree (current path)
map("n", "<leader>j", function()
  vim.cmd "OutlineClose"
  api.tree.find_file { open = true, focus = true }
end, { desc = "find current path (NvimTree)" })

-- Outline
map("n", "<leader>k", function()
  vim.cmd "NvimTreeClose"
  vim.cmd "Outline"
end, { desc = "toggle Outline" })

-- CodeDiff
map("n", "<leader>l", function()
  vim.cmd "CodeDiff"
end, { desc = "toggle CodeDiff" })

-- ToggleTerm
map({ "n", "t" }, "<leader><leader>", function()
  vim.cmd "ToggleTerm direction=float"
end, { desc = "Terminal (floating)" })

-- NvDash
map("n", "<leader><ESC>", function()
  vim.cmd "Nvdash"
end, { desc = "toggle Nvdash" })

-- ================================================================
-- Finder (fzf-lua)
-- ================================================================
-- Find Files
map("n", "<leader>ff", function()
  require("fzf-lua").files()
end, { desc = "fzf Find Files" })

-- Find Grep
map("n", "<leader>fg", function()
  require("fzf-lua").grep()
end, { desc = "fzf Find Grep" })

-- Find Current word
map("n", "<leader>fc", function()
  require("fzf-lua").grep_cword()
end, { desc = "fzf Find Current word" })

-- Find Buffers
map("n", "<leader><tab>", function()
  require("fzf-lua").buffers()
end, { desc = "buffer explorer (fzf)" })

-- Find Symbols
map("n", "<leader>fs", function()
  require("fzf-lua").lsp_live_workspace_symbols()
end, { desc = "fzf Find Symbols" })

-- Find Definition
map("n", "<leader>fd", function()
  require("fzf-lua").lsp_definitions()
end, { desc = "fzf Find Definition" })

-- ================================================================
-- AI Auto Completion (Copilot)
-- ================================================================
local suggestion = require "copilot.suggestion"

-- 자동 표시 켜기/끄기 (현재 버퍼)
map("n", "<leader>ta", "<cmd>lua ToggleAIAutoComplete()<CR>", { desc = "toggle AI code completion" })

-- Tab: 메뉴가 열려 있으면 메뉴 이동, 제안이 보이면 수락, 아니면 일반 Tab
map("i", "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-n>", true, true, true), "n", false)
  elseif suggestion.is_visible() then
    suggestion.accept()
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, true, true), "n", false)
  end
end, { silent = true, desc = "Tab: menu / Copilot accept" })

-- 다음 줄 수락
map("i", "<M-e>", function()
  suggestion.accept_line()
end, { silent = true, desc = "Copilot accept line" })

-- 다음 단어 수락
map("i", "<M-w>", function()
  suggestion.accept_word()
end, { silent = true, desc = "Copilot accept word" })

-- 다음 제안 보기
map("i", "<M-[>", function()
  suggestion.next()
end, { silent = true, desc = "Copilot next suggestion" })

-- 이전 제안 보기
map("i", "<M-]>", function()
  suggestion.prev()
end, { silent = true, desc = "Copilot previous suggestion" })

-- 제안 거부
map("i", "<M-x>", function()
  suggestion.dismiss()
end, { silent = true, desc = "Copilot dismiss" })

-- Restore Jump Forward
map("n", "<C-i>", "<C-i>", { noremap = true, silent = true })

-- Restore Jump Forward (점프 앞으로 가기 복구)
map("n", "<C-i>", "<C-i>", { noremap = true, silent = true })

-- ================================================================
-- nvim-dap (Debugger)
-- ================================================================
-- Debug: toggle breakpoint (중단점 설정/해제)
map("n", "<leader>z", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })

-- Debug: start or continue debugging (디버깅 시작 또는 계속 진행)
map("n", "<leader><SPACE>", dap.continue, { desc = "Debug: Continue" })

-- Debug: conditional Breakpoint (조건부 중단점 설정 - 조건이 참일 때만 멈춤)
map("n", "<leader>db", function()
  dap.toggle_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Debug: Toggle Conditional Breakpoint" })

-- Debug: step Over (한 줄 실행 - 함수 건너뛰기)
map("n", "<leader>do", dap.step_over, { desc = "Debug: Step Over" })

-- Debug: step Into (함수 안으로 들어가기)
map("n", "<leader>di", dap.step_into, { desc = "Debug: Step Into" })

-- Debug: step Out (현재 함수 빠져나가기)
map("n", "<leader>dk", dap.step_out, { desc = "Debug: Step Out" })

-- Debug: Quit (디버깅 세션 종료)
map("n", "<leader>dq", dap.terminate, { desc = "Debug: Quit" })

-- Debug: toggle Ui (디버깅 UI 창 열기/닫기)
map("n", "<leader>du", dapui.toggle, { desc = "Debug: Toggle UI" })

-- ================================================================
-- codediff
-- ================================================================
-- debug: toggle breakpoint (중단점 설정/해제)
-- g?  도움말
-- q   종료
-- gc  변경점만 보기 ↔ 전체 보기
-- t   좌우 보기 ↔ 인라인 보기
-- ]c  다음 변경
-- [c  이전 변경
-- e   Explorer로 포커스 이동

-- ================================================================
-- LSP
-- ================================================================
-- K   Hover
-- gK  Signature Help
-- gd  Definition
-- gD  Declaration
-- gi  Implementation
-- gr  References
-- gt  Type Definition
-- gl  Line Diagnostics
-- [d  이전 Diagnostic
-- ]d  다음 Diagnostic

-- ================================================================
-- Neogen
-- ================================================================
-- :Neogen func   함수(Function)용 주석 생성
-- :Neogen class  클래스(Class)용 주석 생성
-- :Neogen type   타입(Type)용 주석 생성
-- :Neogen file   파일(File)용 주석 생성

-- ================================================================
-- CodeCompanion
-- ================================================================
-- gh     CodeCompanionHistory
-- gn     new CodeCompanion Chat
-- <C-q>  CodeCompanion Chat Close
-- gd     CodeCompanion Debug
