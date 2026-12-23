local P, RS, HS, CG = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("HttpService"), game:GetService("CoreGui")
local LP, Ev = P.LocalPlayer, RS:WaitForChild("Events"):WaitForChild("ConstructHiveCellFromEgg")
local Bees = {
    "SKIP","Fuzzy","Tadpole","Buoyant","Vector","Spicy","Precise",
    "Music","Baby","Carpenter","Shy","Ninja","Demon","Diamond","Lion",
    "Commander","Looker","Rage","Shocked","Riley","Bucko","Frosty","Bubble","Fire","Honey","Exhausted",
    "Brave","Hasty","Stubborn","Cool","Rad","Bumble","Rascal","Bomber","Basic"
}
local B2I = {} for i, v in ipairs(Bees) do B2I[v] = i end
local Th = {Bg=Color3.fromRGB(18,19,22), Hd=Color3.fromRGB(24,26,30), Cd=Color3.fromRGB(27,29,34), Br=Color3.fromRGB(48,51,60), Tm=Color3.fromRGB(235,238,245), Td=Color3.fromRGB(135,140,152), Ok=Color3.fromRGB(42,135,85), No=Color3.fromRGB(185,55,55)}
local function BeeCol(n)
    if n == "SKIP" then return Th.Cd end
    if n == "Fuzzy" or n == "Tadpole" or n == "Buoyant" or n == "Vector" or n == "Spicy" or n == "Precise" then return Color3.fromRGB(95,62,148) end
    if n == "Music" or n == "Baby" or n == "Carpenter" or n == "Shy" or n == "Ninja" or n == "Demon" or n == "Diamond" or n == "Lion" then return Color3.fromRGB(42,125,130) end
    if n == "Commander" or n == "Looker" or n == "Rage" or n == "Shocked" or n == "Riley" or n == "Bucko" or n == "Frosty" or n == "Bubble" or n == "Fire" or n == "Honey" or n == "Exhausted" then return Color3.fromRGB(138,108,38) end
    return Color3.fromRGB(68,74,88)
end
local Plan, St, Btns = {}, {Run=false, Gift=false, Roll=0, Brush=2}, {}
for c = 1, 5 do Plan[c], Btns[c] = {}, {} for r = 1, 10 do Plan[c][r] = 1 end end
local function Mk(cls, pr, props) local o = Instance.new(cls, pr) for k, v in pairs(props) do o[k] = v end return o end
local function Strk(o) return Mk("UIStroke", o, {Color=Th.Br, Thickness=1, ApplyStrokeMode=Enum.ApplyStrokeMode.Border}) end
local function Hive() for _, h in ipairs(workspace.Honeycombs:GetChildren()) do if h:FindFirstChild("Owner") and h.Owner.Value == LP then return h end end end
local function Cell(h, c, r) local cl = h and h:FindFirstChild("Cells") and h.Cells:FindFirstChild("C"..c..","..r) return cl and cl:FindFirstChild("CellType") and cl.CellType.Value or "Empty", cl and cl:FindFirstChild("Gifted") and cl.Gifted.Value or false end
if CG:FindFirstChild("HiveClonerUI") then CG.HiveClonerUI:Destroy() end
local Gui = Mk("ScreenGui", CG, {Name="HiveClonerUI"})
local Main = Mk("Frame", Gui, {Size=UDim2.new(0,440,0,545), Position=UDim2.new(0.5,-220,0.5,-272), BackgroundColor3=Th.Bg, Active=true, Draggable=true})
Mk("UICorner", Main, {CornerRadius=UDim.new(0,6)}) Strk(Main)
local Hd = Mk("Frame", Main, {Size=UDim2.new(1,0,0,32), BackgroundColor3=Th.Hd}) Mk("UICorner", Hd, {CornerRadius=UDim.new(0,6)})
Mk("TextLabel", Hd, {Size=UDim2.new(1,-40,1,0), Position=UDim2.new(0,12,0,0), BackgroundTransparency=1, Text="Atlas BSS  |  Hive Builder", TextColor3=Th.Tm, Font=Enum.Font.GothamBold, TextSize=13, TextXAlignment=Enum.TextXAlignment.Left})
local XBtn = Mk("TextButton", Hd, {Size=UDim2.new(0,24,0,24), Position=UDim2.new(1,-28,0,4), BackgroundColor3=Th.Cd, Text="X", TextColor3=Th.Td, Font=Enum.Font.GothamBold, TextSize=12})
Mk("UICorner", XBtn, {CornerRadius=UDim.new(0,4)}) Strk(XBtn) XBtn.MouseButton1Click:Connect(function() St.Run = false Gui:Destroy() end)
local StBox = Mk("Frame", Main, {Size=UDim2.new(1,-20,0,26), Position=UDim2.new(0,10,0,38), BackgroundColor3=Th.Hd}) Mk("UICorner", StBox, {CornerRadius=UDim.new(0,4)}) Strk(StBox)
local StLbl = Mk("TextLabel", StBox, {Size=UDim2.new(1,-12,1,0), Position=UDim2.new(0,8,0,0), BackgroundTransparency=1, Text="Выбери кисть и закрась клетки улья  |  Желе: 0", TextColor3=Th.Td, Font=Enum.Font.Gotham, TextSize=11, TextXAlignment=Enum.TextXAlignment.Left})
local BrBtn = Mk("TextButton", Main, {Size=UDim2.new(0.49,-12,0,26), Position=UDim2.new(0,10,0,70), BackgroundColor3=BeeCol("Fuzzy"), Text="Кисть: Fuzzy  [Выбрать]", TextColor3=Th.Tm, Font=Enum.Font.GothamSemibold, TextSize=11})
Mk("UICorner", BrBtn, {CornerRadius=UDim.new(0,4)}) Strk(BrBtn)
local GfBtn = Mk("TextButton", Main, {Size=UDim2.new(0.51,-12,0,26), Position=UDim2.new(0.49,2,0,70), BackgroundColor3=Th.Cd, Text="Только Gifted: ВЫКЛ", TextColor3=Th.Td, Font=Enum.Font.GothamSemibold, TextSize=11})
Mk("UICorner", GfBtn, {CornerRadius=UDim.new(0,4)}) Strk(GfBtn)
GfBtn.MouseButton1Click:Connect(function() St.Gift = not St.Gift GfBtn.Text = "Только Gifted: "..(St.Gift and "ВКЛ" or "ВЫКЛ") GfBtn.TextColor3 = St.Gift and Color3.fromRGB(240,210,95) or Th.Td GfBtn.BackgroundColor3 = St.Gift and Color3.fromRGB(55,48,28) or Th.Cd end)
local Grid = Mk("Frame", Main, {Size=UDim2.new(1,-20,0,315), Position=UDim2.new(0,10,0,102), BackgroundTransparency=1})
local function Upd(c, r) local b, n = Btns[c][r], Bees[Plan[c][r]] or "SKIP" b.Text = n b.BackgroundColor3 = BeeCol(n) b.TextColor3 = n=="SKIP" and Th.Td or Th.Tm end
local function RefAll() for c = 1, 5 do for r = 1, 10 do Upd(c, r) end end end
for vr = 1, 10 do local ar = 11 - vr for c = 1, 5 do
    local b = Mk("TextButton", Grid, {Size=UDim2.new(0.192,0,0.091,0), Position=UDim2.new((c-1)*0.202,0,(vr-1)*0.1,0), Font=Enum.Font.GothamSemibold, TextSize=11})
    Mk("UICorner", b, {CornerRadius=UDim.new(0,4)}) Strk(b) Btns[c][ar] = b Upd(c, ar)
    b.MouseButton1Click:Connect(function() Plan[c][ar] = St.Brush Upd(c, ar) end)
    b.MouseButton2Click:Connect(function() Plan[c][ar] = 1 Upd(c, ar) end)
end end
local Picker = Mk("Frame", Main, {Size=UDim2.new(1,-20,0,315), Position=UDim2.new(0,10,0,102), BackgroundColor3=Th.Bg, Visible=false, ZIndex=10})
Mk("UICorner", Picker, {CornerRadius=UDim.new(0,6)}) Strk(Picker)
for idx, bName in ipairs(Bees) do
    local col, row = (idx - 1) % 5, math.floor((idx - 1) / 5)
    local pb = Mk("TextButton", Picker, {Size=UDim2.new(0.188,0,0.125,0), Position=UDim2.new(0.015 + col*0.196,0,0.02 + row*0.138,0), BackgroundColor3=BeeCol(bName), Text=bName, TextColor3=bName=="SKIP" and Th.Td or Th.Tm, Font=Enum.Font.GothamSemibold, TextSize=11, ZIndex=11})
    Mk("UICorner", pb, {CornerRadius=UDim.new(0,4)}) Strk(pb)
    pb.MouseButton1Click:Connect(function()
        St.Brush = idx
        BrBtn.Text = "Кисть: "..bName.."  [Выбрать]"
        BrBtn.BackgroundColor3 = BeeCol(bName)
        Picker.Visible = false
    end)
end
BrBtn.MouseButton1Click:Connect(function() Picker.Visible = not Picker.Visible end)
local Box = Mk("TextBox", Main, {Size=UDim2.new(1,-20,0,26), Position=UDim2.new(0,10,0,425), BackgroundColor3=Th.Hd, PlaceholderText="Вставь код хайва сюда или нажми «Копировать код»...", PlaceholderColor3=Th.Td, Text="", TextColor3=Th.Tm, Font=Enum.Font.Code, TextSize=11, ClearTextOnFocus=false})
Mk("UICorner", Box, {CornerRadius=UDim.new(0,4)}) Strk(Box)
local function MBtn(txt, x, y, w, h, bg, tc) local b = Mk("TextButton", Main, {Size=UDim2.new(w,0,0,h), Position=UDim2.new(x,0,0,y), BackgroundColor3=bg, Text=txt, TextColor3=tc, Font=Enum.Font.GothamBold, TextSize=11}) Mk("UICorner", b, {CornerRadius=UDim.new(0,4)}) Strk(b) return b end
local ScBtn = MBtn("Считать улей", 0.022, 457, 0.305, 26, Th.Cd, Th.Tm)
ScBtn.MouseButton1Click:Connect(function() local h = Hive() if not h then StLbl.Text = "Ошибка: Сначала займи улей!" return end for c = 1, 5 do for r = 1, 10 do Plan[c][r] = B2I[Cell(h, c, r)] or 1 end end RefAll() StLbl.Text = "Улей считан (Event-пчёлы в SKIP)" end)
local ExBtn = MBtn("Копировать код", 0.347, 457, 0.305, 26, Th.Cd, Th.Tm)
ExBtn.MouseButton1Click:Connect(function() local t = {} for c = 1, 5 do t[c] = {} for r = 1, 10 do t[c][r] = Bees[Plan[c][r]] or "SKIP" end end local s = HS:JSONEncode(t) Box.Text = s if setclipboard then setclipboard(s) StLbl.Text = "Код скопирован в буфер" else StLbl.Text = "Код готов в поле выше" end end)
local ImBtn = MBtn("Загрузить код", 0.672, 457, 0.305, 26, Th.Cd, Th.Tm)
ImBtn.MouseButton1Click:Connect(function() local ok, d = pcall(function() return HS:JSONDecode(Box.Text) end) if not ok or type(d)~="table" then StLbl.Text = "Ошибка: Неверный код" return end for c = 1, 5 do local cd = d[c] or d[tostring(c)] for r = 1, 10 do Plan[c][r] = B2I[cd and (cd[r] or cd[tostring(r)]) or "SKIP"] or 1 end end RefAll() StLbl.Text = "Шаблон загружен в сетку" end)
local ClBtn = MBtn("Сброс (SKIP)", 0.022, 493, 0.305, 34, Th.Cd, Th.Td)
ClBtn.MouseButton1Click:Connect(function() for c = 1, 5 do for r = 1, 10 do Plan[c][r] = 1 end end RefAll() end)
local GoBtn = MBtn("Запустить постройку улья", 0.347, 493, 0.63, 34, Th.Ok, Th.Tm)
GoBtn.MouseButton1Click:Connect(function()
    Picker.Visible = false
    St.Run = not St.Run
    if not St.Run then GoBtn.Text = "Запустить постройку улья" GoBtn.BackgroundColor3 = Th.Ok return end
    GoBtn.Text = "Остановить" GoBtn.BackgroundColor3 = Th.No St.Roll = 0
    task.spawn(function()
        local h = Hive()
        if not h then StLbl.Text = "Ошибка: Сначала займи улей!" St.Run = false GoBtn.Text = "Запустить постройку улья" GoBtn.BackgroundColor3 = Th.Ok return end
        for r = 1, 10 do for c = 1, 5 do
            if not St.Run then break end
            local tgt = Bees[Plan[c][r]]
            if tgt and tgt ~= "SKIP" then
                while St.Run do
                    local cur, gf = Cell(h, c, r)
                    if cur == tgt and (not St.Gift or gf) then Plan[c][r] = 1 Upd(c, r) break end
                    StLbl.Text = string.format("Слот [%d,%d]: %s -> %s  |  Желе: %d", c, r, tostring(cur), tgt, St.Roll)
                    Ev:InvokeServer(c, r, "RoyalJelly", 1, false) St.Roll += 1 task.wait(0.15)
                end
            end
        end if not St.Run then break end end
        StLbl.Text = St.Run and ("Готово! Потрачено желе: "..St.Roll) or ("Остановлено  |  Желе: "..St.Roll)
        St.Run = false GoBtn.Text = "Запустить постройку улья" GoBtn.BackgroundColor3 = Th.Ok
    end)
end)
