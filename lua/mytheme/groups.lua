-- ============================================================================
--  HIGHLIGHT GROUPS  -  which colour goes where
-- ============================================================================
-- Neovim colours everything through named "highlight groups".
-- Example: comments use the group "Comment", line numbers use "LineNr".
--
-- Each line below is:   GroupName = { settings },
--
--   fg = p.red            text colour
--   bg = p.bg             background colour
--   sp = p.red            colour of underlines / undercurls
--   bold = true           also: italic, underline, undercurl, strikethrough, reverse
--   link = "OtherGroup"   copy another group's look (then other settings are ignored)
--
-- HOW TO FIND A GROUP NAME: put the cursor on the thing and run  :Inspect
-- HOW TO SEE ALL GROUPS:    :highlight   (or :so $VIMRUNTIME/syntax/hitest.vim)
-- HOW TO LEARN WHAT ONE IS: :help hl-Visual   (any group name after hl-)
--
-- Group names with dots or @ need the ["..."] form:  ["@keyword"] = { ... },
--
-- You do not need to set every group. Anything you leave out keeps
-- Neovim's default, and many groups already link to the basic ones
-- (e.g. most treesitter groups fall back to the "Syntax" section below).
--
-- This file is a function. init.lua calls it with two things:
--   p    = the palette (palette.lua, plus any colours changed in setup())
--   opts = the setup() options (see M.config in init.lua)
-- Use opts to make a group depend on a setting, e.g.  italic = opts.italic_comments

return function(p, opts)
	-- The main background: "NONE" when the user asks for transparent
	local bg = opts.transparent and p.none or p.bg
	local bg_float = opts.transparent and p.none or p.bg_dark

	return {
		-- ------------------------------------------------------------------------
		-- EDITOR UI: the window, not the code
		-- ------------------------------------------------------------------------
		Normal = { fg = p.fg, bg = bg }, -- the base of everything
		NormalFloat = { fg = p.fg, bg = bg_float }, -- floating windows (hover docs, etc.)
		FloatBorder = { fg = p.bg_lighter, bg = bg_float },
		FloatTitle = { fg = p.blue, bg = bg_float, bold = true },

		Cursor = { fg = p.bg, bg = p.fg },
		CursorLine = { bg = p.bg_light }, -- the line the cursor is on (:set cursorline)
		CursorColumn = { link = "CursorLine" },
		ColorColumn = { bg = p.bg_light }, -- :set colorcolumn=80

		LineNr = { fg = p.comment }, -- line numbers
		CursorLineNr = { fg = p.yellow, bold = true }, -- the current line number
		SignColumn = { bg = p.none }, -- the column left of numbers (git, diagnostics)
		FoldColumn = { fg = p.comment },
		Folded = { fg = p.fg_dim, bg = p.bg_light },

		Visual = { bg = p.bg_lighter }, -- selected text
		Search = { fg = p.bg, bg = p.yellow }, -- search matches
		IncSearch = { fg = p.bg, bg = p.orange }, -- the match while you type
		CurSearch = { link = "IncSearch" },
		Substitute = { fg = p.bg, bg = p.red },
		MatchParen = { fg = p.orange, bold = true }, -- the matching ( ) [ ] { }

		StatusLine = { fg = p.fg, bg = p.bg_light }, -- status line of the active window
		StatusLineNC = { fg = p.comment, bg = p.bg_light }, -- ... of other windows
		WinSeparator = { fg = p.bg_lighter }, -- line between split windows
		TabLine = { fg = p.comment, bg = p.bg_light },
		TabLineSel = { fg = p.fg, bg = p.bg, bold = true },
		TabLineFill = { bg = p.bg_dark },
		WinBar = { fg = p.fg, bg = p.none },

		Pmenu = { fg = p.fg, bg = p.bg_light }, -- completion menu
		PmenuSel = { fg = p.bg, bg = p.blue }, -- selected item
		PmenuSbar = { bg = p.bg_light }, -- scrollbar
		PmenuThumb = { bg = p.bg_lighter },

		NonText = { fg = p.bg_lighter }, -- "~" after end of file, etc.
		Whitespace = { fg = p.bg_lighter }, -- :set list characters
		SpecialKey = { fg = p.bg_lighter },
		EndOfBuffer = { fg = p.bg }, -- hides the "~" lines

		Directory = { fg = p.blue },
		Title = { fg = p.blue, bold = true },
		Question = { fg = p.green },
		MoreMsg = { fg = p.green },
		ModeMsg = { fg = p.fg, bold = true }, -- "-- INSERT --"
		ErrorMsg = { fg = p.red, bold = true },
		WarningMsg = { fg = p.yellow },
		QuickFixLine = { bg = p.bg_light, bold = true },

		SpellBad = { sp = p.red, undercurl = true },
		SpellCap = { sp = p.yellow, undercurl = true },
		SpellLocal = { sp = p.cyan, undercurl = true },
		SpellRare = { sp = p.purple, undercurl = true },

		-- ------------------------------------------------------------------------
		-- SYNTAX: the basic code colours. Most other groups fall back to these.
		-- ------------------------------------------------------------------------
		Comment = { fg = p.comment, italic = opts.italic_comments },

		Constant = { fg = p.orange }, -- any constant
		String = { fg = p.green }, -- "a string"
		Character = { fg = p.green }, -- 'c'
		Number = { fg = p.orange }, -- 42
		Boolean = { fg = p.orange }, -- true / false
		Float = { fg = p.orange }, -- 2.3

		Identifier = { fg = p.fg }, -- variable names
		Function = { fg = p.blue }, -- function names

		Statement = { fg = p.purple }, -- any statement
		Keyword = { fg = p.purple, bold = opts.bold_keywords }, -- if, for, return, function ...
		Conditional = { fg = p.purple }, -- if, else
		Repeat = { fg = p.purple }, -- for, while
		Label = { fg = p.purple },
		Operator = { fg = p.cyan }, -- + - * = ==
		Exception = { fg = p.red }, -- try, catch, throw

		PreProc = { fg = p.cyan }, -- #include, #define, imports
		Include = { fg = p.purple },

		Type = { fg = p.yellow }, -- int, string, MyClass
		StorageClass = { fg = p.purple }, -- static, const
		Structure = { fg = p.yellow },

		Special = { fg = p.cyan }, -- special symbols
		Delimiter = { fg = p.fg_dim }, -- , ; .
		Tag = { fg = p.blue },

		Underlined = { underline = true },
		Todo = { fg = p.bg, bg = p.yellow, bold = true }, -- TODO FIXME
		Error = { fg = p.red },

		-- ------------------------------------------------------------------------
		-- TREESITTER: finer syntax groups (the @ names). Optional.
		-- Each one falls back to a Syntax group above if you leave it out.
		-- Set one only if you want it to look DIFFERENT from its fallback.
		-- Full list: :help treesitter-highlight-groups
		-- ------------------------------------------------------------------------
		["@variable"] = { fg = p.fg }, -- plain variables
		["@variable.builtin"] = { fg = p.red, italic = true }, -- self, this
		["@variable.parameter"] = { fg = p.orange }, -- function parameters
		["@variable.member"] = { fg = p.red }, -- object.field
		["@property"] = { fg = p.red },
		["@constant.builtin"] = { fg = p.orange }, -- nil, null
		["@function.builtin"] = { fg = p.cyan }, -- print, len
		["@function.method"] = { fg = p.blue },
		["@constructor"] = { fg = p.yellow },
		["@keyword.return"] = { fg = p.red, bold = opts.bold_keywords },
		["@punctuation.bracket"] = { fg = p.fg_dim }, -- ( ) [ ] { }
		["@tag"] = { fg = p.blue }, -- <div>
		["@tag.attribute"] = { fg = p.yellow }, -- class=
		["@markup.heading"] = { fg = p.blue, bold = true }, -- markdown # headings
		["@markup.link.url"] = { fg = p.cyan, underline = true },
		["@markup.raw"] = { fg = p.green }, -- `code`

		-- ------------------------------------------------------------------------
		-- DIAGNOSTICS: errors and warnings from the LSP
		-- ------------------------------------------------------------------------
		DiagnosticError = { fg = p.red },
		DiagnosticWarn = { fg = p.yellow },
		DiagnosticInfo = { fg = p.blue },
		DiagnosticHint = { fg = p.cyan },
		DiagnosticOk = { fg = p.green },
		DiagnosticUnderlineError = { sp = p.red, undercurl = true },
		DiagnosticUnderlineWarn = { sp = p.yellow, undercurl = true },
		DiagnosticUnderlineInfo = { sp = p.blue, undercurl = true },
		DiagnosticUnderlineHint = { sp = p.cyan, undercurl = true },

		LspReferenceText = { bg = p.bg_light }, -- other uses of the word under the cursor
		LspReferenceRead = { link = "LspReferenceText" },
		LspReferenceWrite = { link = "LspReferenceText" },
		LspInlayHint = { fg = p.comment, italic = true },

		-- ------------------------------------------------------------------------
		-- DIFF and GIT
		-- ------------------------------------------------------------------------
		DiffAdd = { bg = p.diff_add },
		DiffChange = { bg = p.diff_change },
		DiffDelete = { bg = p.diff_delete },
		DiffText = { bg = p.bg_lighter }, -- the changed part of a changed line
		Added = { fg = p.green }, -- sign column / diff text
		Changed = { fg = p.blue },
		Removed = { fg = p.red },

		-- ------------------------------------------------------------------------
		-- PLUGINS: add groups for the plugins you use.
		-- Find their names in the plugin's README or with :highlight <Prefix>
		-- e.g.  :highlight Telescope   then press <Tab>
		-- ------------------------------------------------------------------------
		-- gitsigns.nvim
		GitSignsAdd = { link = "Added" },
		GitSignsChange = { link = "Changed" },
		GitSignsDelete = { link = "Removed" },

		-- telescope.nvim
		TelescopeBorder = { link = "FloatBorder" },
		TelescopeSelection = { link = "CursorLine" },
		TelescopeMatching = { fg = p.orange, bold = true },
	}
end
