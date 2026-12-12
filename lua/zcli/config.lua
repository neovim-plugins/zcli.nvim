local OPTIONS = {
    hostname = "127.0.0.1",
    port = 55556,
    auto_attach = false,
    timeout = 60000,
    ignored_filetypes = {},
}
local M

M = {
    setup = function ( options )
        if not options then
            options = {}
        end

        for key in pairs( OPTIONS ) do
            if key ~= "ignored_filetypes" and options[ key ] ~= nil then
                OPTIONS[ key ] = options[ key ]
            end
        end

        -- `ignored_filetypes` is passed as a list and is stored as a set
        if options.ignored_filetypes ~= nil then
            local ignored_filetypes = {}

            for _, value in ipairs( options.ignored_filetypes ) do
                ignored_filetypes[ value ] = true
            end

            OPTIONS.ignored_filetypes = ignored_filetypes
        end
    end,
}

return setmetatable( M, {
    __index = function( _, key )
        return OPTIONS[ key ]
    end,
} )
