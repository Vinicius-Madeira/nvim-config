require("nvchad.mappings")

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Copilot mappings
map("i", "<C-j>", "<cmd> Copilot accept <cr>", { desc = "Accept suggestion" })
map("i", "<C-k>", "<cmd> Copilot accept word <cr>", { desc = "Accept word" })

map("n", "<leader>cp", "<cmd> Copilot panel toggle <cr>", { desc = "Toggle Copilot panel" })
map("n", "<leader>cs", "<cmd> Copilot status <cr>", { desc = "Show Copilot status" })

-- Terminal mappings
map("t", "<C-q>", [[<C-\><C-n>]], { desc = "Enter terminal normal mode" })
