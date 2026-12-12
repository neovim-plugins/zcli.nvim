local client = require( "zcli.client" )
local config = require( "zcli.config" )
local utils = require( "zcli.utils" )
local types = {
    javascript = "text/javascript",
    typescript = "application/x-typescript",
    json = "application/json",
    sh = "application/x-sh",
    ant = "text/xml",
    markdown = "text/markdown",
}
local M

-- returns `result` or `nil, errmsg`
local function do_request ( bufnr, method, params )
    local zcli = client.get()

    if not zcli then
        return nil, "Not connected to the LSP server"
    end

    local res, err = zcli:request_sync( method, params, config.timeout, bufnr )

    -- timeout or cancelled
    if not res then
        return nil, "LSP request failed: " .. tostring( err )
    end

    -- error response from the server
    if res.err then
        return nil, "LSP request failed: " .. tostring( res.err.message or res.err.code )
    end

    return res.result
end

M = {
    lint = function ( action )
        vim.cmd.stopinsert()

        local bufnr = vim.api.nvim_get_current_buf()

        if not action then
            action = "lint"
        end

        -- buffer filetype is ignored
        if config.ignored_filetypes[ vim.bo[ bufnr ].filetype ] then
            utils.echo( "Buffer is ignored", "Comment" )

            return
        end

        if vim.bo[ bufnr ].readonly or not vim.bo[ bufnr ].modifiable then
            utils.echo( "Buffer is read only", "Comment" )

            return
        end

        local buffer = utils.get_buffer( bufnr )

        -- buffer is empty
        if buffer == "" then
            utils.echo( "Buffer is empty", "Comment" )

            return
        end

        utils.echo( action .. ":  ..." )

        local changedtick = vim.api.nvim_buf_get_changedtick( bufnr )
        local winid = vim.api.nvim_get_current_win()

        local res, err = do_request( bufnr, "zcli/lint-file", {
            action = action,
            cwd = vim.fn.getcwd(),
            path = vim.fn.expand( "%:p" ),
            type = types[ vim.bo[ bufnr ].filetype ],
            buffer = buffer,
        } )

        if not res then
            utils.echoe( err or "Empty response from the LSP server" )

            return
        end

        local meta = res.meta or {}
        local status = type( res.status_text ) == "string" and res.status_text or ""

        -- buffer was changed
        if meta.isModified then

            -- the buffer was edited while the request was running, the result is outdated
            if not vim.api.nvim_buf_is_valid( bufnr ) or vim.api.nvim_buf_get_changedtick( bufnr ) ~= changedtick then
                utils.echoe( action .. ": buffer was changed during the request, result is skipped" )

                return
            end

            -- `gsub` returns 2 values, so the call is wrapped in parentheses
            local lines = vim.split( ( res.data:gsub( "\r\n?", "\n" ) ), "\n", { plain = true } )

            -- final newline doesn't produce an extra empty line
            if lines[ #lines ] == "" then
                table.remove( lines )
            end

            local cursor = vim.api.nvim_win_get_cursor( winid )

            -- update buffer (one call = one undo step)
            vim.api.nvim_buf_set_lines( bufnr, 0, -1, false, lines )

            -- restore cursor position
            cursor[ 1 ] = math.max( 1, math.min( cursor[ 1 ], vim.api.nvim_buf_line_count( bufnr ) ) )

            pcall( vim.api.nvim_win_set_cursor, winid, cursor )

            -- update folds
            utils.update_folds( bufnr )
        end

        -- update diagnostics
        utils.set_diagnostic( bufnr, meta.diagnostic )

        --  fatal error
        if meta.isFatalError then
            utils.echoe( action .. ": " .. status )

            utils.open_diagnostics()

        -- errors
        elseif meta.hasErrors then
            utils.echoe( action .. ": " .. status )

        -- warnings
        elseif meta.hasWarnings then
            utils.echow( action .. ": " .. status )

        -- ok
        else
            utils.echoc( action .. ": " .. status )
        end
    end,

    browser = function ()
        local bufnr = vim.api.nvim_get_current_buf()

        local buffer = utils.get_buffer( bufnr )

        -- buffer is empty
        if buffer == "" then
            utils.echo( "Buffer is empty", "Comment" )

            return
        end

        local _, err = do_request( bufnr, "zcli/open-browser", {
            data = buffer,
            encoding = vim.o.encoding,
            font = vim.g.gfn,
        } )

        if err then
            utils.echoe( err )
        end
    end
}

return M
