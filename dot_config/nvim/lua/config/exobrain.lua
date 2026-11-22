
-- bullet-point journal directory
local log_dir = vim.fn.expand("~/Documents/exobrain/log/")
local namespace = vim.api.nvim_create_namespace("exobrain")

local function timestamp_from_line(line)
    local date = line:match("^(# %d%d%d%d%-%d%d%-%d%d)$")
    if not date then
        return nil
    end

    local year, month, day = date:match("(%d+)-(%d+)-(%d+)")
    return os.time({
        year = year,
        month = month,
        day = day,
    })
end

local function jump_to_present()
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local now = os.time()

    for i, line in ipairs(lines) do
        local ts = timestamp_from_line(line)
        if ts ~= nil and ts > now then
            -- TODO: jump to first non-empty line above instead of a constant
            vim.api.nvim_win_set_cursor(0, { i-2, 100 })
            break
        end
    end
end

local function show_weekdays()
    vim.api.nvim_buf_clear_namespace(0, namespace, 0, -1)
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

    local last_week = nil
    for i, line in ipairs(lines) do
        local timestamp = timestamp_from_line(line)
        if timestamp ~= nil then
            local weekday = os.date("%a", timestamp)
            local week_num = os.date("%V", timestamp)
            local comment = weekday .. (week_num ~= last_week and ", w" .. week_num or "")

            vim.api.nvim_buf_set_extmark(0, namespace, i-1, string.len(line), {
                virt_text = {
                    { " (" .. comment .. ")", "Comment" },
                },
                virt_text_pos = "inline"
            })

            last_week = week_num
        end
    end
end

vim.api.nvim_create_autocmd({ "BufReadPost" }, {
    pattern = log_dir .. "*.md",
    callback = function()
        local opts = { buffer = true, silent = true }

        jump_to_present()
        show_weekdays()

        -- TODO: jump_to_present() + enter day's date
        -- vim.keymap.set("n", "<leader>la", _todo_, opts)

        vim.keymap.set("n", "<leader>lt", jump_to_present, opts)

        -- vim.keymap.set("n", "<leader>lj", function()
        --     vim.fn.system("notify-send log jump")
        -- end, opts)

        vim.keymap.set("n", "<leader>lw", show_weekdays, opts)
    end,
})

