hs = hs
require("hs.ipc")

hs.hotkey.bind({"alt"}, "R", function()
  hs.reload()
end)
hs.alert.show("HS config loaded")
