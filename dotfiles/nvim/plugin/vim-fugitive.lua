vim.pack.add({
  "https://github.com/tpope/vim-fugitive",
})

vim.keymap.set("n", "<Leader>gd", "<CMD>Gvdiffsplit!<CR>", { desc = "Git: Diff for the current buffer" })
vim.keymap.set("n", "<Leader>gl", "<CMD>Git log --oneline --decorate -10000 | only<CR>", { desc = "Git: Log" })
vim.keymap.set(
  "n",
  "<Leader>gL",
  "<CMD>Git log --oneline --decorate -10000 % | only<CR>",
  { desc = "Git: Log for the current file" }
)
vim.keymap.set("n", "<Leader>gs", "<CMD>Git | only<CR>", { desc = "Git: Status" })
