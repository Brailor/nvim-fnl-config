-- [nfnl] fnl/plugins/conjure.fnl
vim.g["conjure#filetype#fennel"] = "conjure.client.fennel.nfnl"
vim.g["conjure#filetypes"] = {"clojure", "fennel"}
return {"Olical/conjure", cmd = "Conjure", event = "VeryLazy", keys = {{"<leader>cls", "<CMD>ConjureLogSplit<CR>", desc = "Opens the log in a horizontal split."}}}
