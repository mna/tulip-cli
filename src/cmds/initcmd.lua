local inspect = require 'inspect'

return function(args, opts)
  print(inspect(args))
  print(inspect(opts))
  return true
end
