local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local ConstructEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("ConstructHiveCellFromEgg")

local BeeOptions = {
    "SKIP",
    "Fuzzy", "Tadpole", "Buoyant", "Vector", "Spicy", "Precise",
    "Music", "Baby", "Carpenter", "Shy", "Ninja", "Demon", "Diamond", "Lion",
    "Commander", "Looker", "Rage", "Shocked", "Riley", "Bucko", "Frosty", "Bubble", "Fire", "Honey", "Exhausted",
    "Brave", "Hasty", "Stubborn", "Cool", "Rad", "Bumble", "Rascal", "Bomber", "Basic"
}

local BeeToIndex = {}
for i, name in ipairs(BeeOptions) do
    BeeToIndex[name] = i
end

local BeeColors = {
    ["SKIP"]      = Color3.fromRGB(45, 48, 56),
    ["Fuzzy"]     = Color3.fromRGB(130, 95, 190),
    ["Tadpole"]   = Color3.fromRGB(70, 145, 220),
    ["Buoyant"]   = Color3.fromRGB(65, 165, 225),
    ["Vector"]    = Color3.fromRGB(150, 130, 195),
    ["Spicy"]     = Color3.fromRGB(210, 75, 75),
    ["Precise"]   = Color3.fromRGB(190, 65, 110),
    ["Music"]     = Color3.fromRGB(65, 195, 185),
    ["Baby"]      = Color3.fromRGB(75, 200, 195),
    ["Carpenter"] = Color3.fromRGB(70, 185, 175),
    ["Shy"]       = Color3.fromRGB(215, 95, 95),
    ["Ninja"]     = Color3.fromRGB(60, 170, 210),
    ["Commander"] = Color3.fromRGB(205, 165, 50),
    ["Looker"]    = Color3.fromRGB(85, 175, 85),
    ["Rage"]      = Color3.fromRGB(210, 140, 50),
    ["Basic"]     = Color3.fromRGB(135, 100, 65),
}

local HivePlan = {}
for c = 1, 5 do
    HivePlan[c] = {}
    for r = 1, 10 do
        HivePlan[c][r] = 1
    end
end

local State = {
    Running = false,
    RequireGifted = false,
    TotalRolled = 0,
    SelectedBrush = 2
}

local function GetMyHive()
    for _, hive in ipairs(workspace.Honeycombs:GetChildren()) do
        local owner = hive:FindFirstChild("Owner")
        if owner and owner.Value == LocalPlayer then
            return hive
        end
    end
    return nil
end

local function GetCellInfo(hive, col, row)
    if not hive or not hive:FindFirstChild("Cells") then return nil, false end
    local cell = hive.Cells:FindFirstChild("C" .. col .. "," .. row)
    if not cell then return nil, false end
    local beeType = cell:FindFirstChild("CellType") and cell.CellType.Value or "Empty"
    local isGifted = cell:FindFirstChild("Gifted") and cell.Gifted.Value or false
    return beeType, isGifted
end

if CoreGui:FindFirstChild("HiveClonerUI") then
    CoreGui.HiveClonerUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HiveClonerUI"
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 450, 0, 550)
Main.Position = UDim2.new(0.5, -225, 0.5, -275)
Main.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 32)
Title.BackgroundColor3 = Color3.fromRGB(32, 35, 44)
Title.Text = "  BSS Hive Cloner — Загрузка примера и авто-крутка"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel", Main)
StatusLabel.Size = UDim2.new(1, -20, 0, 32)
StatusLabel.Position = UDim2.new(0, 10, 0, 36)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Статус: Нажми «Считать улей» или вставь код примера"
StatusLabel.TextColor3 = Color3.fromRGB(205, 215, 230)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left

local BrushBtn = Instance.new("TextButton", Main)
BrushBtn.Size = UDim2.new(0.48, -10, 0, 26)
BrushBtn.Position = UDim2.new(0, 10, 0, 70)
BrushBtn.BackgroundColor3 = BeeColors["Fuzzy"]
BrushBtn.Text = "Кисть: Fuzzy (сменить)"
BrushBtn.TextColor3 = Color3.new(1, 1, 1)
BrushBtn.Font = Enum.Font.GothamBold
BrushBtn.TextSize = 11
Instance.new("UICorner", BrushBtn).CornerRadius = UDim.new(0, 6)

BrushBtn.MouseButton1Click:Connect(function()
    State.SelectedBrush = (State.SelectedBrush % #BeeOptions) + 1
    local bName = BeeOptions[State.SelectedBrush]
    BrushBtn.Text = "Кисть: " .. bName .. " (сменить)"
    BrushBtn.BackgroundColor3 = BeeColors[bName] or Color3.fromRGB(70, 110, 160)
end)

local GiftedBtn = Instance.new("TextButton", Main)
GiftedBtn.Size = UDim2.new(0.52, -15, 0, 26)
GiftedBtn.Position = UDim2.new(0.48, 5, 0, 70)
GiftedBtn.BackgroundColor3 = Color3.fromRGB(40, 44, 54)
GiftedBtn.Text = "[ ] Искать только Gifted"
GiftedBtn.TextColor3 = Color3.fromRGB(235, 210, 110)
GiftedBtn.Font = Enum.Font.GothamSemibold
GiftedBtn.TextSize = 11
Instance.new("UICorner", GiftedBtn).CornerRadius = UDim.new(0, 6)

GiftedBtn.MouseButton1Click:Connect(function()
    State.RequireGifted = not State.RequireGifted
    GiftedBtn.Text = (State.RequireGifted and "[✓] " or "[ ] ") .. "Искать только Gifted"
    GiftedBtn.BackgroundColor3 = State.RequireGifted and Color3.fromRGB(130, 105, 35) or Color3.fromRGB(40, 44, 54)
end)

local CellButtons = {}
for c = 1, 5 do CellButtons[c] = {} end

local GridFrame = Instance.new("Frame", Main)
GridFrame.Size = UDim2.new(1, -20, 0, 320)
GridFrame.Position = UDim2.new(0, 10, 0, 102)
GridFrame.BackgroundTransparency = 1

local function UpdateCellVisual(col, row)
    local btn = CellButtons[col][row]
    local beeName = BeeOptions[HivePlan[col][row]] or "SKIP"
    btn.Text = beeName
    btn.BackgroundColor3 = BeeColors[beeName] or (beeName == "SKIP" and Color3.fromRGB(45, 48, 56) or Color3.fromRGB(75, 115, 165))
    btn.TextColor3 = (beeName == "SKIP") and Color3.fromRGB(140, 145, 155) or Color3.new(1, 1, 1)
end

local function RefreshAllCells()
    for c = 1, 5 do
        for r = 1, 10 do
            UpdateCellVisual(c, r)
        end
    end
end

for visualRow = 1, 10 do
    local actualRow = 11 - visualRow
    for col = 1, 5 do
        local cellBtn = Instance.new("TextButton", GridFrame)
        cellBtn.Size = UDim2.new(0.192, 0, 0.092, 0)
        cellBtn.Position = UDim2.new((col - 1) * 0.202, 0, (visualRow - 1) * 0.1, 0)
        cellBtn.Font = Enum.Font.GothamBold
        cellBtn.TextSize = 11
        Instance.new("UICorner", cellBtn).CornerRadius = UDim.new(0, 5)
        CellButtons[col][actualRow] = cellBtn
        UpdateCellVisual(col, actualRow)

        cellBtn.MouseButton1Click:Connect(function()
            HivePlan[col][actualRow] = State.SelectedBrush
            UpdateCellVisual(col, actualRow)
        end)

        cellBtn.MouseButton2Click:Connect(function()
            HivePlan[col][actualRow] = 1
            UpdateCellVisual(col, actualRow)
        end)
    end
end

local CodeBox = Instance.new("TextBox", Main)
CodeBox.Size = UDim2.new(1, -20, 0, 28)
CodeBox.Position = UDim2.new(0, 10, 0, 430)
CodeBox.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
CodeBox.PlaceholderText = "Вставь сюда код хайва или нажми «Копировать код»..."
CodeBox.Text = ""
CodeBox.TextColor3 = Color3.fromRGB(220, 230, 245)
CodeBox.Font = Enum.Font.Code
CodeBox.TextSize = 11
CodeBox.ClearTextOnFocus = false
Instance.new("UICorner", CodeBox).CornerRadius = UDim.new(0, 6)

local ScanBtn = Instance.new("TextButton", Main)
ScanBtn.Size = UDim2.new(0.32, 0, 0, 28)
ScanBtn.Position = UDim2.new(0, 10, 0, 464)
ScanBtn.BackgroundColor3 = Color3.fromRGB(60, 95, 155)
ScanBtn.Text = "СЧИТАТЬ УЛЕЙ"
ScanBtn.TextColor3 = Color3.new(1, 1, 1)
ScanBtn.Font = Enum.Font.GothamBold
ScanBtn.TextSize = 11
Instance.new("UICorner", ScanBtn).CornerRadius = UDim.new(0, 6)

ScanBtn.MouseButton1Click:Connect(function()
    local hive = GetMyHive()
    if not hive then
        StatusLabel.Text = "Ошибка: Сначала займи улей!"
        return
    end
    for c = 1, 5 do
        for r = 1, 10 do
            local beeName = GetCellInfo(hive, c, r)
            HivePlan[c][r] = BeeToIndex[beeName] or 1
        end
    end
    RefreshAllCells()
    StatusLabel.Text = "Улей считан! Event-пчёлы отмечены как SKIP."
end)

local ExportBtn = Instance.new("TextButton", Main)
ExportBtn.Size = UDim2.new(0.32, 0, 0, 28)
ExportBtn.Position = UDim2.new(0.34, 0, 0, 464)
ExportBtn.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
ExportBtn.Text = "КОПИРОВАТЬ КОД"
ExportBtn.TextColor3 = Color3.new(1, 1, 1)
ExportBtn.Font = Enum.Font.GothamBold
ExportBtn.TextSize = 11
Instance.new("UICorner", ExportBtn).CornerRadius = UDim.new(0, 6)

ExportBtn.MouseButton1Click:Connect(function()
    local exportTable = {}
    for c = 1, 5 do
        exportTable[c] = {}
        for r = 1, 10 do
            exportTable[c][r] = BeeOptions[HivePlan[c][r]] or "SKIP"
        end
    end
    local jsonStr = HttpService:JSONEncode(exportTable)
    CodeBox.Text = jsonStr
    if setclipboard then
        setclipboard(jsonStr)
        StatusLabel.Text = "Код скопирован в буфер! Вставь его на альте."
    else
        StatusLabel.Text = "Код сгенерирован в поле выше."
    end
end)

local ImportBtn = Instance.new("TextButton", Main)
ImportBtn.Size = UDim2.new(0.32, 0, 0, 28)
ImportBtn.Position = UDim2.new(0.68, -10, 0, 464)
ImportBtn.BackgroundColor3 = Color3.fromRGB(115, 80, 165)
ImportBtn.Text = "ЗАГРУЗИТЬ КОД"
ImportBtn.TextColor3 = Color3.new(1, 1, 1)
ImportBtn.Font = Enum.Font.GothamBold
ImportBtn.TextSize = 11
Instance.new("UICorner", ImportBtn).CornerRadius = UDim.new(0, 6)

ImportBtn.MouseButton1Click:Connect(function()
    local ok, decoded = pcall(function()
        return HttpService:JSONDecode(CodeBox.Text)
    end)
    if not ok or type(decoded) ~= "table" then
        StatusLabel.Text = "Ошибка: Неверный код хайва!"
        return
    end
    for c = 1, 5 do
        local colData = decoded[c] or decoded[tostring(c)]
        for r = 1, 10 do
