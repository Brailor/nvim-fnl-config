(import-macros {: tx} :config.macros)

(set vim.g.conjure#filetype#fennel "conjure.client.fennel.nfnl")
;; only the Lisps; otherwise Conjure's K (doc-word) shadows LSP hover in rust, lua, python, ...
(set vim.g.conjure#filetypes [:clojure :fennel])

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
