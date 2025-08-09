-- ============================================================================
-- USEFUL FUNCTIONS : from @Rad_Lectures & Sylvan
-- ============================================================================
--


-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
        group = augroup,
        callback = function()
                vim.highlight.on_yank()
        end,
})

-- Return to last edit position when opening files
vim.api.nvim_create_autocmd("BufReadPost", {
        group = augroup,
        callback = function()
                local mark = vim.api.nvim_buf_get_mark(0, '"')
                local lcount = vim.api.nvim_buf_line_count(0)
                if mark[1] > 0 and mark[1] <= lcount then
                        pcall(vim.api.nvim_win_set_cursor, 0, mark)
                end
        end,
})

-- Create undo directory if it doesn't exist
local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
        vim.fn.mkdir(undodir, "p")
end

-- Automatic number toggling
local numtogGrp = vim.api.nvim_create_augroup("NumberToggle", { clear = true })
vim.api.nvim_create_autocmd(
        { "BufEnter", "InsertLeave", "FocusGained" },
        {
                pattern = "*",
                callback = function()
                        vim.wo.relativenumber = true
                end,
                group = numtogGrp,
                desc = "Turn on relative line numbering when the buffer is entered.",
        }
)
vim.api.nvim_create_autocmd(
        { "BufLeave", "InsertEnter", "FocusLost" },
        {
                pattern = "*",
                callback = function()
                        vim.wo.relativenumber = false
                end,
                group = numtogGrp,
                desc = "Turn off relative line numbering when the buffer is exited.",
        }
)
