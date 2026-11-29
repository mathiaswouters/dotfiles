require("hs.ipc")

hs.hotkey.bind({ "cmd", "alt", "ctrl" }, "r", function()
  hs.reload()
end)
hs.alert.show("Hammerspoon config loaded")