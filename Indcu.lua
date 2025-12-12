getgenv().Team = "Marines"

local Cat = {
    Fully = {
        ["Elite"] = true,
        ["Chest"] = true,
    }
}

local placeId = game.PlaceId
local worldMap = {
    [2753915549] = "World1",
    [4442272183] = "World2",
    [7449423635] = "World3"
}

local World1, World2, World3 = false, false, false
if worldMap[placeId] then
    local world = worldMap[placeId]
    if world == "World1" then
        World1 = true
    elseif world == "World2" then
        World2 = true
    elseif world == "World3" then
        World3 = true
    end
end

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local replicated = game:GetService("ReplicatedStorage")
local incheck = os.time()
local plr = game.Players.LocalPlayer
local playerGui = plr:WaitForChild("PlayerGui")
	if getgenv().Team == "Marines" then
    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Marines")
elseif getgenv().Team == "Pirates" then
    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
end
repeat
    task.wait(1)
    if
        plr:WaitForChild("PlayerGui"):FindFirstChild("ChooseTeam", true) and
            plr:WaitForChild("PlayerGui"):FindFirstChild("ChooseTeam", true).Visible and
            plr:WaitForChild("PlayerGui"):FindFirstChild("UIController", true)
     then
        for b, c in pairs(getgc(true)) do
            if
                type(c) == "function" and
                    getfenv(c).script ==
                        plr:WaitForChild("PlayerGui"):FindFirstChild(
                            "UIController",
                            true
                        )
             then
                local d = getconstants(c)
                pcall(
                    function()
                        if (d[1] == "Pirates" or d[1] == "Marines") and #d == 1 then
                            if d[1] == getgenv().Team then
                                c(getgenv().Team)
                            end
                        end
                    end
                )
            end
        end
    end
until plr.Team
print("Team")
function Time(v)
    return os.time() - incheck >= v
end

function CheckI(v)
    return Player.Backpack:FindFirstChild(v) or (Player.Character and Player.Character:FindFirstChild(v))
end

function AutoHaki()
    local player = game:GetService("Players").LocalPlayer
    local character = player.Character
    if character and not character:FindFirstChild("HasBuso") then
        local remote = game:GetService("ReplicatedStorage").Remotes.CommF_
        if remote then
            remote:InvokeServer("Buso")
        end
    end
end

function EquipAllWeapon()
    pcall(function()
        for i, v in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
            if v:IsA('Tool') and not (v.Name == "Summon Sea Beast" or v.Name == "Water Body" or v.Name == "Awakening") then
                local ToolHumanoid = game.Players.LocalPlayer.Backpack:FindFirstChild(v.Name)
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(ToolHumanoid)
                wait(1)
            end
        end
    end)
end

function UnEquipWeapon(Weapon)
    if game.Players.LocalPlayer.Character:FindFirstChild(Weapon) then
        getgenv().NotAutoEquip = true
        wait(.5)
        game.Players.LocalPlayer.Character:FindFirstChild(Weapon).Parent = game.Players.LocalPlayer.Backpack
        wait(.1)
        getgenv().NotAutoEquip = false
    end
end

function EquipWeapon(ToolSe)
    if not getgenv().NotAutoEquip then
        if game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe) then
            local Tool = game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe)
            wait(.1)
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool)
        end
    end
end

local isTeleporting = false

function WaitHRP(q0)
    if not q0 then return end
    return q0.Character:WaitForChild("HumanoidRootPart", 9)
end

function CheckNearestTeleporter(aI)
    local vcspos = aI.Position
    local minDist = math.huge
    local chosenTeleport = nil
    local y = game.PlaceId

    local TableLocations = {}

    if y == 2753915549 then
        TableLocations = {
            ["Sky3"] = Vector3.new(-7894, 5547, -380),
            ["Sky3Exit"] = Vector3.new(-4607, 874, -1667),
            ["UnderWater"] = Vector3.new(61163, 11, 1819),
            ["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625),
            ["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.787059783935547, 3901.282958984375),
            ["UnderwaterExit"] = Vector3.new(4050, -1, -1814)
        }
    elseif y == 4442272183 then
        TableLocations = {
            ["Swan Mansion"] = Vector3.new(-390, 332, 673),
            ["Swan Room"] = Vector3.new(2285, 15, 905),
            ["Cursed Ship"] = Vector3.new(923, 126, 32852),
            ["Zombie Island"] = Vector3.new(-6509, 83, -133)
        }
    elseif y == 7449423635 then
        TableLocations = {
            ["Floating Turtle"] = Vector3.new(-12462, 375, -7552),
            ["Hydra Island"] = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625),
            ["Mansion"] = Vector3.new(-12462, 375, -7552),
            ["Castle"] = Vector3.new(-5036, 315, -3179),
            ["Dimensional Shift"] = Vector3.new(-2097.3447265625, 4776.24462890625, -15013.4990234375),
            ["Beautiful Pirate"] = Vector3.new(5319, 23, -93),
            ["Beautiful Room"] = Vector3.new(5314.58203, 22.5364361, -125.942276, 1, 2.14762768e-08, -1.99111154e-13, -2.14762768e-08, 1, -3.0510602e-08, 1.98455903e-13, 3.0510602e-08, 1),
            ["Temple of Time"] = Vector3.new(28286, 14897, 103)
        }
    end

    for _, v in pairs(TableLocations) do
        local dist = (v - vcspos).Magnitude
        if dist < minDist then
            minDist = dist
            chosenTeleport = v
        end
    end

    local playerPos = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    if minDist <= (vcspos - playerPos).Magnitude then
        return chosenTeleport
    end
end

function requestEntrance(teleportPos)
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", teleportPos)
    local char = game.Players.LocalPlayer.Character.HumanoidRootPart
    char.CFrame = char.CFrame + Vector3.new(0, 50, 0)
    task.wait(0.5)
end

function TelePPlayer(P)
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = P
end

function topos(Pos)
    local plr = game.Players.LocalPlayer
    if plr.Character and plr.Character.Humanoid.Health > 0 and plr.Character:FindFirstChild("HumanoidRootPart") then
        local Distance = (Pos.Position - plr.Character.HumanoidRootPart.Position).Magnitude
        if not Pos then 
            return 
        end
        local nearestTeleport = CheckNearestTeleporter(Pos)
        if nearestTeleport then
            requestEntrance(nearestTeleport)
        end
        if not plr.Character:FindFirstChild("PartTele") then
            local PartTele = Instance.new("Part", plr.Character)
            PartTele.Size = Vector3.new(10,1,10)
            PartTele.Name = "PartTele"
            PartTele.Anchored = true
            PartTele.Transparency = 1
            PartTele.CanCollide = true
            PartTele.CFrame = WaitHRP(plr).CFrame 
            PartTele:GetPropertyChangedSignal("CFrame"):Connect(function()
                if not isTeleporting then return end
                task.wait()
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    WaitHRP(plr).CFrame = PartTele.CFrame
                end
            end)
        end
        isTeleporting = true
        local Tween = game:GetService("TweenService"):Create(plr.Character.PartTele, TweenInfo.new(Distance / 360, Enum.EasingStyle.Linear), {CFrame = Pos})
        Tween:Play()
        Tween.Completed:Connect(function(status)
            if status == Enum.PlaybackState.Completed then
                if plr.Character:FindFirstChild("PartTele") then
                    plr.Character.PartTele:Destroy()
                end
                isTeleporting = false
            end
        end)
    end
end

local PosY = 50
local Pos = CFrame.new(0, PosY, 0)

spawn(function()
    while wait() do
        if getgenv().SpinPos then
            Pos = CFrame.new(0, PosY, -20)
            wait(0.1)
            Pos = CFrame.new(-20, PosY, 0)
            wait(0.1)
            Pos = CFrame.new(0, PosY, 20)
            wait(0.1)
            Pos = CFrame.new(20, PosY, 0)
        else
            Pos = CFrame.new(0, PosY, 0)
        end
    end
end)

local Weapon = "Melee"
task.spawn(function()
    while wait() do
        pcall(function()
            if Weapon == "Melee" then
                for j, c in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if c.ToolTip == "Melee" then
                        if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(c.Name)) then
                            Weapon = c.Name
                        end
                    end
                end
            elseif Weapon == "Sword" then
                for j, c in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if c.ToolTip == "Sword" then
                        if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(c.Name)) then
                            Weapon = c.Name
                        end
                    end
                end
            elseif Weapon == "Gun" then
                for j, c in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if c.ToolTip == "Gun" then
                        if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(c.Name)) then
                            Weapon = c.Name
                        end
                    end
                end
            elseif Weapon == "Fruit" then
                for j, c in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                    if c.ToolTip == "Blox Fruit" then
                        if game.Players.LocalPlayer.Backpack:FindFirstChild(tostring(c.Name)) then
                            Weapon = c.Name
                        end
                    end
                end
            end
        end)
    end
end)

spawn(function()
    while task.wait() do
        pcall(function()
            local shouldTween = true
            
            if not plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                local Noclip = Instance.new("BodyVelocity")
                Noclip.Name = "BodyClip"
                Noclip.Parent = plr.Character.HumanoidRootPart
                Noclip.MaxForce = Vector3.new(100000, 100000, 100000)
                Noclip.Velocity = Vector3.new(0, 0, 0)
            end
            
            if not plr.Character:FindFirstChild('highlight') then
                local Test = Instance.new('Highlight')
                Test.Name = "highlight"
                Test.Enabled = true
                Test.FillColor = Color3.fromRGB(0, 191, 255)
                Test.OutlineColor = Color3.fromRGB(255, 255, 255)
                Test.FillTransparency = 0.5
                Test.OutlineTransparency = 0.2
                Test.Parent = plr.Character
            end
            
            for _, no in pairs(plr.Character:GetDescendants()) do
                if no:IsA("BasePart") then
                    no.CanCollide = false
                end
            end
        end)
    end
end)

spawn(function()
    while wait(0.5) do
        pcall(function()
            if game:GetService("Workspace").Enemies:FindFirstChild("rip_indra True Form") or 
               game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                return
            end
            
            if CheckI("God's Chalice") then
                return
            end
            
            if game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or 
               game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or 
               game:GetService("Workspace").Enemies:FindFirstChild("Urban") or
               game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or
               game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or
               game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
                return
            end
            
            if Cat.Fully["Chest"] and Time(4 * 60 * 60) then
            print("Chest")
                local Character = Player.Character or Player.CharacterAdded:Wait()
                if not Character or not Character:FindFirstChild("HumanoidRootPart") then
                    return
                end
                
                local Position = Character:GetPivot().Position
                local Chests = CollectionService:GetTagged("_ChestTagged")
                local Distance, Nearest = math.huge, nil
                
                for i = 1, #Chests do
                    local Chest = Chests[i]
                    local Magnitude = (Chest:GetPivot().Position - Position).Magnitude
                    if not Chest:GetAttribute("IsDisabled") and Magnitude < Distance then
                        Distance = Magnitude
                        Nearest = Chest
                    end
                end
                
                if Nearest then
                    local ChestPosition = Nearest:GetPivot().Position
                    local CFrameTarget = CFrame.new(ChestPosition)
                    topos(CFrameTarget)
                end
            end
        end)
    end
end)

spawn(function()
    while wait() do
        if game:GetService("Workspace").Enemies:FindFirstChild("rip_indra True Form") or 
           game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") or 
           CheckI("God's Chalice") then
            wait(1)
        else
            if Cat.Fully["Elite"] and World3 then
            print("Elite")
                pcall(function()
                    if game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or 
                       game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or 
                       game:GetService("Workspace").Enemies:FindFirstChild("Urban") or
                       game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or
                       game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or
                       game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
                        
                        if game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == true then
                            local QuestTitle = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                            if string.find(QuestTitle, "Diablo") or string.find(QuestTitle, "Deandre") or string.find(QuestTitle, "Urban") then
                                if game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or 
                                   game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or 
                                   game:GetService("Workspace").Enemies:FindFirstChild("Urban") then
                                    
                                    for i, v in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                        if (v.Name == "Diablo" or v.Name == "Deandre" or v.Name == "Urban") and 
                                           v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and 
                                           v.Humanoid.Health > 0 then
                                            
                                            repeat
                                                wait()
                                                if CheckI("God's Chalice") or 
                                                   game:GetService("Workspace").Enemies:FindFirstChild("rip_indra True Form") or 
                                                   game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                                                    break
                                                end
                                                AutoHaki()
                                                EquipWeapon(Weapon)
                                                v.Humanoid.WalkSpeed = 0
                                                v.HumanoidRootPart.Size = Vector3.new(1, 1, 1)
                                                topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                            until not Cat.Fully["Elite"] or v.Humanoid.Health <= 0 or not v.Parent
                                        end
                                    end
                                else
                                    if game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") then
                                        topos(game:GetService("ReplicatedStorage"):FindFirstChild("Diablo").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") then
                                        topos(game:GetService("ReplicatedStorage"):FindFirstChild("Deandre").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    elseif game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
                                        topos(game:GetService("ReplicatedStorage"):FindFirstChild("Urban").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                                    end
                                end
                            else
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                                wait(0.5)
                            end
                        else
                            local EliteStatus = game:GetService("ReplicatedStorage").Remotes["CommF_"]:InvokeServer("EliteHunter")
                            if EliteStatus ~= "I don't have anything for you right now. Come back later." then
                                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EliteHunter")
                            end
                        end
                    end
                end)
            end
        end
    end
end)

spawn(function()
    while wait(0.1) do
        if CheckI("God's Chalice") then
            pcall(function()
                local Summoner = workspace.Map["Boat Castle"]:FindFirstChild("Summoner")
                if Summoner and Summoner:FindFirstChild("Circle") then
                    for i, v in pairs(Summoner:FindFirstChild("Circle"):GetChildren()) do
                        if v.Name == "Part" then
                            local TogglesPart = v:FindFirstChild("Part")
                            
                            if not (TogglesPart and TogglesPart.BrickColor and tostring(TogglesPart.BrickColor) == "Lime green") then
                                local ID = {
                                    ["Really red"] = "Pure Red",
                                    ["Oyster"] = "Snow White",
                                    ["Hot pink"] = "Winter Sky"
                                }
                                
                                if v and v.BrickColor and ID[tostring(v.BrickColor)] then
                                    local args = {
                                        [1] = {
                                            ["StorageName"] = ID[tostring(v.BrickColor)],
                                            ["Type"] = "AuraSkin",
                                            ["Context"] = "Equip"
                                        }
                                    }
                                    replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/FruitCustomizerRF"):InvokeServer(unpack(args))
                                end
                                
                                repeat
                                    wait()
                                    topos(v.CFrame)
                                until (TogglesPart and TogglesPart.BrickColor and tostring(TogglesPart.BrickColor) == "Lime green") or not CheckI("God's Chalice")
                            end
                        end
                    end
                    
                    local h = true
                    for i, v in pairs(Summoner:FindFirstChild("Circle"):GetChildren()) do
                        if v.Name == "Part" then
                            local TogglesPart = v:FindFirstChild("Part")
                            if not (TogglesPart and TogglesPart.BrickColor and tostring(TogglesPart.BrickColor) == "Lime green") then
                                h = false
                                break
                            end
                        end
                    end
                    
                    if h then
                        local player = #Players:GetPlayers()
                        if player >= 12 then
                            topos(CFrame.new(-5014.25244140625, 314.57354736328125, -2991.63134765625))
                            wait(1)
                            EquipWeapon("God's Chalice")
                            wait(0.5)
                            if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                                firetouchinterest(Player.Character.HumanoidRootPart, workspace.Map["Boat Castle"].Summoner.Detection, 0)
                                wait(0.5)
                                firetouchinterest(Player.Character.HumanoidRootPart, workspace.Map["Boat Castle"].Summoner.Detection, 1)
                            end
                        end
                    end
                end
                
                wait(0.5)
                if game:GetService("Workspace").Enemies:FindFirstChild("rip_indra True Form") or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                    for i, v in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                        if (v.Name == "rip_indra True Form" or v.Name == "rip_indra") and v.Humanoid.Health > 0 and v:IsA("Model") and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                            repeat
                                task.wait()
                                pcall(function()
                                    AutoHaki()
                                    EquipWeapon(Weapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    topos(v.HumanoidRootPart.CFrame * Pos)
                                end)
                            until v.Humanoid.Health <= 0 or not v.Parent or not CheckI("God's Chalice")
                        end
                    end
                end
            end)
        end
    end
end)

_G.FastAttack = true

if _G.FastAttack then
    local _ENV = (getgenv or getrenv or getfenv)()

    local function SafeWaitForChild(parent, childName)
        local success, result = pcall(function()
            return parent:WaitForChild(childName)
        end)
        if not success or not result then
            warn("noooooo: " .. childName)
        end
        return result
    end

    local function WaitChilds(path, ...)
        local last = path
        for _, child in {...} do
            last = last:FindFirstChild(child) or SafeWaitForChild(last, child)
            if not last then break end
        end
        return last
    end

    local VirtualInputManager = game:GetService("VirtualInputManager")
    local CollectionService = game:GetService("CollectionService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local TeleportService = game:GetService("TeleportService")
    local RunService = game:GetService("RunService")
    local Players = game:GetService("Players")
    local Player = Players.LocalPlayer

    if not Player then
        warn("Không tìm thấy người chơi cục bộ.")
        return
    end

    local Remotes = SafeWaitForChild(ReplicatedStorage, "Remotes")
    if not Remotes then return end

    local Validator = SafeWaitForChild(Remotes, "Validator")
    local CommF = SafeWaitForChild(Remotes, "CommF_")
    local CommE = SafeWaitForChild(Remotes, "CommE")

    local ChestModels = SafeWaitForChild(workspace, "ChestModels")
    local WorldOrigin = SafeWaitForChild(workspace, "_WorldOrigin")
    local Characters = SafeWaitForChild(workspace, "Characters")
    local Enemies = SafeWaitForChild(workspace, "Enemies")
    local Map = SafeWaitForChild(workspace, "Map")

    local EnemySpawns = SafeWaitForChild(WorldOrigin, "EnemySpawns")
    local Locations = SafeWaitForChild(WorldOrigin, "Locations")

    local RenderStepped = RunService.RenderStepped
    local Heartbeat = RunService.Heartbeat
    local Stepped = RunService.Stepped

    local Modules = SafeWaitForChild(ReplicatedStorage, "Modules")
    local Net = SafeWaitForChild(Modules, "Net")

    local sethiddenproperty = sethiddenproperty or function(...) return ... end
    local setupvalue = setupvalue or (debug and debug.setupvalue)
    local getupvalue = getupvalue or (debug and debug.getupvalue)

    local Settings = {
        AutoClick = true,
        ClickDelay = 0
    }

    local Module = {}

    Module.FastAttack = (function()
        if _ENV.rz_FastAttack then
            return _ENV.rz_FastAttack
        end

        local FastAttack = {
            Distance = 100,
            attackMobs = true,
            attackPlayers = true,
            Equipped = nil
        }

        local RegisterAttack = SafeWaitForChild(Net, "RE/RegisterAttack")
        local RegisterHit = SafeWaitForChild(Net, "RE/RegisterHit")

        local function IsAlive(character)
            return character and character:FindFirstChild("Humanoid") and character.Humanoid.Health > 0
        end

        local function ProcessEnemies(OthersEnemies, Folder)
            local BasePart = nil
            for _, Enemy in Folder:GetChildren() do
                local Head = Enemy:FindFirstChild("Head")
                if Head and IsAlive(Enemy) and Player:DistanceFromCharacter(Head.Position) < FastAttack.Distance then
                    if Enemy ~= Player.Character then
                        table.insert(OthersEnemies, { Enemy, Head })
                        BasePart = Head
                    end
                end
            end
            return BasePart
        end

        function FastAttack:Attack(BasePart, OthersEnemies)
            if not BasePart or #OthersEnemies == 0 then return end
            RegisterAttack:FireServer(Settings.ClickDelay or 0)
            RegisterHit:FireServer(BasePart, OthersEnemies)
        end

        function FastAttack:AttackNearest()
            local OthersEnemies = {}
            local Part1 = ProcessEnemies(OthersEnemies, Enemies)
            local Part2 = ProcessEnemies(OthersEnemies, Characters)

            local character = Player.Character
            if not character then return end
            local equippedWeapon = character:FindFirstChildOfClass("Tool")

            if equippedWeapon and equippedWeapon:FindFirstChild("LeftClickRemote") then
                for _, enemyData in ipairs(OthersEnemies) do
                    local enemy = enemyData[1]
                    local direction = (enemy.HumanoidRootPart.Position - character:GetPivot().Position).Unit
                    pcall(function()
                        equippedWeapon.LeftClickRemote:FireServer(direction, 1)
                    end)
                end
            elseif #OthersEnemies > 0 then
                self:Attack(Part1 or Part2, OthersEnemies)
            else
                task.wait(0)
            end
        end

        function FastAttack:BladeHits()
            local Equipped = IsAlive(Player.Character) and Player.Character:FindFirstChildOfClass("Tool")
            if Equipped and Equipped.ToolTip ~= "Gun" then
                self:AttackNearest()
            else
                task.wait(0)
            end
        end

        task.spawn(function()
            while task.wait(Settings.ClickDelay) do
                if Settings.AutoClick then
                    FastAttack:BladeHits()
                end
            end
        end)

        _ENV.rz_FastAttack = FastAttack
        return FastAttack
    end)()
end
print("done")