-- [nfnl] fnl/plugins/tree-sitter.fnl
local parsers = {"bash", "c", "clojure", "cpp", "csv", "fennel", "gitcommit", "gitignore", "glimmer", "go", "html", "java", "javascript", "json", "lua", "markdown", "markdown_inline", "python", "query", "rust", "ssh_config", "tsx", "typescript", "vim", "vimdoc", "xml"}
local function _1_()
  require("nvim-treesitter").install(parsers)
  local function _2_(args)
    return pcall(vim.treesitter.start, args.buf)
  end
  return vim.api.nvim_create_autocmd("FileType", {callback = _2_})
end
return {"nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate", config = _1_, lazy = false}
