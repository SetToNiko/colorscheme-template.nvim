-- ============================================================================
--  THE ENGINE  -  you normally do not need to edit this file
-- ============================================================================
-- Users do this in their config:
--
--   vim.pack.add({ "https://github.com/you/mytheme.nvim" })
--   require("mytheme").setup({ transparent = true })   -- optional
--   vim.cmd.colorscheme("mytheme")
--
-- setup() only saves the options. :colorscheme runs colors/mytheme.lua,
-- which calls M.load() below, and load() uses the saved options.

local M = {}

-- The colorscheme name. Must match colors/<name>.lua and the lua/<name>/ folder.
local name = "mytheme"

-- ----------------------------------------------------------------------------
-- The options and their default values.
-- To add your own option: add it here, then use it in groups.lua as opts.<name>.
-- ----------------------------------------------------------------------------
local defaults = {
	transparent = false, -- true: no background, so the terminal shows through
	italic_comments = true, -- comments in italic
	bold_keywords = false, -- keywords (if, for, return) in bold
	palette = {}, -- change palette colours, e.g. { bg = "#000000" }
	overrides = {}, -- change groups. A table like groups.lua,
	--                 or a function(p) that returns one (p = the palette)
}

M.config = vim.deepcopy(defaults)

--- Save the user's options. Call it before vim.cmd.colorscheme().
--- Options left out keep their default value.
function M.setup(opts)
	M.config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
	-- Already using this theme? Then show the new options now.
	if vim.g.colors_name == name then
		M.load()
	end
end

function M.load()
	-- 1. Reset any colours left over from the previous colorscheme
	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	-- 2. Tell Neovim about this theme
	vim.o.termguicolors = true -- use full "#rrggbb" colours
	vim.o.background = "dark" -- change to "light" for a light theme
	vim.g.colors_name = name

	-- 3. Build the palette: palette.lua + the colours changed in setup()
	-- (forget the cached files first, so :ReloadColors picks up your edits)
	package.loaded[name .. ".palette"] = nil
	package.loaded[name .. ".groups"] = nil
	local p = vim.tbl_extend("force", require(name .. ".palette"), M.config.palette)

	-- 4. Build the groups from the palette and the options
	local groups = require(name .. ".groups")(p, M.config)

	-- 5. Apply the user's overrides on top
	local overrides = M.config.overrides
	if type(overrides) == "function" then
		overrides = overrides(p)
	end
	for group, settings in pairs(overrides) do
		groups[group] = settings
	end

	-- 6. Send every group to Neovim
	for group, settings in pairs(groups) do
		vim.api.nvim_set_hl(0, group, settings)
	end

	-- 7. Colours for the built-in terminal (:terminal)
	local term = {
		p.bg_light, p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, p.fg,
		p.comment, p.red, p.green, p.yellow, p.blue, p.purple, p.cyan, p.fg,
	}
	for i, color in ipairs(term) do
		vim.g["terminal_color_" .. (i - 1)] = color
	end
end

-- :ReloadColors  re-applies the theme after you save an edit to palette.lua
-- or groups.lua. Your setup() options are kept.
vim.api.nvim_create_user_command("ReloadColors", function()
	M.load()
end, { desc = "Reload the colorscheme after editing it" })

return M
