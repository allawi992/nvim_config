return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    opts = {
      style = "moon", -- change to your preferred style (storm, night, moon)
      on_highlights = function(hl, c)
        -- 1. Docstrings (Python specific)
        hl["@string.documentation.python"] = { fg = c.dark3, italic = true, bold = false }

        -- 2. "self" (often @variable.builtin or @variable.parameter.builtin)
        hl["@variable.builtin.python"] = { fg = c.orange, italic = true , bold = true }
        hl["@variable.parameter.python"] = { fg = c.yellow } -- regular parameters

        -- 3. Imports (import, from, as)
        hl["@keyword.import.python"] = { fg = c.magenta, bold = true }

        -- 4. Keywords (if, while, return, def, class)
        hl["@keyword.python"] = { fg = c.cyan }
        hl["@keyword.function.python"] = { fg = c.magenta } -- the 'def' keyword
        hl["@keyword.type.python"] = { fg = c.magenta }     -- the 'class' keyword

        -- 5. Types & Classes (Type hints and Class definitions)
        hl["@type.python"] = { fg = c.yellow }
        hl["@type.builtin.python"] = { fg = c.yellow }        -- int, str, list, etc.
        hl["@constructor.python"] = { fg = c.yellow }        -- when calling a class

        -- inside on_highlights = function(hl, c)
        -- 6. Local Variables
        hl["@variable.python"] = { fg = c.red } -- Default is 'c.fg', change to 'c.blue' or 'c.cyan' to pop
        hl["@variable.member.python"] = { fg = c.blue1 } -- For object attributes (e.g. self.variable)

        -- 7. Function Parameters
        hl["@variable.parameter.python"] = { fg = c.green1, italic = true, bold = true }
      end,
    },
  },
}

-- ---@type Palette
-- return {
--   bg = "#222436",
--   bg_dark = "#1e2030",
--   bg_dark1 = "#191B29",
--   bg_highlight = "#2f334d",
--   blue = "#82aaff",
--   blue0 = "#3e68d7",
--   blue1 = "#65bcff",
--   blue2 = "#0db9d7",
--   blue5 = "#89ddff",
--   blue6 = "#b4f9f8",
--   blue7 = "#394b70",
--   comment = "#636da6",
--   cyan = "#86e1fc",
--   dark3 = "#545c7e",
--   dark5 = "#737aa2",
--   fg = "#c8d3f5",
--   fg_dark = "#828bb8",
--   fg_gutter = "#3b4261",
--   green = "#c3e88d",
--   green1 = "#4fd6be",
--   green2 = "#41a6b5",
--   magenta = "#c099ff",
--   magenta2 = "#ff007c",
--   orange = "#ff966c",
--   purple = "#fca7ea",
--   red = "#ff757f",
--   red1 = "#c53b53",
--   teal = "#4fd6be",
--   terminal_black = "#444a73",
--   yellow = "#ffc777",
--   git = {
--     add = "#b8db87",
--     change = "#7ca1f2",
--     delete = "#e26a75",
--   },
-- }