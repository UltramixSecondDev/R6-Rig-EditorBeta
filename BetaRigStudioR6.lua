local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LogService = game:GetService("LogService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Output_Window"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 1300, 0, 475)
mainFrame.Position = UDim2.new(0, 0, 0, 443)
mainFrame.BackgroundColor3 = Color3.fromRGB(45,45,45)
mainFrame.BackgroundTransparency = 0.2
mainFrame.BorderSizePixel = 0
mainFrame.Name = "PPDD"
mainFrame.Active = true
mainFrame.Draggable = false
mainFrame.Parent = screenGui

-- Título
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 20)
titleBar.BackgroundColor3 = Color3.fromRGB(52,52,52)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Console"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.SourceSans
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

-- Semáforo en titleBar
local greenLight = Instance.new("Frame")
greenLight.Size = UDim2.new(0,12,0,12)
greenLight.Position = UDim2.new(0,140,0,5)
greenLight.BackgroundColor3 = Color3.fromRGB(0,255,0)
greenLight.BorderSizePixel = 0
greenLight.Parent = titleBar
local uicGreen = Instance.new("UICorner")
uicGreen.CornerRadius = UDim.new(0,8)
uicGreen.Parent = greenLight

local orangeLight = Instance.new("Frame")
orangeLight.Size = UDim2.new(0,12,0,12)
orangeLight.Position = UDim2.new(0,120,0,5)
orangeLight.BackgroundColor3 = Color3.fromRGB(255,128,0)
orangeLight.BorderSizePixel = 0
orangeLight.Parent = titleBar
local uicOrange = Instance.new("UICorner")
uicOrange.CornerRadius = UDim.new(0,8)
uicOrange.Parent = orangeLight

local redLight = Instance.new("Frame")
redLight.Size = UDim2.new(0,12,0,12)
redLight.Position = UDim2.new(0,100,0,5)
redLight.BackgroundColor3 = Color3.fromRGB(255,0,0)
redLight.BorderSizePixel = 0
redLight.Parent = titleBar
local uicRed = Instance.new("UICorner")
uicRed.CornerRadius = UDim.new(0,8)
uicRed.Parent = redLight

-- Frame de botones
local buttonsFrame = Instance.new("Frame")
buttonsFrame.Size = UDim2.new(1, -10, 0, 25)
buttonsFrame.Position = UDim2.new(0, 5, 0, 22)
buttonsFrame.BackgroundColor3 = Color3.fromRGB(37,37,37)
buttonsFrame.BackgroundTransparency = 0
buttonsFrame.BorderSizePixel = 0
buttonsFrame.Parent = mainFrame

local function createButton(name, position, text)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 85, 0, 15)
	btn.Position = position
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Font = Enum.Font.Code
	btn.TextSize = 9
	btn.Text = text
	btn.Name = name
	btn.AutoButtonColor = true
	btn.Parent = buttonsFrame


	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(70,70,70)}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(50,50,50)}):Play()
	end)
	return btn
end

local clearBtn = createButton("ClearBtn", UDim2.new(0, 5, 0, 5), "Clear Output")
local copyBtn = createButton("CopyBtn", UDim2.new(0, 95, 0, 5), "Copy to Clipboard")

-- Variables
local autoScroll = true
local textSize = 14
local lineCounter = 0
local minimized = false
local normalSize = mainFrame.Size
local tweenTime = 0.25

-- ScrollingFrame
local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.new(0, 10, 0, 65)
scroll.Size = UDim2.new(1, -30, 0, 400)
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 0
scroll.BackgroundTransparency = 0
scroll.BackgroundColor3 = Color3.fromRGB(36,36,36)
scroll.Parent = mainFrame

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 2)
layout.Parent = scroll

-- ScrollBar personalizada
local scrollBar = Instance.new("Frame")
scrollBar.Size = UDim2.new(0,16,0,385)
scrollBar.Position = UDim2.new(0,1240,0,64)
scrollBar.BackgroundColor3 = Color3.fromRGB(35,35,35)
scrollBar.BorderSizePixel = 0
scrollBar.Parent = mainFrame

-- Botón Up
local upBtn = Instance.new("TextButton")
upBtn.Size = UDim2.new(0,16,0,16)
upBtn.Position = UDim2.new(0,0,0,0)
upBtn.BackgroundColor3 = Color3.fromRGB(46,46,46)
upBtn.BorderSizePixel = 0
upBtn.Text = "^"
upBtn.Font = Enum.Font.SourceSansBold
upBtn.TextSize = 16
upBtn.TextColor3 = Color3.fromRGB(255,255,255)
upBtn.Parent = scrollBar

-- Botón Down
local downBtn = Instance.new("TextButton")
downBtn.Size = UDim2.new(0,16,0,16)
downBtn.Position = UDim2.new(0,0,1,0)
downBtn.AnchorPoint = Vector2.new(0,0)
downBtn.BackgroundColor3 = Color3.fromRGB(46,46,46)
downBtn.BorderSizePixel = 0
downBtn.Text = "v"
downBtn.Font = Enum.Font.SourceSansBold
downBtn.TextSize = 12
downBtn.TextColor3 = Color3.fromRGB(255,255,255)
downBtn.ZIndex = 10
downBtn.Parent = scrollBar

-- MakerFrame dentro de la ScrollBar
local makerFrame = Instance.new("Frame")
makerFrame.Size = UDim2.new(0,16,0,320)
makerFrame.Position = UDim2.new(0,0,0,16)
makerFrame.BackgroundTransparency = 1
makerFrame.BorderSizePixel = 0
makerFrame.Parent = scrollBar

-- Handle que se mueve con el ScrollingFrame
local handle = Instance.new("Frame")
handle.Size = UDim2.new(1,0,0.1,0) -- Tamaño inicial, se ajustará dinámicamente
handle.Position = UDim2.new(0,0,0,0)
handle.BackgroundColor3 = Color3.fromRGB(57,57,57)
handle.BorderSizePixel = 0
handle.Parent = makerFrame

-- Actualizar Handle según contenido
local function updateHandle()
	local contentHeight = layout.AbsoluteContentSize.Y
	local viewHeight = scroll.AbsoluteSize.Y
	local handleHeight = math.clamp(viewHeight / contentHeight * makerFrame.AbsoluteSize.Y, 16, makerFrame.AbsoluteSize.Y)
	handle.Size = UDim2.new(1,0,0,handleHeight)
end

scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
	local contentHeight = layout.AbsoluteContentSize.Y
	local viewHeight = scroll.AbsoluteSize.Y
	local maxScroll = math.max(contentHeight - viewHeight,1)
	local scrollRatio = scroll.CanvasPosition.Y / maxScroll
	handle.Position = UDim2.new(0,0,0, scrollRatio * (makerFrame.AbsoluteSize.Y - handle.AbsoluteSize.Y))
end)

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	updateHandle()
end)

RunService.Heartbeat:Connect(function()
	updateHandle()
end)

-- Funcionalidad botones Up/Down
local scrollAmount = 20
upBtn.MouseButton1Click:Connect(function()
	scroll.CanvasPosition = Vector2.new(0, math.max(scroll.CanvasPosition.Y - scrollAmount,0))
end)

downBtn.MouseButton1Click:Connect(function()
	scroll.CanvasPosition = Vector2.new(0, scroll.CanvasPosition.Y + scrollAmount)
end)

-- Función agregar mensaje
local function addMessage(text, color)
    lineCounter = lineCounter + 1
    
    -- Crear Frame para la línea
    local lineFrame = Instance.new("Frame")
    lineFrame.Size = UDim2.new(1, 0, 0, 20) -- altura inicial, se ajusta si quieres
    lineFrame.BackgroundTransparency = 1
    lineFrame.BorderSizePixel = 0
    lineFrame.LayoutOrder = lineCounter
    lineFrame.Parent = scroll
    
    -- TextLabel dentro del frame
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = color
    label.Font = Enum.Font.Arcade
    label.TextSize = textSize
    
    local function getTimestamp()
        local now = os.date("*t")
        return string.format("[%04d-%02d-%02d %02d:%02d:%02d]", now.year, now.month, now.day, now.hour, now.min, now.sec)
    end
    
    label.Text = string.format("%s  %s", getTimestamp(), text)
    label.AutomaticSize = Enum.AutomaticSize.Y
    label.TextWrapped = true
    label.Parent = lineFrame
    
    -- Actualizar CanvasSize
    RunService.Heartbeat:Wait()
    scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y)
    if autoScroll then
        scroll.CanvasPosition = Vector2.new(0, layout.AbsoluteContentSize.Y)
    end
end

-- Botones funcionales
-- Botón Clear
clearBtn.MouseButton1Click:Connect(function()
    for _, lineFrame in ipairs(scroll:GetChildren()) do
        if lineFrame:IsA("Frame") then
            lineFrame:Destroy()
        end
    end
    scroll.CanvasSize = UDim2.new(0,0,0,0)
    lineCounter = 0
end)

-- Botón Copy
copyBtn.MouseButton1Click:Connect(function()
    local allText = ""
    for _, lineFrame in ipairs(scroll:GetChildren()) do
        if lineFrame:IsA("Frame") then
            for _, lbl in ipairs(lineFrame:GetChildren()) do
                if lbl:IsA("TextLabel") then
                    allText = allText .. lbl.Text .. "\n"
                end
            end
        end
    end
    pcall(function()
        setclipboard(allText)
        addMessage("¡Copiado!", Color3.fromRGB(0,255,100))
    end)
end)

-- Escuchar Output
LogService.MessageOut:Connect(function(message, messageType)
	local color = Color3.new(1,1,1)
	if messageType == Enum.MessageType.MessageOutput then
		color = Color3.fromRGB(132, 214, 247)
	elseif messageType == Enum.MessageType.MessageWarning then
		color = Color3.fromRGB(253, 251, 172)
	elseif messageType == Enum.MessageType.MessageError then
		color = Color3.fromRGB(248, 109, 124)
	end
	addMessage(message, color)
end)

addMessage("(!) WARNING: Infinite yield possible on 'CoreGui:WaitForChild('TopBarApp')'", Color3.fromRGB(255,180,0))

-- Crear TextBox de comandos
local commandBox = Instance.new("TextBox")
commandBox.Name = "CommandBox"
commandBox.Size = UDim2.new(1, -10, 0, 18)
commandBox.Position = UDim2.new(0, 5, 1, -430)
commandBox.BackgroundColor3 = Color3.fromRGB(45,45,45)
commandBox.BorderSizePixel = 0
commandBox.TextColor3 = Color3.fromRGB(255, 255, 255)
commandBox.PlaceholderText = "Run a Command"
commandBox.Text = ""
commandBox.PlaceholderColor3 = Color3.fromRGB(140, 140, 140)
commandBox.TextXAlignment = Enum.TextXAlignment.Left
commandBox.FontFace = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
commandBox.TextSize = 13
commandBox.ClearTextOnFocus = true
commandBox.Parent = mainFrame

-- Comandos simples (simulación)
commandBox.FocusLost:Connect(function(enterPressed)
	if not enterPressed then return end

	local text = commandBox.Text
	if text == "" then return end

	addMessage("> " .. text, Color3.fromRGB(255, 198, 0)) -- muestra el comando en verde

	-- Simulador básico de comandos
	if text == "clear" then
		for _, child in ipairs(scroll:GetChildren()) do
	if child:IsA("TextLabel") then
		child:Destroy()
	end
end
scroll.CanvasSize = UDim2.new(0,0,0,0)
lineCounter = 0
addMessage("Console cleared.", Color3.fromRGB(255,0,0))
		addMessage("Console cleared.", Color3.fromRGB(150,150,150))
	elseif text == "help" then
		addMessage("Available commands:", Color3.fromRGB(97, 161, 241))
		addMessage(" • help — Show this help list", Color3.fromRGB(173, 241, 149))
		addMessage(" • clear — Clear the console", Color3.fromRGB(85, 85, 85))
	else
		addMessage("Unknown command: " .. text, Color3.fromRGB(255,128,0))
	end

	commandBox.Text = ""
end)


-- ================================


-- ================================


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
screenGui.Name = "RigStudio_SlayerStyle"
screenGui.IgnoreGuiInset = true

local THEME = {
	Bg = Color3.fromRGB(45, 45, 45),
	TopBar = Color3.fromRGB(52, 52, 52),
	Panel = Color3.fromRGB(37, 37, 37),
	Accent = Color3.fromRGB(0, 170, 255),
	MoveCol = Color3.fromRGB(132, 214, 247),
	RotCol = Color3.fromRGB(248, 109, 124),
	Text = Color3.fromRGB(255, 255, 255),
	BtnBg = Color3.fromRGB(50, 50, 50)
}

local bodyPartsList = {"Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}
local config = {
	["Head"] = {"Neck", "Torso"}, ["Torso"] = {"RootJoint", "HumanoidRootPart"},
	["Right Arm"] = {"Right Shoulder", "Torso"}, ["Left Arm"] = {"Left Shoulder", "Torso"},
	["Right Leg"] = {"Right Hip", "Torso"}, ["Left Leg"] = {"Left Hip", "Torso"}
}

local currentPart = "Right Arm"
local posOffset, rotAngles = Vector3.zero, Vector3.zero
local originalC0s = {}
local allKeyframes = {}
local isScrolling = false

-- Inicialización de motores
for name, data in pairs(config) do
	local pObj = char:WaitForChild(data[2], 5)
	if pObj then
		local motor = pObj:FindFirstChild(data[1])
		if motor then originalC0s[name] = motor.C0 end
	end
end

-- Frame Principal
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 520, 0, 435)
mainFrame.Position = UDim2.new(0, 0, 0, 10)
mainFrame.BackgroundColor3 = THEME.Bg
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = false

-- Título
local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 25)
titleBar.BackgroundColor3 = THEME.TopBar
titleBar.BorderSizePixel = 0

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Rig Studio Professional | Slayer Precision"
title.TextColor3 = THEME.Text
title.Font = Enum.Font.SourceSans
title.TextSize = 14
title.TextXAlignment = "Left"

-- Función botones
local function createStyledButton(name, parent, pos, size, text)
	local btn = Instance.new("TextButton", parent)
	btn.Name = name
	btn.Size = size
	btn.Position = pos
	btn.BackgroundColor3 = THEME.BtnBg
	btn.TextColor3 = THEME.Text
	btn.Font = Enum.Font.Code
	btn.TextSize = 10
	btn.Text = text
	btn.BorderSizePixel = 0
	
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(70,70,70)}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = THEME.BtnBg}):Play()
	end)
	return btn
end

-- Display de Valores
local valFrame = Instance.new("Frame", mainFrame)
valFrame.Size = UDim2.new(1, -20, 0, 25)
valFrame.Position = UDim2.new(0, 10, 0, 240)
valFrame.BackgroundColor3 = THEME.Panel
valFrame.BorderSizePixel = 0

local valueDisplay = Instance.new("TextLabel", valFrame)
valueDisplay.Size = UDim2.new(1, -10, 1, 0); valueDisplay.Position = UDim2.new(0, 5, 0, 0)
valueDisplay.BackgroundTransparency = 1; valueDisplay.Font = Enum.Font.Code; valueDisplay.TextSize = 11; valueDisplay.TextColor3 = Color3.fromRGB(200, 200, 200); valueDisplay.TextXAlignment = "Left"

local function updateDisplay()
	valueDisplay.Text = string.format("PART: %s | P: %.1f,%.1f,%.1f | R: %.0f,%.0f,%.0f", currentPart:upper(), posOffset.X, posOffset.Y, posOffset.Z, rotAngles.X, rotAngles.Y, rotAngles.Z)
end

function applyPose(partName, p, r)
	local data = config[partName]
	local motor = char[data[2]]:FindFirstChild(data[1])
	if motor and originalC0s[partName] then
		motor.C0 = originalC0s[partName] * CFrame.new(p) * CFrame.Angles(math.rad(r.X), math.rad(r.Y), math.rad(r.Z))
	end
	updateDisplay()
end

-- Lógica Timeline
function readTimelineSmooth(xPos)
	for _, pName in ipairs(bodyPartsList) do
		local kfs = {}
		for _, k in ipairs(allKeyframes) do if k.part == pName then table.insert(kfs, k) end end
		table.sort(kfs, function(a,b) return a.x < b.x end)
		if #kfs > 0 then
			local prev, nextK = nil, nil
			for _, k in ipairs(kfs) do if k.x <= xPos then prev = k else nextK = k break end end
			if prev and nextK then
				local alpha = (xPos - prev.x) / (nextK.x - prev.x)
				applyPose(pName, prev.p:Lerp(nextK.p, alpha), prev.r:Lerp(nextK.r, alpha))
			elseif prev then applyPose(pName, prev.p, prev.r) end
		end
	end
end

-----------------------------------------------------------------------
-- BOTONES DE CONTROL (SUPERIOR Y CURSOR)
-----------------------------------------------------------------------
local btnFrame = Instance.new("Frame", mainFrame)
btnFrame.Size = UDim2.new(1, -10, 0, 30); btnFrame.Position = UDim2.new(0, 5, 0, 30); btnFrame.BackgroundColor3 = THEME.Panel; btnFrame.BorderSizePixel = 0

-- Botones de acción
createStyledButton("DefBtn", btnFrame, UDim2.new(0,5,0,7), UDim2.new(0,75,0,16), "DEFAULTS").MouseButton1Click:Connect(function()
	for _, pName in ipairs(bodyPartsList) do addKey(pName, Vector3.zero, Vector3.zero, 0) end
end)

createStyledButton("KeyBtn", btnFrame, UDim2.new(0,85,0,7), UDim2.new(0,75,0,16), "ADD KEY").MouseButton1Click:Connect(function()
	addKey(currentPart, posOffset, rotAngles, cursor.Position.X.Offset)
end)

createStyledButton("PlayBtn", btnFrame, UDim2.new(0,165,0,7), UDim2.new(0,55,0,16), "PLAY").MouseButton1Click:Connect(function()
	task.spawn(function()
		for x = 0, 400, 2 do cursor.Position = UDim2.new(0, x, 0, 0); readTimelineSmooth(x); task.wait(0.01) end
	end)
end)

local function exportData()
	print("--- SLAYER EXPORT ---")
	print("local AnimData = {")
	table.sort(allKeyframes, function(a,b) return a.x < b.x end)
	for i, k in ipairs(allKeyframes) do
		print(string.format("    [%d] = {Part = '%s', Pos = Vector3.new(%.3f,%.3f,%.3f), Rot = Vector3.new(%.1f,%.1f,%.1f), Time = %d},", i, k.part, k.p.X, k.p.Y, k.p.Z, k.r.X, k.r.Y, k.r.Z, k.x))
	end
	print("}")
end

createStyledButton("ExportBtn", btnFrame, UDim2.new(0,225,0,7), UDim2.new(0,65,0,16), "EXPORT").MouseButton1Click:Connect(exportData)

-- BOTONES DE MOVIMIENTO DEL CURSOR (RESTAURADOS)
local stepFrame = Instance.new("Frame", mainFrame)
stepFrame.Size = UDim2.new(0, 80, 0, 20)
stepFrame.Position = UDim2.new(0, 10, 0, 270)
stepFrame.BackgroundTransparency = 1

local function moveCursor(delta)
	local newX = math.clamp(cursor.Position.X.Offset + delta, 0, 400)
	cursor.Position = UDim2.new(0, newX, 0, 0)
	readTimelineSmooth(newX)
end

createStyledButton("StepPrev", stepFrame, UDim2.new(0, 0, 0, 0), UDim2.new(0, 35, 1, 0), "<").MouseButton1Click:Connect(function() moveCursor(-5) end)
createStyledButton("StepNext", stepFrame, UDim2.new(0, 40, 0, 0), UDim2.new(0, 35, 1, 0), ">").MouseButton1Click:Connect(function() moveCursor(5) end)

-- Timeline
local timelineContainer = Instance.new("Frame", mainFrame)
timelineContainer.Size = UDim2.new(1, -130, 0, 160); timelineContainer.Position = UDim2.new(0, 120, 0, 70)
timelineContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30); timelineContainer.BorderSizePixel = 0; timelineContainer.ClipsDescendants = true

local lanes = {}
for i, name in ipairs(bodyPartsList) do
	local sideBtn = createStyledButton(name, mainFrame, UDim2.new(0, 10, 0, 70 + (i-1)*27), UDim2.new(0, 100, 0, 25), name)
	sideBtn.MouseButton1Click:Connect(function() currentPart = name; updateDisplay() end)
	local lane = Instance.new("Frame", timelineContainer)
	lane.Size = UDim2.new(1, 0, 0, 25); lane.Position = UDim2.new(0, 0, 0, (i-1)*27)
	lane.BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(35, 35, 35) or Color3.fromRGB(32, 32, 32); lane.BorderSizePixel = 0
	lanes[name] = lane
end

cursor = Instance.new("Frame", timelineContainer)
cursor.Size = UDim2.new(0, 2, 1, 0); cursor.BackgroundColor3 = THEME.Accent; cursor.ZIndex = 10; cursor.BorderSizePixel = 0

-- Controles de Ejes
local axisFrame = Instance.new("Frame", mainFrame)
axisFrame.Size = UDim2.new(1, -20, 0, 100); axisFrame.Position = UDim2.new(0, 10, 1, -110); axisFrame.BackgroundTransparency = 1

local function createAxisGroup(y, color, isRot)
	local f = Instance.new("Frame", axisFrame); f.Size = UDim2.new(1, 0, 0, 45); f.Position = UDim2.new(0, 0, 0, y); f.BackgroundColor3 = THEME.Panel; f.BorderSizePixel = 0
	for i, ax in ipairs({"X","Y","Z"}) do
		local xOff = (i-1) * 165 + 5
		local l = Instance.new("TextLabel", f); l.Size = UDim2.new(0, 20, 1, 0); l.Position = UDim2.new(0, xOff, 0, 0); l.Text = ax; l.TextColor3 = color; l.Font = "Code"; l.BackgroundTransparency = 1
		local function b(txt, xp, m)
			local btn = createStyledButton(ax..txt, f, UDim2.new(0, xOff + 25 + xp, 0.5, -9), UDim2.new(0, 60, 0, 18), txt)
			btn.MouseButton1Click:Connect(function()
				local v = (isRot and 10 or 0.1) * m
				if isRot then rotAngles += (ax=="X" and Vector3.new(v,0,0) or ax=="Y" and Vector3.new(0,v,0) or Vector3.new(0,0,v))
				else posOffset += (ax=="X" and Vector3.new(v,0,0) or ax=="Y" and Vector3.new(0,v,0) or Vector3.new(0,0,v)) end
				applyPose(currentPart, posOffset, rotAngles)
			end)
		end
		b("+", 0, 1); b("-", 65, -1)
	end
end
createAxisGroup(0, THEME.MoveCol, false); createAxisGroup(50, THEME.RotCol, true)

-- Lógica de Keyframes
function addKey(part, p, r, x)
	local marker = Instance.new("Frame", lanes[part])
	marker.Size = UDim2.new(0, 6, 0, 15); marker.Position = UDim2.new(0, x-3, 0, 5)
	marker.BackgroundColor3 = THEME.Accent; marker.BorderSizePixel = 0
	table.insert(allKeyframes, {part = part, p = p, r = r, x = x, ui = marker})
end

-- Input Timeline
timelineContainer.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then isScrolling = true end end)
UIS.InputChanged:Connect(function(input)
	if isScrolling and input.UserInputType == Enum.UserInputType.MouseMovement then
		local x = math.clamp(input.Position.X - timelineContainer.AbsolutePosition.X, 0, 400)
		cursor.Position = UDim2.new(0, x, 0, 0); readTimelineSmooth(x)
	end
end)
UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then isScrolling = false end end)

updateDisplay()


--- =============

-- SCRIPT DE REPOSICIONAMIENTO TOUCHGUI CON RETORNO A ORIGINAL
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tablas para guardar los valores de fábrica
local originals = {
	joystickPos = nil,
	joystickSize = nil,
	jumpPos = nil
}

local function getControls()
	local touchGui = playerGui:FindFirstChild("TouchGui")
	if not touchGui then return nil end
	local tcf = touchGui:FindFirstChild("TouchControlFrame")
	return tcf
end

local function applyCustomTouch()
	local tcf = getControls()
	if not tcf then return end

	-- 1. Manejo del Joystick
	local joystick = tcf:FindFirstChild("DynamicThumbstickFrame")
	if joystick then
		-- Guardar originales solo la primera vez
		if not originals.joystickPos then
			originals.joystickPos = joystick.Position
			originals.joystickSize = joystick.Size
		end
		-- Aplicar nuevos valores
		joystick.Position = UDim2.new(0, 520, 0, 180)
		joystick.Size = UDim2.new(0, 300, 0, 200)
	end

	-- 2. Manejo del Salto
	local jump = tcf:FindFirstChild("JumpButton")
	if jump then
		-- Guardar original solo la primera vez
		if not originals.jumpPos then
			originals.jumpPos = jump.Position
		end
		-- Aplicar nueva posición
		jump.Position = UDim2.new(1, -170, 1, -290)
	end
end

-- FUNCIÓN PARA VOLVER A LO ORIGINAL
local function revertToOriginal()
	local tcf = getControls()
	if not tcf or not originals.joystickPos then return end

	local joystick = tcf:FindFirstChild("DynamicThumbstickFrame")
	if joystick then
		joystick.Position = originals.joystickPos
		joystick.Size = originals.joystickSize
	end

	local jump = tcf:FindFirstChild("JumpButton")
	if jump then
		jump.Position = originals.jumpPos
	end
	print("Controles Touch devueltos a la normalidad.")
end

-- Ejecutar al iniciar
task.spawn(function()
	-- Esperamos a que los controles existan realmente
	while not getControls() do task.wait(0.5) end
	applyCustomTouch()
end)

-- Si el script se borra o el ScreenGui se resetea al morir
player.CharacterAdded:Connect(function()
	-- Al morir, Roblox suele resetear el TouchGui, así que volvemos a aplicar
	task.wait(1) 
	applyCustomTouch()
end)

-- Ejemplo de uso: Si quieres que vuelvan a su sitio al presionar una tecla (opcional)
-- game:GetService("UserInputService").InputBegan:Connect(function(input)
--    if input.KeyCode == Enum.KeyCode.P then revertToOriginal() end
-- end)

print("Controlador TouchGui con memoria de respaldo activo.")

