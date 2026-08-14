--[[ GUI "P" - STEAL AN EGG KEYLESS ]]--
print("[P] Loaded")

getgenv().AutoSteal = false
getgenv().InstantPickup = false
getgenv().ESPEgg = false

local gui = Instance.new("ScreenGui")
gui.Name = "P_GUI"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 180, 0, 160)
main.Position = UDim2.new(0, 10, 0.5, -80)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BorderSizePixel = 0
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "P | Steal Egg"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.Font = Enum.Font.GothamBold
title.Parent = main

local btn1 = Instance.new("TextButton")
btn1.Size = UDim2.new(0.9, 0, 0, 30)
btn1.Position = UDim2.new(0.05, 0, 0, 40)
btn1.Text = "Auto Steal: OFF"
btn1.Parent = main
btn1.MouseButton1Click:Connect(function()
    getgenv().AutoSteal = not getgenv().AutoSteal
    btn1.Text = "Auto Steal: ".. (getgenv().AutoSteal and "ON" or "OFF")
end)

local btn2 = Instance.new("TextButton")
btn2.Size = UDim2.new(0.9, 0, 0, 30)
btn2.Position = UDim2.new(0.05, 0, 0, 75)
btn2.Text = "Instant Pickup: OFF"
btn2.Parent = main
btn2.MouseButton1Click:Connect(function()
    getgenv().InstantPickup = not getgenv().InstantPickup
    btn2.Text = "Instant Pickup: ".. (getgenv().InstantPickup and "ON" or "OFF")
end)

local btn3 = Instance.new("TextButton")
btn3.Size = UDim2.new(0.9, 0, 0, 30)
btn3.Position = UDim2.new(0.05, 0, 0, 110)
btn3.Text = "ESP Egg: OFF"
btn3.Parent = main
btn3.MouseButton1Click:Connect(function()
    getgenv().ESPEgg = not getgenv().ESPEgg
    btn3.Text = "ESP Egg: ".. (getgenv().ESPEgg and "ON" or "OFF")
end)

print("[P] GUI Ready")
