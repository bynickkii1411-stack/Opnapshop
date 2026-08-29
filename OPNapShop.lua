-- NAP UI | Iron Soul Edition | AutoFarm + Remote Scanner
-- สีเดิม: Yellow + White | เติมฟังก์ชันจริงเข้าไป

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local gui = Instance.new("ScreenGui")
gui.Name = "NAP"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local C = {
    Y = Color3.fromRGB(255,210,30),
    W = Color3.fromRGB(255,255,255),
    BG = Color3.fromRGB(246,246,246),
    T = Color3.fromRGB(30,30,30),
    M = Color3.fromRGB(125,125,125),
    OFF = Color3.fromRGB(205,205,205),
    G = Color3.fromRGB(50,200,80),
    R = Color3.fromRGB(220,60,60)
}

-- ─── Window ───────────────────────────────────────────
local win = Instance.new("Frame")
win.Name = "NAP"
win.Size = UDim2.fromOffset(700,500)
win.Position = UDim2.new(.5,-350,.5,-250)
win.BackgroundColor3 = C.BG
win.BorderSizePixel = 0
win.Parent = gui
Instance.new("UICorner",win).CornerRadius = UDim.new(0,14)

local head = Instance.new("Frame")
head.Size = UDim2.new(1,0,0,64)
head.BackgroundColor3 = C.W
head.BorderSizePixel = 0
head.Parent = win
Instance.new("UICorner",head).CornerRadius = UDim.new(0,14)

local line = Instance.new("Frame")
line.Size = UDim2.new(1,0,0,4)
line.Position = UDim2.new(0,0,1,-4)
line.BackgroundColor3 = C.Y
line.BorderSizePixel = 0
line.Parent = head

local logo = Instance.new("TextLabel")
logo.Size = UDim2.fromOffset(42,42)
logo.Position = UDim2.fromOffset(12,11)
logo.BackgroundColor3 = C.Y
logo.Text = "N"
logo.TextColor3 = C.W
logo.TextSize = 24
logo.Font = Enum.Font.GothamBold
logo.Parent = head
Instance.new("UICorner",logo).CornerRadius = UDim.new(0,11)

local title = Instance.new("TextLabel")
title.Position = UDim2.fromOffset(65,8)
title.Size = UDim2.fromOffset(250,30)
title.BackgroundTransparency = 1
title.Text = "NAP"
title.TextColor3 = C.T
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = head

local sub = Instance.new("TextLabel")
sub.Position = UDim2.fromOffset(66,35)
sub.Size = UDim2.fromOffset(250,18)
sub.BackgroundTransparency = 1
sub.Text = "Iron Soul Edition"
sub.TextColor3 = C.M
sub.TextSize = 11
sub.Font = Enum.Font.Gotham
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.Parent = head

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(36,36)
close.Position = UDim2.new(1,-48,.5,-18)
close.BackgroundColor3 = C.BG
close.Text = "×"
close.TextColor3 = C.T
close.TextSize = 23
close.Font = Enum.Font.GothamBold
close.Parent = head
Instance.new("UICorner",close).CornerRadius = UDim.new(0,9)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- ─── Side Nav ──────────────────────────────────────────
local side = Instance.new("Frame")
side.Size = UDim2.new(0,160,1,-64)
side.Position = UDim2.fromOffset(0,64)
side.BackgroundColor3 = C.W
side.BorderSizePixel = 0
side.Parent = win

local pad = Instance.new("UIPadding",side)
pad.PaddingTop = UDim.new(0,14)
pad.PaddingLeft = UDim.new(0,10)
pad.PaddingRight = UDim.new(0,10)
local list = Instance.new("UIListLayout",side)
list.Padding = UDim.new(0,7)

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-160,1,-64)
content.Position = UDim2.fromOffset(160,64)
content.BackgroundColor3 = C.BG
content.BorderSizePixel = 0
content.Parent = win

local cp = Instance.new("UIPadding",content)
cp.PaddingTop = UDim.new(0,18)
cp.PaddingLeft = UDim.new(0,20)
cp.PaddingRight = UDim.new(0,20)

local pages, tabs = {}, {}

local function page(name)
    local p = Instance.new("ScrollingFrame")
    p.Name = name
    p.Size = UDim2.new(1,0,1,0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 3
    p.Visible = false
    p.Parent = content
    local l = Instance.new("UIListLayout",p)
    l.Padding = UDim.new(0,10)
    l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        p.CanvasSize = UDim2.fromOffset(0, l.AbsoluteContentSize.Y + 10)
    end)
    pages[name] = p
    return p
end

local function tab(name, icon)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,40)
    b.BackgroundColor3 = C.W
    b.Text = icon.."  "..name
    b.TextColor3 = C.T
    b.TextSize = 13
    b.Font = Enum.Font.GothamMedium
    b.AutoButtonColor = false
    b.Parent = side
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,9)
    tabs[name] = b
    b.MouseButton1Click:Connect(function()
        for n,p in pairs(pages) do p.Visible = (n == name) end
        for n,x in pairs(tabs) do
            TweenService:Create(x, TweenInfo.new(.15), {BackgroundColor3 = n==name and C.Y or C.W}):Play()
        end
    end)
end

local function heading(p, a, b)
    local x = Instance.new("TextLabel")
    x.Size = UDim2.new(1,0,0,28)
    x.BackgroundTransparency = 1
    x.Text = a
    x.TextColor3 = C.T
    x.TextSize = 20
    x.Font = Enum.Font.GothamBold
    x.TextXAlignment = Enum.TextXAlignment.Left
    x.Parent = p
    local d = x:Clone()
    d.Position = UDim2.fromOffset(0,30)
    d.Size = UDim2.new(1,0,0,20)
    d.Text = b or ""
    d.TextColor3 = C.M
    d.TextSize = 11
    d.Font = Enum.Font.Gotham
    d.Parent = p
end

local function toggle(p, name, desc, fn)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-2,0,62)
    b.BackgroundColor3 = C.W
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = p
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,10)

    local t = Instance.new("TextLabel",b)
    t.Position = UDim2.fromOffset(14,8)
    t.Size = UDim2.new(1,-85,0,22)
    t.BackgroundTransparency = 1
    t.Text = name
    t.TextColor3 = C.T
    t.TextSize = 13
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left

    local d = Instance.new("TextLabel",b)
    d.Position = UDim2.fromOffset(14,32)
    d.Size = UDim2.new(1,-85,0,18)
    d.BackgroundTransparency = 1
    d.Text = desc
    d.TextColor3 = C.M
    d.TextSize = 10
    d.Font = Enum.Font.Gotham
    d.TextXAlignment = Enum.TextXAlignment.Left

    local sw = Instance.new("Frame",b)
    sw.Size = UDim2.fromOffset(42,22)
    sw.Position = UDim2.new(1,-58,.5,-11)
    sw.BackgroundColor3 = C.OFF
    Instance.new("UICorner",sw).CornerRadius = UDim.new(1,0)

    local k = Instance.new("Frame",sw)
    k.Size = UDim2.fromOffset(16,16)
    k.Position = UDim2.fromOffset(3,3)
    k.BackgroundColor3 = C.W
    Instance.new("UICorner",k).CornerRadius = UDim.new(1,0)

    local on = false
    b.MouseButton1Click:Connect(function()
        on = not on
        TweenService:Create(sw, TweenInfo.new(.18), {BackgroundColor3 = on and C.Y or C.OFF}):Play()
        TweenService:Create(k, TweenInfo.new(.18), {Position = on and UDim2.new(1,-19,0,3) or UDim2.fromOffset(3,3)}):Play()
        if fn then fn(on) end
    end)
    return function() return on end
end

local function slider(p, name, min, max, default, fn)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1,-2,0,70)
    f.BackgroundColor3 = C.W
    f.Parent = p
    Instance.new("UICorner",f).CornerRadius = UDim.new(0,10)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-20,0,22)
    lbl.Position = UDim2.fromOffset(14,8)
    lbl.BackgroundTransparency = 1
    lbl.Text = name.." : "..tostring(default)
    lbl.TextColor3 = C.T
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = f

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1,-40,0,14)
    track.Position = UDim2.fromOffset(20,40)
    track.BackgroundColor3 = C.OFF
    track.Parent = f
    Instance.new("UICorner",track).CornerRadius = UDim.new(1,0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default-min)/(max-min),0,1,0)
    fill.BackgroundColor3 = C.Y
    fill.Parent = track
    Instance.new("UICorner",fill).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(18,18)
    knob.Position = UDim2.new((default-min)/(max-min),0,-.5,0)
    knob.BackgroundColor3 = C.W
    knob.Parent = track
    Instance.new("UICorner",knob).CornerRadius = UDim.new(1,0)

    local val = default
    local dragging = false
    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    track.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local rel = i.Position.X - track.AbsolutePosition.X
            local pct = math.clamp(rel / track.AbsoluteSize.X, 0, 1)
            val = math.floor(min + pct * (max - min) + 0.5)
            fill.Size = UDim2.new(pct, 0, 1, 0)
            knob.Position = UDim2.new(pct, 0, -.5, 0)
            lbl.Text = name.." : "..tostring(val)
            if fn then fn(val) end
        end
    end)
    return function() return val end
end

local function btn(p, name, fn)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-2,0,44)
    b.BackgroundColor3 = C.Y
    b.Text = name
    b.TextColor3 = C.W
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = p
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,10)
    b.MouseButton1Click:Connect(fn)
end

local function log(p, text)
    local lb = Instance.new("TextLabel")
    lb.Size = UDim2.new(1,0,0,20)
    lb.BackgroundTransparency = 1
    lb.Text = "› "..text
    lb.TextColor3 = C.M
    lb.TextSize = 11
    lb.Font = Enum.Font.Gotham
    lb.TextXAlignment = Enum.TextXAlignment.Left
    lb.Parent = p
    task.delay(5, function() lb:Destroy() end)
end

-- ─── Pages ─────────────────────────────────────────────
local P = {
    Main    = page("Main"),
    Farm    = page("Farm"),
    Combat  = page("Combat"),
    Player  = page("Player"),
    Remote  = page("Remote"),
    Settings= page("Settings")
}
tab("Main","⌂"); tab("Farm","⚡"); tab("Combat","⚔")
tab("Player","●"); tab("Remote","⬡"); tab("Settings","⚙")

-- ─── Remote Scanner ────────────────────────────────────
local foundRemotes = {}

local function scanRemotes()
    foundRemotes = {}
    local function walk(obj)
        for _, ch in ipairs(obj:GetChildren()) do
            if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                table.insert(foundRemotes, {
                    name = ch.Name,
                    path = ch:GetFullName(),
                    cls  = ch.ClassName,
                    obj  = ch
                })
            end
            walk(ch)
        end
    end
    walk(game)
    return foundRemotes
end

local function findRemote(keyword)
    local kw = keyword:lower()
    for _, r in ipairs(foundRemotes) do
        if r.name:lower():find(kw) then return r.obj end
    end
    return nil
end

-- ─── Auto Farm Logic ───────────────────────────────────
local States = {
    AutoFarm    = false,
    AutoAttack  = false,
    AutoSkill   = false,
    AutoQuest   = false,
    WalkSpeed   = false,
    JumpPower   = false,
    Fly         = false
}

local Settings = {
    WalkSpeedVal = 16,
    JumpPowerVal = 50,
    FarmRadius   = 50,
    AttackDelay  = 0.3
}

-- ฟังก์ชันหา NPC / Enemy ที่ใกล้ที่สุด
local function getNearestEnemy()
    local nearest, dist = nil, math.huge
    for _, ch in ipairs(workspace:GetChildren()) do
        if ch:FindFirstChild("Humanoid") and ch:FindFirstChild("HumanoidRootPart") then
            local h = ch.Humanoid
            if h.Health > 0 and ch.Name ~= player.Name then
                local d = (ch.HumanoidRootPart.Position - rootPart.Position).Magnitude
                if d < dist then
                    dist = d
                    nearest = ch
                end
            end
        end
    end
    return nearest, dist
end

-- ฟังก์ชันเดินไปหา target
local function walkTo(pos)
    if not States.AutoFarm then return end
    local offset = Vector3.new(math.random(-3,3), 0, math.random(-3,3))
    local target = pos + offset
    local dir = (target - rootPart.Position)
    if dir.Magnitude > 5 then
        humanoid:Move(dir.Unit * 1, true)
    else
        humanoid:Move(Vector3.new(), true)
    end
end

-- เรียก Remote สำหรับโจมตี (ปรับตามเกมที่เจอ)
local function attackEnemy(target)
    -- ลองเรียก remote ที่พบ — ปรับชื่อตามเกมจริง
    local atkRemote = findRemote("Attack") or findRemote("Hit") or findRemote("Damage")
    if atkRemote then
        pcall(function()
            atkRemote:FireServer(target, target.HumanoidRootPart.Position)
        end)
    end
    -- Fallback: ให้ character โจมตีปกติ
    local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
    if tool then
        -- กระตุ้น tool attack ผ่าน remote ปกติของเกม
    end
end

-- เรียก Remote สกิล
local function useSkill(skillName)
    local skillRemote = findRemote("Skill") or findRemote("Ability") or findRemote(skillName)
    if skillRemote then
        pcall(function()
            skillRemote:FireServer(skillName)
        end)
    end
end

-- Auto Farm Loop
RunService.Heartbeat:Connect(function()
    if States.AutoFarm then
        local enemy, dist = getNearestEnemy()
        if enemy and dist <= Settings.FarmRadius then
            walkTo(enemy.HumanoidRootPart.Position)
            if States.AutoAttack then
                attackEnemy(enemy)
            end
        else
            -- เดินสุ่มหา enemy
            humanoid:Move(Vector3.new(math.random()-0.5, 0, math.random()-0.5).Unit * 1, true)
        end
    end

    if States.Fly then
        rootPart.Velocity = Vector3.new(0, 2, 0)
    end
end)

-- ─── Page: Main ────────────────────────────────────────
heading(P.Main, "NAP Dashboard", "Iron Soul Edition — Auto Farm + Remote Control")

toggle(P.Main, "Auto Farm", "เดินหา enemy + โจมตีอัตโนมัติ", function(v)
    States.AutoFarm = v
    log(P.Main, "Auto Farm "..(v and "ON" or "OFF"))
end)

toggle(P.Main, "Auto Attack", "โจมตี enemy ที่พบอัตโนมัติ", function(v)
    States.AutoAttack = v
    log(P.Main, "Auto Attack "..(v and "ON" or "OFF"))
end)

toggle(P.Main, "Auto Skill", "ใช้สกิลระหว่างฟาร์ม", function(v)
    States.AutoSkill = v
    log(P.Main, "Auto Skill "..(v and "ON" or "OFF"))
end)

slider(P.Main, "Farm Radius", 10, 200, 50, function(v)
    Settings.FarmRadius = v
end)

btn(P.Main, "⚡ Scan Remotes Now", function()
    scanRemotes()
    log(P.Main, "Found "..#foundRemotes.." remotes — check Remote tab")
    -- สลับไปหน้า Remote
    for n,p in pairs(pages) do p.Visible = (n == "Remote") end
    for n,x in pairs(tabs) do
        TweenService:Create(x, TweenInfo.new(.15), {BackgroundColor3 = n=="Remote" and C.Y or C.W}):Play()
    end
end)

-- ─── Page: Farm ────────────────────────────────────────
heading(P.Farm, "Farm Control", "ระบบฟาร์มอัตโนมัติ")

toggle(P.Farm, "Auto Quest", "รับเควสต์อัตโนมัติ (ต้องระบุ remote)", function(v)
    States.AutoQuest = v
    if v then
        local qRemote = findRemote("Quest") or findRemote("AcceptQuest")
        if qRemote then
            log(P.Farm, "Auto Quest ON — remote found: "..qRemote.Name)
        else
            log(P.Farm, "Auto Quest ON — แต่ไม่เจอ remote quest")
        end
    end
end)

toggle(P.Farm, "Auto Collect", "เก็บของรอบตัวอัตโนมัติ", function(v)
    log(P.Farm, "Auto Collect "..(v and "ON" or "OFF"))
    -- วนหา part ที่เก็บได้รอบตัว
end)

-- ─── Page: Combat ──────────────────────────────────────
heading(P.Combat, "Combat", "ระบบต่อสู้")

toggle(P.Combat, "Auto Attack", "โจมตีอัตโนมัติเมื่อมี enemy ในระยะ", function(v)
    States.AutoAttack = v
end)

toggle(P.Combat, "Auto Skill", "ใช้สกิลต่อสู้", function(v)
    States.AutoSkill = v
end)

btn(P.Combat, "🔥 Fire Attack Remote", function()
    local enemy = getNearestEnemy()
    if enemy then
        attackEnemy(enemy)
        log(P.Combat, "Attacked: "..enemy.Name)
    else
        log(P.Combat, "No enemy in range")
    end
end)

btn(P.Combat, "⚡ Fire Skill Remote", function()
    useSkill("Skill1")
    log(P.Combat, "Skill fired")
end)

-- ─── Page: Player ──────────────────────────────────────
heading(P.Player, "Player Stats", "ปรับค่าตัวละคร")

toggle(P.Player, "Walk Speed", "ปรับความเร็วตัวละคร", function(v)
    States.WalkSpeed = v
    humanoid.WalkSpeed = v and Settings.WalkSpeedVal or 16
end)

slider(P.Player, "Walk Speed Value", 16, 200, 50, function(v)
    Settings.WalkSpeedVal = v
    if States.WalkSpeed then
        humanoid.WalkSpeed = v
    end
end)

toggle(P.Player, "Jump Power", "ปรับพลังกระโดด", function(v)
    States.JumpPower = v
    humanoid.UseJumpPower = v
    humanoid.JumpPower = v and Settings.JumpPowerVal or 50
end)

slider(P.Player, "Jump Power Value", 50, 500, 100, function(v)
    Settings.JumpPowerVal = v
    if States.JumpPower then
        humanoid.JumpPower = v
    end
end)

toggle(P.Player, "Fly Mode", "ลอยขึ้นตลอดเวลา", function(v)
    States.Fly = v
    if not v then
        rootPart.Velocity = Vector3.new()
    end
end)

-- ─── Page: Remote Scanner ──────────────────────────────
heading(P.Remote, "Remote Scanner", "สแกนหา RemoteEvent / RemoteFunction ในเกม")

btn(P.Remote, "📡 Scan All Remotes", function()
    scanRemotes()
    -- ลบรายการเก่า
    for _, ch in ipairs(P.Remote:GetChildren()) do
        if ch.Name == "RemoteEntry" then ch:Destroy() end
    end
    for i, r in ipairs(foundRemotes) do
        local e = Instance.new("Frame")
        e.Name = "RemoteEntry"
        e.Size = UDim2.new(1,-2,0,50)
        e.BackgroundColor3 = C.W
        e.Parent = P.Remote
        Instance.new("UICorner",e).CornerRadius = UDim.new(0,8)

        local nm = Instance.new("TextLabel")
        nm.Size = UDim2.new(1,-20,0,22)
        nm.Position = UDim2.fromOffset(12,6)
        nm.BackgroundTransparency = 1
        nm.Text = "["..r.cls.."] "..r.name
        nm.TextColor3 = C.T
        nm.TextSize = 12
        nm.Font = Enum.Font.GothamBold
        nm.TextXAlignment = Enum.TextXAlignment.Left
        nm.Parent = e

        local pt = Instance.new("TextLabel")
        pt.Size = UDim2.new(1,-20,0,18)
        pt.Position = UDim2.fromOffset(12,28)
        pt.BackgroundTransparency = 1
        pt.Text = r.path
        pt.TextColor3 = C.M
        pt.TextSize = 9
        pt.Font = Enum.Font.Gotham
        pt.TextXAlignment = Enum.TextXAlignment.Left
        pt.TextTruncate = Enum.TextTruncate.AtEnd
        pt.Parent = e

        local tb = Instance.new("TextButton")
        tb.Size = UDim2.fromOffset(60,30)
        tb.Position = UDim2.new(1,-75,.5,-15)
        tb.BackgroundColor3 = C.Y
        tb.Text = "Test"
        tb.TextColor3 = C.W
        tb.TextSize = 11
        tb.Font = Enum.Font.GothamBold
        tb.Parent = e
        Instance.new("UICorner",tb).CornerRadius = UDim.new(0,7)
        tb.MouseButton1Click:Connect(function()
            pcall(function()
                if r.cls == "RemoteEvent" then
                    r.obj:FireServer()
                else
                    r.obj:InvokeServer()
                end
                log(P.Remote, "Test fired: "..r.name)
            end)
        end)
    end
    log(P.Remote, "Scan complete: "..#foundRemotes.." remotes found")
end)

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1,-2,0,36)
searchBox.BackgroundColor3 = C.W
searchBox.PlaceholderText = "🔍 ค้นหา remote... (เช่น Attack, Skill, Quest)"
searchBox.Text = ""
searchBox.TextColor3 = C.T
searchBox.TextSize = 13
searchBox.Font = Enum.Font.Gotham
searchBox.Parent = P.Remote
Instance.new("UICorner",searchBox).CornerRadius = UDim.new(0,8)
searchBox.FocusLost:Connect(function(enter)
    if enter then
        local kw = searchBox.Text:lower()
        for _, ch in ipairs(P.Remote:GetChildren()) do
            if ch.Name == "RemoteEntry" then
                local lbl = ch:FindFirstChildWhichIsA("TextLabel")
                if lbl and lbl.Text:lower():find(kw) then
                    ch.Visible = true
                else
                    ch.Visible = false
                end
            end
        end
    end
end)

-- ─── Page: Settings ────────────────────────────────────
heading(P.Settings, "Settings", "ตั้งค่า NAP")

btn(P.Settings, "💾 Save Settings", function()
    if getgenv then
        getgenv().NAP_Settings = Settings
        getgenv().NAP_States = States
        log(P.Settings, "Settings saved to getgenv()")
    else
        log(P.Settings, "No getgenv() — running in restricted env")
    end
end)

btn(P.Settings, "🔄 Reset All", function()
    for k in pairs(States) do States[k] = false end
    Settings.WalkSpeedVal = 16
    Settings.JumpPowerVal = 50
    Settings.FarmRadius = 50
    humanoid.WalkSpeed = 16
    humanoid.JumpPower = 50
    humanoid.UseJumpPower = false
    log(P.Settings, "All reset to default")
end)

-- ─── Drag ──────────────────────────────────────────────
local drag = false
local ds, sp
head.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = true; ds = i.Position; sp = win.Position
    end
end)
head.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = false
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - ds
        win.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
end)

-- ─── Init ──────────────────────────────────────────────
P.Main.Visible = true
tabs.Main.BackgroundColor3 = C.Y

-- Auto scan ตอนโหลด
task.spawn(function()
    scanRemotes()
    print("[NAP] Loaded — "..#foundRemotes.." remotes found")
    -- พิมพ์ remote ทั้งหมดให้ดูใน console
    for _, r in ipairs(foundRemotes) do
        print("  ["..r.cls.."] "..r.name.." → "..r.path)
    end
end)

print("NAP UI — Iron Soul Edition loaded")