local builtin = require('telescope.builtin')

vim.keymap.set("n", "<leader>s", "<cmd>wall<CR>", { desc = "Save all files" })
vim.keymap.set('n', '<leader>re', function() vim.cmd("Explore") end)
vim.keymap.set('n', '<leader>gi', builtin.git_files, {})
vim.keymap.set('n', '<leader>rf', builtin.find_files, {})
vim.keymap.set('n', '<leader>ra', builtin.live_grep, {})
vim.keymap.set('n', '<leader>rs', function() 
    builtin.grep_string({search = vim.fn.input("Grep > ")})
end)


vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
vim.keymap.set("n", "<leader>k", vim.diagnostic.open_float, { desc = "Show diagnostics at cursor" })

vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition, {})
vim.keymap.set('n', '<leader>gr', vim.lsp.buf.references, {})
vim.keymap.set({'n'}, '<leader>ca', vim.lsp.buf.code_action, {})

vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<CR>")
vim.keymap.set("n", "<leader>gv", "<cmd>DiffviewOpen<CR>")
vim.keymap.set("n", "<leader>gc", "<cmd>DiffviewClose<CR>")
vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>")

vim.keymap.set("n", "<leader>a", function() require("harpoon.mark").add_file() end)
vim.keymap.set("n", "<C-e>", function() require("harpoon.ui").toggle_quick_menu() end)
vim.keymap.set("n", "<C-h>", function() require("harpoon.ui").nav_file(1) end)
vim.keymap.set("n", "<C-j>", function() require("harpoon.ui").nav_file(2) end)
vim.keymap.set("n", "<C-k>", function() require("harpoon.ui").nav_file(3) end)
vim.keymap.set("n", "<C-l>", function() require("harpoon.ui").nav_file(4) end)
vim.keymap.set("n", "<C-y>", function() require("harpoon.ui").nav_file(5) end)
vim.keymap.set("n", "<C-u>", function() require("harpoon.ui").nav_file(6) end)
vim.keymap.set("n", "<C-i>", function() require("harpoon.ui").nav_file(7) end)
vim.keymap.set("n", "<C-o>", function() require("harpoon.ui").nav_file(8) end)


vim.keymap.set("n", "<leader>rw", function()
  local word = vim.fn.expand("<cword>")
  if word == "" then return end
  local replacement = vim.fn.input("Replace " .. word .. " with: ")
  if replacement == "" then return end
  local pattern = [[\V\C\<]] .. vim.fn.escape(word, [[\/]]) .. [[\>]]
  vim.cmd("%s/" .. pattern .. "/" .. vim.fn.escape(replacement, [[\/&~]]) .. "/gc")
end)

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "html",
    "css",
    "typescript",
    "javascript",
    "typescriptreact", -- dla .tsx
    "javascriptreact", -- dla .jsx
    "vue", 
  },
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2  
    vim.bo.softtabstop = 2 
    vim.bo.expandtab = true
  end,
  desc = "Set indent to 2 spaces for web development files",
})

local function show_cheatsheet()
  local path = vim.fn.stdpath("config") .. "/KEYBINDINGS.md"
  local lines = vim.fn.readfile(path)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].modifiable = false
  vim.bo[buf].filetype = "markdown"
  local width = math.max(1, math.min(110, vim.o.columns - 6))
  local height = math.max(1, math.min(#lines, vim.o.lines - 6))
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor", border = "rounded", title = " Ściąga · q zamyka ",
    width = width, height = height,
    row = math.floor((vim.o.lines - height - 2) / 2),
    col = math.floor((vim.o.columns - width - 2) / 2),
  })
  vim.wo[win].wrap = true
  vim.wo[win].linebreak = true
  for _, key in ipairs({ "q", "<Esc>", "<leader>?" }) do
    vim.keymap.set("n", key, function() vim.api.nvim_win_close(win, true) end, { buffer = buf })
  end
end

vim.api.nvim_create_user_command("Sciaga", show_cheatsheet, { desc = "Pokaż skróty Neovima" })
vim.keymap.set("n", "<leader>?", show_cheatsheet, { desc = "Pokaż skróty Neovima" })
