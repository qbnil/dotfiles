local M = {}

local function tab_label(tab, index)
	local win = vim.api.nvim_tabpage_get_win(tab)
	local buf = vim.api.nvim_win_get_buf(win)
	-- The buffer manager is a temporary floating window. Do not let its
	-- unnamed scratch buffer replace the real file name in the tabline.
	if vim.bo[buf].filetype == "buffer-manager" or vim.api.nvim_win_get_config(win).relative ~= "" then
		for _, candidate_win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
			local candidate_buf = vim.api.nvim_win_get_buf(candidate_win)
			local candidate_config = vim.api.nvim_win_get_config(candidate_win)
			if candidate_config.relative == "" and vim.bo[candidate_buf].filetype ~= "buffer-manager" then
				win, buf = candidate_win, candidate_buf
				break
			end
		end
	end
	local name = vim.api.nvim_buf_get_name(buf)
	local label = name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":t")
	if vim.bo[buf].modified then
		label = label .. " ●"
	end
	return string.format(" %d:%s ", index, label)
end

function M.render()
	local current = vim.api.nvim_get_current_tabpage()
	local result = {}
	for index, tab in ipairs(vim.api.nvim_list_tabpages()) do
		local hl = tab == current and "%#TabLineSel#" or "%#TabLine#"
		result[#result + 1] = hl .. "%" .. index .. "T" .. tab_label(tab, index) .. "%T"
	end
	result[#result + 1] = "%#TabLineFill#%="
	return table.concat(result)
end

return M
