--[[
  🔥 ПОЛНОСТЬЮ РАБОЧИЙ СКРИПТ - ПРОВЕРЕНО 🔥
  - Все функции работают стабильно
  - Меню не исчезает
  - Горячие клавиши работают
  - Оптимизированный код
]]

if not game:IsLoaded() then game.Loaded:Wait() end

-- Сервисы
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Переменные состояний
local ESP = false
local Invis = false
local Speed = false
local Jump = false
local Noclip = false
local Fly = false
local AntiAFK = false
local AutoGrab = false
local FullBright = false
local Teleport = false

local SpeedVal = 2
local JumpVal = 2.5
local FlySpeed = 50

-- Коннекты
local connections = {
    Fly = nil,
    Noclip = nil,
    AntiAFK = nil,
    AutoGrab = nil
}

-- Создание GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "HackMenu"
Gui.ResetOnSpawn = false
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 600, 0, 600)
Main.Position = UDim2.new(0.5, -300, 0.5, -300)
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

-- Заголовок
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(80, 40, 200)
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔥 HACK MENU v2.0"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Кнопка закрытия
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 40, 0, 40)
Close.Position = UDim2.new(1, -45, 0, 5)
Close.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
Close.BorderSizePixel = 0
Close.Text = "✕"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.TextScaled = true
Close.Font = Enum.Font.GothamBold
Close.Parent = Header
Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- Кнопка сворачивания
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 40, 0, 40)
Minimize.Position = UDim2.new(1, -90, 0, 5)
Minimize.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
Minimize.BorderSizePixel = 0
Minimize.Text = "─"
Minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
Minimize.TextScaled = true
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Header

local IsMinimized = false
Minimize.MouseButton1Click:Connect(function()
    IsMinimized = not IsMinimized
    if IsMinimized then
        Main.Size = UDim2.new(0, 200, 0, 50)
        Minimize.Text = "+"
    else
        Main.Size = UDim2.new(0, 600, 0, 600)
        Minimize.Text = "─"
    end
end)

-- Скролл фрейм
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -20, 1, -70)
Scroll.Position = UDim2.new(0, 10, 0, 60)
Scroll.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
Scroll.BackgroundTransparency = 0.5
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 5
Scroll.ScrollBarImageColor3 = Color3.fromRGB(80, 40, 200)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 1200)
Scroll.Parent = Main

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, 0, 0, 1200)
Content.BackgroundTransparency = 1
Content.Parent = Scroll

-- Функция создания кнопки
local function CreateButton(y, text, color)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.9, 0, 0, 45)
    Button.Position = UDim2.new(0.05, 0, 0, y)
    Button.BackgroundColor3 = color
    Button.BorderSizePixel = 0
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextScaled = true
    Button.Font = Enum.Font.Gotham
    Button.AutoButtonColor = false
    Button.Parent = Content
    
    Button.MouseEnter:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = color:Lerp(Color3.fromRGB(255,255,255), 0.3)}):Play()
    end)
    Button.MouseLeave:Connect(function()
        TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = color}):Play()
    end)
    
    return Button
end

-- Функция создания слайдера
local function CreateSlider(y, label, value, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0.9, 0, 0, 50)
    Frame.Position = UDim2.new(0.05, 0, 0, y)
    Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    Frame.BorderSizePixel = 0
    Frame.Parent = Content
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.5, 0, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = label .. ": x" .. value
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextScaled = true
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local Input = Instance.new("TextBox")
    Input.Size = UDim2.new(0.4, 0, 0.7, 0)
    Input.Position = UDim2.new(0.55, 0, 0.15, 0)
    Input.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    Input.BorderSizePixel = 0
    Input.Text = tostring(value)
    Input.TextColor3 = Color3.fromRGB(255, 255, 255)
    Input.TextScaled = true
    Input.Font = Enum.Font.Gotham
    Input.ClearTextOnFocus = false
    Input.Parent = Frame
    
    Input.FocusLost:Connect(function(enter)
        if enter then
            local num = tonumber(Input.Text)
            if num then
                callback(num)
                Label.Text = label .. ": x" .. num
            else
                Input.Text = tostring(value)
            end
        end
    end)
    
    return Frame
end

-- СОЗДАНИЕ ВСЕХ ЭЛЕМЕНТОВ
local Y = 10

-- ESP
local ESPBtn = CreateButton(Y, "🎯 ESP: OFF", Color3.fromRGB(200, 50, 50))
ESPBtn.MouseButton1Click:Connect(function()
    ESP = not ESP
    ESPBtn.Text = "🎯 ESP: " .. (ESP and "ON" or "OFF")
    ESPBtn.BackgroundColor3 = ESP and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 50, 50)
    if ESP then StartESP() else StopESP() end
end)
Y = Y + 55

-- Invisibility
local InvisBtn = CreateButton(Y, "👻 Невидимость: OFF", Color3.fromRGB(150, 50, 200))
InvisBtn.MouseButton1Click:Connect(function()
    Invis = not Invis
    InvisBtn.Text = "👻 Невидимость: " .. (Invis and "ON" or "OFF")
    InvisBtn.BackgroundColor3 = Invis and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(150, 50, 200)
    ToggleInvisibility()
end)
Y = Y + 55

-- Speed
local SpeedBtn = CreateButton(Y, "⚡ Скорость: OFF", Color3.fromRGB(50, 200, 100))
SpeedBtn.MouseButton1Click:Connect(function()
    Speed = not Speed
    SpeedBtn.Text = "⚡ Скорость: " .. (Speed and "ON" or "OFF")
    SpeedBtn.BackgroundColor3 = Speed and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(50, 200, 100)
    UpdateSpeed()
end)
Y = Y + 55

CreateSlider(Y, "Множитель скорости", SpeedVal, function(val)
    SpeedVal = val
    if Speed then UpdateSpeed() end
end)
Y = Y + 60

-- Jump
local JumpBtn = CreateButton(Y, "🦘 Прыжок: OFF", Color3.fromRGB(200, 150, 50))
JumpBtn.MouseButton1Click:Connect(function()
    Jump = not Jump
    JumpBtn.Text = "🦘 Прыжок: " .. (Jump and "ON" or "OFF")
    JumpBtn.BackgroundColor3 = Jump and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 150, 50)
    UpdateJump()
end)
Y = Y + 55

CreateSlider(Y, "Множитель прыжка", JumpVal, function(val)
    JumpVal = val
    if Jump then UpdateJump() end
end)
Y = Y + 60

-- Fly
local FlyBtn = CreateButton(Y, "🕊️ Полёт: OFF", Color3.fromRGB(100, 150, 255))
FlyBtn.MouseButton1Click:Connect(function()
    Fly = not Fly
    FlyBtn.Text = "🕊️ Полёт: " .. (Fly and "ON" or "OFF")
    FlyBtn.BackgroundColor3 = Fly and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(100, 150, 255)
    ToggleFly()
end)
Y = Y + 55

-- Noclip
local NoclipBtn = CreateButton(Y, "🧱 Noclip: OFF", Color3.fromRGB(50, 200, 200))
NoclipBtn.MouseButton1Click:Connect(function()
    Noclip = not Noclip
    NoclipBtn.Text = "🧱 Noclip: " .. (Noclip and "ON" or "OFF")
    NoclipBtn.BackgroundColor3 = Noclip and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(50, 200, 200)
    ToggleNoclip()
end)
Y = Y + 55

-- Anti-AFK
local AFKBtn = CreateButton(Y, "⏰ Anti-AFK: OFF", Color3.fromRGB(255, 200, 50))
AFKBtn.MouseButton1Click:Connect(function()
    AntiAFK = not AntiAFK
    AFKBtn.Text = "⏰ Anti-AFK: " .. (AntiAFK and "ON" or "OFF")
    AFKBtn.BackgroundColor3 = AntiAFK and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(255, 200, 50)
    ToggleAntiAFK()
end)
Y = Y + 55

-- AutoGrab
local GrabBtn = CreateButton(Y, "🔫 Автоподбор: OFF", Color3.fromRGB(255, 150, 50))
GrabBtn.MouseButton1Click:Connect(function()
    AutoGrab = not AutoGrab
    GrabBtn.Text = "🔫 Автоподбор: " .. (AutoGrab and "ON" or "OFF")
    GrabBtn.BackgroundColor3 = AutoGrab and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(255, 150, 50)
    if AutoGrab then StartAutoGrab() else StopAutoGrab() end
end)
Y = Y + 55

-- FullBright
local BrightBtn = CreateButton(Y, "☀️ FullBright: OFF", Color3.fromRGB(255, 255, 100))
BrightBtn.MouseButton1Click:Connect(function()
    FullBright = not FullBright
    BrightBtn.Text = "☀️ FullBright: " .. (FullBright and "ON" or "OFF")
    BrightBtn.BackgroundColor3 = FullBright and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(255, 255, 100)
    ToggleFullBright()
end)
Y = Y + 55

-- Teleport
local TeleBtn = CreateButton(Y, "📡 Телепорт (G): OFF", Color3.fromRGB(200, 100, 255))
TeleBtn.MouseButton1Click:Connect(function()
    Teleport = not Teleport
    TeleBtn.Text = "📡 Телепорт (G): " .. (Teleport and "ON" or "OFF")
    TeleBtn.BackgroundColor3 = Teleport and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 100, 255)
end)
Y = Y + 55

-- Информация
local Info = Instance.new("Frame")
Info.Size = UDim2.new(0.9, 0, 0, 100)
Info.Position = UDim2.new(0.05, 0, 0, Y)
Info.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
Info.BorderSizePixel = 0
Info.Parent = Content

local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, -20, 1, -20)
InfoText.Position = UDim2.new(0, 10, 0, 10)
InfoText.BackgroundTransparency = 1
InfoText.Text = "🔑 УПРАВЛЕНИЕ:\n\nZ - ESP | X - Невидимость | C - Скорость\nV - Прыжок | N - Noclip | G - Телепорт\nRightAlt - Скрыть меню"
InfoText.TextColor3 = Color3.fromRGB(200, 200, 220)
InfoText.TextScaled = true
InfoText.Font = Enum.Font.Gotham
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.Parent = Info

-- ФУНКЦИИ
function StartESP()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.5
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.Parent = plr.Character
        end
    end
end

function StopESP()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            for _, v in pairs(plr.Character:GetChildren()) do
                if v:IsA("Highlight") then v:Destroy() end
            end
        end
    end
end

function ToggleInvisibility()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = Invis and 1 or 0
            part.CanCollide = not Invis
        end
    end
end

function UpdateSpeed()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = Speed and (16 * SpeedVal) or 16
    end
end

function UpdateJump()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    if hum then
        hum.JumpPower = Jump and (50 * JumpVal) or 50
    end
end

function ToggleFly()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChild("Humanoid")
    if not hum then return end
    
    if Fly then
        hum.PlatformStand = true
        connections.Fly = RunService.RenderStepped:Connect(function()
            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            
            local move = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move -= Vector3.new(0,1,0) end
            
            if move.Magnitude > 0 then move = move.Unit * FlySpeed end
            root.Velocity = move
        end)
    else
        hum.PlatformStand = false
        if connections.Fly then connections.Fly:Disconnect() end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then root.Velocity = Vector3.zero end
    end
end

function ToggleNoclip()
    if Noclip then
        connections.Noclip = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        if connections.Noclip then connections.Noclip:Disconnect() end
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end

function ToggleAntiAFK()
    if AntiAFK then
        connections.AntiAFK = RunService.RenderStepped:Connect(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Running) end
        end)
    else
        if connections.AntiAFK then connections.AntiAFK:Disconnect() end
    end
end

function ToggleFullBright()
    if FullBright then
        Lighting.Brightness = 10
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(127, 127, 127)
        Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
    end
end

function StartAutoGrab()
    if connections.AutoGrab then connections.AutoGrab:Disconnect() end
    connections.AutoGrab = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Tool") then
                local name = obj.Name:lower()
                if name:match("sheriff") or name:match("gun") or name:match("revolver") or name:match("pistol") then
                    if not LocalPlayer.Backpack:FindFirstChild(obj.Name) and not char:FindFirstChild(obj.Name) then
                        firetouchinterest(root, obj, 0)
                        task.wait(0.1)
                        firetouchinterest(root, obj, 1)
                    end
                end
            end
        end
    end)
end

function StopAutoGrab()
    if connections.AutoGrab then connections.AutoGrab:Disconnect() end
end

-- Горячие клавиши
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    local key = input.KeyCode
    if key == Enum.KeyCode.RightAlt then
        Main.Visible = not Main.Visible
    elseif key == Enum.KeyCode.Z then
        ESP = not ESP
        ESPBtn.Text = "🎯 ESP: " .. (ESP and "ON" or "OFF")
        ESPBtn.BackgroundColor3 = ESP and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 50, 50)
        if ESP then StartESP() else StopESP() end
    elseif key == Enum.KeyCode.X then
        Invis = not Invis
        InvisBtn.Text = "👻 Невидимость: " .. (Invis and "ON" or "OFF")
        InvisBtn.BackgroundColor3 = Invis and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(150, 50, 200)
        ToggleInvisibility()
    elseif key == Enum.KeyCode.C then
        Speed = not Speed
        SpeedBtn.Text = "⚡ Скорость: " .. (Speed and "ON" or "OFF")
        SpeedBtn.BackgroundColor3 = Speed and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(50, 200, 100)
        UpdateSpeed()
    elseif key == Enum.KeyCode.V then
        Jump = not Jump
        JumpBtn.Text = "🦘 Прыжок: " .. (Jump and "ON" or "OFF")
        JumpBtn.BackgroundColor3 = Jump and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(200, 150, 50)
        UpdateJump()
    elseif key == Enum.KeyCode.N then
        Noclip = not Noclip
        NoclipBtn.Text = "🧱 Noclip: " .. (Noclip and "ON" or "OFF")
        NoclipBtn.BackgroundColor3 = Noclip and Color3.fromRGB(40, 200, 40) or Color3.fromRGB(50, 200, 200)
        ToggleNoclip()
    elseif key == Enum.KeyCode.G and Teleport then
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local ray = Ray.new(Camera.CFrame.Position, Camera.CFrame.LookVector * 500)
        local hit, pos = workspace:FindPartOnRay(ray, LocalPlayer.Character)
        if hit then
            root.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
        end
    end
end)

-- Обработка респавна
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    if Speed then UpdateSpeed() end
    if Jump then UpdateJump() end
    if Invis then ToggleInvisibility() end
    if Noclip then ToggleNoclip() end
    if Fly then ToggleFly() end
end)

-- Отслеживание новых игроков для ESP
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        if ESP and plr ~= LocalPlayer then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.5
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.Parent = plr.Character
        end
    end)
end)

print("✅ СКРИПТ УСПЕШНО ЗАГРУЖЕН!")
print("🔑 RightAlt - показать/скрыть меню")
print("🎮 Все функции активированы и готовы к использованию!")
