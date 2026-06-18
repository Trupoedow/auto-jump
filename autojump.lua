-- МАКСИМАЛЬНО ПРОСТОЙ GUI С ОТЛАДКОЙ И БИНДОМ
local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local workspace = game:GetService("Workspace")

print("=== СКРИПТ ЗАГРУЖЕН ===")
print("Ждите... GUI создаётся")

-- СОЗДАЁМ GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MyGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.Enabled = true

print("GUI создан и включён!")

-- ОСНОВНАЯ РАМКА
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 450, 0, 580) -- Увеличил высоту под настройки
frame.Position = UDim2.new(0.5, -225, 0.5, -290)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 3
frame.BorderColor3 = Color3.fromRGB(255, 100, 100)
frame.Parent = screenGui
frame.ClipsDescendants = false

print("Рамка создана!")

-- ЗАГОЛОВОК (Drag-зона)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
title.Text = "🎮 АВТО-ПРОБЕЛ"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

print("Заголовок создан!")

-- ДОБАВЛЯЕМ ПОДСКАЗКУ ПЕРЕТАСКИВАНИЯ
local dragHint = Instance.new("TextLabel")
dragHint.Size = UDim2.new(1, 0, 0, 20)
dragHint.Position = UDim2.new(0, 0, 0, 52)
dragHint.BackgroundTransparency = 1
dragHint.Text = "⬇️ Тяни за заголовок чтобы переместить"
dragHint.TextColor3 = Color3.fromRGB(150, 150, 180)
dragHint.TextScaled = true
dragHint.Font = Enum.Font.Gotham
dragHint.Parent = frame

print("Подсказка создана!")

-- СТАТУС
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -40, 0, 50)
status.Position = UDim2.new(0, 20, 0, 80)
status.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
status.BackgroundTransparency = 0.5
status.Text = "⏸ ОСТАНОВЛЕН"
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.TextScaled = true
status.Font = Enum.Font.GothamBold
status.Parent = frame

print("Статус создан!")

-- КНОПКА СТАРТ/СТОП
local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8, 0, 0, 55)
button.Position = UDim2.new(0.1, 0, 0, 140)
button.BackgroundColor3 = Color3.fromRGB(0, 200, 50)
button.Text = "▶ ЗАПУСТИТЬ"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.BorderSizePixel = 2
button.BorderColor3 = Color3.fromRGB(255, 255, 255)
button.Parent = frame

print("Кнопка создана!")

-- ТАЙМЕР
local timer = Instance.new("TextLabel")
timer.Size = UDim2.new(1, -40, 0, 50)
timer.Position = UDim2.new(0, 20, 0, 205)
timer.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
timer.BackgroundTransparency = 0.5
timer.Text = "⏱ 0.0 сек"
timer.TextColor3 = Color3.fromRGB(0, 255, 0)
timer.TextScaled = true
timer.Font = Enum.Font.GothamBold
timer.Parent = frame

print("Таймер создан!")

-- ========== НАСТРОЙКА ПРОМЕЖУТКА ==========
local settingsFrame = Instance.new("Frame")
settingsFrame.Size = UDim2.new(1, -20, 0, 50)
settingsFrame.Position = UDim2.new(0, 10, 0, 265)
settingsFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
settingsFrame.BackgroundTransparency = 0.3
settingsFrame.BorderSizePixel = 2
settingsFrame.BorderColor3 = Color3.fromRGB(100, 100, 150)
settingsFrame.Parent = frame

local settingsLabel = Instance.new("TextLabel")
settingsLabel.Size = UDim2.new(0.4, -10, 1, 0)
settingsLabel.Position = UDim2.new(0, 5, 0, 0)
settingsLabel.BackgroundTransparency = 1
settingsLabel.Text = "⏱ Промежуток:"
settingsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
settingsLabel.TextScaled = true
settingsLabel.Font = Enum.Font.GothamBold
settingsLabel.Parent = settingsFrame

-- Поле для ввода минимального значения
local minBox = Instance.new("TextBox")
minBox.Size = UDim2.new(0.2, -5, 1, -10)
minBox.Position = UDim2.new(0.4, 5, 0, 5)
minBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
minBox.Text = "12"
minBox.TextColor3 = Color3.fromRGB(255, 255, 255)
minBox.TextScaled = true
minBox.Font = Enum.Font.GothamBold
minBox.BorderSizePixel = 2
minBox.BorderColor3 = Color3.fromRGB(150, 150, 200)
minBox.PlaceholderText = "мин"
minBox.Parent = settingsFrame

local dashLabel = Instance.new("TextLabel")
dashLabel.Size = UDim2.new(0.05, 0, 1, 0)
dashLabel.Position = UDim2.new(0.6, 0, 0, 0)
dashLabel.BackgroundTransparency = 1
dashLabel.Text = "-"
dashLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
dashLabel.TextScaled = true
dashLabel.Font = Enum.Font.GothamBold
dashLabel.Parent = settingsFrame

-- Поле для ввода максимального значения
local maxBox = Instance.new("TextBox")
maxBox.Size = UDim2.new(0.2, -5, 1, -10)
maxBox.Position = UDim2.new(0.65, 5, 0, 5)
maxBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
maxBox.Text = "17"
maxBox.TextColor3 = Color3.fromRGB(255, 255, 255)
maxBox.TextScaled = true
maxBox.Font = Enum.Font.GothamBold
maxBox.BorderSizePixel = 2
maxBox.BorderColor3 = Color3.fromRGB(150, 150, 200)
maxBox.PlaceholderText = "макс"
maxBox.Parent = settingsFrame

print("Настройки промежутка созданы!")

-- БИНД КЛАВИША
local bindFrame = Instance.new("Frame")
bindFrame.Size = UDim2.new(0.8, 0, 0, 45)
bindFrame.Position = UDim2.new(0.1, 0, 0, 325)
bindFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
bindFrame.BackgroundTransparency = 0.3
bindFrame.BorderSizePixel = 2
bindFrame.BorderColor3 = Color3.fromRGB(100, 100, 150)
bindFrame.Parent = frame

local bindLabel = Instance.new("TextLabel")
bindLabel.Size = UDim2.new(0.5, -10, 1, 0)
bindLabel.Position = UDim2.new(0, 5, 0, 0)
bindLabel.BackgroundTransparency = 1
bindLabel.Text = "🔑 Клавиша:"
bindLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
bindLabel.TextScaled = true
bindLabel.Font = Enum.Font.GothamBold
bindLabel.Parent = bindFrame

local bindButton = Instance.new("TextButton")
bindButton.Size = UDim2.new(0.5, -10, 1, 0)
bindButton.Position = UDim2.new(0.5, 5, 0, 0)
bindButton.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
bindButton.Text = "X (нажми)"
bindButton.TextColor3 = Color3.fromRGB(255, 255, 255)
bindButton.TextScaled = true
bindButton.Font = Enum.Font.GothamBold
bindButton.BorderSizePixel = 2
bindButton.BorderColor3 = Color3.fromRGB(150, 150, 200)
bindButton.Parent = bindFrame

print("Бинд создан!")

-- КНОПКА: КАРТОФЕЛЬНАЯ ГРАФИКА (ТОЛЬКО ВКЛЮЧЕНИЕ)
local potatoButton = Instance.new("TextButton")
potatoButton.Size = UDim2.new(0.8, 0, 0, 55)
potatoButton.Position = UDim2.new(0.1, 0, 0, 380)
potatoButton.BackgroundColor3 = Color3.fromRGB(180, 120, 50)
potatoButton.Text = "🥔 ВКЛЮЧИТЬ КАРТОФЕЛЬНУЮ ГРАФИКУ"
potatoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
potatoButton.TextScaled = true
potatoButton.Font = Enum.Font.GothamBold
potatoButton.BorderSizePixel = 2
potatoButton.BorderColor3 = Color3.fromRGB(255, 200, 100)
potatoButton.Parent = frame

print("Кнопка картофельной графики создана!")

-- ПОДПИСЬ "Dev by Timka"
local devLabel = Instance.new("TextLabel")
devLabel.Size = UDim2.new(1, 0, 0, 25)
devLabel.Position = UDim2.new(0, 0, 1, -25)
devLabel.BackgroundTransparency = 1
devLabel.Text = "Dev by Timka"
devLabel.TextColor3 = Color3.fromRGB(100, 100, 130)
devLabel.TextScaled = true
devLabel.Font = Enum.Font.Gotham
devLabel.TextXAlignment = Enum.TextXAlignment.Right
devLabel.Parent = frame

print("Подпись создана!")

-- ПЕРЕМЕННЫЕ
local isRunning = false
local bindKey = Enum.KeyCode.X
local isWaitingForBind = false
local isPotatoMode = false

-- ПЕРЕМЕННЫЕ ДЛЯ ПРОМЕЖУТКА
local minDelay = 12
local maxDelay = 17

-- ФУНКЦИЯ ДЛЯ ОБНОВЛЕНИЯ ЗНАЧЕНИЙ ИЗ ПОЛЕЙ
local function updateDelayValues()
    local minVal = tonumber(minBox.Text)
    local maxVal = tonumber(maxBox.Text)
    
    if minVal and maxVal then
        -- Если минимальное больше максимального - меняем местами
        if minVal > maxVal then
            minVal, maxVal = maxVal, minVal
            minBox.Text = tostring(minVal)
            maxBox.Text = tostring(maxVal)
        end
        
        -- Ограничиваем значения
        if minVal < 1 then minVal = 1 end
        if maxVal > 120 then maxVal = 120 end
        
        minDelay = minVal
        maxDelay = maxVal
        
        minBox.Text = tostring(minDelay)
        maxBox.Text = tostring(maxDelay)
        
        print("✅ Промежуток обновлён: от " .. minDelay .. " до " .. maxDelay .. " сек")
        
        -- Подсветка при успехе
        minBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        maxBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        task.wait(0.5)
        minBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        maxBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
    else
        -- Если введены не числа - возвращаем старые значения
        minBox.Text = tostring(minDelay)
        maxBox.Text = tostring(maxDelay)
        
        -- Подсветка ошибки
        minBox.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        maxBox.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        task.wait(0.5)
        minBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        maxBox.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
        
        print("❌ Ошибка ввода! Используйте числа.")
    end
end

-- Обновление при потере фокуса
minBox.FocusLost:Connect(function()
    updateDelayValues()
end)

maxBox.FocusLost:Connect(function()
    updateDelayValues()
end)

-- Обновление при нажатии Enter
minBox:GetPropertyChangedSignal("Text"):Connect(function()
    if minBox.Text == "" then return end
end)

maxBox:GetPropertyChangedSignal("Text"):Connect(function()
    if maxBox.Text == "" then return end
end)

-- ========== ПЕРЕТАСКИВАНИЕ GUI ==========
local dragData = {
    isDragging = false,
    startMouseX = 0,
    startMouseY = 0,
    startFrameX = 0,
    startFrameY = 0
}

local function getFramePosition()
    return frame.Position.X.Offset, frame.Position.Y.Offset
end

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local x, y = getFramePosition()
        dragData.isDragging = true
        dragData.startMouseX = input.Position.X
        dragData.startMouseY = input.Position.Y
        dragData.startFrameX = x
        dragData.startFrameY = y
        print("🔄 Начало перетаскивания")
    end
end)

title.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragData.isDragging = false
        print("🔄 Перетаскивание завершено")
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragData.isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local deltaX = input.Position.X - dragData.startMouseX
        local deltaY = input.Position.Y - dragData.startMouseY
        
        local newX = dragData.startFrameX + deltaX
        local newY = dragData.startFrameY + deltaY
        
        frame.Position = UDim2.new(0, newX, 0, newY)
    end
end)

-- ========== ФУНКЦИИ ==========

local function updateBindUI()
    local keyName = bindKey.Name
    if keyName == "LeftControl" then keyName = "Ctrl" end
    if keyName == "LeftShift" then keyName = "Shift" end
    if keyName == "LeftAlt" then keyName = "Alt" end
    bindButton.Text = keyName .. " (нажми)"
end

updateBindUI()

local function enablePotatoMode()
    if isPotatoMode then 
        print("⚠️ Картофельная графика уже включена!")
        status.Text = "⚠️ УЖЕ ВКЛЮЧЕНА"
        status.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        task.wait(1.5)
        if not isRunning then
            status.Text = "⏸ ОСТАНОВЛЕН"
            status.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        else
            status.Text = "▶ РАБОТАЕТ"
            status.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        end
        return 
    end
    
    print("🥔 Включаем картофельную графику!")
    
    isPotatoMode = true
    potatoButton.Text = "✅ КАРТОФЕЛЬНАЯ ГРАФИКА ВКЛЮЧЕНА"
    potatoButton.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    potatoButton.BorderColor3 = Color3.fromRGB(100, 200, 100)
    potatoButton.TextColor3 = Color3.fromRGB(100, 255, 100)
    
    pcall(function()
        Lighting.Brightness = 0.5
        Lighting.ClockTime = 12
        Lighting.Ambient = Color3.fromRGB(150, 150, 150)
        Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
        Lighting.GlobalShadows = false
        Lighting.Technology = Enum.Technology.Legacy
        Lighting.FogEnd = 1000
        Lighting.FogStart = 0
        Lighting.Atmosphere = nil
    end)
    
    pcall(function()
        for _, child in ipairs(workspace:GetDescendants()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false
            elseif child:IsA("Fire") or child:IsA("Smoke") or child:IsA("Sparkles") then
                child.Enabled = false
            elseif child:IsA("Decal") then
                child.Transparency = 1
            elseif child:IsA("Texture") then
                child.Transparency = 1
            elseif child:IsA("BloomEffect") or child:IsA("BlurEffect") or 
                   child:IsA("ColorCorrectionEffect") or child:IsA("SunRaysEffect") or 
                   child:IsA("DepthOfFieldEffect") then
                child.Enabled = false
            end
        end
    end)
    
    print("✅ Картофельная графика включена!")
    status.Text = "🥔 КАРТОФЕЛЬНЫЙ РЕЖИМ"
    status.BackgroundColor3 = Color3.fromRGB(180, 120, 50)
    task.wait(1.5)
    if not isRunning then
        status.Text = "⏸ ОСТАНОВЛЕН"
        status.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    else
        status.Text = "▶ РАБОТАЕТ"
        status.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    end
end

potatoButton.MouseButton1Click:Connect(function()
    enablePotatoMode()
end)

local function pressSpace()
    print("👉 Нажатие пробела!")
    pcall(function()
        game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, nil)
        task.wait(0.05)
        game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, nil)
    end)
end

local function toggleRunning()
    isRunning = not isRunning
    print("Переключено! isRunning =", isRunning)
    
    if isRunning then
        button.Text = "⏹ ОСТАНОВИТЬ"
        button.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        status.Text = "▶ РАБОТАЕТ"
        status.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        print("✅ ЗАПУЩЕН!")
    else
        button.Text = "▶ ЗАПУСТИТЬ"
        button.BackgroundColor3 = Color3.fromRGB(0, 200, 50)
        status.Text = "⏸ ОСТАНОВЛЕН"
        status.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        timer.Text = "⏸ СТОП"
        timer.TextColor3 = Color3.fromRGB(255, 0, 0)
        print("❌ ОСТАНОВЛЕН!")
    end
end

button.MouseButton1Click:Connect(toggleRunning)

bindButton.MouseButton1Click:Connect(function()
    if isWaitingForBind then return end
    isWaitingForBind = true
    bindButton.Text = "⌨️ Нажми клавишу..."
    bindButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
    print("⏳ Ожидание нажатия клавиши для бинда...")
end)

-- ========== ОСНОВНОЙ ЦИКЛ ==========
spawn(function()
    print("🔄 Цикл запущен!")
    print("📊 Промежуток: от " .. minDelay .. " до " .. maxDelay .. " сек")
    
    while true do
        if isRunning then
            local waitTime = math.random(minDelay, maxDelay)
            print("⏱ Ждём", waitTime, "секунд (от " .. minDelay .. " до " .. maxDelay .. ")")
            
            for i = waitTime, 0, -0.1 do
                if not isRunning then break end
                timer.Text = string.format("⏱ %.1f сек", i)
                
                if i <= 3 then
                    timer.TextColor3 = Color3.fromRGB(255, 0, 0)
                elseif i <= 7 then
                    timer.TextColor3 = Color3.fromRGB(255, 165, 0)
                else
                    timer.TextColor3 = Color3.fromRGB(0, 255, 0)
                end
                
                task.wait(0.1)
            end
            
            if isRunning then
                timer.Text = "🚀 ПРЫЖОК!"
                timer.TextColor3 = Color3.fromRGB(255, 255, 0)
                pressSpace()
                task.wait(0.3)
            end
        else
            task.wait(0.5)
        end
    end
end)

-- ========== ОБРАБОТКА КЛАВИШ ==========
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if isWaitingForBind then
        if input.KeyCode ~= Enum.KeyCode.Unknown then
            bindKey = input.KeyCode
            isWaitingForBind = false
            updateBindUI()
            bindButton.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
            print("✅ Клавиша привязана:", bindKey.Name)
        end
        return
    end
    
    if input.KeyCode == Enum.KeyCode.LeftControl then
        print("🔑 Нажат Левый Ctrl!")
        screenGui.Enabled = not screenGui.Enabled
        
        if screenGui.Enabled then
            print("✅ GUI ПОКАЗАН (Ctrl для скрытия)")
        else
            print("❌ GUI СКРЫТ (Ctrl для показа)")
        end
    end
    
    if input.KeyCode == bindKey then
        print("🔑 Нажата забинденная клавиша:", bindKey.Name)
        toggleRunning()
    end
end)

print("========================================")
print("✅ GUI СОЗДАН И ОТОБРАЖАЕТСЯ!")
print("========================================")
print("📌 Нажмите ЛЕВЫЙ CTRL для скрытия/показа")
print("📌 Нажмите X для включения/выключения (можно изменить)")
print("📌 Кнопка 'Картофельная графика' - ВКЛЮЧАЕТСЯ НАВСЕГДА")
print("📌 Тяните за ЗАГОЛОВОК чтобы переместить GUI")
print("📌 Введите свои значения промежутка (мин-макс)")
print("📌 Промежуток по умолчанию: 12-17 секунд")
print("========================================")