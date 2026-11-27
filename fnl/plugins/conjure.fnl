(import-macros {: tx} :config.macros)

(set vim.g.conjure#filetype#fennel "conjure.client.fennel.nfnl")

(tx "Olical/conjure"
  {:event "VeryLazy"
  :cmd "Conjure"
  :keys [(tx "<leader>cls" "<CMD>ConjureLogSplit<CR>" {:desc "Opens the log in a horizontal split."})
         ; (tx "<leader>cls" "<CMD>:lua require(\"harpoon.ui\").nav_file(1)<CR>" {:desc "Move to the first file"})
         ; (tx "<leader>cls" "<CMD>:lua require(\"harpoon.ui\").nav_file(1)<CR>" {:desc "Move to the first file"})
         ; (tx "<leader>cls" "<CMD>:lua require(\"harpoon.ui\").nav_file(1)<CR>" {:desc "Move to the first file"})
         ; (tx "<leader>cls" "<CMD>:lua require(\"harpoon.ui\").nav_file(1)<CR>" {:desc "Move to the first file"})
           ]
  })
