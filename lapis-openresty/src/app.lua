local lapis = require("lapis")

local app = lapis.Application()

app:get("/", function(self)
  return {
    json = {
      message = "Welcome!",
      timestamp = os.date("%Y-%m-%d %H:%M:%S"),
    },
  }
end)
