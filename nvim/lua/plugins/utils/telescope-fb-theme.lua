local custom = {}

-- Layout options
function custom.layout(opts)
	return vim.tbl_deep_extend("force", {
		previewer = true,
		layout_strategy = "horizontal",
		sorting_strategy = "ascending",
		layout_config = {
			horizontal = {
				prompt_position = "top",
				preview_width = 0.5,
			},
			width = function(_, max_columns, _)
				if max_columns < 120 then
					return math.floor(max_columns * 0.95)
				elseif max_columns < 200 then
					return math.floor(max_columns * 0.85)
				else
					return math.min(math.floor(max_columns * 0.70), 220)
				end
			end,
			height = function(_, _, max_lines)
				if max_lines < 30 then
					return max_lines - 2
				else
					return math.min(math.floor(max_lines * 0.80), 50)
				end
			end,
			preview_cutoff = 80,
		},
		border = true,
		borderchars = {
			prompt = { "─", "│", " ", "│", "╭", "╮", "│", "│" },
			results = { "─", "│", "─", "│", "├", "┤", "╯", "╰" },
			preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
		},
	}, opts or {})
end

return custom
