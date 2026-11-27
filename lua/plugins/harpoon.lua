-- [nfnl] fnl/plugins/harpoon.fnl
local function _1_()
  return require("harpoon"):setup()
end
return {"ThePrimeagen/harpoon", branch = "harpoon2", config = _1_, dependencies = {"nvim-lua/plenary.nvim"}, keys = {{"<leader>j", "<CMD>lua require(\"harpoon\"):list():select(1)<CR>", desc = "Move to the first file"}, {"<leader>k", "<CMD>lua require(\"harpoon\"):list():select(2)<CR>", desc = "Move to the second file"}, {"<leader>l", "<CMD>lua require(\"harpoon\"):list():select(3)<CR>", desc = "Move to the third file"}, {"<leader>;", "<CMD>lua require(\"harpoon\"):list():select(4)<CR>", desc = "Move to the fourth file"}, {"<C-n>", "<CMD>lua local h = require(\"harpoon\") h.ui:toggle_quick_menu(h:list())<CR>", desc = "Show Harpoon menu"}, {"<leader>a", "<CMD>lua require(\"harpoon\"):list():add()<CR>", desc = "Add file to Harpoon"}}}
