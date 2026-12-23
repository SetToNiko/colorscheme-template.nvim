-- ============================================================================
--  THE PALETTE  -  edit this file first
-- ============================================================================
-- Every colour of the theme lives here, and only here.
-- groups.lua never uses a hex code; it uses these names (p.bg, p.red, ...).
-- So to make a new colorscheme, you usually only change the hex codes below.
--
-- Colours are "#rrggbb" hex strings. "NONE" means "no colour" (transparent).
--
-- You can add your own names too (e.g. pink = "#ff79c6"),
-- then use them in groups.lua as p.pink.
--
-- The example values are the "Ayu Mirage" palette.

return {
	-- Backgrounds: from darkest to lightest -----------------------------------
	bg_dark = "#161922", -- floating windows, sidebars
	bg = "#1f2430", -- the main editor background
	bg_light = "#282c37", -- cursor line, status line, popup menu
	bg_lighter = "#393d46", -- visual selection, borders

	-- Foregrounds: text colours ------------------------------------------------
	fg = "#cccac2", -- normal text
	fg_dim = "#939392", -- less important text: line numbers, delimiters
	comment = "#7e7f80", -- comments

	-- Accent colours: used for syntax and UI ----------------------------------
	red = "#ed8274",
	orange = "#f4a771",
	yellow = "#facc6e",
	green = "#87d96c",
	cyan = "#90e1c6",
	blue = "#6dcbfa",
	purple = "#dabafa",

	-- Soft backgrounds for diffs (added / changed / deleted lines) -------------
	-- Tip: mix the accent colour with bg, at about 15-20% accent.
	diff_add = "#2b3a37",
	diff_change = "#283848",
	diff_delete = "#382f38",

	none = "NONE",
}
