vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set
local opts = { silent = true }  

map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)  
map("n", "<leader>w", "<cmd>w<CR>", opts)      
map("n", "<leader>q", "<cmd>q<CR>", opts)    
map("n", "<leader>Q", "<cmd>qa!<CR>", opts)     

map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)
map("n", "n", "nzzzv", opts)
map("n", "N", "Nzzzv", opts)

map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- ─── Splits ────────────────────────────────────────────────────────
map("n", "<leader>sv", "<cmd>vsplit<CR>", opts)
map("n", "<leader>sh", "<cmd>split<CR>", opts)
map("n", "<leader>sc", "<C-w>c", opts)            -- close current split
map("n", "<leader>so", "<C-w>o", opts)            -- close all others

-- Navigate splits (leader-based to avoid tmux Ctrl-hjkl clash)
map("n", "<leader>h", "<C-w>h", opts)
map("n", "<leader>j", "<C-w>j", opts)
map("n", "<leader>k", "<C-w>k", opts)
map("n", "<leader>l", "<C-w>l", opts)

-- Resize splits
map("n", "<C-Up>",    "<cmd>resize +2<CR>", opts)
map("n", "<C-Down>",  "<cmd>resize -2<CR>", opts)
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>", opts)
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)

-- ─── Buffers ───────────────────────────────────────────────────────
map("n", "<S-l>", "<cmd>bnext<CR>", opts)         -- next buffer
map("n", "<S-h>", "<cmd>bprevious<CR>", opts)     -- prev buffer
map("n", "<leader>bd", "<cmd>bdelete<CR>", opts)  -- close buffer
map("n", "<leader>bn", "<cmd>enew<CR>", opts)     -- new buffer

map("n", "<leader>rw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
-- Replace within visual selection
map("v", "<leader>rs", [[:s/\%V]])

-- ─── Telescope ─────────────────────────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", opts)
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", opts)
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", opts)
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", opts)

-- ─── Git (Gitsigns) ────────────────────────────────────────────────
map("n", "]h", "<cmd>Gitsigns next_hunk<CR>", opts)
map("n", "[h", "<cmd>Gitsigns prev_hunk<CR>", opts)
map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", opts)
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", opts)
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", opts)
map("n", "<leader>gb", "<cmd>Gitsigns toggle_current_line_blame<CR>", opts)
