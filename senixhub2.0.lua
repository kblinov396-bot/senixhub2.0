-- SENIXHUB V2.0 - MM2 ДЛЯ DELTA
-- ГАРАНТИРОВАННЫЙ ЗАПУСК НА ЛЮБОМ УСТРОЙСТВЕ
-- МАКСИМАЛЬНО УПРОЩЁННАЯ ВЕРСИЯ

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ====== СОЗДАНИЕ GUI ======
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SenixHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- ====== КОНФИГ ======
local Config = {
    esp = false,
    autoFarm = false,
    autoMurder = false,
    autoSheriff = false,
    killAll = false,
    bhop = false,
    bhopSpeed = 20,
    fly = false,
    flySpeed = 50
}

local espList = {}
local farmRunning = false
local isDragging = false
local dragStart = nil
local startPos = nil

-- ====== ГЛАВНОЕ МЕНЮ (ПРОСТОЕ) ======
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 130, 0, 40)
MainFrame.Position = UDim2.new(0, 10, 0, 50)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -30, 1, 0)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "SENIXHUB"
Title.TextColor3 = Color3.fromRGB(0, 200, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

-- КНОПКА ПЕРЕТАСКИВАНИЯ
local DragBtn = Instance.new("TextButton")
DragBtn.Size = UDim2.new(0, 25, 0, 25)
DragBtn.Position = UDim2.new(1, -30, 0.5, -12.5)
DragBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
DragBtn.BorderSizePixel = 1
DragBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
DragBtn.Text = "+"
DragBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
DragBtn.TextScaled = true
DragBtn.Font = Enum.Font.GothamBold
DragBtn.Parent = MainFrame

local DCorner = Instance.new("UICorner")
DCorner.CornerRadius = UDim.new(0, 4)
DCorner.Parent = DragBtn

-- ====== МЕНЮ ======
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 280, 0, 350)
MenuFrame.Position = UDim2.new(0, 150, 0, 50)
MenuFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 25)
MenuFrame.BorderSizePixel = 2
MenuFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)
MenuFrame.Visible = false
MenuFrame.Active = true
MenuFrame.Parent = ScreenGui

local MCorner = Instance.new("UICorner")
MCorner.CornerRadius = UDim.new(0, 10)
MCorner.Parent = MenuFrame

-- ЗАГОЛОВОК
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Color3.fromRGB(25, 25, 55)
Header.BorderSizePixel = 0
Header.Parent = MenuFrame

local HCorner = Instance.new("UICorner")
HCorner.CornerRadius = UDim.new(0, 6)
HCorner.Parent = Header

local HeaderText = Instance.new("TextLabel")
HeaderText.Size = UDim2.new(1, -40, 1, 0)
HeaderText.Position = UDim2.new(0, 35, 0, 0)
HeaderText.BackgroundTransparency = 1
HeaderText.Text = "SENIXHUB MM2"
HeaderText.TextColor3 = Color3.fromRGB(0, 200, 255)
HeaderText.TextScaled = true
HeaderText.TextXAlignment = Enum.TextXAlignment.Left
HeaderText.Font = Enum.Font.GothamBold
HeaderText.Parent = Header

-- КРЕСТИК
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(0, 4, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header

local CCorn = Instance.new("UICorner")
CCorn.CornerRadius = UDim.new(0, 4)
CCorn.Parent = CloseBtn

-- КОНТЕЙНЕР ДЛЯ КНОПОК
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -10, 1, -45)
Scroll.Position = UDim2.new(0, 5, 0, 40)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 3
Scroll.CanvasSize = UDim2.new(0, 0, 0, 400)
Scroll.Parent = MenuFrame

-- ====== ФУНКЦИЯ СОЗДАНИЯ КНОПКИ ======
local function CreateButton(parent, text, yPos, defaultState, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 30)
    frame.Position = UDim2.new(0, 5, 0, yPos)
    frame.BackgroundTransparency = 1
    frame.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 40, 0, 24)
    btn.Position = UDim2.new(0.85, -20, 0.5, -12)
    btn.BackgroundColor3 = defaultState and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(80, 80, 80)
    btn.BorderSizePixel = 1
    btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = defaultState and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame

    local state = defaultState
    local function toggle()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(80, 80, 80)
        btn.Text = state and "ON" or "OFF"
        pcall(function() callback(state) end)
    end

    btn.MouseButton1Click:Connect(toggle)
    btn.TouchTap:Connect(toggle)
end

-- ====== ФУНКЦИЯ СОЗДАНИЯ СЛАЙДЕРА ======
local function CreateSlider(parent, text, yPos, minVal, maxVal, defaultVal, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 35)
    frame.Position = UDim2.new(0, 5, 0, yPos)
    frame.BackgroundTransparency = 1
    frame.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 0.4, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. " (" .. tostring(defaultVal) .. ")"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.Parent = frame

    local slider = Instance.new("Frame")
    slider.Size = UDim2.new(0.35, 0, 0.3, 0)
    slider.Position = UDim2.new(0.5, 0, 0.4, 0)
    slider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    slider.BorderSizePixel = 0
    slider.Parent = frame

    local SCorn = Instance.new("UICorner")
    SCorn.CornerRadius = UDim.new(0, 5)
    SCorn.Parent = slider

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    fill.BorderSizePixel = 0
    fill.Parent = slider

    local FCorn = Instance.new("UICorner")
    FCorn.CornerRadius = UDim.new(0, 5)
    FCorn.Parent = fill

    local value = defaultVal
    local dragging = false

    local function update(input)
        local pos = input.Position.X - slider.AbsolutePosition.X
        local size = slider.AbsoluteSize.X
        if size <= 0 then return end
        local percent = math.clamp(pos / size, 0, 1)
        value = math.floor(minVal + percent * (maxVal - minVal))
        fill.Size = UDim2.new(percent, 0, 1, 0)
        label.Text = text .. " (" .. tostring(value) .. ")"
        pcall(function() callback(value) end)
    end

    slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end)

    slider.InputEnded:Connect(function()
        dragging = false
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
end

-- ====== СОЗДАНИЕ КНОПОК В МЕНЮ ======
local y = 5
CreateButton(Scroll, "ESP Ролей", y, false, function(v)
    Config.esp = v
    if v then SetupESP() else ClearESP() end
end)
y = y + 35

CreateButton(Scroll, "Авто-убийство", y, false, function(v)
    Config.autoMurder = v
end)
y = y + 35

CreateButton(Scroll, "Silent Aim", y, false, function(v)
    Config.autoSheriff = v
end)
y = y + 35

CreateButton(Scroll, "Убить всех", y, false, function(v)
    Config.killAll = v
end)
y = y + 35

CreateButton(Scroll, "Auto Farm", y, false, function(v)
    Config.autoFarm = v
    if v then StartFarm() else StopFarm() end
end)
y = y + 35

CreateButton(Scroll, "БХОП", y, false, function(v)
    Config.bhop = v
end)
y = y + 40

CreateSlider(Scroll, "Скорость БХОП", y, 1, 1000, 20, function(v)
    Config.bhopSpeed = v
end)
y = y + 40

CreateButton(Scroll, "Режим полёта", y, false, function(v)
    Config.fly = v
    if v then EnableFly() else DisableFly() end
end)
y = y + 40

CreateSlider(Scroll, "Скорость полёта", y, 10, 200, 50, function(v)
    Config.flySpeed = v
end)
y = y + 45

Scroll.CanvasSize = UDim2.new(0, 0, 0, y + 10)

-- ====== ОБРАБОТЧИКИ ======
MainFrame.MouseButton1Click:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
end)

MainFrame.TouchTap:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
    MenuFrame.Visible = false
end)

CloseBtn.TouchTap:Connect(function()
    MenuFrame.Visible = false
end)

-- ====== ПЕРЕТАСКИВАНИЕ ======
DragBtn.MouseButton1Down:Connect(function()
    isDragging = true
    dragStart = UserInputService:GetMouseLocation()
    startPos = MainFrame.Position
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and isDragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDragging = false
    end
end)

UserInputService.TouchBegan:Connect(function(input, processed)
    if processed then return end
    local obj = input:GetObject()
    if obj and obj:IsDescendantOf(DragBtn) then
        isDragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

UserInputService.TouchMoved:Connect(function(input, processed)
    if processed then return end
    if isDragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.TouchEnded:Connect(function()
    isDragging = false
end)

-- ====== ИГРОВЫЕ ФУНКЦИИ ======

function GetPlayerRole(player)
    local char = player.Character
    if not char then return "Innocent" end
    local rh = char:FindFirstChild("RightHand")
    if rh then
        local tool = rh:FindFirstChildOfClass("Tool")
        if tool then
            if tool.Name:find("Knife") then return "Murderer" end
            if tool.Name:find("Gun") then return "Sheriff" end
        end
    end
    return "Innocent"
end

function SetupESP()
    ClearESP()
    if not Config.esp then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            if char then
                local role = GetPlayerRole(player)
                local color = Color3.fromRGB(0, 255, 0)
                if role == "Murderer" then color = Color3.fromRGB(255, 0, 0) end
                if role == "Sheriff" then color = Color3.fromRGB(0, 0, 255) end

                local esp = Instance.new("BillboardGui")
                esp.Name = "ESP_Senix"
                esp.Size = UDim2.new(1.5, 0, 1.5, 0)
                esp.Adornee = char
                esp.AlwaysOnTop = true
                local frame = Instance.new("Frame", esp)
                frame.Size = UDim2.new(1, 0, 1, 0)
                frame.BackgroundColor3 = color
                frame.BackgroundTransparency = 0.3
                local label = Instance.new("TextLabel", frame)
                label.Size = UDim2.new(1, 0, 1, 0)
                label.Text = role .. " - " .. player.Name
                label.TextColor3 = Color3.new(1, 1, 1)
                label.TextScaled = true
                esp.Parent = char
                table.insert(espList, esp)
            end
        end
    end
end

function ClearESP()
    for _, esp in ipairs(espList) do
        pcall(function() esp:Destroy() end)
    end
    espList = {}
end

function StartFarm()
    farmRunning = true
    while farmRunning and Config.autoFarm do
        local char = LocalPlayer.Character
        if char then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj.Name == "Coin" and obj:IsA("BasePart") then
                    local dist = (obj.Position - char:GetPivot().Position).Magnitude
                    if dist < 80 then
                        char:SetPrimaryPartCFrame(CFrame.new(obj.Position + Vector3.new(0, 2, 0)))
                        wait(0.2)
                    end
                end
            end
        end
        RunService.Heartbeat:Wait()
    end
end

function StopFarm()
    farmRunning = false
end

function EnableFly()
    flyEnabled = true
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if hrp and humanoid then
        humanoid.PlatformStand = true
        while flyEnabled and Config.fly do
            local move = Vector3.new(0, 0, 0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector * Vector3.new(1, 0, 1) end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector * Vector3.new(1, 0, 1) end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector * Vector3.new(1, 0, 1) end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector * Vector3.new(1, 0, 1) end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
            
            if move.Magnitude > 0 then
                move = move.Unit * Config.flySpeed
            end
            hrp.Velocity = move
            RunService.Heartbeat:Wait()
        end
        humanoid.PlatformStand = false
    end
end

function DisableFly()
    flyEnabled = false
    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Velocity = Vector3.new(0, 0, 0) end
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.PlatformStand = false end
    end
end

-- ====== ОСНОВНОЙ ЦИКЛ ======
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    -- БХОП
    if Config.bhop then
        if humanoid.MoveDirection.Magnitude > 0 and humanoid:GetState() == Enum.HumanoidStateType.Running then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            humanoid.WalkSpeed = Config.bhopSpeed
        elseif humanoid:GetState() == Enum.HumanoidStateType.Running then
            humanoid.WalkSpeed = 16
        end
    end

    -- Авто-убийство
    if Config.autoMurder then
        local role = GetPlayerRole(LocalPlayer)
        if role == "Murderer" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local pChar = player.Character
                    if pChar and pChar:FindFirstChild("Humanoid") and pChar.Humanoid.Health > 0 then
                        local dist = (pChar:GetPivot().Position - char:GetPivot().Position).Magnitude
                        if dist < 30 then
                            local tool = char:FindFirstChildOfClass("Tool")
                            if tool and tool:FindFirstChild("Activate") then
                                tool.Activate:FireServer()
                                char:SetPrimaryPartCFrame(CFrame.new(pChar:GetPivot().Position + Vector3.new(0, 2, 0)))
                                break
                            end
                        end
                    end
                end
            end
        end
    end

    -- Silent Aim
    if Config.autoSheriff then
        local role = GetPlayerRole(LocalPlayer)
        if role == "Sheriff" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local pChar = player.Character
                    if pChar and GetPlayerRole(player) == "Murderer" then
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool and tool:FindFirstChild("Fire") then
                            Camera.CFrame = CFrame.new(Camera.CFrame.Position, pChar:GetPivot().Position)
                            tool.Fire:FireServer()
                            break
                        end
                    end
                end
            end
        end
    end

    -- Убить всех
    if Config.killAll then
        local role = GetPlayerRole(LocalPlayer)
        if role == "Murderer" then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool and tool:FindFirstChild("Activate") then
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer then
                        local pChar = player.Character
                        if pChar and pChar:FindFirstChild("Humanoid") and pChar.Humanoid.Health > 0 then
                            char:SetPrimaryPartCFrame(CFrame.new(pChar:GetPivot().Position + Vector3.new(0, 2, 0)))
                            tool.Activate:FireServer()
                            wait(0.1)
                        end
                    end
                end
            end
        end
        Config.killAll = false
    end
end)

-- ====== СООБЩЕНИЕ О ЗАПУСКЕ ======
print("SENIXHUB V2.0 ЗАПУЩЕН!")
print("Нажмите на прямоугольник SENIXHUB для открытия меню")

-- Запускаем ESP если включено
wait(1)
if Config.esp then SetupESP() end
