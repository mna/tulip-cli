local OptionParser = require 'optparse'
local VERSION = "0.0.1"

local help = string.format([[
tulip-cli v%s
Usage: tulip-cli CMD [<options>]

The following tulip commands are supported:

  init                  Initialize environment for development of a
                        tulip project.

Options:

  -h, --help            Display this help and exit.
  -V, --version         Display the version and exit.
]], VERSION)

local cmds = require 'src.cmds'
local parser = OptionParser(help)

return function(args)
  local arg, opts = parser:parse(args)
  if #arg == 0 then
    parser:opterr('the command is required')
    return
  end

  local cmd = table.remove(arg, 1)
  local f = cmds[cmd]
  if not f then
    parser:opterr(string.format('unknown command %q', cmd))
    return
  end

  return f(arg, opts, function(msg, ...)
    parser:opterr(string.format(msg, ...))
  end)
end
