# Colorscheme template for Neovim

A small, commented colorscheme plugin to copy and change.
It works as it is: the example colours are Ayu Mirage.
Needs Neovim 0.12 or newer (for `vim.pack`).

## Try the template as it is

The template is a working colorscheme named `mytheme`. To see it, add to your
`init.lua`:

```lua
vim.pack.add({ "https://github.com/SetToNiko/colorscheme-template.nvim" })
vim.cmd.colorscheme("mytheme")
```

To make your own theme from it, go to
[Make your own colorscheme](#make-your-own-colorscheme-step-by-step).

## Using a theme made from this template

Put this in your `init.lua`:

```lua
vim.pack.add({ "https://github.com/yourname/mytheme.nvim" })

require("mytheme").setup({ -- optional: leave it out to use the defaults
  transparent = true,
})

vim.cmd.colorscheme("mytheme")
```

Note the `{ }` around the URL: `vim.pack.add` takes a list of plugins.
The first time Neovim starts, it downloads the plugin from GitHub.

### Options

Every option is optional. These are the defaults:

```lua
require("mytheme").setup({
  transparent = false,     -- true: no background, so the terminal shows through
  italic_comments = true,  -- comments in italic
  bold_keywords = false,   -- if / for / return in bold
  palette = {},            -- change colours, e.g. { bg = "#000000", red = "#ff5555" }
  overrides = {},          -- change highlight groups (see below)
})
```

`overrides` takes a table of groups, in the same format as `groups.lua`:

```lua
overrides = {
  Comment = { fg = "#888888" },
  CursorLine = { bg = "#2a2f3a" },
},
```

Or, to use the theme's own colours, a function that gets the palette:

```lua
overrides = function(p)
  return {
    LineNr = { fg = p.blue },
    Visual = { bg = p.bg_lighter, bold = true },
  }
end,
```

You can call `setup()` again later (e.g. from `:lua`). If the theme is active,
it updates at once.

## How it works

```
mytheme.nvim/
├── colors/
│   └── mytheme.lua        <- 1. Neovim runs this on  :colorscheme mytheme
├── lua/
│   └── mytheme/
│       ├── init.lua       <- 2. setup() and the engine that applies the colours
│       ├── palette.lua    <- 3. YOUR COLOURS: hex codes with names
│       └── groups.lua     <- 4. WHERE COLOURS GO: "comments use p.comment"
├── rename.sh              <- gives the template a new name
└── .luarc.json            <- tells the Lua language server about `vim`
```

- A Neovim **plugin** is a folder (here, a GitHub repo) that has `colors/`,
  `lua/` or `plugin/` folders in it. `vim.pack.add` downloads the repo and
  adds it to Neovim's search path.
- **`require("mytheme")`** loads `lua/mytheme/init.lua`. That file returns a
  table `M` with the `setup` function in it.
- **`setup(opts)`** only saves your options in `M.config`.
- **`vim.cmd.colorscheme("mytheme")`** makes Neovim look for
  `colors/mytheme.lua`. That file calls `require("mytheme").load()`, and
  `load()` uses the saved options to build and apply the colours.
- That is why `setup()` goes **before** `colorscheme`.
- Neovim colours everything through **highlight groups**. Comments use the
  group `Comment`, selected text uses `Visual`, and so on. `groups.lua` gives
  each group a colour from the palette.

## Make your own colorscheme, step by step

### 1. Copy the template and give it a name

```sh
git clone https://github.com/SetToNiko/colorscheme-template.nvim ~/ocean.nvim
cd ~/ocean.nvim
rm -rf .git && git init     # a fresh history for the new theme
./rename.sh ocean
```

`rename.sh` changes every `mytheme` to `ocean` and renames the file and folder.
The name must be the same in four places: `colors/ocean.lua`, `lua/ocean/`, the
`name` line in `init.lua`, and `require("ocean")`. The script does all of them.

### 2. Load it from your computer while you work on it

`vim.pack.add` installs a copy from GitHub, so edits in `~/ocean.nvim` would not
show. While you develop, load the folder directly instead:

```lua
vim.opt.runtimepath:prepend("~/ocean.nvim")  -- instead of vim.pack.add
require("ocean").setup({})
vim.cmd.colorscheme("ocean")
```

Switch back to `vim.pack.add` once it is on GitHub (step 7).

### 3. Change the colours

Open `lua/ocean/palette.lua` and change the hex codes. Save the file and run:

```vim
:ReloadColors
```

The new colours show at once, without a restart. Keep the file open in a split
window and repeat.

Tips for picking colours:
- Start from a palette you like. Websites like coolors.co help, and so do other
  themes' palette files.
- Backgrounds go from dark to light: `bg_dark` < `bg` < `bg_light` < `bg_lighter`.
  Keep the steps small.
- Make sure `fg` and `comment` are easy to read on `bg`.

### 4. Change where colours go

Open `lua/ocean/groups.lua`. To change the colour of something you see on screen:

1. Put the cursor on it and run `:Inspect`. This shows its group names,
   for example `@keyword.return` or `Keyword`.
2. Find that group in `groups.lua`, or add a new line:
   ```lua
   ["@keyword.return"] = { fg = p.red, bold = true },
   ```
3. Save and run `:ReloadColors`.

Useful commands:

| Command | What it does |
|---|---|
| `:Inspect` | shows the highlight groups under the cursor |
| `:highlight Comment` | shows how one group looks now |
| `:help hl-Visual` | explains a built-in group (any name after `hl-`) |
| `:so $VIMRUNTIME/syntax/hitest.vim` | shows every group in its own colours |

### 5. Test your theme

**a. Check that it loads with no errors.** Run this in a shell. If it prints
nothing, the theme loaded fine. If something is wrong, it prints the error with
a file name and line number.

```sh
nvim --headless -c "set rtp^=~/ocean.nvim" -c "colorscheme ocean" -c "qa"
```

**b. Look at it.** Open a few different files and go through this list:

- [ ] Code in 2-3 languages (e.g. a `.lua`, a `.py` and a `.md` file):
      keywords, strings, functions and comments are easy to tell apart
- [ ] Comments are readable, but quieter than code
- [ ] `v` to select text: the selection is clearly visible
- [ ] `/word` to search: the matches stand out
- [ ] The completion menu (start typing in insert mode) is readable
- [ ] Errors and warnings from your LSP (make a typo on purpose)
- [ ] `:vsplit`: you can see which window is active
- [ ] `:terminal` and run `ls --color`: terminal colours look right
- [ ] `:so $VIMRUNTIME/syntax/hitest.vim`: no group is unreadable
- [ ] Your options: try `setup({ transparent = true })` and the others

**c. Test it like a new user would.** This uses an empty, separate Neovim
config (`NVIM_APPNAME`), so your own config and plugins don't hide problems.
It downloads the theme from GitHub, so do this after step 7.

```sh
mkdir -p ~/.config/nvim-test
cat > ~/.config/nvim-test/init.lua <<'LUA'
vim.pack.add({ "https://github.com/yourname/ocean.nvim" })
require("ocean").setup({})
vim.cmd.colorscheme("ocean")
LUA
NVIM_APPNAME=nvim-test nvim
```

On the first start it asks to install the plugin: press `y`. To remove the test
setup afterwards:
`rm -rf ~/.config/nvim-test ~/.local/share/nvim-test ~/.local/state/nvim-test`

### 6. Add your own option (optional)

For example, a `bold_functions` option:

1. In `init.lua`, add it to `defaults`:
   ```lua
   bold_functions = false,
   ```
2. In `groups.lua`, use it through `opts`:
   ```lua
   Function = { fg = p.blue, bold = opts.bold_functions },
   ```
3. Users can now write `setup({ bold_functions = true })`.

### 7. Put it on GitHub

1. Make an empty repo on github.com named `ocean.nvim` (no README, so the
   first push is simple).
2. Push:
   ```sh
   cd ~/ocean.nvim
   git add -A
   git commit -m "First version"
   git branch -M main
   git remote add origin https://github.com/yourname/ocean.nvim
   git push -u origin main
   ```
3. In your config, replace the `runtimepath` line with:
   ```lua
   vim.pack.add({ "https://github.com/yourname/ocean.nvim" })
   ```
4. Change `yourname/mytheme.nvim` at the top of this README to the real URL.

To get later changes on another computer, run `:lua vim.pack.update()` there.

### 8. Make a light theme

In `init.lua`, change `vim.o.background = "dark"` to `"light"`. Then in
`palette.lua`, make `bg` light and `fg` dark, and order the backgrounds from
light to dark.

## Common problems

- **`specs: expected list`**: the URL needs `{ }` around it:
  `vim.pack.add({ "https://..." })`.
- **`E185: Cannot find color scheme`**: Neovim can't find the plugin. Check the
  URL (or the `runtimepath` line), and that `colors/<name>.lua` exists.
- **`module 'mytheme' not found`**: the names don't match. The `lua/<name>/`
  folder and the `require("<name>")` calls must use the same name.
- **`setup()` options do nothing**: call `setup()` before `colorscheme`, or
  call it again later. It re-applies when the theme is active.
- **My edits don't show after `vim.pack.add`**: `vim.pack` uses its own copy.
  Push to GitHub and run `:lua vim.pack.update()`, or use the `runtimepath`
  line from step 2 while you develop.
- **Colours look wrong or washed out**: your terminal may not support full
  colour. Most modern terminals do (Ghostty, kitty, WezTerm, Alacritty).
- **A group has no colour, but there is no error**: check the spelling of the
  palette name. `p.commnet` (typo) is `nil`, which means "no colour", so Neovim
  doesn't complain. The names must match `palette.lua` exactly.
- **A plugin's colours don't change**: that plugin uses its own groups. Find
  them with `:Inspect` or `:highlight <PluginName>` + Tab, then add them to the
  PLUGINS section of `groups.lua`.
