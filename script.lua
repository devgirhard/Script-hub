--[[
    ██████╗ ██╗   ██╗    ███╗   ███╗██╗  ██╗██████╗  ██████╗██╗   ██╗███████╗
    ██╔══██╗╚██╗ ██╔╝    ████╗ ████║██║  ██║██╔══██╗██╔════╝██║   ██║██╔════╝
    ██████╔╝ ╚████╔╝     ██╔████╔██║███████║██████╔╝██║     ██║   ██║███████╗
    ██╔══██╗  ╚██╔╝      ██║╚██╔╝██║██╔══██║██╔══██╗██║     ██║   ██║╚════██║
    ██████╔╝   ██║       ██║ ╚═╝ ██║██║  ██║██║  ██║╚██████╗╚██████╔╝███████║
    ╚═════╝    ╚═╝       ╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═════╝ ╚══════╝
    M4RCUS PREMIUM HUB | BROOKHAVEN EDITION | MOBILE & EMULADOR
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

if CoreGui:FindFirstChild("M4RCUS_Hub") then CoreGui.M4RCUS_Hub:Destroy() end
if CoreGui:FindFirstChild("M4RCUS_KeySystem") then CoreGui.M4RCUS_KeySystem:Destroy() end

local Remotes = setmetatable({}, {
    __index = function(t, k)
        local re = ReplicatedStorage:FindFirstChild("RE") or ReplicatedStorage:WaitForChild("RE", 2)
        if not re then return nil end
        local map = {
            Tool = "1Too1l", ClearTools = "1Clea1rTool1s", BabyFollow = "1Bab1yFollo1w", 
            Car = "1Ca1r", Props = "Props", PlayersHouse = "1Player1sHous1e"
        }
        local r = re:FindFirstChild(map[k] or k)
        if r then rawset(t, k, r) end
        return r
    end
})

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "M4RCUS_KeySystem"
KeyGui.ResetOnSpawn = false
KeyGui.Parent = CoreGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Parent = KeyGui
KeyFrame.Size = UDim2.new(0, 300, 0, 250)
KeyFrame.Position = UDim2.new(0.5, -150, 0.5, -125)
KeyFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 10)
local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Thickness = 2
KeyStroke.Color = Color3.fromRGB(162, 0, 255)

local KeyTitle = Instance.new("TextLabel", KeyFrame)
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.RichText = true
KeyTitle.Text = '<font color="#AAAAAA">BY</font> <font color="#A200FF">M4RCUS</font> | AUTH'
KeyTitle.Font = Enum.Font.GothamBlack
KeyTitle.TextSize = 18
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)

local KeyBox = Instance.new("TextBox", KeyFrame)
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.1, 0, 0.3, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
KeyBox.PlaceholderText = "Digite a Key..."
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Font = Enum.Font.Gotham
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 6)

local CheckBtn = Instance.new("TextButton", KeyFrame)
CheckBtn.Size = UDim2.new(0.8, 0, 0, 40)
CheckBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
CheckBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
CheckBtn.Text = "VALIDAR KEY"
CheckBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
CheckBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 6)

local WaBtn = Instance.new("TextButton", KeyFrame)
WaBtn.Size = UDim2.new(0.8, 0, 0, 35)
WaBtn.Position = UDim2.new(0.1, 0, 0.78, 0)
WaBtn.BackgroundColor3 = Color3.fromRGB(37, 211, 102)
WaBtn.Text = "Pegar Key no WhatsApp"
WaBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
WaBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", WaBtn).CornerRadius = UDim.new(0, 6)

WaBtn.MouseButton1Click:Connect(function()
    local url = "https://chat.whatsapp.com/IPMDLBVqxUQCfTMac40IS8?s=cl&p=a&iam=2"
    if setclipboard then setclipboard(url) end
    game:GetService("GuiService"):OpenBrowserWindow(url)
end)

local function LoadMainPanel()
    KeyGui:Destroy()

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "M4RCUS_Hub"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = CoreGui

    local ToggleBtn = Instance.new("TextButton", ScreenGui)
    ToggleBtn.Size = UDim2.new(0, 55, 0, 55)
    ToggleBtn.Position = UDim2.new(0, 20, 0.4, 0)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    ToggleBtn.Text = "👺"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.Font = Enum.Font.GothamBlack
    ToggleBtn.TextSize = 30
    ToggleBtn.BorderSizePixel = 0
    Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
    local TStroke = Instance.new("UIStroke", ToggleBtn)
    TStroke.Color = Color3.fromRGB(162, 0, 255)
    TStroke.Thickness = 2

    local MainFrame = Instance.new("Frame", ScreenGui)
    MainFrame.Size = UDim2.new(0, 480, 0, 350)
    MainFrame.Position = UDim2.new(0.5, -240, 0.5, -175)
    MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    MainFrame.Visible = false
    MainFrame.ClipsDescendants = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
    local MStroke = Instance.new("UIStroke", MainFrame)
    MStroke.Color = Color3.fromRGB(162, 0, 255)
    MStroke.Thickness = 2

    local TopBar = Instance.new("Frame", MainFrame)
    TopBar.Size = UDim2.new(1, 0, 0, 35)
    TopBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

    local Title = Instance.new("TextLabel", TopBar)
    Title.Size = UDim2.new(1, -40, 1, 0)
    Title.Position = UDim2.new(0, 10, 0, 0)
    Title.BackgroundTransparency = 1
    Title.RichText = true
    Title.Text = '<font color="#AAAAAA">BY</font> <font color="#A200FF">M4RCUS</font> <font color="#FF003C">| PREMIUM</font>'
    Title.Font = Enum.Font.GothamBlack
    Title.TextXAlignment = Enum.TextXAlignment.Left

    local CloseBtn = Instance.new("TextButton", TopBar)
    CloseBtn.Size = UDim2.new(0, 30, 0, 25)
    CloseBtn.Position = UDim2.new(1, -35, 0, 5)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 60)
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)
    CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

    local Sidebar = Instance.new("ScrollingFrame", MainFrame)
    Sidebar.Size = UDim2.new(0, 110, 1, -35)
    Sidebar.Position = UDim2.new(0, 0, 0, 35)
    Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    Sidebar.BorderSizePixel = 0
    Sidebar.ScrollBarThickness = 0
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, 500)
    local SL = Instance.new("UIListLayout", Sidebar)
    SL.Padding = UDim.new(0, 5)
    Instance.new("UIPadding", Sidebar).PaddingTop = UDim.new(0, 5)

    local Content = Instance.new("Frame", MainFrame)
    Content.Size = UDim2.new(1, -110, 1, -35)
    Content.Position = UDim2.new(0, 110, 0, 35)
    Content.BackgroundColor3 = Color3.fromRGB(10, 10, 12)

    local drag, startPos, dragStart
    TopBar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag = true; dragStart = i.Position; startPos = MainFrame.Position
        end
    end)
    TopBar.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local delta = i.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

    local function CreateBtn(parent, text, color, callback)
        local b = Instance.new("TextButton", parent)
        b.Size = UDim2.new(1, -10, 0, 35)
        b.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        b.Text = text
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 11
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
        local stroke = Instance.new("UIStroke", b)
        stroke.Color = color
        if callback then b.MouseButton1Click:Connect(callback) end
        return b
    end

    local function CreateTab(name)
        local b = CreateBtn(Sidebar, name, Color3.fromRGB(162, 0, 255))
        local s = Instance.new("ScrollingFrame", Content)
        s.Size = UDim2.new(1, -10, 1, -10)
        s.Position = UDim2.new(0, 5, 0, 5)
        s.BackgroundTransparency = 1
        s.Visible = false
        s.CanvasSize = UDim2.new(0, 0, 0, 1500)
        s.ScrollBarThickness = 2
        local L = Instance.new("UIListLayout", s)
        L.Padding = UDim.new(0, 5)
        
        b.MouseButton1Click:Connect(function()
            for _, v in pairs(Content:GetChildren()) do
                if v:IsA("ScrollingFrame") then v.Visible = false end
            end
            s.Visible = true
        end)
        return s, b
    end

    local TabGames, BtnGames = CreateTab("🎮 Games")
    local TabUtil, BtnUtil = CreateTab("🛠️ Utilitários")

    CreateBtn(TabGames, "🔴 Abrir Brookhaven (By m4rcus mod)", Color3.fromRGB(255, 0, 60), function()
        if ScreenGui:FindFirstChild("BrokehavenWindow") then return end
        
        local BFrame = Instance.new("Frame", ScreenGui)
        BFrame.Name = "BrokehavenWindow"
        BFrame.Size = UDim2.new(0, 500, 0, 380)
        BFrame.Position = UDim2.new(0.5, -250, 0.5, -190)
        BFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
        Instance.new("UICorner", BFrame).CornerRadius = UDim.new(0, 10)
        local BS = Instance.new("UIStroke", BFrame)
        BS.Color = Color3.fromRGB(255, 0, 60)
        BS.Thickness = 2

        local BTop = Instance.new("Frame", BFrame)
        BTop.Size = UDim2.new(1, 0, 0, 35)
        BTop.BackgroundColor3 = Color3.fromRGB(25, 10, 15)
        Instance.new("UICorner", BTop).CornerRadius = UDim.new(0, 10)

        local BTitle = Instance.new("TextLabel", BTop)
        BTitle.Size = UDim2.new(1, -40, 1, 0)
        BTitle.Position = UDim2.new(0, 10, 0, 0)
        BTitle.BackgroundTransparency = 1
        BTitle.Text = "By m4rcus mod"
        BTitle.TextColor3 = Color3.fromRGB(255, 0, 60)
        BTitle.Font = Enum.Font.GothamBlack
        BTitle.TextXAlignment = Enum.TextXAlignment.Left

        local BClose = CreateBtn(BTop, "X", Color3.fromRGB(255, 0, 60), function() BFrame:Destroy() end)
        BClose.Size = UDim2.new(0, 25, 0, 25)
        BClose.Position = UDim2.new(1, -30, 0, 5)

        local BSide = Instance.new("ScrollingFrame", BFrame)
        BSide.Size = UDim2.new(0, 110, 1, -35)
        BSide.Position = UDim2.new(0, 0, 0, 35)
        BSide.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
        BSide.ScrollBarThickness = 0
        BSide.CanvasSize = UDim2.new(0, 0, 0, 500)
        local BSL = Instance.new("UIListLayout", BSide)
        BSL.Padding = UDim.new(0, 5)
        Instance.new("UIPadding", BSide).PaddingTop = UDim.new(0, 5)

        local BContent = Instance.new("Frame", BFrame)
        BContent.Size = UDim2.new(1, -110, 1, -35)
        BContent.Position = UDim2.new(0, 110, 0, 35)
        BContent.BackgroundColor3 = Color3.fromRGB(10, 10, 12)

        local function CreateBTab(name)
            local b = CreateBtn(BSide, name, Color3.fromRGB(162, 0, 255))
            local s = Instance.new("ScrollingFrame", BContent)
            s.Size = UDim2.new(1, -10, 1, -10)
            s.Position = UDim2.new(0, 5, 0, 5)
            s.BackgroundTransparency = 1
            s.Visible = false
            s.CanvasSize = UDim2.new(0, 0, 0, 1500)
            s.ScrollBarThickness = 2
            local L = Instance.new("UIListLayout", s)
            L.Padding = UDim.new(0, 5)
            b.MouseButton1Click:Connect(function()
                for _, v in pairs(BContent:GetChildren()) do
                    if v:IsA("ScrollingFrame") then v.Visible = false end
                end
                s.Visible = true
            end)
            return s, b
        end

        local BPly, BtnPly = CreateBTab("Player")
        local BTP, BtnTP = CreateBTab("Teleports")
        local BItem, BtnItem = CreateBTab("Items")
        local BCars, BtnCars = CreateBTab("Carros")
        local BTroll, BtnTroll = CreateBTab("Troll")
        local BFam, BtnFam = CreateBTab("Family")
        local BHouse, BtnHouse = CreateBTab("House")
        local BVis, BtnVis = CreateBTab("Visuals")
        local BOut, BtnOut = CreateBTab("Roupas")
        local BMus, BtnMus = CreateBTab("Música")

        local function GetHRP() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") end
        local function GetHum() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") end

        local SBox = Instance.new("TextBox", BPly)
        SBox.Size = UDim2.new(1, -10, 0, 30); SBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25); SBox.PlaceholderText = "Velocidade (16)"; Instance.new("UICorner", SBox).CornerRadius = UDim.new(0, 4)
        SBox.FocusLost:Connect(function() if GetHum() and tonumber(SBox.Text) then GetHum().WalkSpeed = tonumber(SBox.Text) end end)

        local JBox = Instance.new("TextBox", BPly)
        JBox.Size = UDim2.new(1, -10, 0, 30); JBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25); JBox.PlaceholderText = "Pulo (50)"; Instance.new("UICorner", JBox).CornerRadius = UDim.new(0, 4)
        JBox.FocusLost:Connect(function() if GetHum() then GetHum().UseJumpPower = true; GetHum().JumpPower = tonumber(JBox.Text) or 50 end end)

        local InfJump = false
        CreateBtn(BPly, "Infinite Jump (Toggle)", Color3.fromRGB(0, 255, 100), function() InfJump = not InfJump end)
        UserInputService.JumpRequest:Connect(function() if InfJump and GetHum() then GetHum():ChangeState(Enum.HumanoidStateType.Jumping) end end)

        local FlyOn = false
        CreateBtn(BPly, "Fly (Toggle)", Color3.fromRGB(162, 0, 255), function()
            FlyOn = not FlyOn
            local hrp = GetHRP()
            if FlyOn and hrp then
                local bv = Instance.new("BodyVelocity", hrp); bv.MaxForce = Vector3.new(1e6,1e6,1e6)
                local bg = Instance.new("BodyGyro", hrp); bg.MaxTorque = Vector3.new(1e6,1e6,1e6)
                task.spawn(function()
                    while FlyOn and hrp.Parent do
                        task.wait()
                        local cam = workspace.CurrentCamera
                        local h = GetHum()
                        if h then
                            local md = h.MoveDirection
                            bv.Velocity = md.Magnitude > 0 and (cam.CFrame.LookVector * md.Z + cam.CFrame.RightVector * md.X).Unit * 60 or Vector3.zero
                            bg.CFrame = cam.CFrame
                        end
                    end
                    if bv then bv:Destroy() end
                    if bg then bg:Destroy() end
                end)
            end
        end)

        local Noclip = false
        CreateBtn(BPly, "Noclip (Toggle)", Color3.fromRGB(255, 150, 0), function() Noclip = not Noclip end)
        RunService.Stepped:Connect(function() if Noclip and LocalPlayer.Character then for _, v in pairs(LocalPlayer.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end end)

        local TPs = {
            ["Spawn"] = Vector3.new(-33,4,-30), ["Delegacia"] = Vector3.new(-150,4,30), 
            ["Hospital"] = Vector3.new(-290,4,50), ["Banco"] = Vector3.new(-14,4,175),
            ["Escola"] = Vector3.new(-260,4,260), ["Praia Secreta"] = Vector3.new(-279,22,1116)
        }
        for n, v in pairs(TPs) do
            CreateBtn(BTP, "TP: "..n, Color3.fromRGB(0, 200, 255), function() if GetHRP() then GetHRP().CFrame = CFrame.new(v) end end)
        end

        CreateBtn(BItem, "ChainSaw", Color3.fromRGB(255, 0, 60), function() if Remotes.Tool then Remotes.Tool:InvokeServer("PickingTools", "ChainSaw") end end)
        CreateBtn(BItem, "MoneyGun", Color3.fromRGB(0, 255, 100), function() if Remotes.Tool then Remotes.Tool:InvokeServer("PickingTools", "MoneyGun") end end)
        CreateBtn(BItem, "Cannon", Color3.fromRGB(255, 150, 0), function() if Remotes.Tool then Remotes.Tool:InvokeServer("PickingTools", "Cannon") end end)
        CreateBtn(BItem, "Limpar Mochila", Color3.fromRGB(255, 0, 0), function() if Remotes.ClearTools then Remotes.ClearTools:FireServer() end end)

        CreateBtn(BCars, "Puxar Todos Carros", Color3.fromRGB(162, 0, 255), function()
            local hrp = GetHRP(); local vf = workspace:FindFirstChild("Vehicles")
            if hrp and vf then for _, c in pairs(vf:GetChildren()) do if c:IsA("Model") then pcall(function() c:PivotTo(hrp.CFrame * CFrame.new(math.random(-10,10),3,math.random(-10,10))) end) end end end
        end)
        CreateBtn(BCars, "Fling Todos Carros", Color3.fromRGB(255, 0, 60), function()
            local vf = workspace:FindFirstChild("Vehicles")
            if vf then for _, c in pairs(vf:GetChildren()) do local r = c.PrimaryPart; if r and not r.Anchored then r.AssemblyLinearVelocity = Vector3.new(math.random(-300,300),400,math.random(-300,300)) end end end
        end)

        local TBox = Instance.new("TextBox", BTroll)
        TBox.Size = UDim2.new(1, -10, 0, 30); TBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25); TBox.PlaceholderText = "Nome do Alvo"; Instance.new("UICorner", TBox).CornerRadius = UDim.new(0, 4)

        CreateBtn(BTroll, "Bring Sofá", Color3.fromRGB(255, 150, 0), function()
            local pl = Players:FindFirstChild(TBox.Text)
            if pl and pl.Character and Remotes.Props and GetHRP() then
                local th = pl.Character:FindFirstChild("HumanoidRootPart")
                if th then Remotes.Props:FireServer("Couch", th.CFrame); task.wait(0.2); Remotes.Props:FireServer("Couch", GetHRP().CFrame * CFrame.new(0,0,-3)) end
            end
        end)
        CreateBtn(BTroll, "Void Sofá (Matar)", Color3.fromRGB(255, 0, 60), function()
            local pl = Players:FindFirstChild(TBox.Text)
            if pl and pl.Character and Remotes.Props then
                local th = pl.Character:FindFirstChild("HumanoidRootPart")
                if th then Remotes.Props:FireServer("Couch", th.CFrame); task.wait(0.2); Remotes.Props:FireServer("Couch", CFrame.new(0,-450,0)) end
            end
        end)

        CreateBtn(BFam, "Criar Família", Color3.fromRGB(162, 0, 255), function() if Remotes.BabyFollow then Remotes.BabyFollow:FireServer("CreateFamily") end end)
        CreateBtn(BFam, "Spawnar Bebê", Color3.fromRGB(0, 200, 255), function() if Remotes.BabyFollow then Remotes.BabyFollow:FireServer("SpawnChild", "Boy") end end)
        CreateBtn(BFam, "Deletar Bebê", Color3.fromRGB(255, 0, 60), function() if Remotes.BabyFollow then Remotes.BabyFollow:FireServer("DeleteFollowCharacter") end end)

        CreateBtn(BHouse, "Trancar Casa (Banir Todos)", Color3.fromRGB(255, 0, 60), function()
            if Remotes.PlayersHouse then for _, p in pairs(Players:GetPlayers()) do if p ~= LocalPlayer then Remotes.PlayersHouse:FireServer("BanPlayerFromHouse", p) end end end
        end)

        local EspOn = false
        CreateBtn(BVis, "ESP (Ligar/Desligar)", Color3.fromRGB(0, 255, 100), function()
            EspOn = not EspOn
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    if EspOn then
                        local h = Instance.new("Highlight", p.Character); h.Name = "M4ESP"; h.FillColor = Color3.fromRGB(255,0,60)
                        local b = Instance.new("BillboardGui", p.Character.Head); b.Name = "M4BB"; b.Size = UDim2.new(0,100,0,50); b.AlwaysOnTop = true
                        local t = Instance.new("TextLabel", b); t.Size = UDim2.new(1,0,1,0); t.BackgroundTransparency = 1; t.Text = p.Name; t.TextColor3 = Color3.new(1,1,1)
                    else
                        if p.Character:FindFirstChild("M4ESP") then p.Character.M4ESP:Destroy() end
                        if p.Character.Head:FindFirstChild("M4BB") then p.Character.Head.M4BB:Destroy() end
                    end
                end
            end
        end)

        CreateBtn(BOut, "Copiar Roupa do Alvo", Color3.fromRGB(162, 0, 255), function()
            local pl = Players:FindFirstChild(TBox.Text)
            if pl and pl.Character and LocalPlayer.Character then
                local d = pl.Character.Humanoid:GetAppliedDescription()
                if d then LocalPlayer.Character.Humanoid:ApplyDescription(d) end
            end
        end)

        local MBox = Instance.new("TextBox", BMus)
        MBox.Size = UDim2.new(1, -10, 0, 30); MBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25); MBox.PlaceholderText = "ID da Música"; Instance.new("UICorner", MBox).CornerRadius = UDim.new(0, 4)
        CreateBtn(BMus, "Tocar Música", Color3.fromRGB(0, 255, 100), function()
            local id = tonumber(MBox.Text)
            if GetHRP() and id then local s = Instance.new("Sound", GetHRP()); s.SoundId = "rbxassetid://"..id; s.Volume = 3; s:Play() end
        end)

        BtnPly.MouseButton1Click:Fire()
    end)

    CreateBtn(TabUtil, "Rejoin Server", Color3.fromRGB(255, 150, 0), function()
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end)
    CreateBtn(TabUtil, "Fechar Painel", Color3.fromRGB(255, 0, 60), function()
        ScreenGui:Destroy()
    end)

    BtnGames.MouseButton1Click:Fire()
end

CheckBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text == "86050711" then
        CheckBtn.Text = "CORRETO!"
        CheckBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(1)
        LoadMainPanel()
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "KEY INCORRETA!"
    end
end)
