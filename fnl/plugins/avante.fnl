(import-macros {: tx} :config.macros)

(tx "yetone/avante.nvim" {
    :build "make"
    :event  "VeryLazy"
    :version false
    :dependencies ["nvim-treesitter/nvim-treesitter"
                     "nvim-lua/plenary.nvim"
                     "MunifTanjim/nui.nvim"
                     "echasnovski/mini.pick"
                     "nvim-telescope/telescope.nvim"
                     "hrsh7th/nvim-cmp"
                     "ibhagwan/fzf-lua"
                     "stevearc/dressing.nvim"
                     "folke/snacks.nvim"
                     "nvim-tree/nvim-web-devicons"
                     (tx "ColinKennedy/mega.cmdparse" {:dependencies ["ColinKennedy/mega.logging"]})
                     (tx "MeanderingProgrammer/render-markdown.nvim" { :opts  { :file_types  ["markdown" "Avante"] } :ft  [ "markdown""Avante" ] }) 
                      ] 
    :opts {
      :provider "gemini"
      :providers {
        :gemini {
          :endpoint "https://generativelanguage.googleapis.com/v1beta/models"
          :model "gemini-2.5-pro"
          :timeout 30000 ;; Timeout in milliseconds
        }
      }
    }
})

