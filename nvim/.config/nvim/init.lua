if vim.loader then
    vim.loader.enable()
end

_G.Ninjafire = require("ninjafire.utils")

require("ninjafire.config.options")
require("ninjafire.config.keymaps")
require("ninjafire.config.autocmds")
require("ninjafire.config.commands")

require("ninjafire.plugins")
