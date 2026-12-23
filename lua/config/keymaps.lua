-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- ----------------------------------------
-- General
-- ----------------------------------------
map("i", "jk", "<Esc>", { desc = "Exit Insert Mode" })
map("n", "<leader>o", "o<Esc>", { desc = "Newline Below" })
map("n", "<leader>O", "O<Esc>", { desc = "Newline Above" })
map({ "n", "x" }, "Q", "gq", { desc = "Format Text" })

-- ----------------------------------------
-- Find (<leader>f)
-- ----------------------------------------
map("n", "<leader>fa", function()
  Snacks.picker.commands()
end, { desc = "Find Actions / Commands" })

map("n", "<leader>fc", function()
  Snacks.picker.lsp_workspace_symbols({
    filter = {
      default = { "Class", "Interface", "Struct", "Enum", "Module" },
    },
  })
end, { desc = "Find Class / Type" })

map("n", "<leader>fC", LazyVim.pick.config_files(), { desc = "Find Config File" })

-- ----------------------------------------
-- Search (<leader>s)
-- ----------------------------------------
map("n", "<leader>ss", function()
  Snacks.picker.smart()
end, { desc = "Search Everywhere (Smart)" })

map("n", "<leader>sr", function()
  require("grug-far").open({
    transient = true,
    prefills = { paths = vim.fn.expand("%") },
  })
end, { desc = "Search & Replace (Current File)" })

map("n", "<leader>sR", function()
  require("grug-far").open({ transient = true })
end, { desc = "Search & Replace (Project)" })

-- ----------------------------------------
-- Windows / Splits (<leader>w)
-- ----------------------------------------
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "Split Vertically" })
map("n", "<leader>wh", "<cmd>split<cr>", { desc = "Split Horizontally" })
map("n", "<leader>wu", "<cmd>close<cr>", { desc = "Unsplit / Close Window" })
map("n", "<leader>wp", "<C-w>p", { desc = "Previous Split" })
Snacks.toggle.zoom():map("<leader>wf")

-- ----------------------------------------
-- Terminal (<leader>t)
-- ----------------------------------------
map("n", "<leader>tt", function()
  Snacks.terminal(nil, { cwd = LazyVim.root() })
end, { desc = "Terminal (Root Dir)" })

map("n", "<leader>tT", function()
  Snacks.terminal()
end, { desc = "Terminal (cwd)" })

-- ----------------------------------------
-- Git (<leader>g)
-- Lazygit is on <leader>gg / <leader>gG (LazyVim default when lazygit is installed)
-- ----------------------------------------
local function git_cmd(args, label)
  vim.notify("Running git " .. label .. "...", vim.log.levels.INFO, { title = "Git" })
  vim.system(vim.list_extend({ "git" }, args), { cwd = LazyVim.root.git(), text = true }, function(res)
    vim.schedule(function()
      local out = vim.trim((res.stdout or "") .. "\n" .. (res.stderr or ""))
      if res.code == 0 then
        vim.notify(out ~= "" and out or ("git " .. label .. " succeeded"), vim.log.levels.INFO, { title = "Git" })
      else
        vim.notify(out ~= "" and out or ("git " .. label .. " failed"), vim.log.levels.ERROR, { title = "Git" })
      end
    end)
  end)
end

map("n", "<leader>gc", function()
  Snacks.lazygit({ cwd = LazyVim.root.git() })
end, { desc = "Git Commit (Lazygit)" })

map("n", "<leader>gb", function()
  Snacks.picker.git_branches()
end, { desc = "Git Branches" })

map("n", "<leader>gp", function()
  git_cmd({ "pull" }, "pull")
end, { desc = "Git Pull" })

map("n", "<leader>gf", function()
  git_cmd({ "fetch", "--all", "--prune" }, "fetch")
end, { desc = "Git Fetch" })

map("n", "<leader>gP", function()
  git_cmd({ "push" }, "push")
end, { desc = "Git Push" })
