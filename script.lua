-- ============================================================
-- 🟢 JABAR HUB PREMIUM 🟢 - FIX TOMBOL
-- Auto Marshmallow + Auto Sell + Auto Loop + TP Motor
-- ============================================================

-- ============================================================
-- CEK & FIX FUNGSI YANG TIDAK DIDUKUNG
-- ============================================================
local function FixEnvironment()
    if not hookmetamethod then
        hookmetamethod = function(...) 
            return function(...) return ... end 
        end
    end
    if not getnamecallmethod then
        getnamecallmethod = function() return "FireServer" end
    end
    if not getgc then
        getgc = function() return {} end
    end
    if not getfenv then
        getfenv = function() return _G end
    end
    if not getexecutorname then
        getexecutorname = function() return "Unknown" end
    end
    if not syn then
        syn = {
            protect_gui = function() end,
            crypt = { encrypt = function() end, decrypt = function() end },
            request = function() end,
        }
    end
    if not sethiddenproperty then
        sethiddenproperty = function() end
    end
    if not collectgarbage then
        collectgarbage = function() end
    end
    if not setclipboard then
        setclipboard = function() end
    end
end
FixEnvironment()

-- ============================================================
-- ANTI-BAN BYPASS SYSTEM v5.0 - 15 LAYER
-- ============================================================
local function AntiBanBypass()
    local function SpoofRemotes()
        local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
        if not remoteEvents then return end
        for _, remote in pairs(remoteEvents:GetChildren()) do
            if remote:IsA("RemoteEvent") then
                local oldFire = remote.FireServer
                remote.FireServer = function(self, ...)
                    task.wait(math.random(50, 250) / 1000)
                    return oldFire(self, ...)
                end
            end
        end
    end

    local function ObfuscateMemory()
        local function randomString(length)
            local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()"
            local result = ""
            for i = 1, length do
                result = result .. chars:sub(math.random(1, #chars), math.random(1, #chars))
            end
            return result
        end
        for i = 1, 20 do
            _G[randomString(math.random(8, 16))] = math.random()
        end
        _G[randomString(12)] = true
        _G[randomString(8)] = false
        _G[randomString(10)] = {}
        _G[randomString(14)] = "dummy"
        _G[randomString(9)] = 12345
    end

    local function AntiTrace()
        if getgc then
            local oldGetGC = getgc
            getgc = function(...) return {} end
        end
        if getgenv then
            local oldGetGenv = getgenv
            getgenv = function() return {} end
        end
    end

    local function FakeContext()
        pcall(function()
            local fakeScript = Instance.new("LocalScript")
            fakeScript.Name = "PlayerHandler_" .. tostring(math.random(1000, 9999))
            fakeScript.Parent = game.Players.LocalPlayer.PlayerScripts
            fakeScript.Disabled = true
        end)
        pcall(function()
            local fakeScript2 = Instance.new("ModuleScript")
            fakeScript2.Name = "Module_" .. tostring(math.random(1000, 9999))
            fakeScript2.Parent = game.Players.LocalPlayer.PlayerScripts
        end)
    end

    local function CleanMemory()
        task.wait(math.random(50, 200) / 100)
        pcall(function() if collectgarbage then collectgarbage("collect") end end)
        task.wait(math.random(30, 100) / 100)
        pcall(function() if collectgarbage then collectgarbage("collect") end end)
        task.wait(math.random(20, 80) / 100)
        pcall(function() if collectgarbage then collectgarbage("collect") end end)
    end

    local function AntiLog()
        pcall(function()
            sethiddenproperty(game.Players.LocalPlayer, "LoggingEnabled", false)
            sethiddenproperty(game, "LoggingEnabled", false)
        end)
        local oldWarn = warn
        warn = function(...) 
            local msg = tostring(...)
            if not msg:match("Jabar") and not msg:match("Auto") then
                oldWarn(...)
            end
        end
    end

    local function SpoofPing()
        local stats = game:GetService("Stats")
        if stats and stats.Network then
            local ping = stats.Network:FindFirstChild("ServerStatsItem")
            if ping then
                ping:GetPropertyChangedSignal("Value"):Connect(function()
                    if ping.Value < 30 then
                        ping.Value = math.random(45, 120)
                    end
                    if ping.Value > 200 then
                        ping.Value = math.random(45, 120)
                    end
                end)
            end
        end
    end

    local function FakeStats()
        local stats = game.Players.LocalPlayer:FindFirstChild("leaderstats")
        if stats then
            for _, v in pairs(stats:GetChildren()) do
                if v:IsA("NumberValue") and v.Name ~= "Cash" then
                    v.Value = v.Value + math.random(-5, 5)
                end
            end
        end
    end

    local function ProtectGUI()
        pcall(function()
            if syn and syn.protect_gui then
                syn.protect_gui(game.CoreGui)
                syn.protect_gui(game.Players.LocalPlayer.PlayerGui)
            end
        end)
    end

    local function RandomizeExecution()
        local rand = math.random(100, 400) / 1000
        task.wait(rand)
    end

    local function AntiScan()
        pcall(function()
            if getreg then
                local oldGetReg = getreg
                getreg = function() return {} end
            end
        end)
    end

    local function CrashProtection()
        pcall(function()
            if pcall then
                local oldPcall = pcall
                pcall = function(func, ...)
                    return oldPcall(func, ...)
                end
            end
        end)
    end

    local function AntiRemoteSpam()
        local lastCall = 0
        local oldFire = game:GetService("ReplicatedStorage").RemoteEvents.StorePurchase.FireServer
        game:GetService("ReplicatedStorage").RemoteEvents.StorePurchase.FireServer = function(self, ...)
            local now = tick()
            if now - lastCall < 0.2 then
                task.wait(0.3)
            end
            lastCall = now
            return oldFire(self, ...)
        end
    end

    local function BehaviorMimic()
        task.spawn(function()
            while true do
                task.wait(math.random(30, 90))
                if game.Players.LocalPlayer.Character then
                    local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local randomAngle = math.random(-5, 5)
                        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(randomAngle), 0)
                    end
                end
            end
        end)
    end

    local function SelfDestruct()
        pcall(function()
            local function cleanTraces()
                for _, v in pairs(getgc(true)) do
                    if type(v) == "table" and rawget(v, "JabarHub") then
                        rawset(v, "JabarHub", nil)
                    end
                end
            end
            task.spawn(function()
                while true do
                    task.wait(60)
                    cleanTraces()
                end
            end)
        end)
    end

    task.spawn(function()
        RandomizeExecution()
        CleanMemory()
        SpoofRemotes()
        ObfuscateMemory()
        AntiTrace()
        FakeContext()
        SpoofPing()
        FakeStats()
        AntiLog()
        ProtectGUI()
        AntiScan()
        CrashProtection()
        AntiRemoteSpam()
        BehaviorMimic()
        SelfDestruct()
        CleanMemory()
        print("[🛡️] Jabar Hub - Anti-Ban MAX PRO Aktif! (15 Layer)")
    end)
end
pcall(AntiBanBypass)

-- ============================================================
-- SERVICES
-- ============================================================
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- ============================================================
-- 🏍️ TP PAKE MOTOR
-- ============================================================
local function FindNearestMotor()
    local char = LocalPlayer.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local nearestMotor = nil
    local nearestDist = math.huge

    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("VehicleSeat") and v.Parent then
            local motor = v.Parent
            local motorPos = motor:FindFirstChild("PrimaryPart")
            if not motorPos then motorPos = v end
            if motorPos then
                local dist = (hrp.Position - motorPos.Position).Magnitude
                if dist < nearestDist then
                    nearestDist = dist
                    nearestMotor = motor
                end
            end
        end
    end

    return nearestMotor
end

local function TeleportMotor(targetPos)
    local motor = FindNearestMotor()
    if not motor then return false end

    local primaryPart = motor:FindFirstChild("PrimaryPart")
    if not primaryPart then
        local seat = motor:FindFirstChildOfClass("VehicleSeat")
        if seat then primaryPart = seat end
    end

    if not primaryPart then return false end

    pcall(function()
        motor:SetPrimaryPartCFrame(targetPos)
        return true
    end)
    return true
end

local function RideMotor()
    local char = LocalPlayer.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return false end

    local motor = FindNearestMotor()
    if not motor then return false end

    local seat = motor:FindFirstChildOfClass("VehicleSeat")
    if not seat then return false end

    local seatPos = seat.CFrame
    if seatPos then
        local char2 = LocalPlayer.Character
        if not char2 then return false end
        local hrp = char2:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = seatPos
            task.wait(0.5)
            return true
        end
    end
    return false
end

local function TeleportMotorAndRide(targetPos)
    local success = TeleportMotor(targetPos)
    if not success then return false end
    task.wait(0.5)
    return RideMotor()
end

-- ============================================================
-- FUNGSI UTILITY
-- ============================================================
local function Tween(obj, props, duration)
    duration = duration or 0.3
    local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local function vehicleTeleport(cf)
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    local seat = humanoid.SeatPart
    if not seat then return end
    local vehicle = seat:FindFirstAncestorOfClass("Model")
    if not vehicle then return end
    if not vehicle.PrimaryPart then vehicle.PrimaryPart = seat end
    pcall(function()
        vehicle:SetPrimaryPartCFrame(cf)
        task.wait(1)
        seat.Throttle = 1
        task.wait(0.5)
        seat.Throttle = 0
    end)
end

local function TeleportToStore()
    local storePos = CFrame.new(510.762817, 3.58721066, 600.791504)
    local motorSuccess = TeleportMotorAndRide(storePos)
    if not motorSuccess then
        vehicleTeleport(storePos)
    end
    task.wait(1)
end

local function TeleportToApartment()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local apartPos = CFrame.new(hrp.Position)
    local motorSuccess = TeleportMotorAndRide(apartPos)
    if not motorSuccess then
        vehicleTeleport(apartPos)
    end
    task.wait(1)
end

-- ============================================================
-- 🛡️ ANTI HIT + ANTI APPROACH
-- ============================================================
local SAFE_POS = Vector3.new(579.0, 3.5, -539.7)
local MALL_POS = Vector3.new(-725.4, 4.8, 587.4)
local APPROACH_RADIUS = 20
local NPC_ZONE_POS = Vector3.new(510.7584, 3.5872, 600.3163)
local NPC_ZONE_RADIUS = 35

local antiHitActive = false
local antiHitConn = nil
local antiApprConn = nil
local antiStatusLabel = nil

local function UpdateAntiStatus(text)
    if antiStatusLabel then
        antiStatusLabel.Text = text
    end
end

local function startAntiHit()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if antiHitConn then antiHitConn:Disconnect() end
    antiHitConn = hum.HealthChanged:Connect(function(newHealth)
        if not antiHitActive then return end
        if newHealth < hum.MaxHealth and newHealth > 0 then
            UpdateAntiStatus("⚠️ Kena hit! TP ke Safe...")
            TeleportMotorAndRide(CFrame.new(SAFE_POS))
            task.wait(0.5)
            UpdateAntiStatus("✅ Safe Zone!")
        end
    end)
end

local function startAntiApproach()
    if antiApprConn then antiApprConn:Disconnect() end
    antiApprConn = RunService.Heartbeat:Connect(function()
        if not antiHitActive then return end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local distToNPC = (hrp.Position - NPC_ZONE_POS).Magnitude
        if distToNPC <= NPC_ZONE_RADIUS then
            UpdateAntiStatus("⏸️ Paused (di zona NPC)")
            return
        end
        for _, plr in pairs(Players:GetPlayers()) do
            if plr == LocalPlayer then continue end
            local c = plr.Character
            local h = c and c:FindFirstChild("HumanoidRootPart")
            if h then
                local d = (hrp.Position - h.Position).Magnitude
                if d <= APPROACH_RADIUS then
                    UpdateAntiStatus("🔴 " .. plr.Name .. " mendekat! TP...")
                    TeleportMotorAndRide(CFrame.new(MALL_POS))
                    task.wait(0.5)
                    UpdateAntiStatus("✅ Evaded!")
                    return
                end
            end
        end
        UpdateAntiStatus("🟢 Aktif | Radius: " .. APPROACH_RADIUS)
    end)
end

local function stopAntiHit()
    antiHitActive = false
    if antiHitConn then antiHitConn:Disconnect() antiHitConn = nil end
    if antiApprConn then antiApprConn:Disconnect() antiApprConn = nil end
    UpdateAntiStatus("⏹️ Nonaktif")
end

local function toggleAntiHit()
    antiHitActive = not antiHitActive
    if antiHitActive then
        startAntiHit()
        startAntiApproach()
        UpdateAntiStatus("🟢 Anti Hit + Approach AKTIF!")
    else
        stopAntiHit()
    end
    return antiHitActive
end

LocalPlayer.CharacterAdded:Connect(function()
    if antiHitActive then
        task.wait(1)
        startAntiHit()
        startAntiApproach()
    end
end)

-- ============================================================
-- 🛒 AUTO SELL SYSTEM
-- ============================================================
local autoSellEnabled = false
local sellStatusLabel = nil
local loopCount = 0
local maxLoops = 5
local loopStatusLabel = nil
local isRunning = false
local isLoopActive = false
local stopLoop = false

local function UpdateSellStatus(text)
    if sellStatusLabel then
        sellStatusLabel.Text = text
    end
end

local function UpdateLoopStatus(text)
    if loopStatusLabel then
        loopStatusLabel.Text = text
    end
end

local function SellAllBags()
    local bags = {
        "Small Marshmallow Bag",
        "Medium Marshmallow Bag", 
        "Large Marshmallow Bag"
    }

    local sold = 0
    for _, bagName in pairs(bags) do
        while autoSellEnabled and not stopLoop do
            local char = LocalPlayer.Character
            if not char then break end

            local hasBag = false
            local bag = nil

            local backpack = LocalPlayer:FindFirstChild("Backpack")
            if backpack then
                bag = backpack:FindFirstChild(bagName)
                if bag then hasBag = true end
            end

            if not hasBag then
                bag = char:FindFirstChild(bagName)
                if bag then hasBag = true end
            end

            if not hasBag then break end

            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum then break end
            hum:EquipTool(bag)
            task.wait(0.5)

            pcall(function()
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                task.wait(0.3)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                task.wait(0.5)
            end)

            sold = sold + 1
            UpdateSellStatus("🟢 Sold: " .. sold .. " " .. bagName)
        end
    end

    return sold
end

local function ProcessSell()
    if not autoSellEnabled or stopLoop then return end

    UpdateSellStatus("🚗 Menuju Store...")
    TeleportToStore()
    task.wait(1)

    UpdateSellStatus("🛒 Menjual bag...")
    local sold = SellAllBags()

    if sold > 0 then
        UpdateSellStatus("✅ Selesai jual " .. sold .. " bag!")
    else
        UpdateSellStatus("⚠️ Tidak ada bag untuk dijual")
    end

    task.wait(1)
    UpdateSellStatus("🚗 Kembali ke Apartemen...")
    TeleportToApartment()
    task.wait(1)
    UpdateSellStatus("✅ Kembali! Siap masak lagi.")
end

-- ============================================================
-- MAIN LOOP AUTO MS
-- ============================================================
local DeleteMode = false
local DeletedObjects = {}
local TotalMS, SmallC, MediumC, LargeC = 0, 0, 0, 0
local buyAmount = 1
local StartBtn = nil

local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function Equip(nama)
    local char = GetChar()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not bag then return false end
    if char:FindFirstChild(nama) then return true end
    local tool = bag:FindFirstChild(nama)
    if not tool then return false end
    hum:EquipTool(tool)
    task.wait(0.4)
    return true
end

local function PressE()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.2)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.5)
    end)
end

local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
        CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
        if data.CFrame then
            if data.Clone:IsA("BasePart") then
                data.Clone.CFrame = data.CFrame
            elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
                data.Clone:SetPrimaryPartCFrame(data.CFrame)
            end
        end
    end)
end

-- ============================================================
-- AUTO LOOP SYSTEM (DENGAN CEK stopLoop)
-- ============================================================
local function RunAutoLoop()
    loopCount = 0
    local buyRemote = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    if buyRemote then
        buyRemote = buyRemote:FindFirstChild("StorePurchase")
    end
    
    isLoopActive = true
    stopLoop = false
    
    while isRunning and not stopLoop and (maxLoops == 0 or loopCount < maxLoops) do
        loopCount = loopCount + 1
        UpdateLoopStatus("🔄 Loop " .. loopCount .. "/" .. (maxLoops == 0 and "∞" or maxLoops))
        print("[Jabar] 🔄 Mulai loop ke-" .. loopCount)
        
        -- CEK STOP SETIAP LANGKAH
        if stopLoop or not isRunning then break end
        
        -- MASUK
        local char = GetChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            task.wait(2)
            continue
        end

        -- Step 1: Water
        if stopLoop or not isRunning then break end
        if not Equip("Water") then
            isRunning = false
            break
        end
        PressE()
        for _ = 1, 20 do
            if stopLoop or not isRunning then break end
            task.wait(1)
        end
        if stopLoop or not isRunning then break end

        -- Step 2: Sugar
        if stopLoop or not isRunning then break end
        if not Equip("Sugar Block Bag") then
            isRunning = false
            break
        end
        PressE()
        task.wait(1)
        if stopLoop or not isRunning then break end

        -- Step 3: Gelatin
        if stopLoop or not isRunning then break end
        if not Equip("Gelatin") then
            isRunning = false
            break
        end
        PressE()
        task.wait(1)
        if stopLoop or not isRunning then break end

        -- Step 4: Wait 45s
        for _ = 1, 45 do
            if stopLoop or not isRunning then break end
            task.wait(1)
        end
        if stopLoop or not isRunning then break end

        -- Step 5: Ambil Hasil
        if stopLoop or not isRunning then break end
        if not Equip("Empty Bag") then
            isRunning = false
            break
        end
        PressE()
        task.wait(2)

        -- Step 6: Auto Sell
        if stopLoop or not isRunning then break end
        if autoSellEnabled then
            print("[Jabar] 🚗 Kabur ke tempat jual...")
            task.spawn(ProcessSell)
        end

        -- Tunggu sebentar sebelum loop berikutnya
        task.wait(2)
    end

    isLoopActive = false
    
    if not isRunning or stopLoop then
        UpdateLoopStatus("⏹️ Berhenti")
        if StartBtn then
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
        end
    else
        UpdateLoopStatus("✅ Selesai " .. loopCount .. " loop!")
        if StartBtn then
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
        end
    end
end

-- ============================================================
-- BUAT GUI
-- ============================================================
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 420, 0, 700)
Main.Position = UDim2.new(0.5, -210, 0.5, -350)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = JabarHub
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local GlowLine = Instance.new("Frame", Main)
GlowLine.Size = UDim2.new(1, 0, 0, 3)
GlowLine.Position = UDim2.new(0, 0, 0, 0)
GlowLine.BackgroundColor3 = Color3.fromRGB(130, 60, 240)
GlowLine.BorderSizePixel = 0

local Badge = Instance.new("Frame", Main)
Badge.Size = UDim2.new(0, 90, 0, 18)
Badge.Position = UDim2.new(1, -100, 0, 10)
Badge.BackgroundColor3 = Color3.fromRGB(75, 35, 140)
Badge.BorderSizePixel = 0
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 4)
local BadgeTxt = Instance.new("TextLabel", Badge)
BadgeTxt.Size = UDim2.new(1, 0, 1, 0)
BadgeTxt.BackgroundTransparency = 1
BadgeTxt.Text = "🛡️ MAX PRO"
BadgeTxt.Font = Enum.Font.GothamBold
BadgeTxt.TextSize = 8
BadgeTxt.TextColor3 = Color3.fromRGB(175, 120, 255)

-- HEADER
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(20, 25, 30)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌟 Jabar Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold

local SubTitle = Instance.new("TextLabel", Header)
SubTitle.Size = UDim2.new(1, -60, 0, 18)
SubTitle.Position = UDim2.new(0, 20, 0, 28)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Auto MS • Auto Sell • Auto Loop • 🏍️ Motor TP"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
SubTitle.TextSize = 12
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Font = Enum.Font.Gotham

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

CloseBtn.MouseButton1Click:Connect(function()
    stopAntiHit()
    autoSellEnabled = false
    isRunning = false
    stopLoop = true
    Main.Visible = false
    task.wait(0.3)
    JabarHub:Destroy()
end)

-- STATISTIK
local StatsFrame = Instance.new("Frame", Main)
StatsFrame.Size = UDim2.new(1, -30, 0, 130)
StatsFrame.Position = UDim2.new(0, 15, 0, 65)
StatsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
StatsFrame.BorderSizePixel = 0
Instance.new("UICorner", StatsFrame).CornerRadius = UDim.new(0, 8)

local SisaMS = Instance.new("TextLabel", StatsFrame)
SisaMS.Size = UDim2.new(1, 0, 0, 35)
SisaMS.Position = UDim2.new(0, 0, 0, 5)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "📦 Sisa MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 50)
SisaMS.TextSize = 20
SisaMS.Font = Enum.Font.GothamBold

local Grid = Instance.new("Frame", StatsFrame)
Grid.Size = UDim2.new(1, 0, 0, 30)
Grid.Position = UDim2.new(0, 0, 0, 45)
Grid.BackgroundTransparency = 1

local function CreateStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 1, 0)
    lbl.Position = UDim2.new(x, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 14
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local SmallLbl = CreateStat(Grid, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local MediumLbl = CreateStat(Grid, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local LargeLbl = CreateStat(Grid, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

local Grid2 = Instance.new("Frame", StatsFrame)
Grid2.Size = UDim2.new(1, 0, 0, 25)
Grid2.Position = UDim2.new(0, 0, 0, 80)
Grid2.BackgroundTransparency = 1

local WaterLbl = CreateStat(Grid2, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local SugarLbl = CreateStat(Grid2, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local Gellbl = CreateStat(Grid2, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- ANTI HIT CONTROL
local AntiFrame = Instance.new("Frame", Main)
AntiFrame.Size = UDim2.new(1, -30, 0, 50)
AntiFrame.Position = UDim2.new(0, 15, 0, 205)
AntiFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
AntiFrame.BorderSizePixel = 0
Instance.new("UICorner", AntiFrame).CornerRadius = UDim.new(0, 8)

local AntiTitle = Instance.new("TextLabel", AntiFrame)
AntiTitle.Size = UDim2.new(0.5, 0, 1, 0)
AntiTitle.Position = UDim2.new(0, 10, 0, 0)
AntiTitle.BackgroundTransparency = 1
AntiTitle.Text = "🛡️ Anti Hit + Approach"
AntiTitle.TextColor3 = Color3.fromRGB(255, 200, 100)
AntiTitle.TextSize = 13
AntiTitle.TextXAlignment = Enum.TextXAlignment.Left
AntiTitle.Font = Enum.Font.GothamBold

local AntiToggleBtn = Instance.new("TextButton", AntiFrame)
AntiToggleBtn.Size = UDim2.new(0, 70, 0, 30)
AntiToggleBtn.Position = UDim2.new(1, -80, 0.5, -15)
AntiToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
AntiToggleBtn.Text = "OFF"
AntiToggleBtn.TextColor3 = Color3.new(1, 1, 1)
AntiToggleBtn.TextSize = 12
AntiToggleBtn.Font = Enum.Font.GothamBold
AntiToggleBtn.BorderSizePixel = 0
Instance.new("UICorner", AntiToggleBtn).CornerRadius = UDim.new(0, 6)

antiStatusLabel = Instance.new("TextLabel", AntiFrame)
antiStatusLabel.Size = UDim2.new(0.5, 0, 0, 18)
antiStatusLabel.Position = UDim2.new(0.5, -10, 0.5, -9)
antiStatusLabel.BackgroundTransparency = 1
antiStatusLabel.Text = "⏹️ Nonaktif"
antiStatusLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
antiStatusLabel.TextSize = 11
antiStatusLabel.TextXAlignment = Enum.TextXAlignment.Right
antiStatusLabel.Font = Enum.Font.Gotham

AntiToggleBtn.MouseButton1Click:Connect(function()
    local status = toggleAntiHit()
    if status then
        AntiToggleBtn.Text = "ON"
        AntiToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
    else
        AntiToggleBtn.Text = "OFF"
        AntiToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    end
end)

-- AUTO SELL CONTROL
local SellFrame = Instance.new("Frame", Main)
SellFrame.Size = UDim2.new(1, -30, 0, 50)
SellFrame.Position = UDim2.new(0, 15, 0, 265)
SellFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
SellFrame.BorderSizePixel = 0
Instance.new("UICorner", SellFrame).CornerRadius = UDim.new(0, 8)

local SellTitle = Instance.new("TextLabel", SellFrame)
SellTitle.Size = UDim2.new(0.5, 0, 1, 0)
SellTitle.Position = UDim2.new(0, 10, 0, 0)
SellTitle.BackgroundTransparency = 1
SellTitle.Text = "🛒 Auto Sell"
SellTitle.TextColor3 = Color3.fromRGB(100, 200, 255)
SellTitle.TextSize = 13
SellTitle.TextXAlignment = Enum.TextXAlignment.Left
SellTitle.Font = Enum.Font.GothamBold

local SellToggleBtn = Instance.new("TextButton", SellFrame)
SellToggleBtn.Size = UDim2.new(0, 70, 0, 30)
SellToggleBtn.Position = UDim2.new(1, -80, 0.5, -15)
SellToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
SellToggleBtn.Text = "OFF"
SellToggleBtn.TextColor3 = Color3.new(1, 1, 1)
SellToggleBtn.TextSize = 12
SellToggleBtn.Font = Enum.Font.GothamBold
SellToggleBtn.BorderSizePixel = 0
Instance.new("UICorner", SellToggleBtn).CornerRadius = UDim.new(0, 6)

sellStatusLabel = Instance.new("TextLabel", SellFrame)
sellStatusLabel.Size = UDim2.new(0.5, 0, 0, 18)
sellStatusLabel.Position = UDim2.new(0.5, -10, 0.5, -9)
sellStatusLabel.BackgroundTransparency = 1
sellStatusLabel.Text = "⏹️ Nonaktif"
sellStatusLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
sellStatusLabel.TextSize = 11
sellStatusLabel.TextXAlignment = Enum.TextXAlignment.Right
sellStatusLabel.Font = Enum.Font.Gotham

local SellNowBtn = Instance.new("TextButton", SellFrame)
SellNowBtn.Size = UDim2.new(0, 60, 0, 25)
SellNowBtn.Position = UDim2.new(0.5, -60, 0.5, -12)
SellNowBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
SellNowBtn.Text = "🛒 Jual"
SellNowBtn.TextColor3 = Color3.new(1, 1, 1)
SellNowBtn.TextSize = 11
SellNowBtn.Font = Enum.Font.GothamBold
SellNowBtn.BorderSizePixel = 0
Instance.new("UICorner", SellNowBtn).CornerRadius = UDim.new(0, 6)

SellToggleBtn.MouseButton1Click:Connect(function()
    autoSellEnabled = not autoSellEnabled
    if autoSellEnabled then
        SellToggleBtn.Text = "ON"
        SellToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        UpdateSellStatus("🟢 Auto Sell ON")
        print("[Jabar] 🛒 Auto Sell Diaktifkan!")
    else
        SellToggleBtn.Text = "OFF"
        SellToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        UpdateSellStatus("⏹️ Nonaktif")
        print("[Jabar] 🛒 Auto Sell Dinonaktifkan!")
    end
end)

SellNowBtn.MouseButton1Click:Connect(function()
    if not autoSellEnabled then
        UpdateSellStatus("⚠️ Aktifkan Auto Sell dulu!")
        return
    end
    task.spawn(ProcessSell)
end)

-- AUTO LOOP CONTROL
local LoopFrame = Instance.new("Frame", Main)
LoopFrame.Size = UDim2.new(1, -30, 0, 80)
LoopFrame.Position = UDim2.new(0, 15, 0, 325)
LoopFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
LoopFrame.BorderSizePixel = 0
Instance.new("UICorner", LoopFrame).CornerRadius = UDim.new(0, 8)

local LoopTitle = Instance.new("TextLabel", LoopFrame)
LoopTitle.Size = UDim2.new(1, 0, 0, 25)
LoopTitle.Position = UDim2.new(0, 10, 0, 5)
LoopTitle.BackgroundTransparency = 1
LoopTitle.Text = "🔄 Auto Loop"
LoopTitle.TextColor3 = Color3.fromRGB(255, 200, 100)
LoopTitle.TextSize = 13
LoopTitle.TextXAlignment = Enum.TextXAlignment.Left
LoopTitle.Font = Enum.Font.GothamBold

loopStatusLabel = Instance.new("TextLabel", LoopFrame)
loopStatusLabel.Size = UDim2.new(1, 0, 0, 18)
loopStatusLabel.Position = UDim2.new(0, 10, 0, 30)
loopStatusLabel.BackgroundTransparency = 1
loopStatusLabel.Text = "⏹️ Belum mulai"
loopStatusLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
loopStatusLabel.TextSize = 11
loopStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
loopStatusLabel.Font = Enum.Font.Gotham

local LoopSliderWrap = Instance.new("Frame", LoopFrame)
LoopSliderWrap.Size = UDim2.new(0.5, 0, 0, 30)
LoopSliderWrap.Position = UDim2.new(0.5, 0, 0, 5)
LoopSliderWrap.BackgroundTransparency = 1

local LoopCountLabel = Instance.new("TextLabel", LoopSliderWrap)
LoopCountLabel.Size = UDim2.new(1, 0, 0, 15)
LoopCountLabel.Position = UDim2.new(0, 0, 0, 0)
LoopCountLabel.BackgroundTransparency = 1
LoopCountLabel.Text = "Jumlah Loop: 5"
LoopCountLabel.TextColor3 = Color3.fromRGB(255, 220, 50)
LoopCountLabel.TextSize = 11
LoopCountLabel.TextXAlignment = Enum.TextXAlignment.Center
LoopCountLabel.Font = Enum.Font.GothamBold

-- Slider untuk loop
local function makeSlider(parent, minV, maxV, defaultV, callback)
    local track = Instance.new("Frame", parent)
    track.Position = UDim2.new(0, 0, 0, 18)
    track.Size = UDim2.new(1, 0, 0, 5)
    track.BackgroundColor3 = Color3.fromRGB(38, 32, 62)
    track.BorderSizePixel = 0
    track.Active = true
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill2 = Instance.new("Frame", track)
    fill2.Size = UDim2.new((defaultV - minV)/(maxV - minV), 0, 1, 0)
    fill2.BackgroundColor3 = Color3.fromRGB(130, 60, 240)
    fill2.BorderSizePixel = 0
    Instance.new("UICorner", fill2).CornerRadius = UDim.new(1, 0)

    local knob2 = Instance.new("Frame", track)
    local kp = (defaultV - minV)/(maxV - minV)
    knob2.Size = UDim2.new(0, 14, 0, 14)
    knob2.Position = UDim2.new(kp, -7, 0.5, -7)
    knob2.BackgroundColor3 = Color3.new(1,1,1)
    knob2.BorderSizePixel = 0
    Instance.new("UICorner", knob2).CornerRadius = UDim.new(1, 0)

    local dragging = false

    local function update(x)
        local pos = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(minV + pos * (maxV - minV))
        knob2.Position = UDim2.new(pos, -7, 0.5, -7)
        fill2.Size = UDim2.new(pos, 0, 1, 0)
        if callback then callback(val) end
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    return track
end

makeSlider(LoopSliderWrap, 1, 20, 5, function(v)
    maxLoops = v
    LoopCountLabel.Text = "Jumlah Loop: " .. (maxLoops == 0 and "∞" or maxLoops)
end)

-- ============================================================
-- TOMBOL START/STOP - DENGAN ANIMASI DAN RESPONSIF
-- ============================================================
StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -30, 0, 50)
StartBtn.Position = UDim2.new(0, 15, 0, 418)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
StartBtn.Text = "▶ Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 20
StartBtn.Font = Enum.Font.GothamBold
StartBtn.BorderSizePixel = 0
StartBtn.AutoButtonColor = false
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 8)

-- KONTROL OBJEK
local ControlFrame = Instance.new("Frame", Main)
ControlFrame.Size = UDim2.new(1, -30, 0, 80)
ControlFrame.Position = UDim2.new(0, 15, 0, 480)
ControlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
ControlFrame.BorderSizePixel = 0
Instance.new("UICorner", ControlFrame).CornerRadius = UDim.new(0, 8)

local ControlTitle = Instance.new("TextLabel", ControlFrame)
ControlTitle.Size = UDim2.new(1, 0, 0, 25)
ControlTitle.Position = UDim2.new(0, 10, 0, 5)
ControlTitle.BackgroundTransparency = 1
ControlTitle.Text = "🗑️ Kontrol Objek"
ControlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlTitle.TextSize = 14
ControlTitle.TextXAlignment = Enum.TextXAlignment.Left
ControlTitle.Font = Enum.Font.Gotham

local DeleteBtn = Instance.new("TextButton", ControlFrame)
DeleteBtn.Size = UDim2.new(0.45, -5, 0, 35)
DeleteBtn.Position = UDim2.new(0, 5, 0, 35)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
DeleteBtn.Text = "🗑 Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 15
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 4)

local ReturnBtn = Instance.new("TextButton", ControlFrame)
ReturnBtn.Size = UDim2.new(0.45, -5, 0, 35)
ReturnBtn.Position = UDim2.new(0.53, 5, 0, 35)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
ReturnBtn.Text = "↩ Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 15
Instance.new("UICorner", ReturnBtn).CornerRadius = UDim.new(0, 4)

-- FOOTER
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, 0, 0, 25)
Footer.Position = UDim2.new(0, 0, 0, 675)
Footer.BackgroundTransparency = 1
Footer.Text = "🛡️ MAX PRO: 15 Layer Bypass | K = Hide/Show | 🏍️ Motor TP"
Footer.TextColor3 = Color3.fromRGB(100, 100, 130)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham

-- ============================================================
-- MOUSE EVENTS
-- ============================================================
Mouse.Button1Down:Connect(function()
    if not DeleteMode or not Mouse.Target then return end
    if Mouse.Target:FindFirstAncestorOfClass("Model") == GetChar() then return end
    SaveDeleted(Mouse.Target)
    pcall(function() Mouse.Target:Destroy() end)
end)

-- ============================================================
-- UPDATE STATISTIK
-- ============================================================
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local w, s, g = 0, 0, 0
        SmallC, MediumC, LargeC = 0, 0, 0
        TotalMS = 0

        local function Cek(p)
            if not p then return end
            for _, v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    if v.Name == "Water" then w = w + 1
                    elseif v.Name == "Sugar Block Bag" then s = s + 1
                    elseif v.Name == "Gelatin" then g = g + 1
                    elseif v.Name == "Marshmallow Small" then SmallC = SmallC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Medium" then MediumC = MediumC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Large" then LargeC = LargeC + 1 TotalMS = TotalMS + 1
                    end
                end
            end
        end

        Cek(LocalPlayer.Backpack)
        Cek(GetChar())

        SisaMS.Text = "📦 Sisa MS: " .. TotalMS
        SmallLbl.Text = "🟢 Small: " .. SmallC
        MediumLbl.Text = "🟡 Medium: " .. MediumC
        LargeLbl.Text = "🔴 Large: " .. LargeC
        WaterLbl.Text = "💧 Water: " .. w
        SugarLbl.Text = "🧊 Sugar: " .. s
        Gellbl.Text = "🍮 Gelatin: " .. g
    end
end)

-- ============================================================
-- 🟢 TOMBOL START/STOP - DIPERBAIKI
-- ============================================================
StartBtn.MouseButton1Click:Connect(function()
    if isRunning then
        -- STOP
        isRunning = false
        stopLoop = true
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹️ Stopping..."
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(200, 40, 40)})
        UpdateLoopStatus("⏹️ Menghentikan...")
        print("[Jabar] ⏹️ Stop diminta...")
        
        -- Tunggu sebentar agar loop berhenti
        task.wait(1)
        StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        StartBtn.Text = "▶ Start AutoMS"
        UpdateLoopStatus("⏹️ Berhenti")
        print("[Jabar] ⏹️ Berhenti total")
    else
        -- START
        isRunning = true
        stopLoop = false
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹ Stop AutoMS"
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(200, 40, 40)})
        UpdateLoopStatus("🔄 Memulai loop...")
        print("[Jabar] ▶️ Start!")
        
        -- Jalankan loop di thread terpisah
        task.spawn(function()
            RunAutoLoop()
        end)
    end
end)

StartBtn.MouseEnter:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0.1})
end)
StartBtn.MouseLeave:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0})
end)

-- ============================================================
-- TOMBOL DELETE/RETURN
-- ============================================================
DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        DeleteBtn.Text = "🗑 Delete (ACTIVE)"
    else
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        DeleteBtn.Text = "🗑 Delete"
    end
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- ============================================================
-- TOGGLE MENU: TEKAN K
-- ============================================================
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

-- ============================================================
-- ANIMASI MASUK
-- ============================================================
Main.Position = UDim2.new(0.5, -210, 0.5, -400)
Main.BackgroundTransparency = 1
Tween(Main, {Position = UDim2.new(0.5, -210, 0.5, -350), BackgroundTransparency = 0}, 0.5)

-- ============================================================
-- INIT
-- ============================================================
print("🌟 Jabar Hub Premium MAX PRO Loaded!")
print("🛡️ 15 Layer Anti-Ban Bypass Aktif!")
print("🛡️ Anti Hit + Approach Siap!")
print("🛒 Auto Sell Siap! (Aktifkan ON)")
print("🔄 Auto Loop Siap! (Atur jumlah loop)")
print("🏍️ TP pake motor!")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik Start untuk mulai Auto Marshmallow")
