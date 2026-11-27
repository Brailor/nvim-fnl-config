(import-macros {: tx} :config.macros)

(tx "ThePrimeagen/harpoon" {
    :branch "harpoon2"
    :dependencies ["nvim-lua/plenary.nvim"]
    ; harpoon2's setup is a method (harpoon:setup()), so lazy's `opts` auto-setup can't call it
    :config (fn [] (: (require :harpoon) :setup))
    :keys [
        (tx "<leader>j" "<CMD>lua require(\"harpoon\"):list():select(1)<CR>" {:desc "Move to the first file"})
        (tx "<leader>k" "<CMD>lua require(\"harpoon\"):list():select(2)<CR>" {:desc "Move to the second file"})
        (tx "<leader>l" "<CMD>lua require(\"harpoon\"):list():select(3)<CR>" {:desc "Move to the third file"})
        (tx "<leader>;" "<CMD>lua require(\"harpoon\"):list():select(4)<CR>" {:desc "Move to the fourth file"})
        (tx "<C-n>" "<CMD>lua local h = require(\"harpoon\") h.ui:toggle_quick_menu(h:list())<CR>" {:desc "Show Harpoon menu"})
        (tx "<leader>a" "<CMD>lua require(\"harpoon\"):list():add()<CR>" {:desc "Add file to Harpoon"})]})
