-- kernel development setup

-- 1. CONFIGURAZIONE MODERNA LSP (Nativa per Neovim 0.11+)
-- Invece di require('lspconfig').clangd.setup(), si usa il sistema nativo
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=never", -- Cruciale per evitare iniezioni errate di header utente nel kernel
    "-j=4",
  },
  filetypes = { "c", "cpp" },
})

-- Attiva esplicitamente il server configurato sopra
vim.lsp.enable("clangd")

-- 2. CONFIGURAZIONE TREESITTER (Evita crash con file giganti del kernel)
require('nvim-treesitter.configs').setup({
  highlight = {
    enable = true,
    disable = function(lang, buf)
        local max_filesize = 100 * 1024 -- 100 KB
        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
        if ok and stats and stats.size > max_filesize then
            return true
        end
    end,
  },
})


-- 3. REGOLE DI INDENTAZIONE STRITTE PER IL KERNEL LINUX
vim.api.nvim_create_autocmd("FileType", {
  pattern = "c",
  callback = function()
    local path = vim.fn.expand("%:p")
    -- Si attiva se sei in una cartella chiamata /linux/ o se esiste un file Kbuild nella root
    if string.match(path, "/linux/") or vim.fn.filereadable("Kbuild") == 1 then
      vim.opt_local.tabstop = 8
      vim.opt_local.shiftwidth = 8
      vim.opt_local.softtabstop = 8
      vim.opt_local.expandtab = false        -- Forza l'uso dei TAB reali (niente spazi)
      vim.opt_local.textwidth = 80           -- Limite storico di 80 caratteri per riga
      vim.opt_local.cinoptions = ":0,t0,(0"  -- Allineamento corretto per switch/case del kernel
    end
  end,
})


-- Imposta lo stile del tema (puoi scegliere tra: "storm", "moon", "night", "day")
vim.g.tokyonight_style = "moon" 

-- Attiva effettivamente il tema in Neovim
vim.cmd[[colorscheme tokyonight]]
