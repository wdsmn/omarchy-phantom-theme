local M = {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = function()
				vim.cmd("set termguicolors")

				local colors = {
					bg            = "#000000",
					surface       = "#141418",
					fg            = "#c8c8cc",
					black         = "#141418",
					red           = "#b06070",
					green         = "#70a878",
					yellow        = "#b8a068",
					blue          = "#88a0b8",
					magenta       = "#a080a8",
					cyan          = "#78a8a4",
					white         = "#e0e0e4",
					bright_black  = "#606068",
					bright_red    = "#c87888",
					bright_green  = "#88b890",
					bright_yellow = "#d0b880",
					bright_blue   = "#a0b8d0",
					bright_magenta = "#b898c0",
					bright_cyan   = "#90c0b8",
					bright_white  = "#e0e0e4",
					subtle        = "#1a1a1e",
					border        = "#606068",
					selection_bg  = "#1e2028",
					selection_fg  = "#c8c8cc",
					cursor        = "#c8c8cc",
					cursor_text   = "#141418",
					muted         = "#606068",
				}

				vim.cmd("highlight clear")
				local function set_hl(group, opts)
					vim.api.nvim_set_hl(0, group, opts)
				end

				set_hl("Normal",         { fg = colors.fg, bg = colors.bg })
				set_hl("CursorLine",     { bg = colors.surface })
				set_hl("CursorColumn",   { bg = colors.surface })
				set_hl("LineNr",         { fg = colors.bright_black })
				set_hl("CursorLineNr",   { fg = colors.blue, bold = true })
				set_hl("SignColumn",     { fg = colors.bright_black, bg = colors.bg })
				set_hl("Visual",         { bg = colors.selection_bg, fg = colors.selection_fg })
				set_hl("VisualNOS",      { bg = colors.subtle })
				set_hl("Pmenu",          { fg = colors.fg, bg = colors.subtle })
				set_hl("PmenuSel",       { fg = colors.bg, bg = colors.blue, bold = true })
				set_hl("PmenuSbar",      { bg = colors.subtle })
				set_hl("PmenuThumb",     { bg = colors.green })
				set_hl("StatusLine",     { fg = colors.fg, bg = colors.subtle })
				set_hl("StatusLineNC",   { fg = colors.bright_black, bg = colors.subtle })
				set_hl("VertSplit",      { fg = colors.border })
				set_hl("WinSeparator",   { fg = colors.border })
				set_hl("Folded",         { fg = colors.bright_black, bg = colors.subtle, italic = true })
				set_hl("FoldColumn",     { fg = colors.bright_black, bg = colors.bg })
				set_hl("TabLine",        { fg = colors.bright_black, bg = colors.surface })
				set_hl("TabLineFill",    { bg = colors.bg })
				set_hl("TabLineSel",     { fg = colors.bg, bg = colors.blue, bold = true })
				set_hl("MatchParen",     { fg = colors.yellow, bg = colors.subtle, bold = true })
				set_hl("Search",         { fg = colors.black, bg = colors.bright_blue })
				set_hl("IncSearch",      { fg = colors.black, bg = colors.yellow })
				set_hl("Substitute",     { fg = colors.black, bg = colors.bright_red })
				set_hl("NonText",        { fg = colors.muted })
				set_hl("SpecialKey",     { fg = colors.muted })
				set_hl("Whitespace",     { fg = colors.muted })
				set_hl("Conceal",        { fg = colors.muted })

				set_hl("Comment",        { fg = colors.bright_black, italic = true })
				set_hl("Constant",       { fg = colors.magenta })
				set_hl("String",         { fg = colors.green })
				set_hl("Character",      { fg = colors.cyan })
				set_hl("Number",         { fg = colors.yellow })
				set_hl("Boolean",        { fg = colors.red, bold = true })
				set_hl("Float",          { fg = colors.yellow })
				set_hl("Identifier",     { fg = colors.fg })
				set_hl("Function",       { fg = colors.blue, bold = true })
				set_hl("Statement",      { fg = colors.magenta, bold = true })
				set_hl("Conditional",    { fg = colors.magenta })
				set_hl("Repeat",         { fg = colors.yellow })
				set_hl("Label",          { fg = colors.cyan })
				set_hl("Operator",       { fg = colors.cyan })
				set_hl("Keyword",        { fg = colors.blue, bold = true })
				set_hl("Exception",      { fg = colors.red })
				set_hl("PreProc",        { fg = colors.yellow })
				set_hl("Include",        { fg = colors.yellow })
				set_hl("Macro",          { fg = colors.bright_red })
				set_hl("Type",           { fg = colors.cyan, italic = true })
				set_hl("StorageClass",   { fg = colors.red })
				set_hl("Structure",      { fg = colors.yellow })
				set_hl("Typedef",        { fg = colors.yellow })
				set_hl("Special",        { fg = colors.cyan })
				set_hl("SpecialChar",    { fg = colors.cyan })
				set_hl("Tag",            { fg = colors.magenta })
				set_hl("Delimiter",      { fg = colors.fg })
				set_hl("Debug",          { fg = colors.red })
				set_hl("Title",          { fg = colors.blue, bold = true })
				set_hl("Directory",      { fg = colors.cyan })

				set_hl("DiffAdd",        { bg = "#14201a" })
				set_hl("DiffChange",     { bg = "#141a20" })
				set_hl("DiffDelete",     { bg = "#201418" })
				set_hl("DiffText",       { bg = "#1e1e14", bold = true })

				set_hl("SpellBad",       { undercurl = true, sp = colors.red })
				set_hl("SpellCap",       { undercurl = true, sp = colors.yellow })
				set_hl("SpellLocal",     { undercurl = true, sp = colors.cyan })
				set_hl("SpellRare",      { undercurl = true, sp = colors.magenta })

				set_hl("DiagnosticError",           { fg = colors.red })
				set_hl("DiagnosticWarn",            { fg = colors.yellow })
				set_hl("DiagnosticInfo",            { fg = colors.cyan })
				set_hl("DiagnosticHint",            { fg = colors.green })
				set_hl("DiagnosticUnderlineError",  { undercurl = true, sp = colors.red })
				set_hl("DiagnosticUnderlineWarn",   { undercurl = true, sp = colors.yellow })
				set_hl("DiagnosticUnderlineInfo",   { undercurl = true, sp = colors.cyan })
				set_hl("DiagnosticUnderlineHint",   { undercurl = true, sp = colors.green })

				set_hl("@text",             { link = "Normal" })
				set_hl("@comment",          { link = "Comment" })
				set_hl("@constant",         { link = "Constant" })
				set_hl("@constant.builtin", { fg = colors.red, bold = true })
				set_hl("@string",           { link = "String" })
				set_hl("@character",        { link = "Character" })
				set_hl("@number",           { link = "Number" })
				set_hl("@boolean",          { link = "Boolean" })
				set_hl("@float",            { link = "Float" })
				set_hl("@function",         { link = "Function" })
				set_hl("@function.builtin", { fg = colors.cyan, bold = true })
				set_hl("@method",           { link = "Function" })
				set_hl("@keyword",          { link = "Keyword" })
				set_hl("@keyword.function", { link = "Keyword" })
				set_hl("@keyword.operator", { link = "Operator" })
				set_hl("@type",             { link = "Type" })
				set_hl("@type.builtin",     { fg = colors.cyan, bold = true })
				set_hl("@variable",         { fg = colors.fg })
				set_hl("@variable.builtin", { fg = colors.red, bold = true, italic = true })
				set_hl("@parameter",        { fg = colors.yellow, italic = true })
				set_hl("@tag.attribute",    { fg = colors.yellow })
				set_hl("@constructor",      { fg = colors.magenta })
				set_hl("@namespace",        { fg = colors.cyan })
				set_hl("@text.uri",         { fg = colors.green, underline = true })
				set_hl("@text.todo",        { fg = colors.bg, bg = colors.yellow, bold = true })
				set_hl("@text.title",       { link = "Title" })
				set_hl("@text.emphasis",    { italic = true })
				set_hl("@text.strong",      { bold = true })

				set_hl("@lsp.type.variable",  {})
				set_hl("@lsp.type.property",  { link = "@variable" })
				set_hl("@lsp.type.function",  { link = "@function" })
				set_hl("@lsp.type.method",    { link = "@method" })
				set_hl("@lsp.type.keyword",   { link = "@keyword" })
				set_hl("@lsp.type.namespace", { link = "@namespace" })
				set_hl("@lsp.type.parameter", { link = "@parameter" })
				set_hl("@lsp.type.type",      { link = "Type" })
				set_hl("@lsp.type.class",     { link = "Type" })
				set_hl("@lsp.type.struct",    { link = "Type" })
				set_hl("@lsp.type.enum",      { link = "Type" })
				set_hl("@lsp.type.interface", { link = "Type" })

				vim.g.colors_name = "phantom"
			end,
		},
	},
}

return M
