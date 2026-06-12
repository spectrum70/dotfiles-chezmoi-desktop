local telescope = require("telescope")

telescope.load_extension "file_browser"

function my_prompt_win_height(prompt_bufnr)
	local status = require "telescope.state".get_status(prompt_bufnr)
	return vim.api.nvim_win_get_height(status.preview_win) / 2
end

telescope.setup({
  defaults = {
    layout_strategy = 'vertical',
    layout_config = {
      height = 0.95,
      prompt_position = 'bottom',
      width = 0.95,
      preview_cutoff = 5,
      preview_height = 0.6,
      scroll_speed = 1,
    },
    file_ignore_patterns = { ".cache/", "%.o", "%.so", "%.a", "%.ko", "%.tar.gz" },
    mappings = {
      i = {
        ["<C-Up>"] = require "telescope.actions".preview_scrolling_up,
        ["<C-Down>"] = require "telescope.actions".preview_scrolling_down,
        ["<C-PageUp>"] = function (prompt_bufnr)
		local speed = my_prompt_win_height(prompt_bufnr)
		require "telescope.actions.set".scroll_previewer(prompt_bufnr, -speed)
	end,
        ["<C-PageDown>"] = function (prompt_bufnr)
		local speed = my_prompt_win_height(prompt_bufnr)
		require "telescope.actions.set".scroll_previewer(prompt_bufnr, speed)
	end,
      },
      n = {
        ["<C-Up>"] = require "telescope.actions".preview_scrolling_up,
        ["<C-Down>"] = require "telescope.actions".preview_scrolling_down,
      },
    }
  },
})

function my_set_tagstack()
	local tag_item = {
		tagname = vim.fn.expand('<cword>'),
		from = { vim.fn.bufnr('%'), vim.fn.line('.'), vim.fn.col('.'), 0 }
	}
	local tag_winid = vim.fn.win_getid()
	vim.fn.settagstack(tag_winid, { items = { tag_item } }, 't')
end

function my_lsp_dynamic_workspace_symbols()
	local width = vim.api.nvim_win_get_width(0) * 3 / 10

	my_set_tagstack()

	require('telescope.builtin').lsp_dynamic_workspace_symbols({fname_width=width})
end

function my_lsp_references()
	local width = vim.api.nvim_win_get_width(0) * 3 / 10

	my_set_tagstack()

	require('telescope.builtin').lsp_references({fname_width=width})
end

local map = vim.api.nvim_set_keymap
default_options = {noremap = true, silent = true}

map("n", "fg", "<cmd>lua my_lsp_dynamic_workspace_symbols()<CR>", default_options)
map("n", "fb", "<cmd>Telescope buffers<CR>", default_options)
map("n", "ff", "<cmd>Telescope find_files<CR>", default_options)
map("n", "fw", "<cmd>Telescope grep_string<CR>", default_options)
map("v", "fh", "<cmd>Telescope git_bcommits_range<CR>", default_options)
map("n", "<C-\\>s", "<cmd>lua my_lsp_references()<CR>", default_options)
