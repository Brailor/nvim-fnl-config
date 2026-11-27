(import-macros {: tx} :config.macros)

;; main branch: no auto_install, so list the parsers explicitly (install is a no-op when present)
(local parsers [:bash :c :clojure :cpp :csv :fennel :gitcommit :gitignore :glimmer
                :go :html :java :javascript :json :lua :markdown :markdown_inline
                :python :query :rust :ssh_config :tsx :typescript :vim :vimdoc :xml])

(tx "nvim-treesitter/nvim-treesitter"
  {:branch :main
   :lazy false
   :build ":TSUpdate"
   :config (fn []
             ((. (require :nvim-treesitter) :install) parsers)
             ;; highlighting is Neovim's own now; pcall skips filetypes without a parser
             (vim.api.nvim_create_autocmd :FileType
               {:callback (fn [args] (pcall vim.treesitter.start args.buf))}))})
