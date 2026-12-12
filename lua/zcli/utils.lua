local EOL = {
    unix = "\n",
    dos = "\r\n",
    mac = "\r",
}
local error_level_hl = {
    info = "Comment",
    error = "ErrorMsg",
    warning = "WarningMsg",
}

local function has_treesitter ( bufnr )
    local highlighter = require( "vim.treesitter.highlighter" )

    return highlighter.active[ bufnr ] ~= nil
end

local function parse_treesitter ( bufnr )
    if not has_treesitter( bufnr ) then return end

    local ok, parser = pcall( vim.treesitter.get_parser, bufnr )

    if not ok or not parser then return end

    -- DOCS: https://neovim.io/doc/user/treesitter.html#LanguageTree%3Aparse()
    parser:parse( true )
end

local M

M = {
    echo = function ( message, level )
        vim.cmd( "redraw" )

        -- the message is passed as is, so quotes, backslashes, etc. are safe
        vim.api.nvim_echo( { { message, error_level_hl[ level ] } }, false, {} )
    end,

    echoc = function ( message )
        M.echo( message, "info" )
    end,

    echoe = function ( message )
        M.echo( message, "error" )
    end,

    echow = function ( message )
        M.echo( message, "warning" )
    end,

    get_buffer = function ( bufnr )
        local eol = EOL[ vim.bo[ bufnr ].fileformat ]
        local buffer = table.concat( vim.api.nvim_buf_get_lines( bufnr, 0, -1, false ), eol )

        if buffer ~= "" then

            -- add final newline
            if not vim.b[ bufnr ].editorconfig or not vim.b[ bufnr ].editorconfig.insert_final_newline or vim.b[ bufnr ].editorconfig.insert_final_newline == "true" then
                buffer = buffer .. eol
            end
        end

        return buffer
    end,

    set_diagnostic = function ( bufnr, diagnostic )
        local namespace = vim.api.nvim_create_namespace( "zcli" )

        if not bufnr or bufnr == 0 then
            bufnr = vim.api.nvim_get_current_buf()
        end

        -- vim.diagnostic.config( options, namespace )

        if diagnostic == nil or diagnostic == vim.NIL then
            vim.diagnostic.reset( namespace, bufnr )
        else
            for _, row in ipairs( diagnostic ) do
                for key, value in pairs( row ) do
                    if value == vim.NIL then
                        row[ key ] = nil
                    end
                end

                row.severity = vim.diagnostic.severity[ row.severity ]
            end

            vim.diagnostic.set( namespace, bufnr, diagnostic )
        end
    end,

    open_diagnostics = function ()
        local namespace = vim.api.nvim_create_namespace( "zcli" )

        if vim.fn.exists( ":Telescope" ) > 0 then
            vim.cmd( "Telescope diagnostics bufnr=0 namespace=" .. namespace )
        else
            vim.diagnostic.setloclist( { namespace = namespace } )
        end
    end,

    update_folds = function ( bufnr )
        if not bufnr or bufnr == 0 then
            bufnr = vim.api.nvim_get_current_buf()
        end

        -- parse synchronously to make `zx` command work
        parse_treesitter( bufnr )

        vim.schedule( function ()

            -- the buffer can be deleted before the scheduled callback runs
            if not vim.api.nvim_buf_is_valid( bufnr ) then return end

            vim.api.nvim_buf_call( bufnr, function ()

                -- `bang` ignores user mappings of `zx` and `zz`
                vim.cmd.normal( { "zx", bang = true } )

                vim.cmd.normal( { "zz", bang = true } )
            end )
        end )
    end,
}

return M
