 local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

for _, gui in pairs(playerGui:GetDescendants()) do
    if gui:IsA("TextLabel") and gui.Text:match("%d+:%d+ [AP]M") then
        local parent = gui.Parent
        if parent and parent:IsA("GuiObject") then
            parent:Destroy()
        else
            gui:Destroy()
        end
    end
end

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local activeNotifications = {}

local function CreateNotification(title, message, duration)
    duration = duration or 3

    -- Verifica se a ScreenGui já existe
    local screenGui = CoreGui:FindFirstChild("AnexedNotificationUI")
    if not screenGui then
        screenGui = Instance.new("ScreenGui")
        screenGui.IgnoreGuiInset = true
        screenGui.Name = "AnexedNotificationUI"
        screenGui.Parent = CoreGui
    end

    -- Frame da notificação
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 260, 0, 70)
    frame.Position = UDim2.new(1, 0, 1, 0) -- Começa fora da tela
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    frame.BackgroundTransparency = 0.4
    frame.BorderSizePixel = 0
    frame.AnchorPoint = Vector2.new(1, 1)
    frame.ClipsDescendants = true
    frame.ZIndex = 10
    frame.Parent = screenGui

    local uiCorner = Instance.new("UICorner", frame)
    uiCorner.CornerRadius = UDim.new(0, 10)

    -- Título
    local titleLabel = Instance.new("TextLabel", frame)
    titleLabel.Size = UDim2.new(1, -20, 0, 25)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 16
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left

    -- Mensagem
    local messageLabel = Instance.new("TextLabel", frame)
    messageLabel.Size = UDim2.new(1, -20, 0, 20)
    messageLabel.Position = UDim2.new(0, 10, 0, 35)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = message
    messageLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextSize = 14
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left

    -- Adiciona à lista de notificações
    table.insert(activeNotifications, frame)

    -- Reorganiza todas as notificações
    for i, notif in ipairs(activeNotifications) do
        local targetPosition = UDim2.new(1, -20, 1, -80 - ((i - 1) * 80))
        TweenService:Create(notif, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Position = targetPosition
        }):Play()
    end

    -- Esperar e remover notificação
    task.delay(duration, function()
        -- Remover da lista
        for i, v in ipairs(activeNotifications) do
            if v == frame then
                table.remove(activeNotifications, i)
                break
            end
        end

        -- Animação de saída
        local outTween = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 0, 1, 0)
        })
        outTween:Play()

        outTween.Completed:Connect(function()
            frame:Destroy()
            -- Reorganiza novamente as que ficaram
            for i, notif in ipairs(activeNotifications) do
                local targetPosition = UDim2.new(1, -20, 1, -80 - ((i - 1) * 80))
                TweenService:Create(notif, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = targetPosition
                }):Play()
            end
        end)
    end)
end

-- Exemplos separados (pode executar isoladamente)
CreateNotification(" Sucesso!", "Bem-vindo(a) ", 3)

local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Cat558-uz/Hhg/refs/heads/main/LibTeste.txt"))()

local Window = redzlib:MakeWindow({
    Title = "Haven Scripts | BROOKHAVEN | Studio Sys",
    SubTitle = "by Kit_cynALT BK_FAXBR",
    SaveFolder = "ConfigFolder"
})

Window:AddMinimizeButton({
    Button = { Image = "rbxassetid://119245873411783", BackgroundTransparency = 7 },
    Corner = { CornerRadius = UDim.new(0, 8) },
})

-- Aba Home
local Tab1 = Window:MakeTab({ "Home", "cloud" })

local function detectExecutor()
    if identifyexecutor then
        return identifyexecutor()
    elseif syn then
        return "Synapse X"
    elseif KRNL_LOADED then
        return "KRNL"
    elseif is_sirhurt_closure then
        return "SirHurt"
    elseif pebc_execute then
        return "ProtoSmasher"
    elseif getexecutorname then
        return getexecutorname()
    else
        return "Executor Desconhecido"
    end
end

local executorName = detectExecutor()

local Paragraph = Tab1:AddParagraph({"Execultor", executorName})

local Paragraph = Tab1:AddParagraph({"Studio Anexed", "obrigado por ler"})

local Paragraph = Tab1:AddParagraph({"Kit_cynALT  and BK_FAXBR OWNERs", "maioria dos scripts meu"})

local Paragraph = Tab1:AddParagraph({"Dailly <Tester", "nÃ£o usou exexutor mais ajudou em testes"})

local Paragraph = Tab1:AddParagraph({"Jao Owner do Gumball Hub >Nome antigo", "Co Owener Obrigado Alias."})

local Paragraph = Tab1:AddParagraph({"so para os Parceiros Nosso", "SCRIPT CONFIDENCIAL"})

local Section = Tab1:AddSection({"Outros / Tipos"})

Tab1:AddButton({
    Name = "Rejoin Server",
    Callback = function()
    
    game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Havens UI��",
    Text = "rejoing..",
    Icon = "rbxthumb://type=Asset&id=119245873411783&w=150&h=150",
    Duration = 0.5
})
        local TeleportService = game:GetService("TeleportService")
        local Players = game:GetService("Players")

        TeleportService:Teleport(game.PlaceId, Players.LocalPlayer)
    end
})

Tab1:AddButton({
    Name = "Abrir Console",
    Callback = function()
        local player = game:GetService("Players").LocalPlayer
        print("[LOL BOT]  User [" .. player.Name .. "]")

        local StarterGui = game:GetService("StarterGui")
        pcall(function()
            StarterGui:SetCore("DevConsoleVisible", true)
        end)
    end
})

Tab1:AddButton({
    Name = "UI' GLITCH [NEW]",
    Callback = function()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

-- Variável para controle do loop
local glitchActive = false
local currentLoop = nil

-- Criar GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "GlitchV3_GUI"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local function createRound(instance, radius)
	local uicorner = Instance.new("UICorner")
	uicorner.CornerRadius = UDim.new(0, radius or 8)
	uicorner.Parent = instance
end

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 350, 0, 220)
Frame.Position = UDim2.new(0.5, -175, 0.5, -110)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Active = true
Frame.Draggable = true
Frame.BorderSizePixel = 0
Frame.BackgroundTransparency = 0.05
createRound(Frame)

-- Título
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "🔧 Glitch V3. | version 4.487v"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

-- Caixa de texto
local TextBox = Instance.new("TextBox", Frame)
TextBox.Size = UDim2.new(1, -20, 0, 35)
TextBox.Position = UDim2.new(0, 10, 0, 40)
TextBox.PlaceholderText = "Digite parte do nome ou nickname"
TextBox.Text = ""
TextBox.ClearTextOnFocus = false
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.Font = Enum.Font.Gotham
TextBox.TextSize = 14
TextBox.BorderSizePixel = 0
createRound(TextBox)

-- Imagem do avatar
local Avatar = Instance.new("ImageLabel", Frame)
Avatar.Size = UDim2.new(0, 60, 0, 60)
Avatar.Position = UDim2.new(0, 10, 0, 85)
Avatar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Avatar.Image = ""
Avatar.BorderSizePixel = 0
createRound(Avatar)

-- Nome e nickname
local PlayerName = Instance.new("TextLabel", Frame)
PlayerName.Size = UDim2.new(1, -80, 0, 30)
PlayerName.Position = UDim2.new(0, 80, 0, 85)
PlayerName.Text = "Nome: -"
PlayerName.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerName.BackgroundTransparency = 1
PlayerName.Font = Enum.Font.Gotham
PlayerName.TextSize = 14
PlayerName.TextXAlignment = Enum.TextXAlignment.Left

local PlayerNick = Instance.new("TextLabel", Frame)
PlayerNick.Size = UDim2.new(1, -80, 0, 30)
PlayerNick.Position = UDim2.new(0, 80, 0, 110)
PlayerNick.Text = "Nickname: -"
PlayerNick.TextColor3 = Color3.fromRGB(200, 200, 200)
PlayerNick.BackgroundTransparency = 1
PlayerNick.Font = Enum.Font.Gotham
PlayerNick.TextSize = 14
PlayerNick.TextXAlignment = Enum.TextXAlignment.Left

-- Botão
local Button = Instance.new("TextButton", Frame)
Button.Size = UDim2.new(1, -20, 0, 40)
Button.Position = UDim2.new(0, 10, 0, 160)
Button.Text = "🟢 Ativar Glitch"
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.BackgroundColor3 = Color3.fromRGB(50, 120, 50)
Button.Font = Enum.Font.GothamBold
Button.TextSize = 16
Button.BorderSizePixel = 0
createRound(Button)

-- Buscar player parcial
local function findPlayerByPartialName(partial)
    partial = partial:lower()
    for _, player in pairs(Players:GetPlayers()) do
        if player.Name:lower():find(partial) or player.DisplayName:lower():find(partial) then
            return player
        end
    end
    return nil
end

-- Atualiza preview
local function updatePlayerInfo()
	local text = TextBox.Text
	local target = findPlayerByPartialName(text)

	if target then
		PlayerName.Text = "Nome: " .. target.Name
		PlayerNick.Text = "Nickname: " .. target.DisplayName
		local thumb = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. target.UserId .. "&width=420&height=420&format=png"
		Avatar.Image = thumb
	else
		PlayerName.Text = "Nome: -"
		PlayerNick.Text = "Nickname: -"
		Avatar.Image = ""
	end
end

TextBox:GetPropertyChangedSignal("Text"):Connect(updatePlayerInfo)

-- Iniciar glitch
local function startGlitch(targetPlayer)
    if currentLoop then task.cancel(currentLoop) end
    glitchActive = true
    Button.Text = "🔴 Desativar Glitch"
    Button.BackgroundColor3 = Color3.fromRGB(140, 50, 50)

    currentLoop = task.spawn(function()
        while glitchActive and targetPlayer and targetPlayer.Parent == Players do
            local hrp = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local args = {
                    [1] = hrp,
                    [2] = hrp,
                    [3] = Vector3.new(100000000376832, 100000000376832, 100000000376832),
                    [4] = Vector3.new(0/0, 0/0, 0/0),
                    [5] = LocalPlayer.Backpack:FindFirstChild("Assault") and LocalPlayer.Backpack.Assault:FindFirstChild("GunScript_Local") and LocalPlayer.Backpack.Assault.GunScript_Local:FindFirstChild("MuzzleEffect"),
                    [6] = LocalPlayer.Backpack:FindFirstChild("Assault") and LocalPlayer.Backpack.Assault:FindFirstChild("GunScript_Local") and LocalPlayer.Backpack.Assault.GunScript_Local:FindFirstChild("HitEffect"),
                    [7] = 0,
                    [8] = 0,
                    [9] = { [1] = false },
                    [10] = {
                        [1] = 25,
                        [2] = Vector3.new(100, 100, 100),
                        [3] = BrickColor.new(29),
                        [4] = 0.25,
                        [5] = Enum.Material.SmoothPlastic,
                        [6] = 0.25
                    },
                    [11] = true,
                    [12] = false
                }

                local remote = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild("1Gu1n")
                if remote then
                    remote:FireServer(unpack(args))
                end
            end
            task.wait(0.1)
        end

        Button.Text = "🟢 Ativar Glitch"
        Button.BackgroundColor3 = Color3.fromRGB(50, 120, 50)
        glitchActive = false
    end)
end

-- Parar glitch
local function stopGlitch()
    glitchActive = false
    if currentLoop then
        task.cancel(currentLoop)
        currentLoop = nil
    end
    Button.Text = "🟢 Ativar Glitch"
    Button.BackgroundColor3 = Color3.fromRGB(50, 120, 50)
end

-- Clique
Button.MouseButton1Click:Connect(function()
    if glitchActive then
        stopGlitch()
        return
    end

    local partialName = TextBox.Text
    local targetPlayer = findPlayerByPartialName(partialName)

    if targetPlayer then
        startGlitch(targetPlayer)

        targetPlayer.AncestryChanged:Connect(function()
            if not targetPlayer:IsDescendantOf(Players) then
                stopGlitch()
            end
        end)
    else
        warn("Nenhum jogador encontrado")
    end
end)

    end
})

local Paragraph = Tab1:AddParagraph({"Aviso", "obrigado por usar"})

local TabPlayers = Window:MakeTab({ "Players", "rbxassetid://10709818534" })

local viewing = false
local loopTP = false
local selectedPlayer = nil
local cam = workspace.CurrentCamera
local player = game.Players.LocalPlayer

-- Lista de nomes proibidos
local blockedUsers = {
    [""] = true,
    ["Juju_dupix1302"] = true,
    ["BK_FAXBR"] = true,
    ["fandofgg"] = true,
    ["packj0"] = true,
    ["kit_cynALT"] = true,
    ["MeDKS3"] = true
}

-- Função para encontrar jogador pelo nome (parcial ou completo)
local function findPlayerByName(name)
    name = name:lower()
    for _, plr in ipairs(game.Players:GetPlayers()) do
        if plr.Name:lower():sub(1, #name) == name then
            return plr.Name
        end
    end
    return nil
end

-- Caixa de texto para definir o player alvo
TabPlayers:AddTextBox({
    Name = "Digite nome",
    Default = "",
    TextDisappear = false,
    Callback = function(Value)
        local match = findPlayerByName(Value)
        if match then
            if blockedUsers[match] then
                print("Este usuário não pode ser selecionado como alvo.")
                selectedPlayer = nil
            else
                selectedPlayer = match
                print("FOUND your USER:", selectedPlayer)
            end
        else
            print("No Found.")
        end
    end
})

local viewing = false
local cam = workspace.CurrentCamera
local player = game.Players.LocalPlayer

-- Função de notificação com imagem
local function ShowPlayerNotification(plr)
    local username = plr.Name
    local displayname = plr.DisplayName

    local thumbUrl = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. plr.UserId .. "&width=150&height=150&format=png"

    local playerGui = player:WaitForChild("PlayerGui")
    local screenGui = playerGui:FindFirstChild("AnexedNotificationUI")
    if not screenGui then
        screenGui = Instance.new("ScreenGui")
        screenGui.IgnoreGuiInset = true
        screenGui.Name = "AnexedNotificationUI"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = playerGui
    end

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 200, 0, 60)
    frame.Position = UDim2.new(1, 0, 0, -10)
    frame.AnchorPoint = Vector2.new(1, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ZIndex = 20
    frame.Parent = screenGui

    local image = Instance.new("ImageLabel", frame)
    image.Size = UDim2.new(0, 40, 0, 40)
    image.Position = UDim2.new(0, 10, 0, 10)
    image.BackgroundTransparency = 1
    image.Image = thumbUrl

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, -60, 0, 20)
    title.Position = UDim2.new(0, 60, 0, 8)
    title.BackgroundTransparency = 1
    title.Text = "Visualizando " .. displayname
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left

    local subtitle = Instance.new("TextLabel", frame)
    subtitle.Size = UDim2.new(1, -60, 0, 18)
    subtitle.Position = UDim2.new(0, 60, 0, 30)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "@" .. username
    subtitle.TextColor3 = Color3.new(1, 1, 1)
    subtitle.Font = Enum.Font.Gotham
    subtitle.TextSize = 12
    subtitle.TextXAlignment = Enum.TextXAlignment.Left

    local TweenService = game:GetService("TweenService")
    local enterTween = TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
        Position = UDim2.new(1, -10, 0, 10)
    })
    enterTween:Play()

    task.delay(3, function()
        local exitTween = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Position = UDim2.new(1, 0, 0, -60)
        })
        exitTween:Play()
        exitTween.Completed:Wait()
        frame:Destroy()
    end)
end

-- Notificação de saída
local function ShowLeaveNotification(playerName)
    local playerGui = player:WaitForChild("PlayerGui")
    local screenGui = playerGui:FindFirstChild("AnexedNotificationUI")
    if not screenGui then
        screenGui = Instance.new("ScreenGui")
        screenGui.IgnoreGuiInset = true
        screenGui.Name = "AnexedNotificationUI"
        screenGui.ResetOnSpawn = false
        screenGui.Parent = playerGui
    end

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 240, 0, 40)
    frame.Position = UDim2.new(1, 0, 0, -10)
    frame.AnchorPoint = Vector2.new(1, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ZIndex = 20
    frame.Parent = screenGui

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, -20, 1, -10)
    title.Position = UDim2.new(0, 10, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "@" .. playerName .. " saiu do jogo"
    title.TextColor3 = Color3.fromRGB(255, 120, 120)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left

    local TweenService = game:GetService("TweenService")
    local enterTween = TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
        Position = UDim2.new(1, -10, 0, 10)
    })
    enterTween:Play()

    task.delay(3, function()
        local exitTween = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Position = UDim2.new(1, 0, 0, -60)
        })
        exitTween:Play()
        exitTween.Completed:Wait()
        frame:Destroy()
    end)
end

-- Toggle View com notificação e auto-unview
TabPlayers:AddToggle({
    Name = "View",
    Callback = function(Value)
        viewing = Value
        if viewing then
            task.spawn(function()
                local shown = false
                while viewing do
                    local target = game.Players:FindFirstChild(selectedPlayer)
                    if target then
                        if not shown then
                            ShowPlayerNotification(target)
                            shown = true
                        end
                        local character = target.Character or target.CharacterAdded:Wait()
                        local humanoid = character:FindFirstChild("Humanoid")
                        if humanoid then
                            cam.CameraSubject = humanoid
                        end
                    else
                        -- Jogador saiu
                        ShowLeaveNotification(selectedPlayer)
                        viewing = false
                        local myChar = player.Character
                        if myChar and myChar:FindFirstChild("Humanoid") then
                            cam.CameraSubject = myChar.Humanoid
                        end
                        break
                    end
                    task.wait(0.1)
                end
            end)
        else
            local myChar = player.Character
            if myChar and myChar:FindFirstChild("Humanoid") then
                cam.CameraSubject = myChar.Humanoid
            end
        end
    end
})

TabPlayers:AddButton({
    Name = "Teleport",
    Callback = function()
        local Players = game:GetService("Players")
        local Workspace = game:GetService("Workspace")
        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local HRP = Character:FindFirstChild("HumanoidRootPart")

        if not selectedPlayer then
            warn("Nenhum jogador selecionado.")
            return
        end

        local target = Players:FindFirstChild(selectedPlayer)
        if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
            warn("User no Found")
            return
        end

        local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
        HRP.CFrame = targetHRP.CFrame + Vector3.new(0, 3, 0) -- TP acima do player
    end
})

TabPlayers:AddToggle({
    Name = "Loop TP",
    Callback = function(Value)
        loopTP = Value
        if loopTP then
            task.spawn(function()
                while loopTP do
                    local target = game.Players:FindFirstChild(selectedPlayer)
                    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        local myChar = player.Character
                        if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                            -- Teleporta exatamente para a posição do HumanoidRootPart do alvo
                            myChar.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
                        end
                    end
                    task.wait(0.02)
                end
            end)
        end
    end
})

local espEnabled = false
local playerConnections = {}

-- Função para calcular a distância
local function getDistance(character)
    if character and character:FindFirstChild("HumanoidRootPart") then
        return math.floor((character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude)
    end
    return 0
end

-- Função para calcular dias desde a criação da conta
local function getAccountAge(player)
    return player.AccountAge or 0
end

-- Criar ESP
local function createESP(player)
    if player == game.Players.LocalPlayer then return end

    local function setupESP(character)
        if not character:FindFirstChild("Head") then
            character:WaitForChild("Head")
        end
        if not character:FindFirstChildOfClass("Humanoid") then
            character:WaitForChild("Humanoid")
        end

        if character:FindFirstChild("ESP_Highlight") then return end

        local highlight = Instance.new("Highlight")
        highlight.Name = "ESP_Highlight"
        highlight.FillColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Parent = character

        local billboardGui = Instance.new("BillboardGui")
        billboardGui.Name = "ESP_Info"
        billboardGui.Size = UDim2.new(0, 170, 0, 40)
        billboardGui.StudsOffset = Vector3.new(0, 3, 0)
        billboardGui.Adornee = character.Head
        billboardGui.AlwaysOnTop = true
        billboardGui.Parent = character

        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.TextColor3 = Color3.new(1, 1, 1)
        textLabel.TextStrokeTransparency = 0.5
        textLabel.TextScaled = true
        textLabel.Font = Enum.Font.GothamBold
        textLabel.Parent = billboardGui

        local function updateInfo()
            if character and character:FindFirstChild("Humanoid") and character.PrimaryPart then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                local distance = getDistance(character)
                local age = getAccountAge(player)
                textLabel.Text = string.format("%s | Vida: %d | Dist: %d | Idade: %d dias", player.Name, math.floor(humanoid.Health), distance, age)
            end
        end

        local lastUpdate = 0
        local connection
        connection = game:GetService("RunService").Heartbeat:Connect(function()
            if not espEnabled then
                if connection then connection:Disconnect() end
                return
            end
            if tick() - lastUpdate > 1 then
                updateInfo()
                lastUpdate = tick()
            end
        end)

        updateInfo()
    end

    if player.Character then
        setupESP(player.Character)
    end

    if playerConnections[player] then
        playerConnections[player]:Disconnect()
    end

    playerConnections[player] = player.CharacterAdded:Connect(function(char)
        if espEnabled then
            char:WaitForChild("HumanoidRootPart", 5)
            setupESP(char)
        end
    end)
end

local function removeESP(player)
    if player.Character then
        if player.Character:FindFirstChild("ESP_Highlight") then
            player.Character.ESP_Highlight:Destroy()
        end
        if player.Character:FindFirstChild("ESP_Info") then
            player.Character.ESP_Info:Destroy()
        end
    end
end

local function enableESP()
    espEnabled = true
    for _, player in ipairs(game.Players:GetPlayers()) do
        createESP(player)
    end

    if playerConnections["PlayerAdded"] then
        playerConnections["PlayerAdded"]:Disconnect()
    end

    playerConnections["PlayerAdded"] = game.Players.PlayerAdded:Connect(function(player)
        createESP(player)
    end)
end

local function disableESP()
    espEnabled = false
    for _, player in ipairs(game.Players:GetPlayers()) do
        removeESP(player)
        if playerConnections[player] then
            playerConnections[player]:Disconnect()
            playerConnections[player] = nil
        end
    end

    if playerConnections["PlayerAdded"] then
        playerConnections["PlayerAdded"]:Disconnect()
        playerConnections["PlayerAdded"] = nil
    end
end

TabPlayers:AddToggle({
    Name = "Esp Player< All",
    Default = false,
    Callback = function(state)
        if state then
            enableESP()
        else
            disableESP()
        end
    end
})

TabPlayers:AddSection({ "abaixo kills e tools" })

local cam = workspace.CurrentCamera
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local flingActive = false

TabPlayers:AddToggle({
    Name = "fling Croch",
    Description = "Faz o jogador voar com física bruta, usando delay e posição compensada.",
    Default = false,
    Callback = function(state)
        flingActive = state
        if state and selectedPlayer then
            local target = Players:FindFirstChild(selectedPlayer)
            if not target or not target.Character then return end

            -- Ativa Couch no início
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")

            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local tRoot = target.Character:FindFirstChild("HumanoidRootPart")
            if not root or not tRoot then return end

            local hum = char:FindFirstChildOfClass("Humanoid")
            local original = root.CFrame

            local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
            if tool then tool.Parent = char end

            workspace.FallenPartsDestroyHeight = -math.huge

            local bv = Instance.new("BodyVelocity")
            bv.Name = "FlingForce"
            bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.Parent = root

            hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
            hum.PlatformStand = false

            cam.CameraSubject = tRoot

            task.spawn(function()
                local angle = 0
                while flingActive and target and target.Character and target.Character:FindFirstChildOfClass("Humanoid") do
                    local tHum = target.Character:FindFirstChildOfClass("Humanoid")
                    if tHum.Sit then break end

                    local moveDir = tHum.MoveDirection
                    local offset = Vector3.new(0, 0, 0)

                    if moveDir.Magnitude >= 0.1 then
                        local speed = tHum.WalkSpeed
                        if speed >= 15 then
                            offset = moveDir.Unit * 6
                        end
                    end

                    angle += 30
                    root.CFrame = CFrame.new(tRoot.Position + offset + Vector3.new(0, 1, 0)) * CFrame.Angles(math.rad(angle), 0, 0)
                    root.Velocity = Vector3.new(9e8, 9e8, 9e8)
                    root.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
                    task.wait()
                end

                flingActive = false
                bv:Destroy()
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                hum.PlatformStand = false
                root.CFrame = original
                cam.CameraSubject = hum

                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.Velocity = Vector3.zero
                        p.RotVelocity = Vector3.zero
                    end
                end

                hum:UnequipTools()

                -- Reativa Couch no final
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
            end)
        end
    end
})

local bringActive = false

TabPlayers:AddToggle({
    Name = "Bring Croch",
    Description = "Bring player mais Atualizado",
    Default = false,
    Callback = function(state)
        bringActive = state
        if state and selectedPlayer then
            local target = Players:FindFirstChild(selectedPlayer)
            if not target or not target.Character then return end

            -- Ativa Couch no início
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")

            local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local tRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
            if not root or not tRoot then return end

            local char = LocalPlayer.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local originalPos = root.Position

            local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
            if tool then tool.Parent = char end

            hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
            hum.PlatformStand = false
            cam.CameraSubject = tRoot

            local align = Instance.new("BodyPosition")
            align.Name = "BringPosition"
            align.MaxForce = Vector3.new(1/0, 1/0, 1/0)
            align.D = 10
            align.P = 30000
            align.Position = root.Position
            align.Parent = tRoot

            task.spawn(function()
                local angle = 0
                while bringActive and target and target.Character and target.Character:FindFirstChildOfClass("Humanoid") do
                    local tHum = target.Character:FindFirstChildOfClass("Humanoid")
                    if not tHum or tHum.Sit then break end

                    angle += 50

                    -- Calcula offset com base no movimento
                    local moveDir = tHum.MoveDirection
                    local offset = Vector3.new(0, 2, 0) -- padrão

                    if moveDir.Magnitude >= 0.1 then
                        local speed = tHum.WalkSpeed
                        if speed >= 15 then
                            offset = moveDir.Unit * 5 + Vector3.new(0, 2, 0) -- 5 studs à frente e 2 para cima
                        end
                    end

                    root.CFrame = tRoot.CFrame * CFrame.new(0, 2, 0) * CFrame.Angles(math.rad(angle), 0, 0)
                    align.Position = root.Position + offset
                    task.wait()
                end

                bringActive = false
                align:Destroy()
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                hum.PlatformStand = false
                cam.CameraSubject = hum

                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.Velocity = Vector3.zero
                        p.RotVelocity = Vector3.zero
                    end
                end

                task.wait(0.1)
                root.Anchored = true
                root.CFrame = CFrame.new(originalPos + Vector3.new(0, 5, 0))
                task.wait(0.2)
                root.Anchored = false

                -- Reativa Couch no final
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
            end)
        end
    end
})

TabPlayers:AddButton({
    Name = "Give Coch <",
    Callback = function()
        local args = {
    [1] = "PickingTools",
    [2] = "Couch"
}

game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))

    end
})

TabPlayers:AddSection({ " Tools.-" })

TabPlayers:AddButton({
  Name = "Click Fling Portas [Beta]",
Description = "Para Usar, Recomendo chegar perto de outras portas, apos ela ir atÃ© vocÃª, clique no jogador que deseja flingar",
  Callback = function()
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

-- Alvo invisÃ­vel (BlackHole)
local BlackHole = Instance.new("Part")
BlackHole.Size = Vector3.new(100000, 100000, 100000)
BlackHole.Transparency = 1
BlackHole.Anchored = true
BlackHole.CanCollide = false
BlackHole.Name = "BlackHoleTarget"
BlackHole.Parent = Workspace

-- Attachment base no BlackHole
local baseAttachment = Instance.new("Attachment")
baseAttachment.Name = "Luscaa_BlackHoleAttachment"
baseAttachment.Parent = BlackHole

-- Atualiza posiÃ§Ã£o do BlackHole
RunService.Heartbeat:Connect(function()
	BlackHole.CFrame = HRP.CFrame
end)

-- Lista de portas controladas
local ControlledDoors = {}

-- Prepara uma porta para ser controlada
local function SetupPart(part)
	if not part:IsA("BasePart") or part.Anchored or not string.find(part.Name, "Door") then return end
	if part:FindFirstChild("Luscaa_Attached") then return end

	part.CanCollide = false

	for _, obj in ipairs(part:GetChildren()) do
		if obj:IsA("AlignPosition") or obj:IsA("Torque") or obj:IsA("Attachment") then
			obj:Destroy()
		end
	end

	local marker = Instance.new("BoolValue", part)
	marker.Name = "Luscaa_Attached"

	local a1 = Instance.new("Attachment", part)

	local align = Instance.new("AlignPosition", part)
	align.Attachment0 = a1
	align.Attachment1 = baseAttachment
	align.MaxForce = 1e20
	align.MaxVelocity = math.huge
	align.Responsiveness = 99999

	local torque = Instance.new("Torque", part)
	torque.Attachment0 = a1
	torque.RelativeTo = Enum.ActuatorRelativeTo.World
	torque.Torque = Vector3.new(
		math.random(-10e5, 10e5) * 10000,
		math.random(-10e5, 10e5) * 10000,
		math.random(-10e5, 10e5) * 10000
	)

	table.insert(ControlledDoors, {Part = part, Align = align})
end

-- Detecta e prepara portas existentes
for _, obj in ipairs(Workspace:GetDescendants()) do
	if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
		SetupPart(obj)
	end
end

-- Novas portas no futuro
Workspace.DescendantAdded:Connect(function(obj)
	if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
		SetupPart(obj)
	end
end)

-- Flinga jogador com timeout e retorno
local function FlingPlayer(player)
	local char = player.Character
	if not char then return end
	local targetHRP = char:FindFirstChild("HumanoidRootPart")
	if not targetHRP then return end

	local targetAttachment = targetHRP:FindFirstChild("SHNMAX_TargetAttachment")
	if not targetAttachment then
		targetAttachment = Instance.new("Attachment", targetHRP)
		targetAttachment.Name = "SHNMAX_TargetAttachment"
	end

	for _, data in ipairs(ControlledDoors) do
		if data.Align then
			data.Align.Attachment1 = targetAttachment
		end
	end

	local start = tick()
	local flingDetected = false

	while tick() - start < 5 do
		if targetHRP.Velocity.Magnitude >= 20 then
			flingDetected = true
			break
		end
		RunService.Heartbeat:Wait()
	end

	-- Sempre retorna as portas
	for _, data in ipairs(ControlledDoors) do
		if data.Align then
			data.Align.Attachment1 = baseAttachment
		end
	end
end

-- Clique (funciona no mobile)
UserInputService.TouchTap:Connect(function(touchPositions, processed)
	if processed then return end
	local pos = touchPositions[1]
	local camera = Workspace.CurrentCamera
	local unitRay = camera:ScreenPointToRay(pos.X, pos.Y)
	local raycast = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000)

	if raycast and raycast.Instance then
		local hit = raycast.Instance
		local player = Players:GetPlayerFromCharacter(hit:FindFirstAncestorOfClass("Model"))
		if player and player ~= LocalPlayer then
			FlingPlayer(player)
		end
	end
end)
  end
})

TabPlayers:AddButton({
    Name = "Click Kill Couch (Tool)",
    Callback = function()

local jogadores = game:GetService("Players")
local rep = game:GetService("ReplicatedStorage")
local loop = game:GetService("RunService")
local mundo = game:GetService("Workspace")
local entrada = game:GetService("UserInputService")

local eu = jogadores.LocalPlayer
local cam = mundo.CurrentCamera

local NOME_FERRAMENTA = "Click Kill Couch"
local ferramentaEquipada = false
local nomeAlvo = nil
local loopTP = nil
local sofaEquipado = false
local base = nil
local posInicial = nil
local raiz = nil

local mochila = eu:WaitForChild("Backpack")
if not mochila:FindFirstChild(NOME_FERRAMENTA) then
	local ferramenta = Instance.new("Tool")
	ferramenta.Name = NOME_FERRAMENTA
	ferramenta.RequiresHandle = false
	ferramenta.CanBeDropped = false

	ferramenta.Equipped:Connect(function()
		ferramentaEquipada = true
	end)

	ferramenta.Unequipped:Connect(function()
		ferramentaEquipada = false
		nomeAlvo = nil
		limparSofa()
	end)

	ferramenta.Parent = mochila
end

function limparSofa()
	if loopTP then
		loopTP:Disconnect()
		loopTP = nil
	end

	if sofaEquipado then
		local boneco = eu.Character
		if boneco then
			local sofa = boneco:FindFirstChild("Couch")
			if sofa then
				sofa.Parent = eu.Backpack
				sofaEquipado = false
			end
		end
	end

	if base then
		base:Destroy()
		base = nil
	end

	if getgenv().AntiSit then
		getgenv().AntiSit:Set(false)
	end

	local humano = eu.Character and eu.Character:FindFirstChildOfClass("Humanoid")
	if humano then
		humano:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
		humano:ChangeState(Enum.HumanoidStateType.GettingUp)
	end

	if posInicial and raiz then
		raiz.CFrame = posInicial
		posInicial = nil
	end
end

function pegarSofa()
	local boneco = eu.Character
	if not boneco then return end
	local mochila = eu.Backpack

	if not mochila:FindFirstChild("Couch") and not boneco:FindFirstChild("Couch") then
		local args = { "PickingTools", "Couch" }
		rep.RE["1Too1l"]:InvokeServer(unpack(args))
		task.wait(0.1)
	end

	local sofa = mochila:FindFirstChild("Couch") or boneco:FindFirstChild("Couch")
	if sofa then
		sofa.Parent = boneco
		sofaEquipado = true
	end
end

function posAleatoriaAbaixo(boneco)
	local rp = boneco:FindFirstChild("HumanoidRootPart")
	if not rp then return Vector3.new() end
	local offset = Vector3.new(math.random(-2, 2), -5.1, math.random(-2, 2))
	return rp.Position + offset
end

function tpAbaixo(alvo)
	if not alvo or not alvo.Character or not alvo.Character:FindFirstChild("HumanoidRootPart") then return end

	local meuBoneco = eu.Character
	local minhaRaiz = meuBoneco and meuBoneco:FindFirstChild("HumanoidRootPart")
	local humano = meuBoneco and meuBoneco:FindFirstChildOfClass("Humanoid")

	if not minhaRaiz or not humano then return end

	humano:SetStateEnabled(Enum.HumanoidStateType.Physics, false)

	if not base then
		base = Instance.new("Part")
		base.Size = Vector3.new(10, 1, 10)
		base.Anchored = true
		base.CanCollide = true
		base.Transparency = 0.5
		base.Parent = mundo
	end

	local destino = posAleatoriaAbaixo(alvo.Character)
	base.Position = destino
	minhaRaiz.CFrame = CFrame.new(destino)

	humano:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
end

function arremessarComSofa(alvo)
	if not alvo then return end
	nomeAlvo = alvo.Name
	local boneco = eu.Character
	if not boneco then return end

	posInicial = boneco:FindFirstChild("HumanoidRootPart") and boneco.HumanoidRootPart.CFrame
	raiz = boneco:FindFirstChild("HumanoidRootPart")
	pegarSofa()

	loopTP = loop.Heartbeat:Connect(function()
		local alvoAtual = jogadores:FindFirstChild(nomeAlvo)
		if not alvoAtual or not alvoAtual.Character or not alvoAtual.Character:FindFirstChild("Humanoid") then
			limparSofa()
			return
		end
		if getgenv().AntiSit then
			getgenv().AntiSit:Set(true)
		end
		tpAbaixo(alvoAtual)
	end)

	task.spawn(function()
		local alvoAtual = jogadores:FindFirstChild(nomeAlvo)
		while alvoAtual and alvoAtual.Character and alvoAtual.Character:FindFirstChild("Humanoid") do
			task.wait(0.05)
			if alvoAtual.Character.Humanoid.SeatPart then
				local buraco = CFrame.new(265.46, -450.83, -59.93)
				alvoAtual.Character.HumanoidRootPart.CFrame = buraco
				eu.Character.HumanoidRootPart.CFrame = buraco
				task.wait(0.4)
				limparSofa()
				task.wait(0.2)
				if posInicial then
					eu.Character.HumanoidRootPart.CFrame = posInicial
				end
				break
			end
		end
	end)
end

entrada.TouchTap:Connect(function(toques, processado)
	if not ferramentaEquipada or processado then return end
	local pos = toques[1]
	local raio = cam:ScreenPointToRay(pos.X, pos.Y)
	local hit = mundo:Raycast(raio.Origin, raio.Direction * 1000)
	if hit and hit.Instance then
		local modelo = hit.Instance:FindFirstAncestorOfClass("Model")
		local jogador = jogadores:GetPlayerFromCharacter(modelo)
		if jogador and jogador ~= eu then
			arremessarComSofa(jogador)
		end
	end
end)
end
})

TabPlayers:AddButton({
    Name = "Click Fling Ball (Tool)",
    Callback = function()
local jogadores = game:GetService("Players")
local rep = game:GetService("ReplicatedStorage")
local mundo = game:GetService("Workspace")
local entrada = game:GetService("UserInputService")
local cam = mundo.CurrentCamera
local eu = jogadores.LocalPlayer

local NOME_FERRAMENTA = "Click Fling Ball"
local ferramentaEquipada = false

local mochila = eu:WaitForChild("Backpack")
if not mochila:FindFirstChild(NOME_FERRAMENTA) then
	local ferramenta = Instance.new("Tool")
	ferramenta.Name = NOME_FERRAMENTA
	ferramenta.RequiresHandle = false
	ferramenta.CanBeDropped = false

	ferramenta.Equipped:Connect(function()
		ferramentaEquipada = true
	end)

	ferramenta.Unequipped:Connect(function()
		ferramentaEquipada = false
	end)

	ferramenta.Parent = mochila
end

-- FunÃ§Ã£o FlingBall (bola)
local function FlingBall(target)
    

    local players = game:GetService("Players")
    local player = players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    local hrp = character:WaitForChild("HumanoidRootPart")
    local backpack = player:WaitForChild("Backpack")
    local ServerBalls = workspace.WorkspaceCom:WaitForChild("001_SoccerBalls")

    local function GetBall()
        if not backpack:FindFirstChild("SoccerBall") and not character:FindFirstChild("SoccerBall") then
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "SoccerBall")
        end

        repeat task.wait() until backpack:FindFirstChild("SoccerBall") or character:FindFirstChild("SoccerBall")

        local ballTool = backpack:FindFirstChild("SoccerBall")
        if ballTool then
            ballTool.Parent = character
        end

        repeat task.wait() until ServerBalls:FindFirstChild("Soccer" .. player.Name)

        return ServerBalls:FindFirstChild("Soccer" .. player.Name)
    end

    local Ball = ServerBalls:FindFirstChild("Soccer" .. player.Name) or GetBall()
    Ball.CanCollide = false
    Ball.Massless = true
    Ball.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

    if target ~= player then
        local tchar = target.Character
        if tchar and tchar:FindFirstChild("HumanoidRootPart") and tchar:FindFirstChild("Humanoid") then
            local troot = tchar.HumanoidRootPart
            local thum = tchar.Humanoid

            if Ball:FindFirstChildWhichIsA("BodyVelocity") then
                Ball:FindFirstChildWhichIsA("BodyVelocity"):Destroy()
            end

            local bv = Instance.new("BodyVelocity")
            bv.Name = "FlingPower"
            bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.P = 9e900
            bv.Parent = Ball

            workspace.CurrentCamera.CameraSubject = thum

            repeat
                if troot.Velocity.Magnitude > 0 then
                    local pos = troot.Position + (troot.Velocity / 1.5)
                    Ball.CFrame = CFrame.new(pos)
                    Ball.Orientation += Vector3.new(45, 60, 30)
                else
                    for i, v in pairs(tchar:GetChildren()) do
                        if v:IsA("BasePart") and v.CanCollide and not v.Anchored then
                            Ball.CFrame = v.CFrame
                            task.wait(1/6000)
                        end
                    end
                end
                task.wait(1/6000)
            until troot.Velocity.Magnitude > 1000 or thum.Health <= 0 or not tchar:IsDescendantOf(workspace) or target.Parent ~= players

            workspace.CurrentCamera.CameraSubject = humanoid
        end
    end
end

-- Toque na tela para aplicar a bola
entrada.TouchTap:Connect(function(toques, processado)
	if not ferramentaEquipada or processado then return end
	local pos = toques[1]
	local raio = cam:ScreenPointToRay(pos.X, pos.Y)
	local hit = mundo:Raycast(raio.Origin, raio.Direction * 1000)
	if hit and hit.Instance then
		local modelo = hit.Instance:FindFirstAncestorOfClass("Model")
		local jogador = jogadores:GetPlayerFromCharacter(modelo)
		if jogador and jogador ~= eu then
			FlingBall(jogador)
		end
	end
end)

end
})

TabPlayers:AddSection({ " .KILLS : TROLL.-" })

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Fun��o que dispara contra um jogador
local function fireAtPart(clickedPart)
	local targetPlayer = Players:GetPlayerFromCharacter(clickedPart:FindFirstAncestorOfClass("Model"))
	if not targetPlayer or targetPlayer == LocalPlayer then return end

	local gunScript = LocalPlayer.Backpack:FindFirstChild("Assault")
		and LocalPlayer.Backpack.Assault:FindFirstChild("GunScript_Local")

	if gunScript then
		local args = {
			clickedPart,
			clickedPart,
			Vector3.new(1e14, 1e14, 1e14),
			clickedPart.Position,
			gunScript:FindFirstChild("MuzzleEffect"),
			gunScript:FindFirstChild("HitEffect"),
			0,
			0,
			{ [1] = false },
			{
				[1] = 25,
				[2] = Vector3.new(100, 100, 100),
				[3] = BrickColor.new(29),
				[4] = 0.25,
				[5] = Enum.Material.SmoothPlastic,
				[6] = 0.25
			},
			true,
			false
		}

		local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild("1Gu1n")
		if event then
			event:FireServer(unpack(args))
		end
	end
end

-- Toggle que usa o selectedPlayer definido antes
TabPlayers:AddToggle({
	Name = "Glitch Player",
	Default = false,
	Callback = function(v)
		if v then
			-- Aguarda at� que selectedPlayer seja preenchido
			task.spawn(function()
				while v do
					if selectedPlayer then
						local player = Players:FindFirstChild(selectedPlayer)
						if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
							fireAtPart(player.Character.HumanoidRootPart)
						else
							warn("Jogador n�o encontrado ou sem HumanoidRootPart")
						end
					else
						warn("Nenhum jogador selecionado ainda (selectedPlayer vazio)")
					end
					task.wait(0.05) -- espera 2 segundos antes de repetir
				end
			end)
		end
	end
})

TabPlayers:AddButton({
    Name = "Fling Ball v2 ",
    Callback = function()
        local Players = game:GetService("Players")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local Workspace = game:GetService("Workspace")

        local player = Players.LocalPlayer
        local targetPlayer = Players:FindFirstChild(selectedPlayer)
        print("FOUND your USER:", selectedPlayer)

        if not targetPlayer or not targetPlayer.Character then
            warn("Jogador alvo inválido.")
            return
        end

        local character = player.Character or player.CharacterAdded:Wait()
        local backpack = player:WaitForChild("Backpack")
        local ServerBalls = Workspace:WaitForChild("WorkspaceCom"):WaitForChild("001_SoccerBalls")

        -- Solicita e equipa a bola
        if not backpack:FindFirstChild("SoccerBall") and not character:FindFirstChild("SoccerBall") then
            ReplicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "SoccerBall")
        end

        repeat task.wait() until backpack:FindFirstChild("SoccerBall") or character:FindFirstChild("SoccerBall")

        local ballTool = backpack:FindFirstChild("SoccerBall")
        if ballTool then
            ballTool.Parent = character
        end

        repeat task.wait() until ServerBalls:FindFirstChild("Soccer" .. player.Name)
        local Ball = ServerBalls:FindFirstChild("Soccer" .. player.Name)

        Ball.CanCollide = false
        Ball.Massless = true
        Ball.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

        -- Aplicar o fling
        local tchar = targetPlayer.Character
        local troot = tchar and tchar:FindFirstChild("HumanoidRootPart")
        local thum = tchar and tchar:FindFirstChild("Humanoid")
        if not troot or not thum then return end

        if Ball:FindFirstChildWhichIsA("BodyVelocity") then
            Ball:FindFirstChildWhichIsA("BodyVelocity"):Destroy()
        end

        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlingPower"
        bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.P = 9e900
        bv.Parent = Ball

        -- Começar a colar no alvo
        task.spawn(function()
            repeat
                if troot.Velocity.Magnitude > 0 then
                    local pos = troot.Position + (troot.Velocity / 1.5)
                    Ball.CFrame = CFrame.new(pos)
                    Ball.Orientation += Vector3.new(45, 60, 30)
                else
                    for _, v in pairs(tchar:GetChildren()) do
                        if v:IsA("BasePart") and v.CanCollide and not v.Anchored then
                            Ball.CFrame = v.CFrame
                            task.wait(1/6000)
                        end
                    end
                end
                task.wait(1/6000)
            until troot.Velocity.Magnitude > 1000 or thum.Health <= 0 or not tchar:IsDescendantOf(Workspace) or targetPlayer.Parent ~= Players
        end)
    end
})

TabPlayers:AddButton({
    Name = "Fling Canoe (10s)",
    Callback = function()
        local nome = selectedPlayer
        if not nome then
            warn("Nenhum jogador definido.")
            return
        end

        local AlvoSelecionado = game.Players:FindFirstChild(nome)
        if not AlvoSelecionado then
            warn("Jogador não encontrado.")
            return
        end

        local player = game.Players.LocalPlayer
        local char = player.Character or player.CharacterAdded:Wait()
        local humanoid = char:WaitForChild("Humanoid")
        local root = char:WaitForChild("HumanoidRootPart")

        if humanoid.Sit then
            humanoid.Sit = false
            task.wait(0.5)
        end

        root.CFrame = workspace.WorkspaceCom["001_CanoeCloneButton"].Button.CFrame
        task.wait(0.4)
        fireclickdetector(workspace.WorkspaceCom["001_CanoeCloneButton"].Button.ClickDetector, 0)
        task.wait(0.4)

        local canoe = workspace.WorkspaceCom["001_CanoeStorage"].Canoe
        local seat = canoe:FindFirstChild("VehicleSeat")

        if not canoe.PrimaryPart then
            canoe.PrimaryPart = seat
        end

        -- Sentar
        local tentativas = 0
        repeat
            char:MoveTo(seat.Position + Vector3.new(0, 3, 0))
            task.wait(0.05)
            seat:Sit(humanoid)
            tentativas += 1
        until humanoid.Sit or tentativas > 100

        if not humanoid.Sit then
            warn("Falhou em sentar no barco.")
            return
        end

        -- Alvo
        local alvoChar = AlvoSelecionado.Character or AlvoSelecionado.CharacterAdded:Wait()
        local alvoRoot = alvoChar:WaitForChild("HumanoidRootPart")
        local alvoHum = alvoChar:WaitForChild("Humanoid")

        local force = Instance.new("BodyForce", canoe.PrimaryPart)
        local angular = Instance.new("BodyAngularVelocity", canoe.PrimaryPart)
        angular.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        angular.AngularVelocity = Vector3.new(1000, 5000, 1000)
        angular.P = 1e9

        local distancia = 10
        local sentido = 1

        local start = tick()
        while tick() - start < 10 and humanoid.Sit and alvoChar and alvoHum and alvoHum.Health > 0 do
            local offset = alvoRoot.CFrame.LookVector * distancia * sentido
            local pos = alvoRoot.Position + offset
            canoe:SetPrimaryPartCFrame(CFrame.new(pos, alvoRoot.Position))
            sentido = -sentido

            local dir = (alvoRoot.Position - canoe.PrimaryPart.Position).Unit
            force.Force = dir * 1e6 + Vector3.new(0, workspace.Gravity * canoe.PrimaryPart:GetMass(), 0)
            task.wait()
        end

        force:Destroy()
        angular:Destroy()
    end
})

TabPlayers:AddButton({
    Name = "Ban - House",
    Callback = function()
        if not selectedPlayer then
            warn("Nenhum jogador selecionado.")
            return
        end
        print("lol")
        local Player = game.Players.LocalPlayer
        local Backpack = Player.Backpack
        local Character = Player.Character
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart")
        local Houses = game.Workspace:FindFirstChild("001_Lots")
        local OldPos = RootPart.CFrame
        local Angles = 0
        local Vehicles = Workspace.Vehicles
        local Pos

        function Check()
            if Player and Character and Humanoid and RootPart and Vehicles then
                return true
            else
                return false
            end
        end

        if not selectedPlayer then
            return
        end
        if Check() then
            local House = Houses:FindFirstChild(Player.Name.."House")
            if not House then
                local EHouse
                for _,Lot in pairs(Houses:GetChildren()) do
                    if Lot.Name == "For Sale" then
                        for _,num in pairs(Lot:GetDescendants()) do
                            if num:IsA("NumberValue") and num.Name == "Number" and num.Value < 25 and num.Value > 10 then
                                EHouse = Lot
                                break
                            end
                        end
                    end
                end

                local BuyDetector = EHouse:FindFirstChild("BuyHouse")
                Pos = BuyDetector.Position
                if BuyDetector and BuyDetector:IsA("BasePart") then
                    RootPart.CFrame = BuyDetector.CFrame + Vector3.new(0,-6,0)
                    task.wait(.5)
                    local ClickDetector = BuyDetector:FindFirstChild("ClickDetector")
                    if ClickDetector then
                        fireclickdetector(ClickDetector)
                    end
                end
            end

            task.wait(0.5)
            local PreHouse = Houses:FindFirstChild(Player.Name .. "House")
            if PreHouse then
                task.wait(0.5)
                local Number
                for i,x in pairs(PreHouse:GetDescendants()) do
                    if x.Name == "Number" and x:IsA("NumberValue") then
                        Number = x
                    end
                end
                task.wait(0.5)
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Gettin1gHous1e"):FireServer("PickingCustomHouse","052_House", Number.Value)
            end

            task.wait(0.5)
            local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            if not PCar then
                if Check() then
                    RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
                    task.wait(0.5)
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar","SchoolBus")
                    task.wait(0.5)
                    local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
                    task.wait(0.5)
                    local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
                    if Seat then
                        repeat task.wait()
                            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
                        until Humanoid.Sit
                    end
                end
            end

            task.wait(0.5)
            local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            if PCar then
                if not Humanoid.Sit then
                    local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
                    if Seat then
                        repeat task.wait()
                            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
                        until Humanoid.Sit
                    end
                end

                local Target = game.Players:FindFirstChild(selectedPlayer)
                local TargetC = Target.Character
                local TargetH = TargetC:FindFirstChildOfClass("Humanoid")
                local TargetRP = TargetC:FindFirstChild("HumanoidRootPart")
                if TargetC and TargetH and TargetRP then

                    -- AQUI: Verifica HP e avisa
                    if TargetH.Health <= 0 then
                        game:GetService("StarterGui"):SetCore("SendNotification", {
                            Title = " Sucesso",
                            Text = selectedPlayer.." está com 0 de HP!",
                            Duration = 3
                        })
                        return
                    end

                    if not TargetH.Sit then
                        while not TargetH.Sit do
                            task.wait()
                            local Fling = function(alvo,pos,angulo)
                                PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos * angulo)
                            end
                            Angles = Angles + 100
                            Fling(TargetRP,CFrame.new(0, 1.5, 0) + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                            Fling(TargetRP,CFrame.new(0, -1.5, 0) + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                            Fling(TargetRP,CFrame.new(2.25, 1.5, -2.25)  + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                            Fling(TargetRP,CFrame.new(-2.25, -1.5, 2.25) + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                            Fling(TargetRP,CFrame.new(0, 1.5, 0) + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                            Fling(TargetRP,CFrame.new(0, -1.5, 0) + TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10,CFrame.Angles(math.rad(Angles), 0, 0))
                        end

                        task.wait(0.2)
                        local House = Houses:FindFirstChild(Player.Name.."House")
                        PCar:SetPrimaryPartCFrame(CFrame.new(House.HouseSpawnPosition.Position))
                        task.wait(0.2)
                        local pedro = Region3.new(game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(30,30,30),game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(30,30,30))

                        local a = workspace:FindPartsInRegion3(pedro,game.Players.LocalPlayer.Character.HumanoidRootPart,math.huge)

                        for i,v in pairs(a) do
                            if v.Name == "HumanoidRootPart" then
                                local b = game:GetService("Players"):FindFirstChild(v.Parent.Name)
                                local args = {
                                    [1] = "BanPlayerFromHouse",
                                    [2] = b,
                                    [3] = v.Parent
                                }

                                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Playe1rTrigge1rEven1t"):FireServer(unpack(args))

                                local args = {
                                    [1] = "DeleteAllVehicles"
                                }
                                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
                            end
                        end
                    end
                end
            end
        end
    end
})

TabPlayers:AddButton({
    Name = "Car - Bring",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Mouse = Player:GetMouse()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = game.Workspace:FindFirstChild("Vehicles")

        if not Humanoid or not RootPart or not Vehicles then return end
        local BringPos = Mouse.Hit and Mouse.Hit.Position
        local OldPos = RootPart.CFrame

        if not BringPos then return end

        -- Pegar o carro
        local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        if not PCar then
            RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
            task.wait(1)
            PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        end

        if not PCar or not PCar.PrimaryPart then return end

        -- Sentar no carro
        local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
        if Seat and not Humanoid.Sit then
            repeat
                RootPart.CFrame = Seat.CFrame * CFrame.new(0, 1, 0)
                task.wait()
            until Humanoid.Sit
        end

        -- Puxar jogador
        local Target = game.Players:FindFirstChild(selectedPlayer)
        if not Target or not Target.Character then return end
        local TargetH = Target.Character:FindFirstChildOfClass("Humanoid")
        local TargetRP = Target.Character:FindFirstChild("HumanoidRootPart")
        if not TargetH or not TargetRP then return end

        -- Posicionar carro até o jogador sentar
        repeat
            local offset = Vector3.new(math.random(-3,3), math.random(-1,1), math.random(-3,3))
            PCar:SetPrimaryPartCFrame(TargetRP.CFrame + offset)
            task.wait()
        until TargetH.Sit

        -- Levar até o local do mouse
        for i = 1, 60 do
            PCar:SetPrimaryPartCFrame(CFrame.new(BringPos + Vector3.new(0, 2, 0)))
            task.wait()
        end

        -- Sair do carro e voltar
        Humanoid.Sit = false
        task.wait(0.2)
        RootPart.CFrame = OldPos

        -- Deletar veículo
        local args = {
            [1] = "DeleteAllVehicles"
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
    end
})

TabPlayers:AddButton({
    Name = "Car - Kill",
    Callback = function()
        if not selectedPlayer then
            warn("Nenhum jogador selecionado!")
            return
        end

        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local StarterGui = game:GetService("StarterGui")
        local OldPos = RootPart and RootPart.CFrame

        if not Humanoid or not RootPart then return end

        -- Spawn do carro, caso não exista
        local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        if not PCar then
            RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            game.ReplicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
            task.wait(0.5)
            PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            task.wait(0.5)

            local Seat = PCar and PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
            if Seat then
                repeat
                    task.wait()
                    RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
                until Humanoid.Sit
            end
        end

        task.wait(0.5)
        PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        if PCar and not Humanoid.Sit then
            local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
            if Seat then
                repeat
                    task.wait()
                    RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
                until Humanoid.Sit
            end
        end

        local TargetPlayer = game.Players:FindFirstChild(selectedPlayer)
        if TargetPlayer then
            local TargetC = TargetPlayer.Character
            local TargetH = TargetC and TargetC:FindFirstChildOfClass("Humanoid")
            local TargetRP = TargetC and TargetC:FindFirstChild("HumanoidRootPart")

            if TargetC and TargetH and TargetRP and not TargetH.Sit then
                local isExecutingKill = true -- flag

                local connection
                connection = TargetH.Died:Connect(function()
                    if isExecutingKill then
                        StarterGui:SetCore("SendNotification", {
                            Title = " Sucesso!",
                            Text = "O jogador foi eliminado!",
                            Duration = 3
                        })
                    end
                    connection:Disconnect()
                end)

                while TargetH.Health > 0 and not TargetH.Sit do
                    task.wait()

                    local randomX = math.random(-360, 360)
                    local randomY = math.random(-360, 360)
                    local randomZ = math.random(-360, 360)

                    local function kill(alvo, pos, angulo)
                        PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos * angulo)
                    end

                    local offset = TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.05
                    kill(TargetRP, CFrame.new(0, 1, 0) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, -2.25, 5) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, 2.25, 0.25) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(-2.25, -1.5, 2.25) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, 1.5, 0) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, -1.5, 0) + offset, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                end

                task.wait(0.1)
                PCar:SetPrimaryPartCFrame(CFrame.new(0, -470, 0))
                task.wait(0.2)
                Humanoid.Sit = false
                task.wait(0.1)
                RootPart.CFrame = OldPos

                isExecutingKill = false -- Finaliza flag de execução
            end
        end
    end
})

local CarJailActive = false
local PCar = nil -- Salva o carro fora do loop

TabPlayers:AddToggle({
    Name = "Car Jail",
    Default = false,
    Callback = function(state)
        CarJailActive = state

        if not CarJailActive then return end

        task.spawn(function()
            local Player = game.Players.LocalPlayer
            local Character = Player.Character
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local Vehicles = game.Workspace:FindFirstChild("Vehicles")
            local OldPos = RootPart and RootPart.CFrame
            local JailPos = Vector3.new(13.65, 64.57, -464.81)

            if not Humanoid or not RootPart or not Vehicles then return end

            -- Pegar o carro só uma vez
            PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            if not PCar then
                RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
                task.wait(0.5)
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
                task.wait(1)
                PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            end

            if not PCar or not PCar.PrimaryPart then return end

            -- Entrar no carro apenas se não estiver sentado
            local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
            if Seat and not Humanoid.Sit then
                repeat
                    RootPart.CFrame = Seat.CFrame * CFrame.new(0, 1, 0)
                    task.wait()
                until Humanoid.Sit or not CarJailActive
            end

            -- Loop contínuo enquanto toggle estiver ativo
            while CarJailActive do
                local Target = game.Players:FindFirstChild(selectedPlayer)
                if not Target or not Target.Character then break end

                local TargetH = Target.Character:FindFirstChildOfClass("Humanoid")
                local TargetRP = Target.Character:FindFirstChild("HumanoidRootPart")
                if not TargetH or not TargetRP then break end

                if not TargetH.Sit then
                    -- Perseguir o jogador até ele sentar
                    local offset = Vector3.new(math.random(-3,3), math.random(-1,1), math.random(-3,3))
                    PCar:SetPrimaryPartCFrame(TargetRP.CFrame + offset)
                else
                    -- Levar até a prisão
                    for i = 1, 60 do
                        if not CarJailActive then break end
                        PCar:SetPrimaryPartCFrame(CFrame.new(JailPos + Vector3.new(0, 2, 0)))
                        task.wait()
                    end

                    -- Sai do carro e retorna à posição antiga
                    Humanoid.Sit = false
                    task.wait(0.2)
                    RootPart.CFrame = OldPos
                end

                task.wait(0.2)
            end
        end)
    end
})

TabPlayers:AddButton({
    Name = "Car - fling",
    Callback = function()
        if not selectedPlayer then
            warn("Nenhum jogador selecionado!")
            return
        end

        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local OldPos = RootPart and RootPart.CFrame

        if not Humanoid or not RootPart then return end

        local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        if not PCar then
            RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            local Remote = game.ReplicatedStorage:FindFirstChild("RE") and game.ReplicatedStorage.RE:FindFirstChild("1Ca1r")
            if Remote then Remote:FireServer("PickingCar", "SchoolBus") end
            task.wait(0.5)
            PCar = Vehicles:FindFirstChild(Player.Name.."Car")
        end

        local timeout = 5
        while timeout > 0 and not PCar do
            task.wait(0.25)
            PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            timeout -= 0.25
        end
        if not PCar then return end

        task.wait(0.5)
        if PCar and not Humanoid.Sit then
            local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
            if Seat then
                repeat task.wait()
                    RootPart.CFrame = Seat.CFrame
                until Humanoid.Sit
            end
        end

        local function getTargetInfo()
            while true do
                local TargetPlayer = game.Players:FindFirstChild(selectedPlayer)
                if TargetPlayer then
                    local TargetC = TargetPlayer.Character
                    local TargetH = TargetC and TargetC:FindFirstChildOfClass("Humanoid")
                    local TargetRP = TargetC and TargetC:FindFirstChild("HumanoidRootPart")
                    if TargetC and TargetH and TargetRP then
                        return TargetC, TargetH, TargetRP
                    end
                end
                task.wait(0.2)
            end
        end

        local TargetC, TargetH, TargetRP = getTargetInfo()

        local attachment = Instance.new("Attachment", TargetRP)
        local force = Instance.new("BodyVelocity")
        force.Velocity = Vector3.new(1e9, 1e9, 1e9)
        force.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        force.P = 500
        force.Parent = attachment

        for _, part in ipairs(PCar:GetDescendants()) do
            if part:IsA("BasePart") then
                local bv = Instance.new("BodyVelocity")
                bv.Velocity = Vector3.new(1e9, 1e9, 1e9)
                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bv.P = 500
                bv.Parent = part
            end
        end

        local Angles = 0
        local YRotation = 0

        while PCar.Parent do
            task.wait()
            Angles += 100
            YRotation += 5000
            local Rotation = CFrame.Angles(math.rad(Angles), math.rad(YRotation), 0)

            if not (TargetC and TargetH and TargetRP and TargetRP.Parent) then
                TargetC, TargetH, TargetRP = getTargetInfo()
                if attachment then attachment:Destroy() end
                if force then force:Destroy() end
                attachment = Instance.new("Attachment", TargetRP)
                force = Instance.new("BodyVelocity")
                force.Velocity = Vector3.new(1e9, 1e9, 1e9)
                force.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                force.P = 500
                force.Parent = attachment
            end

            local function flingAttack(offset)
                local newPos = TargetRP.Position + offset + (TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.1)
                local newCF = CFrame.new(newPos) * Rotation
                PCar:SetPrimaryPartCFrame(newCF)
            end

            flingAttack(Vector3.new(0, 1, 0))
            flingAttack(Vector3.new(0, -2.25, 5))
            flingAttack(Vector3.new(0, 2.25, 0.25))
            flingAttack(Vector3.new(-2.25, -1.5, 2.25))
            flingAttack(Vector3.new(0, 1.5, 0))
            flingAttack(Vector3.new(0, -1.5, 0))
        end

        if attachment then attachment:Destroy() end
        if force then force:Destroy() end
        Humanoid.Sit = false
        task.wait(0.1)
        if OldPos then RootPart.CFrame = OldPos end
    end
})

TabPlayers:AddButton({
    Name = "TowTruck - fling",
    Callback = function()
        local TargetName = selectedPlayer
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = game.Workspace:FindFirstChild("Vehicles")

        if not TargetName or not Humanoid or not RootPart then return end

        local function spawnBoat()
            RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "TowTruck")
            task.wait(1)
            return Vehicles:FindFirstChild(Player.Name.."Car")
        end

        local PCar = Vehicles:FindFirstChild(Player.Name.."Car") or spawnBoat()
        if not PCar then return end

        local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
        if not Seat then return end

        repeat 
            task.wait()
            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
        until Humanoid.Sit

        local SpinGyro = Instance.new("BodyGyro")
        SpinGyro.Parent = PCar.PrimaryPart
        SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
        SpinGyro.P = 1e7
        SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)

        workspace.Gravity = 0.1

        local TargetPlayer = game.Players:FindFirstChild(TargetName)
        if not TargetPlayer or not TargetPlayer.Character then return end

        local TargetC = TargetPlayer.Character
        local TargetH = TargetC:FindFirstChildOfClass("Humanoid")
        local TargetRP = TargetC:FindFirstChild("HumanoidRootPart")
        if not TargetRP or not TargetH then return end

        local function flingTarget()
            local function kill(alvo, pos)
                if PCar and PCar.PrimaryPart then
                    PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos)
                end
            end

            local vel = TargetRP.Velocity.Magnitude
            local dir = TargetH.MoveDirection

            kill(TargetRP, CFrame.new(0, 3, 0) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, -2.25, 5) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, 2.25, 0.25) + dir * vel / 1.10)
            kill(TargetRP, CFrame.new(-2.25, -1.5, 2.25) + dir * vel / 1.10)
            kill(TargetRP, CFrame.new(0, 1.5, 0) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, -1.5, 0) + dir * vel / 1.05)
        end

        task.spawn(function()
            local teleportCount = 0
            local spawnPos = CFrame.new(1754, 5, 58)

            while teleportCount < 5 do
                task.wait(0.5)
                if not PCar or not PCar.Parent then
                    if SpinGyro then SpinGyro:Destroy() end
                    RootPart.CFrame = spawnPos
                    teleportCount += 1
                    Humanoid.PlatformStand = true
                    task.wait(0.5)
                    SpinGyro = Instance.new("BodyGyro")
                    SpinGyro.Parent = PCar.PrimaryPart
                    SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
                    SpinGyro.P = 1e7
                    SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)
                else
                    break
                end
            end

            while true do
                task.wait(0.5)
                if PCar and PCar.Parent then
                    flingTarget()
                else
                    break
                end
            end
        end)

        game:GetService("RunService").Heartbeat:Connect(function()
            if not PCar or not PCar.Parent then
                workspace.Gravity = 196.2
            end
        end)
    end
})

TabPlayers:AddButton({
    Name = "Boat - fling",
    Callback = function()
        local TargetName = selectedPlayer
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = workspace:FindFirstChild("Vehicles")

        if not TargetName or not Humanoid or not RootPart then return end

        local function spawnBoat()
            RootPart.CFrame = CFrame.new(1754, -2, 58)
            task.wait(0.5)
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingBoat", "MilitaryBoatFree")
            task.wait(1)
            return Vehicles and Vehicles:FindFirstChild(Player.Name.."Car")
        end

        local PCar = Vehicles and Vehicles:FindFirstChild(Player.Name.."Car") or spawnBoat()
        if not PCar then return end

        local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
        if not Seat then return end

        repeat 
            task.wait()
            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
        until Humanoid.Sit

        local SpinGyro = Instance.new("BodyGyro")
        SpinGyro.Parent = PCar.PrimaryPart
        SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
        SpinGyro.P = 1e7
        SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)

        workspace.Gravity = 0.1

        local TargetPlayer = game.Players:FindFirstChild(TargetName)
        if not TargetPlayer or not TargetPlayer.Character then return end

        local TargetC = TargetPlayer.Character
        local TargetH = TargetC:FindFirstChildOfClass("Humanoid")
        local TargetRP = TargetC:FindFirstChild("HumanoidRootPart")

        if not TargetRP or not TargetH then return end

        local function flingTarget()
            local vel = TargetRP.Velocity.Magnitude
            local dir = TargetH.MoveDirection

            local function kill(alvo, pos)
                if PCar and PCar.PrimaryPart then
                    PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos)
                end
            end

            kill(TargetRP, CFrame.new(0, 3, 0) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, -2.25, 5) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, 2.25, 0.25) + dir * vel / 1.10)
            kill(TargetRP, CFrame.new(-2.25, -1.5, 2.25) + dir * vel / 1.10)
            kill(TargetRP, CFrame.new(0, 1.5, 0) + dir * vel / 1.05)
            kill(TargetRP, CFrame.new(0, -1.5, 0) + dir * vel / 1.05)
        end

        task.spawn(function()
            local teleportCount = 0
            local spawnPos = CFrame.new(1754, 5, 58)

            while teleportCount < 5 do
                task.wait(0.5)
                if not PCar or not PCar.Parent then
                    if SpinGyro then SpinGyro:Destroy() end
                    RootPart.CFrame = spawnPos
                    teleportCount += 1
                    Humanoid.PlatformStand = true
                    task.wait(0.5)
                    SpinGyro = Instance.new("BodyGyro")
                    SpinGyro.Parent = PCar.PrimaryPart
                    SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
                    SpinGyro.P = 1e7
                    SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)
                else
                    break
                end
            end

            while true do
                task.wait(0.5)
                if PCar and PCar.Parent then
                    flingTarget()
                else
                    break
                end
            end
        end)

        game:GetService("RunService").Heartbeat:Connect(function()
            if not PCar or not PCar.Parent then
                workspace.Gravity = 196.2
            end
        end)
    end
})

TabPlayers:AddButton({
    Name = "Doors - fling",
    Callback = function()
        local Players = game:GetService("Players")
        local Workspace = game:GetService("Workspace")
        local RunService = game:GetService("RunService")

        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local HRP = Character:WaitForChild("HumanoidRootPart")

        -- Alvo invisível (BlackHole)
        local BlackHole = Instance.new("Part")
        BlackHole.Size = Vector3.new(100000, 100000, 100000)
        BlackHole.Transparency = 1
        BlackHole.Anchored = true
        BlackHole.CanCollide = false
        BlackHole.Name = "BlackHoleTarget"
        BlackHole.Parent = Workspace

        -- Attachment base no BlackHole
        local baseAttachment = Instance.new("Attachment")
        baseAttachment.Name = "BlackHoleAttachment"
        baseAttachment.Parent = BlackHole

        -- Atualiza posição do BlackHole
        local updateConn = RunService.Heartbeat:Connect(function()
            BlackHole.CFrame = HRP.CFrame
        end)

        -- Lista de portas controladas
        local ControlledDoors = {}

        -- Prepara uma porta para ser controlada
        local function SetupPart(part)
            if not part:IsA("BasePart") or part.Anchored or not string.find(part.Name, "Door") then return end
            if part:FindFirstChild("Attached") then return end

            part.CanCollide = false

            for _, obj in ipairs(part:GetChildren()) do
                if obj:IsA("AlignPosition") or obj:IsA("Torque") or obj:IsA("Attachment") then
                    obj:Destroy()
                end
            end

            local marker = Instance.new("BoolValue", part)
            marker.Name = "Attached"

            local a1 = Instance.new("Attachment", part)

            local align = Instance.new("AlignPosition", part)
            align.Attachment0 = a1
            align.Attachment1 = baseAttachment
            align.MaxForce = 1e20
            align.MaxVelocity = math.huge
            align.Responsiveness = 99999

            local torque = Instance.new("Torque", part)
            torque.Attachment0 = a1
            torque.RelativeTo = Enum.ActuatorRelativeTo.World
            torque.Torque = Vector3.new(
                math.random(-10e5, 10e5) * 10000,
                math.random(-10e5, 10e5) * 10000,
                math.random(-10e5, 10e5) * 10000
            )

            table.insert(ControlledDoors, {Part = part, Align = align})
        end

        -- Detecta e prepara portas existentes
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
                SetupPart(obj)
            end
        end

        -- Novas portas no futuro
        local descendantConn = Workspace.DescendantAdded:Connect(function(obj)
            if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
                SetupPart(obj)
            end
        end)

        -- Função para flingar jogador
        local function FlingPlayerByName(name)
            local player = Players:FindFirstChild(name)
            if not player or player == LocalPlayer then
                warn("[LOLBOTER system] Jogador inválido ou não encontrado.")
                return
            end

            local char = player.Character
            if not char then return end
            local targetHRP = char:FindFirstChild("HumanoidRootPart")
            if not targetHRP then return end

            local targetAttachment = targetHRP:FindFirstChild("TargetAttachment")
            if not targetAttachment then
                targetAttachment = Instance.new("Attachment", targetHRP)
                targetAttachment.Name = "TargetAttachment"
            end

            for _, data in ipairs(ControlledDoors) do
                if data.Align then
                    data.Align.Attachment1 = targetAttachment
                end
            end

            local start = tick()
            local flingDetected = false

            while tick() - start < 20 do
                if targetHRP.Velocity.Magnitude >= 20 then
                    flingDetected = true
                    break
                end
                RunService.Heartbeat:Wait()
            end

            -- Sempre retorna as portas
            for _, data in ipairs(ControlledDoors) do
                if data.Align then
                    data.Align.Attachment1 = baseAttachment
                end
            end

            print("[LOLBOTER system] Ataque finalizado em:", player.Name, flingDetected and "Flingado" or "Sem Fling")
        end

        -- Verifica se um player foi selecionado
        if selectedPlayer then
            FlingPlayerByName(selectedPlayer)
        else
            warn("[LOLBOTER system] Nenhum jogador selecionado no dropdown.")
        end

        -- Duração máxima de 50 segundos
        task.delay(50, function()
            for _, data in ipairs(ControlledDoors) do
                if data.Align then
                    data.Align:Destroy()
                end
                if data.Part:FindFirstChild("Attached") then
                    data.Part.Attached:Destroy()
                end
                for _, obj in ipairs(data.Part:GetChildren()) do
                    if obj:IsA("Attachment") or obj:IsA("Torque") then
                        obj:Destroy()
                    end
                end
            end

            if BlackHole then
                BlackHole:Destroy()
            end

            if updateConn then
                updateConn:Disconnect()
            end

            if descendantConn then
                descendantConn:Disconnect()
            end

            print("-LOLBOTER Fling com portas encerrado após 50 segundos.")
        end)
    end
})

TabPlayers:AddButton({
    Name = "Click Fling :",
    Callback = function()
        local args = {
    [1] = "PickingTools",
    [2] = "Assault"
}

game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))

-- Botão móvel para ativar/desativar o fireAtPart (sem prints)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local fireConnection = nil

-- Função de disparo (não alterada)
local function fireAtPart(clickedPart)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local targetPlayer = Players:GetPlayerFromCharacter(clickedPart:FindFirstAncestorOfClass("Model"))
	if not targetPlayer or targetPlayer == LocalPlayer then return end

	local gunScript = LocalPlayer.Backpack:FindFirstChild("Assault")
		and LocalPlayer.Backpack.Assault:FindFirstChild("GunScript_Local")

	if gunScript then
		local args = {
			clickedPart,
			clickedPart,
			Vector3.new(1e14, 1e14, 1e14),
			clickedPart.Position,
			gunScript:FindFirstChild("MuzzleEffect"),
			gunScript:FindFirstChild("HitEffect"),
			0,
			0,
			{ [1] = false },
			{
				[1] = 25,
				[2] = Vector3.new(100, 100, 100),
				[3] = BrickColor.new(29),
				[4] = 0.25,
				[5] = Enum.Material.SmoothPlastic,
				[6] = 0.25
			},
			true,
			false
		}

		local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild("1Gu1n")
		if event then
			event:FireServer(unpack(args))
		end
	end
end

local function ativarFire()
	if fireConnection then return end
	fireConnection = Mouse.Button1Down:Connect(function()
		local clicked = Mouse.Target
		if clicked then
			local targetPlayer = Players:GetPlayerFromCharacter(clicked:FindFirstAncestorOfClass("Model"))
			if targetPlayer and targetPlayer ~= LocalPlayer then
				_G.selectedTarget = targetPlayer.Name
				fireAtPart(clicked)
			end
		end
	end)
end

local function desativarFire()
	if fireConnection then
		fireConnection:Disconnect()
		fireConnection = nil
	end
end

-- Criar botão móvel
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "AssaultToggleGui"
gui.ResetOnSpawn = false

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 120, 0, 40)
button.Position = UDim2.new(0.5, -60, 0.8, 0)
button.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
button.Text = "ASSAULT: OFF"
button.TextColor3 = Color3.new(1, 1, 1)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.BorderSizePixel = 0
button.AutoButtonColor = false
button.Parent = gui
button.Active = true
button.Draggable = true

local uicorner = Instance.new("UICorner")
uicorner.CornerRadius = UDim.new(0, 10)
uicorner.Parent = button

local uistroke = Instance.new("UIStroke")
uistroke.Thickness = 2
uistroke.Color = Color3.fromRGB(255, 255, 255)
uistroke.Parent = button

-- Alternar entre ativar e desativar
local assaultAtivo = false
button.MouseButton1Click:Connect(function()
	assaultAtivo = not assaultAtivo
	if assaultAtivo then
		button.Text = "ASSAULT: ON"
		button.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
		ativarFire()
	else
		button.Text = "ASSAULT: OFF"
		button.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
		desativarFire()
	end
end)
    end
})

TabPlayers:AddSection({Name = "ALL - "})

TabPlayers:AddButton({
    Name = "Car - Bring All",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Mouse = Player:GetMouse()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = game.Workspace:FindFirstChild("Vehicles")

        if not Humanoid or not RootPart or not Vehicles then return end
        local BringPos = Mouse.Hit and Mouse.Hit.Position
        local OldPos = RootPart.CFrame
        if not BringPos then return end

        -- Função auxiliar: pegar e entrar no carro
        local function getAndEnterCar()
            -- Pegar carro
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
            task.wait(1.2)
            local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            if not PCar or not PCar.PrimaryPart then return nil end

            -- Entrar
            local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
            if Seat and not Humanoid.Sit then
                repeat
                    RootPart.CFrame = Seat.CFrame * CFrame.new(0, 1, 0)
                    task.wait()
                until Humanoid.Sit
            end

            return PCar
        end

        -- Iterar jogadores
        for _, Target in ipairs(game.Players:GetPlayers()) do
            if Target ~= Player and Target.Character then
                local TargetH = Target.Character:FindFirstChildOfClass("Humanoid")
                local TargetRP = Target.Character:FindFirstChild("HumanoidRootPart")
                if TargetH and TargetRP then
                    -- Pegar carro novo
                    local PCar = getAndEnterCar()
                    if not PCar then continue end

                    -- Perseguir até o jogador sentar
                    local timeout = 5
                    local startTime = tick()
                    repeat
                        local offset = Vector3.new(math.random(-3,3), math.random(-1,1), math.random(-3,3))
                        PCar:SetPrimaryPartCFrame(TargetRP.CFrame + offset)
                        task.wait()
                    until TargetH.Sit or tick() - startTime > timeout

                    -- Levar até BringPos
                    for i = 1, 60 do
                        PCar:SetPrimaryPartCFrame(CFrame.new(BringPos + Vector3.new(0, 2, 0)))
                        task.wait()
                    end

                    -- Desmontar e deletar veículo
                    Humanoid.Sit = false
                    task.wait(0.2)

                    local delArgs = {[1] = "DeleteAllVehicles"}
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(delArgs))
                    task.wait(0.5)
                end
            end
        end

        -- Voltar à posição original
        RootPart.CFrame = OldPos
    end
})

TabPlayers:AddButton({
    Name = "TowTruck - fling All",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = workspace:FindFirstChild("Vehicles")

        if not Humanoid or not RootPart then return end

        -- Função para spawnar o TowTruck
        local function spawnTowTruck()
            RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
            task.wait(0.5)
            game.ReplicatedStorage:FindFirstChild("RE"):FindFirstChild("1Ca1r"):FireServer("PickingCar", "TowTruck")
            task.wait(1)
            return Vehicles:FindFirstChild(Player.Name.."Car")
        end

        local PCar = Vehicles:FindFirstChild(Player.Name.."Car") or spawnTowTruck()
        if not PCar then return end

        local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
        if not Seat then return end

        -- Sentar no veículo
        repeat
            task.wait()
            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1, 1), 0)
        until Humanoid.Sit

        -- SpinGyro para girar
        local SpinGyro = Instance.new("BodyGyro")
        SpinGyro.Parent = PCar.PrimaryPart
        SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
        SpinGyro.P = 1e7
        SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)

        workspace.Gravity = 0.1

        -- Função de fling
        local function flingTarget(TargetPlayer)
            local TargetC = TargetPlayer.Character
            if not TargetC then return end

            local TargetH = TargetC:FindFirstChildOfClass("Humanoid")
            local TargetRP = TargetC:FindFirstChild("HumanoidRootPart")

            if not TargetRP or not TargetH then return end

            local function kill(pos)
                if PCar and PCar.PrimaryPart then
                    PCar:SetPrimaryPartCFrame(CFrame.new(TargetRP.Position) * pos)
                end
            end

            local vel = TargetH.MoveDirection * TargetRP.Velocity.Magnitude
            kill(CFrame.new(0, 3, 0) + vel / 1.05)
            kill(CFrame.new(0, -2.25, 5) + vel / 1.05)
            kill(CFrame.new(0, 2.25, 0.25) + vel / 1.10)
            kill(CFrame.new(-2.25, -1.5, 2.25) + vel / 1.10)
            kill(CFrame.new(0, 1.5, 0) + vel / 1.05)
            kill(CFrame.new(0, -1.5, 0) + vel / 1.05)
        end

        -- Lista de alvos (todos menos o jogador local)
        local targets = {}
        for _, plr in ipairs(game.Players:GetPlayers()) do
            if plr ~= Player then
                table.insert(targets, plr)
            end
        end

        task.spawn(function()
            for _, target in ipairs(targets) do
                local t0 = tick()
                while tick() - t0 < 10 do
                    if PCar and PCar.Parent then
                        flingTarget(target)
                    else
                        break
                    end
                    task.wait(0.5)
                end
            end

            -- Limpa tudo depois
            workspace.Gravity = 196.2
            if SpinGyro then SpinGyro:Destroy() end
        end)

        game:GetService("RunService").Heartbeat:Connect(function()
            if not PCar or not PCar.Parent then
                workspace.Gravity = 196.2
            end
        end)
    end
})

TabPlayers:AddButton({
  Name = "Fling - Doors All (Loop)",
  Callback = function()
  print("lol")
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local RunService = game:GetService("RunService")

    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local HRP = Character:WaitForChild("HumanoidRootPart")

    local BlackHole = Instance.new("Part")
    BlackHole.Size = Vector3.new(100000, 100000, 100000)
    BlackHole.Transparency = 1
    BlackHole.Anchored = true
    BlackHole.CanCollide = false
    BlackHole.Name = "BlackHoleTarget"
    BlackHole.Parent = Workspace

    local baseAttachment = Instance.new("Attachment")
    baseAttachment.Name = "LOLBOTER_BlackHoleAttachment"
    baseAttachment.Parent = BlackHole

    RunService.Heartbeat:Connect(function()
      BlackHole.CFrame = HRP.CFrame
    end)

    local ControlledDoors = {}

    local function SetupPart(part)
      if not part:IsA("BasePart") or part.Anchored or not string.find(part.Name, "Door") then return end
      if part:FindFirstChild("LOLBOTER_Attached") then return end

      part.CanCollide = false

      for _, obj in ipairs(part:GetChildren()) do
        if obj:IsA("AlignPosition") or obj:IsA("Torque") or obj:IsA("Attachment") then
          obj:Destroy()
        end
      end

      local marker = Instance.new("BoolValue", part)
      marker.Name = "LOLBOTER_Attached"

      local a1 = Instance.new("Attachment", part)

      local align = Instance.new("AlignPosition", part)
      align.Attachment0 = a1
      align.Attachment1 = baseAttachment
      align.MaxForce = 1e20
      align.MaxVelocity = math.huge
      align.Responsiveness = 99999

      local torque = Instance.new("Torque", part)
      torque.Attachment0 = a1
      torque.RelativeTo = Enum.ActuatorRelativeTo.World
      torque.Torque = Vector3.new(
        math.random(-10e5, 10e5) * 10000,
        math.random(-10e5, 10e5) * 10000,
        math.random(-10e5, 10e5) * 10000
      )

      table.insert(ControlledDoors, {Part = part, Align = align})
    end

    for _, obj in ipairs(Workspace:GetDescendants()) do
      if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
        SetupPart(obj)
      end
    end

    Workspace.DescendantAdded:Connect(function(obj)
      if obj:IsA("BasePart") and string.find(obj.Name, "Door") then
        SetupPart(obj)
      end
    end)

    local function FlingLoop()
      while true do
        for _, player in ipairs(Players:GetPlayers()) do
          if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetHRP = player.Character.HumanoidRootPart

            local targetAttachment = targetHRP:FindFirstChild("LOLBOTER_TargetAttachment")
            if not targetAttachment then
              targetAttachment = Instance.new("Attachment", targetHRP)
              targetAttachment.Name = "LOLBOTER_TargetAttachment"
            end

            for _, data in ipairs(ControlledDoors) do
              if data.Align then
                data.Align.Attachment1 = targetAttachment
              end
            end
          end
        end
        task.wait(2) -- tempo entre os ataques
        for _, data in ipairs(ControlledDoors) do
          if data.Align then
            data.Align.Attachment1 = baseAttachment
          end
        end
        task.wait(1)
      end
    end

    coroutine.wrap(FlingLoop)()
  end
})

TabPlayers:AddButton({
    Name = "Boat - fling all",
    Callback = function()
        local Players = game:GetService("Players")
        local Player = Players.LocalPlayer
        local Character = Player.Character or Player.CharacterAdded:Wait()
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = workspace:FindFirstChild("Vehicles")

        if not Humanoid or not RootPart then return end

        -- Spawnar barco
        local function spawnBoat()
            RootPart.CFrame = CFrame.new(1754, -2, 58)
            task.wait(0.5)
            game:GetService("ReplicatedStorage").RE["1Ca1r"]:FireServer("PickingBoat", "MilitaryBoatFree")
            task.wait(1)
            return Vehicles and Vehicles:FindFirstChild(Player.Name.."Car")
        end

        local PCar = Vehicles and Vehicles:FindFirstChild(Player.Name.."Car") or spawnBoat()
        if not PCar then return end

        -- Garantir PrimaryPart
        if not PCar.PrimaryPart then
            PCar.PrimaryPart = PCar:FindFirstChild("Primary") or PCar:FindFirstChildWhichIsA("BasePart")
        end
        if not PCar.PrimaryPart then return end

        -- Entrar no assento
        local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
        if not Seat then return end

        repeat
            RootPart.CFrame = Seat.CFrame + Vector3.new(0, 1, 0)
            task.wait(0.3)
        until Humanoid.Sit or not Seat:IsDescendantOf(workspace)

        -- BodyGyro
        local SpinGyro = Instance.new("BodyGyro", PCar.PrimaryPart)
        SpinGyro.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
        SpinGyro.P = 1e7
        SpinGyro.CFrame = PCar.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(90), 0)

        workspace.Gravity = 0.1

        local function flingTarget(TargetChar)
            local HRP = TargetChar:FindFirstChild("HumanoidRootPart")
            local H = TargetChar:FindFirstChildOfClass("Humanoid")
            if not HRP or not H then return end

            local vel = HRP.Velocity.Magnitude
            local dir = H.MoveDirection

            for _, offset in ipairs({
                CFrame.new(0, 3, 0),
                CFrame.new(0, -2.25, 5),
                CFrame.new(0, 2.25, 0.25),
                CFrame.new(-2.25, -1.5, 2.25),
                CFrame.new(0, 1.5, 0),
                CFrame.new(0, -1.5, 0),
            }) do
                PCar:SetPrimaryPartCFrame(CFrame.new(HRP.Position) * offset + dir * vel / 1.05)
                task.wait(0.1)
            end
        end

        task.spawn(function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    pcall(flingTarget, p.Character)
                    task.wait(1.5)
                end
            end
            workspace.Gravity = 196.2
        end)
    end
})

TabPlayers:AddButton({
    Name = "Fling - All Croch",
    Callback = function()
        local Players = game:GetService("Players")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local StarterGui = game:GetService("StarterGui")
        local LocalPlayer = Players.LocalPlayer
        local cam = workspace.CurrentCamera

        ReplicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
        task.wait(0.2)

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                for i = 1, 2 do
                    ReplicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
                    task.wait(0.1)
                end

                local targetRoot = player.Character.HumanoidRootPart
                local targetHum = player.Character:FindFirstChildOfClass("Humanoid")
                local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

                if myRoot and hum and targetHum then
                    local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                    if tool then tool.Parent = LocalPlayer.Character end

                    workspace.FallenPartsDestroyHeight = 0/0

                    local bv = Instance.new("BodyVelocity")
                    bv.Name = "FlingForce"
                    bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
                    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    bv.Parent = myRoot

                    hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                    hum.PlatformStand = false

                    cam.CameraSubject = targetRoot

                    -- Verificação se sentou (sucesso)
                    local connection
                    connection = targetHum:GetPropertyChangedSignal("Sit"):Connect(function()
                        if targetHum.Sit then
                            StarterGui:SetCore("SendNotification", {
                                Title = " Success",
                                Text = player.Name .. " está sentado!",
                                Duration = 3
                            })
                            connection:Disconnect()
                        end
                    end)

                    task.spawn(function()
                        local angle = 0
                        local timeLimit = tick() + 13
                        while tick() < timeLimit do
                            angle += 50

                            local offset = Vector3.new(0, 1.5, 0)
                            local moveDir = targetHum.MoveDirection

                            if moveDir.Magnitude >= 0.1 and targetHum.WalkSpeed >= 15 then
                                offset = moveDir.Unit * 6 + Vector3.new(0, 1.5, 0)
                            end

                            myRoot.CFrame = CFrame.new(targetRoot.Position + offset) * CFrame.Angles(math.rad(angle), 0, 0)
                            myRoot.Velocity = Vector3.new(9e8, 9e8, 9e8)
                            myRoot.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
                            task.wait()
                        end

                        bv:Destroy()
                        hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                        hum.PlatformStand = false
                        cam.CameraSubject = hum

                        for _, p in pairs(LocalPlayer.Character:GetDescendants()) do
                            if p:IsA("BasePart") then
                                p.Velocity = Vector3.zero
                                p.RotVelocity = Vector3.zero
                            end
                        end
                    end)

                    task.wait(0.9)
                end
            end
        end
    end
})

TabPlayers:AddButton({
    Name = "Fling Ball All",
    Callback = function()
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        local localPlayer = Players.LocalPlayer
        local BALL_PATH = "WorkspaceCom/001_SoccerBalls/Soccer" .. localPlayer.Name

        getgenv().Target = nil
        local ball, connection
        local isFlinging = false

        local function getSoccerBall()
            local argsClear = { "PlayerWantsToDeleteTool", "SoccerBall" }
            ReplicatedStorage.RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(argsClear))

            local argsTool = { "PickingTools", "SoccerBall" }
            ReplicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(argsTool))

            repeat task.wait() until localPlayer.Backpack:FindFirstChild("SoccerBall")
            local tool = localPlayer.Backpack:FindFirstChild("SoccerBall")
            if not tool then return end
            tool.Parent = localPlayer.Character
            task.wait(0.25)
        end

        local function clearForces(targetBall)
            for _, obj in ipairs(targetBall:GetChildren()) do
                if obj:IsA("BodyForce") or obj:IsA("BodyVelocity") or obj:IsA("BodyAngularVelocity") then
                    obj:Destroy()
                end
            end
        end

        local function ignorePlayerCollision(targetBall, targetCharacter)
            for _, part in ipairs(targetCharacter:GetDescendants()) do
                if part:IsA("BasePart") then
                    local constraint = Instance.new("NoCollisionConstraint")
                    constraint.Part0 = targetBall
                    constraint.Part1 = part
                    constraint.Parent = targetBall
                end
            end
        end

        local function applyFlingForces(targetBall)
            clearForces(targetBall)

            local bodyForce = Instance.new("BodyForce")
            bodyForce.Force = Vector3.new(9e8, 9e8, 9e8)
            bodyForce.Parent = targetBall

            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(9e8, 9e8, 9e8)
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.P = 1e7
            bodyVelocity.Parent = targetBall
        end

        local function setupBall(targetPlayer)
            local character = targetPlayer.Character or targetPlayer.CharacterAdded:Wait()
            local torso = character:FindFirstChild("HumanoidRootPart")
            if not torso then return end

            local success, foundBall = pcall(function()
                local obj = workspace
                for _, part in ipairs(BALL_PATH:split("/")) do
                    obj = obj:WaitForChild(part, 5)
                end
                return obj
            end)

            if not success or not foundBall then return end

            ball = foundBall
            ball.Anchored = false
            ball.CanCollide = true
            ball.Massless = false

            clearForces(ball)
            ignorePlayerCollision(ball, character)
            applyFlingForces(ball)

            if connection then connection:Disconnect() end

            local lastPos = torso.Position
            local toggleY = true

            connection = RunService.Heartbeat:Connect(function()
                if not ball or not torso then
                    connection:Disconnect()
                    return
                end

                local currentPos = torso.Position
                local velocity = (currentPos - lastPos).Magnitude
                lastPos = currentPos

                local basePos = torso.Position + Vector3.new(0, -0.5, 0)

                if velocity > 1 then
                    local forward = torso.CFrame.LookVector
                    ball.CFrame = CFrame.new(basePos + forward * 10)
                else
                    local yOffset = toggleY and 3 or -3
                    ball.CFrame = CFrame.new(basePos + Vector3.new(0, yOffset, 0))
                    toggleY = not toggleY
                end
            end)
        end

        local function wasFlinged(targetPlayer)
            local hrp = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            return hrp and math.abs(hrp.Velocity.Y) > 100
        end

        local function startFlingBallAll()
            isFlinging = true
            getSoccerBall()

            local allPlayers = Players:GetPlayers()

            for _, player in ipairs(allPlayers) do
                if player ~= localPlayer then
                    getgenv().Target = player.Name
                    setupBall(player)

                    local t = 0
                    while t < 3 and player.Character and player.Character:FindFirstChild("Humanoid") do
                        if wasFlinged(player) then break end
                        task.wait(0.2)
                        t += 0.2
                    end
                end
            end

            isFlinging = false
            if connection then connection:Disconnect() end
        end

        if not isFlinging then
            startFlingBallAll()
        end
    end
})

TabPlayers:AddButton({
    Name = "Car - Ban all",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Backpack = Player.Backpack
        local Character = Player.Character
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart")
        local Houses = game.Workspace:FindFirstChild("001_Lots")
        local Vehicles = Workspace.Vehicles
        local Angles = 0

        function Check()
            return Player and Character and Humanoid and RootPart and Vehicles
        end

        -- Garante casa
        local function GetHouse()
            local House = Houses:FindFirstChild(Player.Name.."House")
            if not House then
                for _,Lot in pairs(Houses:GetChildren()) do
                    if Lot.Name == "For Sale" then
                        for _,num in pairs(Lot:GetDescendants()) do
                            if num:IsA("NumberValue") and num.Name == "Number" and num.Value < 25 and num.Value > 10 then
                                local BuyDetector = Lot:FindFirstChild("BuyHouse")
                                if BuyDetector and BuyDetector:IsA("BasePart") then
                                    RootPart.CFrame = BuyDetector.CFrame + Vector3.new(0,-6,0)
                                    task.wait(.5)
                                    local ClickDetector = BuyDetector:FindFirstChild("ClickDetector")
                                    if ClickDetector then
                                        fireclickdetector(ClickDetector)
                                        task.wait(1)
                                        return Houses:FindFirstChild(Player.Name.."House")
                                    end
                                end
                            end
                        end
                    end
                end
            end
            return House
        end

        -- Garante veículo e senta
        local function SpawnCarAndSit()
            local PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            if not PCar then
                RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
                task.wait(0.5)
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar","SchoolBus")
                task.wait(0.5)
                PCar = Vehicles:FindFirstChild(Player.Name.."Car")
            end
            if PCar and not Humanoid.Sit then
                local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
                if Seat then
                    repeat task.wait()
                        RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1,1), 0)
                    until Humanoid.Sit
                end
            end
            return Vehicles:FindFirstChild(Player.Name.."Car")
        end

        -- Executa ban em um player
        local function BanTarget(Target)
            local TargetC = Target.Character
            if not TargetC then return end

            local TargetH = TargetC:FindFirstChildOfClass("Humanoid")
            local TargetRP = TargetC:FindFirstChild("HumanoidRootPart")
            if not (TargetH and TargetRP) then return end

            local PCar = SpawnCarAndSit()
            if not PCar then return end

            if not TargetH.Sit then
                while not TargetH.Sit and TargetH.Health > 0 do
                    task.wait()
                    local Fling = function(alvo,pos,angulo)
                        PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos * angulo)
                    end
                    Angles += 100
                    local mov = TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.10
                    Fling(TargetRP, CFrame.new(0, 1.5, 0) + mov, CFrame.Angles(math.rad(Angles),0,0))
                    Fling(TargetRP, CFrame.new(0, -1.5, 0) + mov, CFrame.Angles(math.rad(Angles),0,0))
                    Fling(TargetRP, CFrame.new(2.25, 1.5, -2.25) + mov, CFrame.Angles(math.rad(Angles),0,0))
                    Fling(TargetRP, CFrame.new(-2.25, -1.5, 2.25) + mov, CFrame.Angles(math.rad(Angles),0,0))
                end
            end

            -- Teleporta carro para casa e bane
            task.wait(0.3)
            local House = Houses:FindFirstChild(Player.Name.."House")
            if House then
                PCar:SetPrimaryPartCFrame(CFrame.new(House.HouseSpawnPosition.Position))
                task.wait(0.2)
                local reg = Region3.new(RootPart.Position - Vector3.new(30,30,30), RootPart.Position + Vector3.new(30,30,30))
                local nearby = workspace:FindPartsInRegion3(reg, RootPart, math.huge)

                for _,v in pairs(nearby) do
                    if v.Name == "HumanoidRootPart" then
                        local found = game.Players:FindFirstChild(v.Parent.Name)
                        if found == Target then
                            local args = {"BanPlayerFromHouse", found, v.Parent}
                            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Playe1rTrigge1rEven1t"):FireServer(unpack(args))
                            -- Apaga os veículos depois do ban
                            local delArgs = {"DeleteAllVehicles"}
                            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(delArgs))
                        end
                    end
                end
            end
        end

        -- Execução geral
        if Check() then
            local Casa = GetHouse()
            task.wait(0.5)
            if not Casa then return end

            local Number
            for _,x in pairs(Casa:GetDescendants()) do
                if x.Name == "Number" and x:IsA("NumberValue") then
                    Number = x
                end
            end
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Gettin1gHous1e"):FireServer("PickingCustomHouse","052_House", Number.Value)

            for _,v in pairs(game.Players:GetPlayers()) do
                if v ~= Player then
                    BanTarget(v)
                    task.wait(0.5)
                end
            end
        end
    end
})

TabPlayers:AddButton({
    Name = "Car - Kill All",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = game.Workspace:FindFirstChild("Vehicles")
        local OldPos = RootPart and RootPart.CFrame

        if not (Humanoid and RootPart and Vehicles) then return end

        -- Garante spawn do carro e senta
        local function SpawnCarAndSit()
            local PCar
            -- Loop até sentar
            repeat
                RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
                task.wait(0.5)
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
                task.wait(0.5)
                PCar = Vehicles:FindFirstChild(Player.Name.."Car")

                if PCar then
                    local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
                    if Seat then
                        repeat
                            task.wait()
                            RootPart.CFrame = Seat.CFrame * CFrame.new(0, math.random(-1,1), 0)
                        until Humanoid.Sit
                    end
                end
            until Humanoid.Sit and PCar

            return PCar
        end

        -- Deleta carro
        local function DeleteCar()
            local args = {"DeleteAllVehicles"}
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
            task.wait(0.5)
        end

        -- Executa kill com o carro
        local function KillTarget(Target)
            local TargetC = Target.Character
            local TargetH = TargetC and TargetC:FindFirstChildOfClass("Humanoid")
            local TargetRP = TargetC and TargetC:FindFirstChild("HumanoidRootPart")

            if not (TargetH and TargetRP and TargetC) then return end

            local retryCount = 0
            while TargetH.Health > 0 and retryCount < 5 do
                local PCar = SpawnCarAndSit()
                if not PCar then return end

                -- Loop de ataque
                while not TargetH.Sit and TargetH.Health > 0 do
                    task.wait()
                    local randomX = math.random(-360, 360)
                    local randomY = math.random(-360, 360)
                    local randomZ = math.random(-360, 360)

                    local function kill(alvo, pos, ang)
                        PCar:SetPrimaryPartCFrame(CFrame.new(alvo.Position) * pos * ang)
                    end

                    local vel = TargetH.MoveDirection * TargetRP.Velocity.Magnitude / 1.05
                    kill(TargetRP, CFrame.new(0, 1, 0) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, -2.25, 5) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, 2.25, 0.25) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(-2.25, -1.5, 2.25) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, 1.5, 0) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                    kill(TargetRP, CFrame.new(0, -1.5, 0) + vel, CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ)))
                end

                -- Se sentou ou morreu
                if TargetH.Sit or TargetH.Health <= 0 then
                    -- Finaliza
                    PCar:SetPrimaryPartCFrame(CFrame.new(0, -470, 0))
                    task.wait(0.2)
                    Humanoid.Sit = false
                    task.wait(0.1)
                    RootPart.CFrame = OldPos
                    DeleteCar()
                    break
                end

                retryCount += 1
                DeleteCar()
            end
        end

        -- Executa em todos os jogadores
        for _,v in pairs(game.Players:GetPlayers()) do
            if v ~= Player then
                KillTarget(v)
                task.wait(0.5)
            end
        end
    end
})

TabPlayers:AddButton({
    Name = "Car - Jail All",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Vehicles = game.Workspace:FindFirstChild("Vehicles")
        if not Humanoid or not RootPart or not Vehicles then return end
        local OldPos = RootPart.CFrame
        local JailPos = Vector3.new(13.65, 64.57, -464.81)

        local function DeleteCar()
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
            task.wait(0.5)
        end

        local function SpawnCarAndSit()
            local PCar
            repeat
                RootPart.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
                task.wait(0.5)
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
                task.wait(1)
                PCar = Vehicles:FindFirstChild(Player.Name.."Car")

                if PCar then
                    local Seat = PCar:FindFirstChild("Body") and PCar.Body:FindFirstChild("VehicleSeat")
                    if Seat then
                        repeat
                            RootPart.CFrame = Seat.CFrame * CFrame.new(0, 1, 0)
                            task.wait()
                        until Humanoid.Sit
                    end
                end
            until Humanoid.Sit and PCar and PCar.PrimaryPart

            return PCar
        end

        local function JailTarget(Target)
            local TargetChar = Target.Character
            local TargetH = TargetChar and TargetChar:FindFirstChildOfClass("Humanoid")
            local TargetRP = TargetChar and TargetChar:FindFirstChild("HumanoidRootPart")
            if not TargetH or not TargetRP then return end

            local tentativas = 0
            while not TargetH.Sit and tentativas < 5 do
                local PCar = SpawnCarAndSit()
                if not PCar then return end

                while not TargetH.Sit and TargetH.Health > 0 do
                    task.wait()
                    local random = Vector3.new(math.random(-3, 3), math.random(-1, 1), math.random(-3, 3))
                    PCar:SetPrimaryPartCFrame(TargetRP.CFrame + random)
                end

                if TargetH.Sit then
                    for i = 1, 60 do
                        task.wait()
                        PCar:SetPrimaryPartCFrame(CFrame.new(JailPos) + Vector3.new(0, 2, 0))
                    end
                    break
                else
                    DeleteCar()
                    Humanoid.Sit = false
                    task.wait(0.3)
                    RootPart.CFrame = OldPos
                    tentativas += 1
                end
            end

            Humanoid.Sit = false
            task.wait(0.3)
            RootPart.CFrame = OldPos
            DeleteCar()
        end

        for _,v in pairs(game.Players:GetPlayers()) do
            if v ~= Player then
                JailTarget(v)
                task.wait(0.75)
            end
        end
    end
})

local TabSound = Window:MakeTab({"Sound", "ball"})

local loopAtivo = false
local InputID = ""

TabSound:AddTextBox({
    Name = "Insira o ID Audio All",
    Description = "Digite o ID do som que deseja tocar",
    Default = "",
    PlaceholderText = "Exemplo: 6832470734",
    ClearTextOnFocus = true,
    Callback = function(text)
        InputID = tonumber(text)
    end
})

local function fireServer(eventName, args)
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild(eventName)
    if event then
        pcall(function()
            event:FireServer(unpack(args))
        end)
    end
end

TabSound:AddButton({
    Name = "Tocar Som",
    Description = "Clique para tocar a música inserida",
    Callback = function()
        if InputID then
            fireServer("1Gu1nSound1s", {Workspace, InputID, 1})
            local globalSound = Instance.new("Sound", Workspace)
            globalSound.SoundId = "rbxassetid://" .. InputID
            globalSound.Looped = false
            globalSound:Play()
            task.wait(3)
            globalSound:Destroy()
        end
    end
})

TabSound:AddToggle({
    Name = "Loop",
    Description = "Ative para colocar o som em loop",
    Default = false,
    Callback = function(state)
        loopAtivo = state
        if loopAtivo then
            spawn(function()
                while loopAtivo do
                    if InputID then
                        fireServer("1Gu1nSound1s", {Workspace, InputID, 1})
                        local globalSound = Instance.new("Sound", Workspace)
                        globalSound.SoundId = "rbxassetid://" .. InputID
                        globalSound.Looped = false
                        globalSound:Play()
                        task.spawn(function()
                            task.wait(3)
                            globalSound:Destroy()
                        end)
                    end
                    task.wait(1)
                end
            end)
        end
    end
})

local function createSoundDropdown(title, musicOptions, defaultOption)
    local musicNames = {}
    local categoryMap = {}
    for category, sounds in pairs(musicOptions) do
        for _, music in ipairs(sounds) do
            if music.name ~= "" and music.id ~= "4354908569" then
                table.insert(musicNames, music.name)
                categoryMap[music.name] = {id = music.id, category = category}
            end
        end
    end

    local selectedSoundID = nil
    local currentVolume = 1
    local currentPitch = 1

    local function playSound(soundId, volume, pitch)
        fireServer("1Gu1nSound1s", {Workspace, soundId, volume})
        local globalSound = Instance.new("Sound")
        globalSound.Parent = Workspace
        globalSound.SoundId = "rbxassetid://" .. soundId
        globalSound.Volume = volume
        globalSound.Pitch = pitch
        globalSound.Looped = false
        globalSound:Play()
        task.spawn(function()
            task.wait(3)
            globalSound:Destroy()
        end)
    end

    TabSound:AddDropdown({
        Name = title,
        Description = "Escolha um som para tocar no servidor",
        Default = defaultOption,
        Multi = false,
        Options = musicNames,
        Callback = function(selectedSound)
            if selectedSound and categoryMap[selectedSound] then
                selectedSoundID = categoryMap[selectedSound].id
            else
                selectedSoundID = nil
            end
        end
    })

    TabSound:AddButton({
        Name = "Tocar Som Selecionado",
        Description = "Clique para tocar o som do dropdown",
        Callback = function()
            if selectedSoundID then
                playSound(selectedSoundID, currentVolume, currentPitch)
            end
        end
    })

    local dropdownLoopActive = false
    TabSound:AddToggle({
        Name = "Loop",
        Description = "Ativa o loop do som selecionado",
        Default = false,
        Callback = function(state)
            dropdownLoopActive = state
            if state then
                task.spawn(function()
                    while dropdownLoopActive do
                        if selectedSoundID then
                            playSound(selectedSoundID, currentVolume, currentPitch)
                        end
                        task.wait(1)
                    end
                end)
            end
        end
    })
end

-- Dropdown "Memes"
createSoundDropdown("Selecione um meme", {
    ["Memes"] = {
        {name = "pankapakan", id = "122547522269143"},
        {name = "gemido", id = "106835463235574"},
        {name = "gemidao v2", id = "112179417472137"},
        {name = "Gemido ultra rápido", id = "128863565301778"},
        {name = "sus sex", id = "128137573022197"},
        {name = "gemido estranho", id = "131219411501419"},
        {name = "gemido kawai", id = "100409245129170"},
        {name = "Hentai gemido", id = "125037339642322"},
        {name = "Hentai wiaaaaan", id = "88332347208779"},
        {name = "iamete cunasai", id = "108494476595033"},
        {name = "dodichan onnn...", id = "134640594695384"},
        {name = "Toma jack", id = "132603645477541"},
        {name = "Toma jackV2", id = "100446887985203"},
        {name = "Toma jack no sol quente", id = "97476487963273"},
        {name = "ifood", id = "133843750864059"},
        {name = "pelo geito ela ta querendo ram", id = "94395705857835"},
        {name = "lula vai todo mundo", id = "136804576009416"},
        {name = "coringa", id = "84663543883498"},
        {name = "shoope", id = "8747441609"},
        {name = "quenojo", id = "103440368630269"},
        {name = "sai dai lava prato", id = "101232400175829"},
        {name = "se e loko numconpeça", id = "78442476709262"},
        {name = "mita sequer que eu too uma", id = "94889439372168"},
        {name = "Hoje vou ser tua mulher e tu", id = "90844637105538"},
        {name = "Deita aqui eu mandei vc deitar sirens", id = "100291188941582"},
        {name = "miau", id = "131804436682424"},
        {name = "skibidi", id = "128771670035179"},
        {name = "BIRULEIBI", id = "121569761604968"},
        {name = "sai", id = "121169949217007"},
        {name = "risada boa dms", id = "127589011971759"},
        {name = "vacilo perna de pau", id = "106809680656199"},
        {name = "gomo gomo no!!!", id = "137067472449625"},
        {name = "arroto", id = "140203378050178"},
        {name = "iraaaa", id = "136752451575091"},
        {name = "não fica se achando muito não", id = "101588606280167"},
        {name = "WhatsApp notificaçao", id = "107004225739474"},
        {name = "Samsung", id = "123767635061073"},
        {name = "Shiiii", id = "120566727202986"},
        {name = "ai_tomaa miku", id = "139770074770361"},
        {name = "kuru_kuru", id = "122465710753374"},
        {name = "PM ROCAM", id = "96161547081609"},
        {name = "cavalo!!", id = "78871573440184"},
        {name = "deixa os garoto brinca", id = "80291355054807"},
        {name = "flamengo", id = "137774355552052"},
        {name = "sai do mei satnas", id = "127944706557246"},
        {name = "namoral agora e a hora", id = "120677947987369"},
        {name = "n pode me chutar pq seu celebro e burro", id = "82284055473737"},
        {name = "vc ta fudido vou te pegar", id = "120214772725166"},
        {name = "deley", id = "102906880476838"},
        {name = "Tu e um beta", id = "130233956349541"},
        {name = "Porfavor n tira eu nao", id = "85321374020324"},
        {name = "Olá beleza vc pode me dá muitos", id = "74235334504693"},
        {name = "Discord sus", id = "122662798976905"},
        {name = "rojao apito", id = "6549021381"},
        {name = "off", id = "1778829098"},
        {name = "Kazuma kazuma", id = "127954653962405"},
        {name = "sometourado", id = "123592956882621"},
        {name = "Estouradoespad", id = "136179020015211"},
        {name = "Alaku bommm", id = "110796593805268"},
        {name = "busss", id = "139841197791567"},
        {name = "Estourado wItb", id = "137478052262430"},
        {name = "sla", id = "116672405522828"},
        {name = "HA HA HA", id = "138236682866721"}
    }
}, "pankapakan")

TabSound:AddSection({ "Jumpscar -" })

-- Dropdown "Efeito/Terror"
createSoundDropdown("Selecione um terror ou efeito", {
    ["efeito/terror"] = {
        {name = "jumpscar", id = "91784486966761"},
        {name = "gritoestourado", id = "7520729342"},
        {name = "gritomedo", id = "113029085566978"},
        {name = "Nukesiren", id = "9067330158"},
        {name = "nuclear sirenv2", id = "675587093"},
        {name = "Alertescola", id = "6607047008"},
        {name = "Memealertsiren", id = "8379374771"},
        {name = "sirenv3", id = "6766811806"},
        {name = "alet malaysia", id = "7714172940"},
        {name = "Risada", id = "79191730206814"},
        {name = "Hahahah", id = "90096947219465"},
        {name = "scream", id = "314568939"},
        {name = "Terrified meme scream", id = "5853668794"},
        {name = "Sonic.exe Scream Effect", id = "146563959"},
        {name = "Demon Scream", id = "2738830850"},
        {name = "SCP-096 Scream (raging)", id = "343430735"},
        {name = "Nightmare Yelling Bursts", id = "9125713501"},
        {name = "HORROR SCREAM 07", id = "9043345732"},
        {name = "Female Scream Woman Screams", id = "9114397912"},
        {name = "Scream1", id = "1319496541"},
        {name = "Scream2", id = "199978176"},
        {name = "scary maze scream", id = "270145703"},
        {name = "SammyClassicSonicFan's Scream", id = "143942090"},
        {name = "FNAF 2 Death Scream", id = "1572549161"},
        {name = "cod zombie scream", id = "8566359672"},
        {name = "Slendytubbies- CaveTubby Scream", id = "1482639185"},
        {name = "FNAF 2 Death Scream", id = "5537531920"},
        {name = "HORROR SCREAM 15", id = "9043346574"},
        {name = "Jumpscare Scream", id = "6150329916"},
        {name = "FNaF: Security Breach", id = "2050522547"},
        {name = "llllllll", id = "5029269312"},
        {name = "loud jumpscare", id = "7236490488"},
        {name = "fnaf", id = "6982454389"},
        {name = "Pinkamena Jumpscare 1", id = "192334186"},
        {name = "Ennard Jumpscare 2", id = "629526707"},
        {name = "a sla medo dino", id = "125506416092123"}
    }
}, "jumpscar")

TabSound:AddSection({ "From Brookhaven -" })

local ids = {
    ["99992533632253"] = "Cofre",
    ["112195922330067"] = "???",
    ["92057317753171"] = "????(>",
    ["109734466322775"] = "???",
    ["77405864184828"] = "Chega Chega",
    ["111269499218498"] = "Porta Batendo",
    ["122118491401424"] = "Porta 1",
}

for id, nome in pairs(ids) do
    TabSound:AddButton({
        Name = nome,
        Description = "Audio From Brookhaven",
        Callback = function()
            fireServer("1Gu1nSound1s", {Workspace, id, 1})
            local globalSound = Instance.new("Sound", Workspace)
            globalSound.SoundId = "rbxassetid://" .. id
            globalSound.Looped = false
            globalSound:Play()
            task.wait(3)
            globalSound:Destroy()
        end
    })
end

local Paragraph = TabSound:AddParagraph({"Aviso", "os soms pode ser banido ent n fala que n funciona"})

local TabTroll = Window:MakeTab({ "Troll", "rbxassetid://10709781460" })

local girarAtivo = false
local girarConexao = nil
local girarEmMimAtivo = false
local girarEmMimConexao = nil

local raio = 5
local altura = 2
local velocidade = 3
local modoMovimentoBola = "Circular" -- "Frente-Trás", "Aleatório"

-- TextBoxs para editar estatísticas
TabTroll:AddTextBox({
    Name = "Raio do Giro",
    Default = tostring(raio),
    TextDisappear = false,
    Callback = function(text)
        local v = tonumber(text)
        if v then raio = v end
    end
})
TabTroll:AddTextBox({
    Name = "Altura da Bola",
    Default = tostring(altura),
    TextDisappear = false,
    Callback = function(text)
        local v = tonumber(text)
        if v then altura = v end
    end
})
TabTroll:AddTextBox({
    Name = "Velocidade do Giro",
    Default = tostring(velocidade),
    TextDisappear = false,
    Callback = function(text)
        local v = tonumber(text)
        if v then velocidade = v end
    end
})

-- Dropdown de modo
TabTroll:AddDropdown({
    Name = "Modo da Bola",
    Default = "Circular",
    Options = { "Circular", "Frente-Trás", "Aleatório" },
    Callback = function(option)
        modoMovimentoBola = option
    end
})

-- Função utilitária para pegar a bola
local function esperarBola(player)
    local nomeBola = "Soccer" .. player.Name
    local bola
    repeat
        bola = workspace:FindFirstChild("WorkspaceCom")
            and workspace.WorkspaceCom:FindFirstChild("001_SoccerBalls")
            and workspace.WorkspaceCom["001_SoccerBalls"]:FindFirstChild(nomeBola)
        task.wait()
    until bola
    return bola
end

-- Movimento da bola (usado nos dois toggles)
local function calcularOffset(dt, angulo)
    local x, z = 0, 0
    if modoMovimentoBola == "Circular" then
        x = math.cos(angulo) * raio
        z = math.sin(angulo) * raio
    elseif modoMovimentoBola == "Frente-Trás" then
        x = 0
        z = math.sin(angulo) * raio
    elseif modoMovimentoBola == "Aleatório" then
        x = math.sin(angulo * math.random()) * raio
        z = math.cos(angulo * math.random()) * raio
    end
    return Vector3.new(x, altura, z)
end

-- Toggle para girar em volta do jogador selecionado
TabTroll:AddToggle({
    Name = "Ball Spin",
    Default = false,
    Callback = function(value)
        girarAtivo = value
        if girarConexao then
            girarConexao:Disconnect()
            girarConexao = nil
        end
        if not value then return end

        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        local player = Players.LocalPlayer
        local targetPlayer = Players:FindFirstChild(selectedPlayer)
        if not targetPlayer or not targetPlayer.Character then return end

        -- Solicita e equipa bola
        ReplicatedStorage.RE["1Clea1rTool1s"]:FireServer("PlayerWantsToDeleteTool", "SoccerBall")
        ReplicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "SoccerBall")
        repeat task.wait() until player.Backpack:FindFirstChild("SoccerBall")
        player.Backpack.SoccerBall.Parent = player.Character
        task.wait(0.3)

        local bola = esperarBola(player)
        local angulo = 0

        girarConexao = RunService.Heartbeat:Connect(function(dt)
            if not girarAtivo or not bola or not targetPlayer.Character then return end
            local hrp = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            angulo += dt * velocidade
            local offset = calcularOffset(dt, angulo)
            bola.CFrame = CFrame.new(hrp.Position + offset)
        end)
    end
})

-- Toggle para girar em volta do próprio jogador
TabTroll:AddToggle({
    Name = "Ball Spin (me)",
    Default = false,
    Callback = function(value)
        girarEmMimAtivo = value
        if girarEmMimConexao then
            girarEmMimConexao:Disconnect()
            girarEmMimConexao = nil
        end
        if not value then return end

        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        local player = Players.LocalPlayer

        ReplicatedStorage.RE["1Clea1rTool1s"]:FireServer("PlayerWantsToDeleteTool", "SoccerBall")
        ReplicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools", "SoccerBall")
        repeat task.wait() until player.Backpack:FindFirstChild("SoccerBall")
        player.Backpack.SoccerBall.Parent = player.Character
        task.wait(0.3)

        local bola = esperarBola(player)
        local angulo = 0

        girarEmMimConexao = RunService.Heartbeat:Connect(function(dt)
            if not girarEmMimAtivo or not bola or not player.Character then return end
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end

            angulo += dt * velocidade
            local offset = calcularOffset(dt, angulo)
            bola.CFrame = CFrame.new(hrp.Position + offset)
        end)
    end
})

TabTroll:AddSection({ " Fling Ball troll Lolll-" })

-- Supondo que você já tenha criado: local TabHouse = Window:CreateTab("House", 123456)

local SelectHouse
local SelectedPlayerName

-- TextBox para selecionar casa
TabTroll:AddTextBox({
    Name = " Nome do player",
    Placeholder = "",
    Callback = function(txt)
        local function GetExistentHouses()
            local houseTable = {}
            for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
                if string.find(v.Name, "House") and v:FindFirstChild("HousePickedByPlayer") then
                    table.insert(houseTable, {
                        FullName = v.Owner.Value,
                        HouseNumber = v.Number.Number.Value,
                        Model = v
                    })
                end
            end
            return houseTable
        end

        local function FindHouseByPartialName(partialName)
            partialName = partialName:lower()
            for _, data in pairs(GetExistentHouses()) do
                if string.find(data.FullName:lower(), partialName) then
                    return data
                end
            end
        end

        local result = FindHouseByPartialName(txt)
        if result then
            SelectHouse = result.HouseNumber
            SelectedPlayerName = result.FullName
            warn("[+]", "Found: " .. SelectedPlayerName .. " - House #" .. SelectHouse)
        else
            SelectHouse = nil
            SelectedPlayerName = nil
            warn("[-]", "No matching house found")
        end
    end
})

-- Botão: Teleportar para casa
TabTroll:AddButton({
    Name = "Teleport to the house",
    Callback = function()
        if not SelectHouse then return end
        for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
            if v.Name ~= "DontDelete" and v.Number.Number.Value == SelectHouse then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v.WorldPivot.Position)
                break
            end
        end
    end
})

-- Botão: Teleportar para o cofre
TabTroll:AddButton({
    Name = "Teleport to the vault",
    Callback = function()
        if not SelectHouse then return end
        for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
            if v.Name ~= "DontDelete" and v.Number.Number.Value == SelectHouse then
                local safe = v.HousePickedByPlayer.HouseModel["001_Safe"]
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(safe.WorldPivot.Position)
                break
            end
        end
    end
})

-- Toggle: Noclip porta
TabTroll:AddToggle({
    Name = "Noclip through the house door",
    Default = false,
    Callback = function(Value)
        if not SelectHouse then return end
        for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
            if v.Name ~= "DontDelete" and v.Number.Number.Value == SelectHouse then
                pcall(function()
                    local doors = v.HousePickedByPlayer.HouseModel["001_HouseDoors"].HouseDoorFront:GetChildren()
                    for _, part in pairs(doors) do
                        if part:IsA("BasePart") then
                            part.CanCollide = not Value
                        end
                    end
                end)
                break
            end
        end
    end
})

-- Toggle: Spam Bell
TabTroll:AddToggle({
    Name = "Spam Bell",
    Default = false,
    Callback = function(Value)
        getgenv().ChaosHubAutoSpawnDoorbellValue = Value
        task.spawn(function()
            while getgenv().ChaosHubAutoSpawnDoorbellValue do
                if not SelectHouse then break end
                for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
                    if v.Name ~= "DontDelete" and v.Number.Number.Value == SelectHouse then
                        fireclickdetector(v.HousePickedByPlayer.HouseModel["001_DoorBell"].TouchBell.ClickDetector)
                        break
                    end
                end
                task.wait(0.5)
            end
        end)
    end
})

-- Toggle: Spam Knock
TabTroll:AddToggle({
    Name = "Spam Knock",
    Default = false,
    Callback = function(Value)
        getgenv().ShnmaxAutoSpawnDoorValue = Value
        task.spawn(function()
            while getgenv().ShnmaxAutoSpawnDoorValue do
                if not SelectHouse then break end
                for _, v in pairs(workspace["001_Lots"]:GetChildren()) do
                    if v.Name ~= "DontDelete" and v.Number.Number.Value == SelectHouse then
                        fireclickdetector(v.HousePickedByPlayer.HouseModel["001_HouseDoors"].HouseDoorFront.Knock.TouchBell.ClickDetector)
                        break
                    end
                end
                task.wait(0.5)
            end
        end)
    end
})

TabTroll:AddButton({
    Name = "ant block ",
    Callback = function()
    
loadstring(game:HttpGet('https://pastebin.com/raw/17dSEXCP'))()
    end
})

TabTroll:AddButton({
    Name = "Remover Ban",
    Description = "Remover altomaticamente ban de todas as casas",
    Callback = function()
        local successCount = 0
        local failCount = 0
        for i = 1, 37 do
            local bannedBlockName = "BannedBlock" .. i
            local bannedBlock = Workspace:FindFirstChild(bannedBlockName, true)
            if bannedBlock then
                local success, _ = pcall(function()
                    bannedBlock:Destroy()
                end)
                if success then
                    successCount = successCount + 1
                else
                    failCount = failCount + 1
                end
            end
        end
        for _, house in pairs(Workspace:GetDescendants()) do
            if house.Name:match("BannedBlock") then
                local success, _ = pcall(function()
                    house:Destroy()
                end)
                if success then
                    successCount = successCount + 1
                else
                    failCount = failCount + 1
                end
            end
        end
        if successCount > 0 then
            game.StarterGui:SetCore("SendNotification", {
                Title = "Sucesso",
                Text = "Bans removidos de " .. successCount .. " casas!",
                Duration = 5
            })
        end
        if failCount > 0 then
            game.StarterGui:SetCore("SendNotification", {
                Title = "Aviso",
                Text = "Falha ao remover bans de " .. failCount .. " casas.",
                Duration = 5
            })
        end
        if successCount == 0 and failCount == 0 then
            game.StarterGui:SetCore("SendNotification", {
                Title = "Aviso",
                Text = "Nenhum ban encontrado para remover.",
                Duration = 5
            })
        end
    end
})

TabTroll:AddToggle({
    Name = "Auto Remove Ban <NO LAG",
    Default = false,
    Callback = function(Value)
        getgenv().AutoRemoveBan = Value

        while getgenv().AutoRemoveBan and task.wait(1) do
            local rs = game:GetService("ReplicatedStorage")
            
            -- Procurar por qualquer pasta com nome "BannedLot" ou similar (ex: BannedLots, BannedLot1, etc)
            for _, obj in pairs(rs:GetChildren()) do
                if obj:IsA("Folder") and string.lower(obj.Name):match("bannedlot") then
                    obj:Destroy()
                    print("[AutoRemoveBan] Removido: " .. obj.Name)
                end
            end
        end
    end    
})

TabTroll:AddSection({ "ITEMS/LAG' -" })

TabTroll:AddButton({
    Name = "Boombox 100% FE Audio All : Get?",
    Callback = function()
        local player = game.Players.LocalPlayer
        local playerGui = player:FindFirstChild("PlayerGui")
        if not playerGui then return end

        local boombox
        local sg
        local lastID = 142376088

        local function createBoombox()
            boombox = Instance.new("Tool")
            boombox.Name = "Boombox"
            boombox.RequiresHandle = true
            boombox.Parent = player.Backpack

            local handle = Instance.new("Part")
            handle.Name = "Handle"
            handle.Size = Vector3.new(1, 1, 1)
            handle.CanCollide = false
            handle.Anchored = false
            handle.Transparency = 1
            handle.Parent = boombox

            boombox.Equipped:Connect(function()
                if sg then return end

                sg = Instance.new("ScreenGui")
                sg.Name = "ChooseSongGui"
                sg.Parent = playerGui  

                local frame = Instance.new("Frame")
                frame.Style = "RobloxRound"
                frame.Size = UDim2.new(0.25, 0, 0.25, 0)
                frame.Position = UDim2.new(0.375, 0, 0.375, 0)
                frame.Draggable = true
                frame.Active = true
                frame.Parent = sg

                local text = Instance.new("TextLabel")
                text.BackgroundTransparency = 1
                text.TextStrokeTransparency = 0
                text.TextColor3 = Color3.new(1, 1, 1)
                text.Size = UDim2.new(1, 0, 0.6, 0)
                text.TextScaled = true
                text.Text = "Lay down the beat! Put in the ID number for a song you love that's been uploaded to ROBLOX. Leave it blank to stop playing music."
                text.Parent = frame

                local input = Instance.new("TextBox")
                input.BackgroundColor3 = Color3.new(0, 0, 0)
                input.BackgroundTransparency = 0.5
                input.BorderColor3 = Color3.new(1, 1, 1)
                input.TextColor3 = Color3.new(1, 1, 1)
                input.TextStrokeTransparency = 1
                input.TextScaled = true
                input.Text = tostring(lastID)
                input.Size = UDim2.new(1, 0, 0.2, 0)
                input.Position = UDim2.new(0, 0, 0.6, 0)
                input.Parent = frame

                local button = Instance.new("TextButton")
                button.Style = "RobloxButton"
                button.Size = UDim2.new(0.75, 0, 0.2, 0)
                button.Position = UDim2.new(0.125, 0, 0.8, 0)
                button.TextColor3 = Color3.new(1, 1, 1)
                button.TextStrokeTransparency = 0
                button.Text = "Play!"
                button.TextScaled = true
                button.Parent = frame

                -- Veste boombox
                local args = { [1] = 18756289999 }
                game:GetService("ReplicatedStorage").Remotes.Wear:InvokeServer(unpack(args))

                local function playAudioAll(ID)
                    if type(ID) ~= "number" then
                        print("Please insert a valid number!")
                        return
                    end
                    local rs = game:GetService("ReplicatedStorage")
                    local evt = rs:FindFirstChild("1Gu1nSound1s", true)
                    if evt then
                        evt:FireServer(workspace, ID, 1)
                    end
                end

                local function playAudioLocal(ID)
                    local sound = Instance.new("Sound")
                    sound.SoundId = "rbxassetid://" .. ID
                    sound.Volume = 1
                    sound.Looped = false
                    sound.Parent = player.Character or workspace
                    sound:Play()
                    task.wait(3)
                    sound:Destroy()
                end

                button.MouseButton1Click:Connect(function()
                    local soundID = tonumber(input.Text)
                    if soundID then
                        lastID = soundID
                        playAudioAll(soundID)
                        playAudioLocal(soundID)
                        if sg then
                            sg:Destroy()
                            sg = nil
                        end
                    else
                        print("Invalid ID!")
                    end
                end)
            end)

            boombox.Unequipped:Connect(function()
                if sg then
                    sg:Destroy()
                    sg = nil
                end
                local args = { [1] = 18756289999 }
                game:GetService("ReplicatedStorage").Remotes.Wear:InvokeServer(unpack(args))
            end)

            boombox.AncestryChanged:Connect(function(_, parent)
                if not parent and sg then
                    sg:Destroy()
                    sg = nil
                end
            end)
        end

        createBoombox()
    end
})

TabTroll:AddToggle({
    Name = "Canoe Spam",
    Default = false,
    Callback = function(state)
        getgenv().Toggle = state

        if state then
            local Players = game:GetService("Players")
            local Player = Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            local molestado1 = workspace:WaitForChild("WorkspaceCom"):WaitForChild("001_CanoeCloneButton").Button

            task.spawn(function()
                while getgenv().Toggle do
                    task.wait()
                    RootPart.CFrame = molestado1.CFrame
                    task.wait(0.1)
                    fireclickdetector(molestado1:FindFirstChild("ClickDetector"))
                    task.wait(0.5)

                    local molestado2 = workspace.WorkspaceCom["001_CanoeStorage"]:FindFirstChild("Canoe")
                    if molestado2 and molestado2:FindFirstChild("VehicleSeat") then
                        repeat
                            RootPart.CFrame = molestado2.VehicleSeat.CFrame + Vector3.new(0, math.random(-1, 1), 0)
                            task.wait()
                        until Humanoid.Sit

                        task.wait(0.2)
                        RootPart.CFrame = CFrame.new(math.random(-40, 40), 4.549, math.random(-40, 40))
                        task.wait(0.2)
                        Humanoid.Sit = false
                        molestado2.Name = "CanoeShnmaxhubAndCartolaHub"
                    end
                end
            end)
        end
    end
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local spamConns = {}

local function explode(car)
    local bodyPanels = car:FindFirstChild("Body") and car.Body:FindFirstChild("BodyPanels")
    local shoot = bodyPanels and bodyPanels:FindFirstChild("Shoot")
    local clickDetector = shoot and shoot:FindFirstChildOfClass("ClickDetector")
    if clickDetector then
        fireclickdetector(clickDetector)
    end
end

local function toggleSpam(type, enable)
    if spamConns[type] then
        spamConns[type]:Disconnect()
        spamConns[type] = nil
    end

    if not enable then return end

    spamConns[type] = RunService.Heartbeat:Connect(function()
        local vehicles = Workspace:FindFirstChild("Vehicles")
        if not vehicles then return end

        for _, car in ipairs(vehicles:GetChildren()) do
            if car:IsA("Model") then
                if type == "Own" and car.Name == player.Name .. "Car" then
                    explode(car)
                elseif type == "All" and car.Name ~= player.Name .. "Car" then
                    explode(car)
                end
            end
        end
    end)
end

--  Toggling via RedzHubUI:
TabTroll:AddToggle({
    Name = "Spam Explode Tank",
    Default = false,
    Callback = function(state)
        toggleSpam("Own", state)
    end
})

TabTroll:AddToggle({
    Name = "Spam Explode Every Tank",
    Default = false,
    Callback = function(state)
        toggleSpam("All", state)
    end
})

local BNumber = 2000 -- Valor padrão inicial

Toggle = TabTroll:AddToggle({
Name = "Basketball Spam",
Default = false,
Callback = function(Value)
BasketToggleH = Value
if BasketToggleH then
local Player = game.Players.LocalPlayer
local Character = Player.Character
local RootPart = Character:FindFirstChild("HumanoidRootPart")
local OldPosition = RootPart.CFrame

-- Local onde a bola fica  
        local Clone = workspace.WorkspaceCom["001_GiveTools"].Basketball  

        -- Loop para coletar várias bolas  
        for i = 1, BNumber do  
            task.wait()  
            RootPart.CFrame = Clone.CFrame  
            fireclickdetector(Clone.ClickDetector)  
        end  

        -- Voltar à posição original  
        task.wait()  
        RootPart.CFrame = OldPosition  
    end  
end

})

local Slider = TabTroll:AddSlider({
Name = "Amount of Basketballs",
MinValue = 1,
MaxValue = 2000,
Default = BNumber,
Increase = 1,
Callback = function(Value)
BNumber = Value
end
})

local ClickSpamEnabled = false

Toggle = TabTroll:AddToggle({
    Name = "Spam balls basic",
    Default = false,
    Callback = function(Value)
        ClickSpamEnabled = Value
        local Player = game.Players.LocalPlayer
        local Mouse = Player:GetMouse()
        local Character = Player.Character

        task.spawn(function()
            while ClickSpamEnabled do
                task.wait(0.1) -- tempo mínimo possível
                for _, v in ipairs(Character:GetChildren()) do
                    if v.Name == "Basketball" and v:FindFirstChild("ClickEvent") then
                        local args = {
                            [1] = Mouse.Hit.p
                        }
                        v.ClickEvent:FireServer(unpack(args))
                    end
                end
            end
        end)
    end
})

local ClickSpamEnabled = false

Toggle = TabTroll:AddToggle({
    Name = "Spam balls turbo",
    Default = false,
    Callback = function(Value)
        ClickSpamEnabled = Value
        local Player = game.Players.LocalPlayer
        local Mouse = Player:GetMouse()
        local Character = Player.Character

        task.spawn(function()
            while ClickSpamEnabled do
                task.wait(0.01) -- tempo mínimo possível
                for _, v in ipairs(Character:GetChildren()) do
                    if v.Name == "Basketball" and v:FindFirstChild("ClickEvent") then
                        local args = {
                            [1] = Mouse.Hit.p
                        }
                        v.ClickEvent:FireServer(unpack(args))
                    end
                end
            end
        end)
    end
})

local BNumber = 12  -- Valor padrÃ£o inicial para a quantidade de duplicaÃ§Ãµes

-- Adiciona um TextBox para inserir a quantidade de itens a serem duplicados
local Slider = TabTroll:AddTextBox({
    Name = "Quantidade de Taser Duplicados",
    Default = tostring(BNumber),
    Callback = function(Value)
        BNumber = tonumber(Value) or BNumber  -- Atualiza o valor de BNumber com o que o usuÃ¡rio inseriu
    end
})

local loopEnabled = false

local Toggle = TabTroll:AddToggle({
    Name = "Lag Taser Toggle",
    Default = false,
    Callback = function(Value)
        loopEnabled = Value

        if loopEnabled then
            warn("Lag Taser Ativado")

            local function duplicarTaser()
                local Player = game.Players.LocalPlayer
                local Character = Player.Character or Player.CharacterAdded:Wait()
                local RootPart = Character:WaitForChild("HumanoidRootPart")
                local Taser = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
                    and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]:FindFirstChild("Taser")

                if Taser and Taser:FindFirstChild("ClickDetector") then
                    local OldPos = RootPart.CFrame

                    for i = 1, 12 do
                        RootPart.CFrame = Taser.CFrame
                        fireclickdetector(Taser.ClickDetector)
                        task.wait()
                    end

                    RootPart.CFrame = OldPos
                else
                    warn("Erro ao encontrar o Taser! Tente novamente.")
                end
            end

            task.spawn(function()
                while loopEnabled do
                    duplicarTaser()
                    task.wait(0.001)
                end
            end)
        else
            warn("Lag Taser Desativado")
        end
    end
})

local BombActive = false

TabTroll:AddToggle({
    Name = "Lag com Bomba",
    Default = false,
    Callback = function(Value)
        if Value then
            BombActive = true

            local Player = game.Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local WorkspaceService = game:GetService("Workspace")
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local Bomb = WorkspaceService:WaitForChild("WorkspaceCom"):WaitForChild("001_CriminalWeapons"):WaitForChild("GiveTools"):WaitForChild("Bomb")

            task.spawn(function()
                while BombActive do
                    if Bomb and RootPart then
                        RootPart.CFrame = Bomb.CFrame
                        fireclickdetector(Bomb.ClickDetector) -- Aciona o ClickDetector da bomba
                        task.wait(0.00001) -- Delay mÃ­nimo para evitar travamentos
                    else
                        task.wait(0.0001) 
                    end
                end
            end)

            task.spawn(function()
                while BombActive do
                    if Bomb and RootPart then
                        local VirtualInputManager = game:GetService("VirtualInputManager")
                        VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 0) 
                        task.wait(1.5)
                        VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 0) 

                        -- Executa o FireServer com o nome do jogador
                        local args = {
                            [1] = "Bomb" .. Player.Name -- Usa o nome do jogador atual
                        }
                        ReplicatedStorage:WaitForChild("RE"):WaitForChild("1Blo1wBomb1sServe1r"):FireServer(unpack(args))
                    end
                    task.wait(1.5) -- Intervalo de 1 segundo para clique e FireServer
                end
            end)
        else
            -- Desativando a funcionalidade
            BombActive = false
        end
    end
})

local BNumber = 9e9
local LaptopLoop = false

TabTroll:AddToggle({
    Name = "Lag Laptop Toggle",
    Default = false,
    Callback = function(Value)
        LaptopLoop = Value

        if LaptopLoop then
            warn("Lag Laptop Ativado")

            task.spawn(function()
                local Player = game.Players.LocalPlayer 
                local Character = Player.Character or Player.CharacterAdded:Wait()
                local RootPart = Character:WaitForChild("HumanoidRootPart")
                local Clone = game:GetService("Workspace"):FindFirstChild("WorkspaceCom") 
                    and game:GetService("Workspace").WorkspaceCom:FindFirstChild("001_GiveTools")
                    and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]:FindFirstChild("Laptop")

                if not (Clone and Clone:FindFirstChild("ClickDetector")) then
                    warn("Laptop ou ClickDetector não encontrado!")
                    return
                end

                local OldPos = RootPart.CFrame
                local processed = 0
                local iterationsPerFrame = 500

                -- Loop controlado por Heartbeat
                local connection
                connection = game:GetService("RunService").Heartbeat:Connect(function()
                    if not LaptopLoop then
                        connection:Disconnect()
                        RootPart.CFrame = OldPos
                        warn("Lag Laptop Desativado")
                        return
                    end

                    for i = 1, iterationsPerFrame do
                        if processed < BNumber then
                            RootPart.CFrame = Clone.CFrame
                            fireclickdetector(Clone.ClickDetector)
                            processed += 1
                        else
                            connection:Disconnect()
                            RootPart.CFrame = OldPos
                            warn("Finalizado spam do Laptop.")
                            return
                        end
                    end
                end)
            end)
        else
            -- Apenas para feedback instantâneo
            warn("Lag Laptop Desativado")
        end
    end
})

local BookLoop = false

TabTroll:AddToggle({
    Name = "Lag Book Toggle",
    Default = false,
    Callback = function(Value)
        BookLoop = Value

        if BookLoop then
            warn("Lag Book Ativado")

            task.spawn(function()
                local Player = game.Players.LocalPlayer
                local Character = Player.Character or Player.CharacterAdded:Wait()
                local RootPart = Character:WaitForChild("HumanoidRootPart")
                local Book = game:GetService("Workspace")
                    :FindFirstChild("WorkspaceCom")
                    and game.Workspace.WorkspaceCom["001_DayCare"].Tools:FindFirstChild("Book")

                if not (Book and Book:FindFirstChild("ClickDetector")) then
                    warn("Erro ao encontrar o Book! Tente novamente.")
                    return
                end

                local OldPos = RootPart.CFrame

                while BookLoop do
                    for i = 1, 12 do
                        if not BookLoop then break end
                        RootPart.CFrame = Book.CFrame
                        fireclickdetector(Book.ClickDetector)
                        task.wait(0)
                    end
                    RootPart.CFrame = OldPos
                    task.wait(0.001)
                end

                RootPart.CFrame = OldPos
                warn("Lag Book Desativado")
            end)

        else
            warn("Lag Book Desativado")
        end
    end
})

local Section = TabTroll:AddSection({"Wall Tools"})

local BNumber = 600 -- Valor fixo
local distanciaEntreItens = 3 -- DistÃ¢ncia entre os itens ao longo do bastÃ£o

-- FunÃ§Ã£o para organizar itens em forma de bastÃ£o gigante para baixo
local function organizarItensEmBastaoParaBaixo()
    local player = game.Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local backpack = player.Backpack
    local rootPart = character:WaitForChild("HumanoidRootPart")

    -- Coleta todos os Tools no personagem e na mochila
    local itens = {}

    -- Procura Tools no personagem
    for _, item in pairs(character:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            table.insert(itens, item)
        end
    end

    -- Procura Tools na mochila
    for _, item in pairs(backpack:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            table.insert(itens, item)
        end
    end

    -- Verifica duplicatas e organiza por nome
    local duplicatas = {}
    for _, item in pairs(itens) do
        if not duplicatas[item.Name] then
            duplicatas[item.Name] = {}
        end
        table.insert(duplicatas[item.Name], item)
    end

    -- Para cada grupo de duplicatas, organize-os em formato de bastÃ£o
    local yOffset = 0 -- Offset inicial no eixo Y
    for _, grupo in pairs(duplicatas) do
        local total = #grupo
        if total > 1 then
            for i, item in pairs(grupo) do
                -- Equipa o item para ajustar o GripPos
                item.Parent = character

                -- Define a posiÃ§Ã£o vertical para o item no bastÃ£o (para baixo no eixo Y)
                item.GripPos = Vector3.new(0, -yOffset, 0)

                -- Incrementa o offset no eixo Y para "descer"
                yOffset = yOffset + distanciaEntreItens

                -- Aguarda um pouco para o efeito ser visÃ­vel
                task.wait()

                -- Solta o item colocando de volta na mochila
                item.Parent = backpack
            end
        end
    end

    -- Equipa todos os itens "FireX" da mochila
    for _, item in pairs(backpack:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            item.Parent = character
        end
    end
end


TabTroll:AddButton({
  Name = "Firex BastÃ£o Gigante para Baixo",
  Callback = function()
    local Player = game.Players.LocalPlayer
        local Character = Player.Character or Player.CharacterAdded:Wait()
        local RootPart = Character:WaitForChild("HumanoidRootPart")

        -- AtualizaÃ§Ã£o da hierarquia para FireX
        local Clone = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
            and game:GetService("Workspace").WorkspaceCom:FindFirstChild("001_GiveTools")
            and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]:FindFirstChild("FireX")

        if Clone and Clone:FindFirstChild("ClickDetector") then
            local OldPos = RootPart.CFrame -- Armazena a posiÃ§Ã£o original

            -- Loop para pegar os itens repetidamente
            local processed = 0
            while processed < BNumber do
                RootPart.CFrame = Clone.CFrame -- Teletransporta para o clone
                fireclickdetector(Clone.ClickDetector) -- Clica no detector
                processed = processed + 1
                task.wait() -- Pausa para evitar travamento
            end

            -- Retorna Ã  posiÃ§Ã£o original
            RootPart.CFrame = OldPos

            -- Executa a funÃ§Ã£o de organizaÃ§Ã£o ao final do loop
            organizarItensEmBastaoParaBaixo()
        else
            warn("FireX ou ClickDetector nÃ£o encontrado!")
        end
  end
})


local BNumber = 600 -- Valor fixo
local raioCirculo = 5 -- DistÃ¢ncia do cÃ­rculo em relaÃ§Ã£o ao personagem

-- FunÃ§Ã£o para organizar itens em formato de cÃ­rculo
local function organizarItensEmCirculo()
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local backpack = player.Backpack
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Coleta todos os Tools no personagem e na mochila  
local itens = {}  
  
-- Procura Tools no personagem  
for _, item in pairs(character:GetChildren()) do  
    if item:IsA("Tool") and item.Name == "FireX" then  
        table.insert(itens, item)  
    end  
end  
  
-- Procura Tools na mochila  
for _, item in pairs(backpack:GetChildren()) do  
    if item:IsA("Tool") and item.Name == "FireX" then  
        table.insert(itens, item)  
    end  
end  
  
-- Verifica duplicatas e organiza por nome  
local duplicatas = {}  
for _, item in pairs(itens) do  
    if not duplicatas[item.Name] then  
        duplicatas[item.Name] = {}  
    end  
    table.insert(duplicatas[item.Name], item)  
end  
  
-- Para cada grupo de duplicatas, organize-os em formato de cÃ­rculo  
for _, grupo in pairs(duplicatas) do  
    local total = #grupo  
    if total > 1 then  
        for i, item in pairs(grupo) do  
            -- Equipa o item para ajustar o GripPos  
            item.Parent = character  
              
            -- Calcula o Ã¢ngulo de cada item no cÃ­rculo  
            local angulo = (i / total) * (2 * math.pi)  
              
            -- Calcula a posiÃ§Ã£o circular atrÃ¡s do jogador  
            local offsetX = math.cos(angulo) * raioCirculo  
            local offsetZ = math.sin(angulo) * raioCirculo  
              
            -- Define a posiÃ§Ã£o atrÃ¡s do HumanoidRootPart  
            item.GripPos = Vector3.new(-offsetX, 0, -offsetZ - raioCirculo)  
              
            -- Aguarda um pouco para o efeito ser visÃ­vel  
            task.wait()  
              
            -- Solta o item colocando de volta na mochila  
            item.Parent = backpack  
        end  
    end  
end  
  
-- Equipa todos os itens "FireX" da mochila  
for _, item in pairs(backpack:GetChildren()) do  
    if item:IsA("Tool") and item.Name == "FireX" then  
        item.Parent = character  
    end  
end

end


TabTroll:AddButton({
  Name = "Firex Ex SÃ­mbolo Circular",
  Callback = function()
    local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- AtualizaÃ§Ã£o da hierarquia para FireX  
    local Clone = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")   
        and game:GetService("Workspace").WorkspaceCom:FindFirstChild("001_GiveTools")  
        and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]:FindFirstChild("FireX")  

    if Clone and Clone:FindFirstChild("ClickDetector") then  
        local OldPos = RootPart.CFrame -- Armazena a posiÃ§Ã£o original  

        -- Loop para pegar os itens repetidamente  
        local processed = 0  
        while processed < BNumber do  
            RootPart.CFrame = Clone.CFrame -- Teletransporta para o clone  
            fireclickdetector(Clone.ClickDetector) -- Clica no detector  
            processed = processed + 1  
            task.wait() -- Pausa para evitar travamento  
        end  

        -- Retorna Ã  posiÃ§Ã£o original  
        RootPart.CFrame = OldPos   

        -- Executa a funÃ§Ã£o de organizaÃ§Ã£o ao final do loop  
        organizarItensEmCirculo()  
    else  
        warn("FireX ou ClickDetector nÃ£o encontrado!")  
    end  
  end
})


local BNumber = 600 -- Valor fixo
local distanciaAtras = 5 -- DistÃ¢ncia da parede em relaÃ§Ã£o ao personagem
local espacamentoX = 3 -- EspaÃ§amento horizontal entre itens
local espacamentoY = 3 -- EspaÃ§amento vertical entre itens

-- FunÃ§Ã£o para organizar itens em formato de parede
local function organizarItensEmParede()
    local player = game.Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local backpack = player.Backpack
    local rootPart = character:WaitForChild("HumanoidRootPart")

    -- Coleta todos os Tools no personagem e na mochila
    local itens = {}
    
    -- Procura Tools no personagem
    for _, item in pairs(character:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            table.insert(itens, item)
        end
    end
    
    -- Procura Tools na mochila
    for _, item in pairs(backpack:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            table.insert(itens, item)
        end
    end
    
    -- Verifica duplicatas e organiza por nome
    local duplicatas = {}
    for _, item in pairs(itens) do
        if not duplicatas[item.Name] then
            duplicatas[item.Name] = {}
        end
        table.insert(duplicatas[item.Name], item)
    end
    
    -- Organiza os itens em formato de parede
    for _, grupo in pairs(duplicatas) do
        local total = #grupo
        
        -- Calcula o nÃºmero de colunas e linhas necessÃ¡rias
        local colunas = math.ceil(math.sqrt(total))
        local linhas = math.ceil(total / colunas)
        
        for i, item in pairs(grupo) do
            -- Calcula a posiÃ§Ã£o na grade
            local linha = math.floor((i-1) / colunas)
            local coluna = (i-1) % colunas
            
            -- Equipa o item para ajustar o GripPos
            item.Parent = character
            
            -- Ajusta a posiÃ§Ã£o na parede atrÃ¡s do jogador
            item.GripPos = Vector3.new(coluna * espacamentoX, -linha * espacamentoY, -distanciaAtras)
            
            -- Aguarda um pouco para o efeito ser visÃ­vel
            task.wait()
            
            -- Solta o item colocando de volta na mochila
            item.Parent = backpack
        end
    end
    
    -- Equipa todos os itens "FireX" da mochila
    for _, item in pairs(backpack:GetChildren()) do
        if item:IsA("Tool") and item.Name == "FireX" then
            item.Parent = character
        end
    end
end


local Button = TabTroll:AddButton({
  Name = "Firex Wall",
  Callback = function()
    local Player = game.Players.LocalPlayer 
        local Character = Player.Character or Player.CharacterAdded:Wait()
        local RootPart = Character:WaitForChild("HumanoidRootPart")
        
        -- AtualizaÃ§Ã£o da hierarquia para FireX
        local Clone = game:GetService("Workspace"):FindFirstChild("WorkspaceCom") 
            and game:GetService("Workspace").WorkspaceCom:FindFirstChild("001_GiveTools")
            and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]:FindFirstChild("FireX")

        if Clone and Clone:FindFirstChild("ClickDetector") then
            local OldPos = RootPart.CFrame -- Armazena a posiÃ§Ã£o original

            -- Loop para pegar os itens repetidamente
            local processed = 0
            while processed < BNumber do
                RootPart.CFrame = Clone.CFrame -- Teletransporta para o clone
                fireclickdetector(Clone.ClickDetector) -- Clica no detector
                processed = processed + 1
                task.wait() -- Pausa para evitar travamento
            end

            -- Retorna Ã  posiÃ§Ã£o original
            RootPart.CFrame = OldPos 

            -- Executa a funÃ§Ã£o de organizaÃ§Ã£o ao final do loop
            organizarItensEmParede()
        else
            warn("FireX ou ClickDetector nÃ£o encontrado!")
        end
  end
})

local Toggle = TabTroll:AddToggle({
  Name = "Black Role",
  Default = false,
  Callback = function(Value)
    if Value then
            -- Quando a toggle estiver ativada
            loadstring(game:HttpGet("https://github.com/TemplariosScripts1/Tornado/raw/refs/heads/main/TornadoObfuscate.txt"))()
        else
            -- Quando a toggle estiver desativada
            loadstring(game:HttpGet("https://github.com/TemplariosScripts1/Blackhole2/raw/refs/heads/main/Blackhole2Obfuscate.txt"))()
        end
  end
})

local Section = TabTroll:AddSection({"Shutdown Server[Beta]"})

TabTroll:AddButton({
  Name = "Shutdown Serve Fire X Click Me!",
  Callback = function()
    tools = "FireX"
		lagserver = true
		if game:GetService("Workspace"):FindFirstChild("Camera") then
			game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
			wait(0.1)
		if game:GetService("Workspace"):FindFirstChild("Camera") then
		game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
		game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").WorkspaceCom["001_GiveTools"].FireX.CFrame + Vector3.new(0,-15,0)
task.wait(0.2)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
ddos = true
		for i=1, 500 do task.wait()
			if ddos == false then
				local args = {
					[1] = "ClearAllTools"
				}
				
				cleartoolremote:FireServer(unpack(args))
				 game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
				 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(9999,-475,9999)
				 return
			end
			if game:GetService("Workspace"):FindFirstChild("Camera") then
				game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
				if game:GetService("Players").LocalPlayer.Character:FindFirstChild(tools) then
					game:GetService("Players").LocalPlayer.Character:FindFirstChild(tools):Destroy() end
					if ddos == false then return end
			fireclickdetector(game:GetService("Workspace").WorkspaceCom["001_GiveTools"].FireX.ClickDetector,0)
			end
			game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
			game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0,-475,0)
			wait()
			lagserver = false
  end
})


TabTroll:AddButton({
  Name = "Shutdown Serve V2",
  Callback = function()
    tools = "Iphone"
		lagserver = true
		if game:GetService("Workspace"):FindFirstChild("Camera") then
			game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
			wait(0.1)
		if game:GetService("Workspace"):FindFirstChild("Camera") then
		game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
		game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").WorkspaceCom["001_GiveTools"].FireX.CFrame + Vector3.new(0,-15,0)
task.wait(0.2)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
ddos = true
		for i=1, 425 do task.wait()
			if ddos == false then
				local args = {
					[1] = "ClearAllTools"
				}
				
				cleartoolremote:FireServer(unpack(args))
				 game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
				 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(9999,-475,9999)
				 return
			end
			if game:GetService("Workspace"):FindFirstChild("Camera") then
				game:GetService("Workspace"):FindFirstChild("Camera"):Destroy() end
				if game:GetService("Players").LocalPlayer.Character:FindFirstChild(tools) then
					game:GetService("Players").LocalPlayer.Character:FindFirstChild(tools):Destroy() end
					if ddos == false then return end
			fireclickdetector(game:GetService("Workspace").WorkspaceCom["001_GiveTools"].FireX.ClickDetector,0)
			end
			game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
			game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0,-475,0)
			wait()
			lagserver = false
  end
})


TabTroll:AddButton({
  Name = "Stop Shutdown Serve",
  Callback = function()
    ddos = false
		lagserver = false
		shutdownserver = false
  end
})


local Section = TabTroll:AddSection({"Paint Roller Art"})


local cleartoolremote = game:GetService("ReplicatedStorage").RE:FindFirstChild("1Clea1rTool1s")
local picktoolremote = game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l")

local function safeskripz()
    if duping then
        print("Dupe Function ")
        return true
    end

    if toolgrip == true then
        print("Tool Grip ")
        return true
    end

    return false
end

-- VariÃ¡vel global para controlar a interrupÃ§Ã£o do processo
local stopProcess = false

-- FunÃ§Ã£o para resetar o personagem
local function resetCharacter()
    local player = game.Players.LocalPlayer
    if player.Character then
        player.Character:BreakJoints()  -- Reseta o personagem
    end
end

-- FunÃ§Ã£o principal para criar paredes, chÃ£os, linhas ou cubos
local function createToolWallOrFloor(toolName, width, height, spacingX, spacingY, isFloor, isLine, isCube)
    safeskripz()

    -- Reinicia a variÃ¡vel de controle ao iniciar o processo
    stopProcess = false

    local nametools = toolName .. (isFloor and " floor lel" or (isLine and " line lel" or (isCube and " cube lel" or " wall lel")))
    local oldcframe = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

    -- Verifica se o personagem estÃ¡ sentado e o levanta
    if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
        task.wait()
        game.Players.LocalPlayer.Character.Humanoid.Sit = false
    end

    wait(0.1)
    local args = { [1] = "ClearAllTools" }
    cleartoolremote:FireServer(unpack(args))

    -- Remove a cÃ¢mera se existir
    if game:GetService("Workspace"):FindFirstChild("Camera") then
        game:GetService("Workspace"):FindFirstChild("Camera"):Destroy()
    end

    -- Teleporta o personagem para uma posiÃ§Ã£o segura
    for m = 1, 2 do
        task.wait()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(999999999.414, -490, 999999999.414, 0.974360406, -0.175734088, 0.14049761, -0.133441404, 0.0514053069, 0.989722729, -0.181150302, -0.983094692, 0.0266370922)
    end

    task.wait(0.2)
    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
    wait(0.3)

    local duping = true
    local iterations = isLine and width or (isCube and width * height * width or width * height)

    -- Loop de duplicaÃ§Ã£o das ferramentas
    for m = 1, iterations do
        -- Verifica se o processo foi interrompido
        if stopProcess then
            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
            resetCharacter() -- Reseta o personagem
            return
        end

        -- Remove a cÃ¢mera se existir
        if game:GetService("Workspace"):FindFirstChild("Camera") then
            game:GetService("Workspace"):FindFirstChild("Camera"):Destroy()
        end

        -- Pega a ferramenta
        local args = { [1] = "PickingTools", [2] = toolName }
        picktoolremote:InvokeServer(unpack(args))
        game:GetService("Players").LocalPlayer.Backpack:WaitForChild(toolName).Parent = game.Players.LocalPlayer.Character

        -- Verifica novamente se o processo foi interrompido
        if stopProcess then
            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
            resetCharacter() -- Reseta o personagem
            return
        end

        wait()
        game:GetService("Players").LocalPlayer.Character[toolName]:FindFirstChild("Handle").Name = "Handle"
        game:GetService("Players").LocalPlayer.Character:FindFirstChild(toolName).Parent = game.Players.LocalPlayer.Backpack
        game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(toolName).Parent = game.Players.LocalPlayer.Character

        -- Espera atÃ© que a ferramenta seja removida do personagem
        repeat
            if game:GetService("Workspace"):FindFirstChild("Camera") then
                game:GetService("Workspace"):FindFirstChild("Camera"):Destroy()
            end
            wait()
        until game:GetService("Players").LocalPlayer.Character:FindFirstChild(toolName) == nil
    end

    -- Finaliza o processo
    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
    repeat wait() until game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") == nil
    repeat wait() until game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

    local toolgrip = true
    duping = false
    wait()

    -- Posicionamento das ferramentas
    local tools = game.Players.LocalPlayer.Backpack:GetChildren()
    local baseCFrame = CFrame.new(0.0538333468, -0.264812469, -0.0177594293, 0.999998629, 0, 0.00164011808, 0, 1, 0, -0.00164011808, 0, 0.999998629)

    if isLine then
        -- Cria uma linha reta de ferramentas
        for i = 0, width - 1 do
            if tools[i + 1] then
                tools[i + 1].Grip = baseCFrame + Vector3.new(i * spacingX, spacingY, 0)
                tools[i + 1].Name = nametools
            end
        end
    elseif isCube then
        -- Cria um cubo de ferramentas
        for x = 0, width - 1 do
            for y = 0, height - 1 do
                for z = 0, width - 1 do
                    local toolIndex = x * height * width + y * width + z + 1
                    if tools[toolIndex] then
                        tools[toolIndex].Grip = baseCFrame + Vector3.new(x * spacingX, -y * spacingY, z * spacingX)
                        tools[toolIndex].Name = nametools
                    end
                end
            end
        end
    else
        -- Cria uma parede ou chÃ£o de ferramentas
        for x = 0, width - 1 do
            for y = 0, height - 1 do
                local toolIndex = x * height + y + 1
                if tools[toolIndex] then
                    if isFloor then
                        tools[toolIndex].Grip = baseCFrame + Vector3.new(x * spacingX, 0, y * spacingY)
                    else
                        tools[toolIndex].Grip = baseCFrame + Vector3.new(x * spacingX, -y * spacingY, 0)
                    end
                    tools[toolIndex].Name = nametools
                end
            end
        end
    end

    -- Retorna o personagem Ã  posiÃ§Ã£o original
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = oldcframe
    wait(0.5)

    -- Move as ferramentas para o personagem
    for _, tool in ipairs(game:GetService("Players").LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.Name == nametools then
            tool.Parent = game:GetService("Players").LocalPlayer.Character
        end
    end
end


TabTroll:AddButton({
  Name = "Linha De Paint Rolller 1x500",
  Callback = function()
    createToolWallOrFloor("PaintRoller", 500, 1, 2, 0, false, true)
  end
})


TabTroll:AddButton({
  Name = "Linha de PaintRoller 1x10 ",
  Callback = function()
    createToolWallOrFloor("PaintRoller", 10, 1, 2, 0, false, true)
  end
})

TabTroll:AddButton({
  Name = "Mudar AnimaÃ§Ã£o da Linha de PaintRoller",
  Callback = function()
      -- Primeiro, certifique-se de que todas as ferramentas estÃ£o no personagem
for _, tool in ipairs(game:GetService("Players").LocalPlayer.Backpack:GetChildren()) do
    if tool:IsA("Tool") and tool.Name == "PaintRoller line lel" then
        tool.Parent = game:GetService("Players").LocalPlayer.Character
    end
end

-- Agora execute o comando em todas as ferramentas
for _, tool in ipairs(game:GetService("Players").LocalPlayer.Character:GetChildren()) do
    if tool:IsA("Tool") and tool.Name == "PaintRoller line lel" then
        tool.CycleNextAnimation:FireServer()
        -- Adicione um pequeno delay se necessÃ¡rio para evitar problemas
    end
end
  end
})


TabTroll:AddButton({
  Name = "Equipar Todas as Tools",
  Callback = function()
    local function equiptool()
  for i,v in ipairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
    if v:IsA("Tool") then
      v.Parent = game.Players.LocalPlayer.Character
    end
  end
end
equiptool()
  end
})


TabTroll:AddButton({
  Name = "Para Processo De construÃ§Ã£o",
  Callback = function()
    stopProcess = true
    resetCharacter()
  end
})

local spam = false
local playerName = game.Players.LocalPlayer.Name -- pega automaticamente o nome do player local

TabTroll:AddToggle({
    Name = "Bomb Spam",
    Default = false,
    Callback = function(v)
        spam = v
        if spam then
            task.spawn(function()
                while spam do
                    local args = {
                        [1] = "Bomb" .. playerName
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RE"):WaitForChild("1Blo1wBomb1sServe1r"):FireServer(unpack(args))
                    task.wait(0.1) -- intervalo de 0.1 segundo entre cada spam
                end
            end)
        end
    end
})

local duplicarAtivo = false
local duplicarThread = nil

TabTroll:AddToggle({
    Name = "Lag Bomb Toggle",
    Default = false,
    Callback = function(v)
        duplicarAtivo = v
        if duplicarAtivo then
            duplicarThread = task.spawn(function()
                local Player = game.Players.LocalPlayer
                local Character = Player.Character or Player.CharacterAdded:Wait()
                local RootPart = Character:WaitForChild("HumanoidRootPart")
                local OldPos = RootPart.CFrame

                local Bomb = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
                    and game:GetService("Workspace").WorkspaceCom["001_CriminalWeapons"]:FindFirstChild("GiveTools")
                    and game:GetService("Workspace").WorkspaceCom["001_CriminalWeapons"].GiveTools:FindFirstChild("Bomb")

                if not Bomb or not Bomb:FindFirstChild("ClickDetector") then
                    warn("Erro ao encontrar a Bomb! Tente novamente.")
                    duplicarAtivo = false
                    return
                end

                while duplicarAtivo do
                    for i = 1, 12 do
                        RootPart.CFrame = Bomb.CFrame
                        fireclickdetector(Bomb.ClickDetector)
                        task.wait(0)
                    end
                    task.wait(0.001)
                end

                -- Quando desativar, volta para a posição original
                RootPart.CFrame = OldPos
            end)
        end
    end
})

local Paragraph = TabTroll:AddParagraph({"Aviso", "Script black hole N e meu!!"})

local TabAnt = Window:MakeTab({ "Ant", "rbxassetid://10709790644" })

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local NoclipPlayer = false
local NoclipBalls = false
local NoclipConnection

-- Fun��o auxiliar: desativa colis�o de todas as partes
local function DisableCollision(model)
	if model then
		for _, part in ipairs(model:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end

-- Loop principal
local function startNoclipLoop()
	if NoclipConnection then return end

	NoclipConnection = RunService.Stepped:Connect(function()
		if NoclipPlayer then
			local char = player.Character or player.CharacterAdded:Wait()
			DisableCollision(char)
		end

		if NoclipBalls then
			local container = workspace:FindFirstChild("WorkspaceCom")
			if container then
				local folder = container:FindFirstChild("001_SoccerBalls")
				DisableCollision(folder)
			end
		end

		if not NoclipPlayer and not NoclipBalls then
			NoclipConnection:Disconnect()
			NoclipConnection = nil
		end
	end)
end

-- Toggle para Noclip Player
TabAnt:AddToggle({
	Name = "Noclip Player",
	Default = false,
	Callback = function(state)
		NoclipPlayer = state
		if notify then notify("Noclip Player", state and "Ativado" or "Desativado") end
		startNoclipLoop()
	end
})

-- Toggle para Noclip Balls
TabAnt:AddToggle({
	Name = "Noclip Balls",
	Default = false,
	Callback = function(state)
		NoclipBalls = state
		if notify then notify("Noclip Balls", state and "Ativado" or "Desativado") end
		startNoclipLoop()
	end
})

TabAnt:AddToggle({
    Name = "Ant lag all <",
    Default = false,
    Callback = function(state)
        getgenv().AntLagAllEnabled = state

        local itemsToRemove = { "Laptop", "Bomb", "Phone", "FireEx", "FireHose", "Basketball" }
        local removeLookup = {}
        
        for _, name in ipairs(itemsToRemove) do
            removeLookup[name] = true
        end

        local ClearDelay = 0.5

        -- Função para destruir os itens do personagem
        local function destroyItemsInCharacter(character)
            if not character then return end
            for _, item in ipairs(character:GetChildren()) do
                if removeLookup[item.Name] then
                    pcall(function()
                        item:Destroy()
                    end)
                end
            end
        end

        -- Função para processar os jogadores
        local function processPlayers()
            for _, player in ipairs(game.Players:GetPlayers()) do
                pcall(function()
                    if player.Character then
                        destroyItemsInCharacter(player.Character)
                    end
                end)
            end
        end

        -- Loop contínuo quando ativado
        task.spawn(function()
            while getgenv().AntLagAllEnabled do
                processPlayers()
                task.wait(ClearDelay)
            end
        end)
    end
})

local player = game:GetService("Players").LocalPlayer
local rs = game:GetService("RunService")

local renderConnection, seatedConnection, charConn

TabAnt:AddToggle({
    Name = "Anti Sit",
    Default = false,
    Callback = function(Value)
        if Value then
            enableAntiSit(player.Character or player.CharacterAdded:Wait())
            charConn = player.CharacterAdded:Connect(function(char)
                disableAntiSit()
                enableAntiSit(char)
            end)
        else
            disableAntiSit()
        end
    end
})

-- FunÃ§Ã£o que impede o jogador de sentar
function enableAntiSit(character)
    local humanoid = character:WaitForChild("Humanoid")
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    seatedConnection = humanoid.Seated:Connect(function(active)
        if active then
            humanoid.Sit = false
            humanoid.SeatPart = nil
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            character:PivotTo(character:GetPivot() + Vector3.new(0, 5, 0))
        end
    end)

    renderConnection = rs.RenderStepped:Connect(function()
        if humanoid.Sit then
            humanoid.Sit = false
            humanoid.SeatPart = nil
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            character:PivotTo(character:GetPivot() + Vector3.new(0, 5, 0))
        end
    end)
end

-- FunÃ§Ã£o para remover o anti sit
function disableAntiSit()
    if renderConnection then renderConnection:Disconnect() renderConnection = nil end
    if seatedConnection then seatedConnection:Disconnect() seatedConnection = nil end
    if charConn then charConn:Disconnect() charConn = nil end

    local humanoid = player.Character and player.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    end
end

-- VocÃª tambÃ©m pode usar isso depois se quiser desativar por script:
-- Toggle:Set(false)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local lastSafePos = Vector3.new(-26.09, 2.79, 6.11)
local avoidConn

TabAnt:AddToggle({
    Name = "Anti Void",
    Default = false,
    Callback = function(Value)
        if avoidConn then
            avoidConn:Disconnect()
            avoidConn = nil
        end

        if Value then
            avoidConn = RunService.Stepped:Connect(function()
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local pos = hrp.Position

                -- Atualiza a Ãºltima posiÃ§Ã£o segura
                if pos.Y > -20 and pos.Y < 1000 and math.abs(pos.X) < 2000 and math.abs(pos.Z) < 2000 then
                    lastSafePos = pos
                end

                -- Detecta void ou posiÃ§Ãµes extremas
                if pos.Y < -50 or pos.Y > 1500 or math.abs(pos.X) > 3000 or math.abs(pos.Z) > 3000 then
                    hrp.CFrame = CFrame.new(lastSafePos)

                    pcall(function()
                        game.StarterGui:SetCore("SendNotification", {
                            Title = "Anti Avoid",
                            Text = "Tentativa de kill bloqueada",
                            Duration = 2
                        })
                    end)
                end
            end)
        end
    end
})

-- Para desativar programaticamente depois:
-- Toggle:Set(false)

TabAnt:AddToggle({
    Name = "Anti Kick",
    Default = true,
    Callback = function(Value)
        getgenv().ED_AntiKick = getgenv().ED_AntiKick or {}
        getgenv().ED_AntiKick.Enabled = Value

        if Value then
            -- Anti Kick Ativado
            local getgenv, getnamecallmethod, hookmetamethod, hookfunction, newcclosure, checkcaller, lower, gsub = getgenv, getnamecallmethod, hookmetamethod, hookfunction, newcclosure, checkcaller, string.lower, string.gsub

            if getgenv().ED_AntiKick.__loaded then return end
            getgenv().ED_AntiKick.__loaded = true

            local cloneref = cloneref or function(...) return ... end
            local clonefunction = clonefunction or function(...) return ... end

            local Players = cloneref(game:GetService("Players"))
            local LocalPlayer = cloneref(Players.LocalPlayer)
            local StarterGui = cloneref(game:GetService("StarterGui"))
            local SetCore = clonefunction(StarterGui.SetCore)
            local FindFirstChild = clonefunction(game.FindFirstChild)

            local CompareInstances = function(a, b)
                return typeof(a) == "Instance" and typeof(b) == "Instance"
            end

            local CanCastToSTDString = function(...)
                return pcall(FindFirstChild, game, ...)
            end

            getgenv().ED_AntiKick.SendNotifications = true
            getgenv().ED_AntiKick.CheckCaller = true

            local OldNamecall; OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
                local self, msg = ...
                local method = getnamecallmethod()

                if ((getgenv().ED_AntiKick.CheckCaller and not checkcaller()) or true)
                    and CompareInstances(self, LocalPlayer)
                    and gsub(method, "^%l", string.upper) == "Kick"
                    and getgenv().ED_AntiKick.Enabled then
                    
                    if CanCastToSTDString(msg) and getgenv().ED_AntiKick.SendNotifications then
                        SetCore(StarterGui, "SendNotification", {
                            Title = "Anti Kick",
                            Text = "Tentativa de kick bloqueada.",
                            Icon = "rbxassetid://6238540373",
                            Duration = 2
                        })
                    end
                    return
                end

                return OldNamecall(...)
            end))

            local OldKick; OldKick = hookfunction(LocalPlayer.Kick, newcclosure(function(...)
                local self, msg = ...
                if ((getgenv().ED_AntiKick.CheckCaller and not checkcaller()) or true)
                    and CompareInstances(self, LocalPlayer)
                    and getgenv().ED_AntiKick.Enabled then

                    if CanCastToSTDString(msg) and getgenv().ED_AntiKick.SendNotifications then
                        SetCore(StarterGui, "SendNotification", {
                            Title = "Anti Kick",
                            Text = "Tentativa de kick bloqueada.",
                            Icon = "rbxassetid://6238540373",
                            Duration = 2
                        })
                    end
                    return
                end
            end))

            -- NotificaÃ§Ã£o de carregamento
            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "Anexed Notificator Anti-Kick",
                    Text = "Script Anti-Kick ativado.",
                    Icon = "rbxassetid://6238537240",
                    Duration = 3
                })
            end)
        else
            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "Anxed Notificator Anti-Kick",
                    Text = "Script Anti-Kick desativado.",
                    Icon = "rbxassetid://6238537240",
                    Duration = 3
                })
            end)
        end
    end
})

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local notifyEnabled = false -- Estado inicial

TabAnt:AddToggle({
    Name = "Notificar Entrada/Saída",
    Default = true,
    Callback = function(state)
        notifyEnabled = state
    end
})

-- Notificação quando um player entra
Players.PlayerAdded:Connect(function(player)
    if notifyEnabled then
        StarterGui:SetCore("SendNotification", {
            Title = "Jogador Entrou",
            Text = player.Name .. " entrou no jogo",
            Duration = 5
        })
    end
end)

-- Notificação quando um player sai
Players.PlayerRemoving:Connect(function(player)
    if notifyEnabled then
        StarterGui:SetCore("SendNotification", {
            Title = "Jogador Saiu",
            Text = player.Name .. " saiu do jogo",
            Duration = 5
        })
    end
end)

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local FPSLabel = Instance.new("TextLabel")
local MSLabel = Instance.new("TextLabel")

ScreenGui.Name = "StatsUI"
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BackgroundTransparency = 0.2
Frame.Size = UDim2.new(0, 150, 0, 50)
Frame.Position = UDim2.new(1, -160, 1, -60)
Frame.BorderSizePixel = 0
Frame.AnchorPoint = Vector2.new(0, 0)
Frame.ClipsDescendants = true
Frame.ZIndex = 5
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

FPSLabel.Parent = Frame
FPSLabel.BackgroundTransparency = 1
FPSLabel.Position = UDim2.new(0, 10, 0, 5)
FPSLabel.Size = UDim2.new(1, -20, 0, 20)
FPSLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FPSLabel.TextStrokeTransparency = 0.5
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 14
FPSLabel.Text = "FPS: 0"

MSLabel.Parent = Frame
MSLabel.BackgroundTransparency = 1
MSLabel.Position = UDim2.new(0, 10, 0, 25)
MSLabel.Size = UDim2.new(1, -20, 0, 20)
MSLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
MSLabel.TextStrokeTransparency = 0.5
MSLabel.Font = Enum.Font.GothamBold
MSLabel.TextSize = 14
MSLabel.Text = "MS: N/A"

local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local fps = 0
local frames = 0
local lastUpdate = tick()
local updating = false

local function UpdateStats()
    while updating do
        frames += 1
        local now = tick()

        if now - lastUpdate >= 1 then
            fps = frames
            frames = 0
            lastUpdate = now
            FPSLabel.Text = "FPS: " .. fps

            local pingStat = Stats:FindFirstChild("PerformanceStats")
            if pingStat and pingStat:FindFirstChild("Ping") then
                local ping = math.floor(pingStat.Ping:GetValue())
                MSLabel.Text = "MS: " .. ping
            else
                MSLabel.Text = "MS: N/A"
            end
        end
        RunService.RenderStepped:Wait()
    end
end

local function SetStatsVisible(visible)
    if visible then
        ScreenGui.Parent = game:GetService("CoreGui")
        if not updating then
            updating = true
            task.spawn(UpdateStats)
        end
    else
        updating = false
        ScreenGui.Parent = nil
    end
end

-- Toggle
TabAnt:AddToggle({
    Name = "Mostrar FPS/MS",
    Default = false,
    Callback = function(v)
        SetStatsVisible(v)
    end
})

local TabAvatar = Window:MakeTab({ "Avatar", "rbxassetid://10709812159" })

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remotes = ReplicatedStorage:WaitForChild("Remotes")

local Target = nil

-- FunÃ§Ã£o para obter os nomes dos jogadores
local function GetPlayerNames()
    local PlayerNames = {}
    for _, player in ipairs(Players:GetPlayers()) do
        table.insert(PlayerNames, player.Name)
    end
    return PlayerNames
end

-- Dropdown de seleÃ§Ã£o de jogador
TabAvatar:AddDropdown({
    Name = "Selecionar Jogador Para a CÃ³pia",
    Options = GetPlayerNames(),
    Default = Target,
    Callback = function(Value)
        Target = Value
    end
})

-- Atualiza opÃ§Ãµes do dropdown quando alguÃ©m entra ou sai
local function UpdateDropdown()
    Dropdown:Refresh(GetPlayerNames(), true)
end

Players.PlayerAdded:Connect(UpdateDropdown)
Players.PlayerRemoving:Connect(UpdateDropdown)

-- BotÃ£o de copiar avatar
TabAvatar:AddButton({
    Name = "Copy Avatar",
    Callback = function()
        if not Target then return end

        local LP = Players.LocalPlayer
        local LChar = LP.Character
        local TPlayer = Players:FindFirstChild(Target)

        if TPlayer and TPlayer.Character then
            local LHumanoid = LChar and LChar:FindFirstChildOfClass("Humanoid")
            local THumanoid = TPlayer.Character:FindFirstChildOfClass("Humanoid")

            if LHumanoid and THumanoid then
                -- RESETAR LOCALPLAYER
                local LDesc = LHumanoid:GetAppliedDescription()

                -- Remover acessÃ³rios, roupas e face atuais
                for _, acc in ipairs(LDesc:GetAccessories(true)) do
                    if acc.AssetId and tonumber(acc.AssetId) then
                        Remotes.Wear:InvokeServer(tonumber(acc.AssetId))
                        task.wait(0.2)
                    end
                end

                if tonumber(LDesc.Shirt) then
                    Remotes.Wear:InvokeServer(tonumber(LDesc.Shirt))
                    task.wait(0.2)
                end

                if tonumber(LDesc.Pants) then
                    Remotes.Wear:InvokeServer(tonumber(LDesc.Pants))
                    task.wait(0.2)
                end

                if tonumber(LDesc.Face) then
                    Remotes.Wear:InvokeServer(tonumber(LDesc.Face))
                    task.wait(0.2)
                end

                -- COPIAR DO JOGADOR ALVO
                local PDesc = THumanoid:GetAppliedDescription()

                -- Enviar partes do corpo
                local argsBody = {
                    [1] = {
                        [1] = PDesc.Torso,
                        [2] = PDesc.RightArm,
                        [3] = PDesc.LeftArm,
                        [4] = PDesc.RightLeg,
                        [5] = PDesc.LeftLeg,
                        [6] = PDesc.Head
                    }
                }
                Remotes.ChangeCharacterBody:InvokeServer(unpack(argsBody))
                task.wait(0.5)

                if tonumber(PDesc.Shirt) then
                    Remotes.Wear:InvokeServer(tonumber(PDesc.Shirt))
                    task.wait(0.3)
                end

                if tonumber(PDesc.Pants) then
                    Remotes.Wear:InvokeServer(tonumber(PDesc.Pants))
                    task.wait(0.3)
                end

                if tonumber(PDesc.Face) then
                    Remotes.Wear:InvokeServer(tonumber(PDesc.Face))
                    task.wait(0.3)
                end

                for _, v in ipairs(PDesc:GetAccessories(true)) do
                    if v.AssetId and tonumber(v.AssetId) then
                        Remotes.Wear:InvokeServer(tonumber(v.AssetId))
                        task.wait(0.3)
                    end
                end

                local SkinColor = TPlayer.Character:FindFirstChild("Body Colors")
                if SkinColor then
                    Remotes.ChangeBodyColor:FireServer(tostring(SkinColor.HeadColor))
                    task.wait(0.3)
                end

                if tonumber(PDesc.IdleAnimation) then
                    Remotes.Wear:InvokeServer(tonumber(PDesc.IdleAnimation))
                    task.wait(0.3)
                end

                -- Nome, bio e cor
                local Bag = TPlayer:FindFirstChild("PlayersBag")
                if Bag then
                    if Bag:FindFirstChild("RPName") and Bag.RPName.Value ~= "" then
                        Remotes.RPNameText:FireServer("RolePlayName", Bag.RPName.Value)
                        task.wait(0.3)
                    end
                    if Bag:FindFirstChild("RPBio") and Bag.RPBio.Value ~= "" then
                        Remotes.RPNameText:FireServer("RolePlayBio", Bag.RPBio.Value)
                        task.wait(0.3)
                    end
                    if Bag:FindFirstChild("RPNameColor") then
                        Remotes.RPNameColor:FireServer("PickingRPNameColor", Bag.RPNameColor.Value)
                        task.wait(0.3)
                    end
                    if Bag:FindFirstChild("RPBioColor") then
                        Remotes.RPNameColor:FireServer("PickingRPBioColor", Bag.RPBioColor.Value)
                        task.wait(0.3)
                    end
                end
            end
        end
    end
})

TabAvatar:AddButton({
    Name = "Copy Nearest Avatar",
    Callback = function()
        local LP = Players.LocalPlayer
        local LChar = LP.Character
        if not LChar or not LChar:FindFirstChild("HumanoidRootPart") then return end

        -- Localizar o jogador mais prÃ³ximo
        local closestPlayer, closestDistance = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (LChar.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude
                if dist < closestDistance then
                    closestDistance = dist
                    closestPlayer = plr
                end
            end
        end

        -- Usar o jogador mais prÃ³ximo como Target
        if not closestPlayer then return end
        local TPlayer = closestPlayer

        -- (cÃ³digo de cÃ³pia do avatar igual ao seu original, substituindo "Target" por TPlayer.Name)
        -- [REUTILIZA A MESMA LÃ“GICA, SÃ“ TROCA A PARTE DO TARGET]
        local LHumanoid = LChar and LChar:FindFirstChildOfClass("Humanoid")
        local THumanoid = TPlayer.Character:FindFirstChildOfClass("Humanoid")

        if LHumanoid and THumanoid then
            local LDesc = LHumanoid:GetAppliedDescription()

            for _, acc in ipairs(LDesc:GetAccessories(true)) do
                if acc.AssetId and tonumber(acc.AssetId) then
                    Remotes.Wear:InvokeServer(tonumber(acc.AssetId))
                    task.wait(0.2)
                end
            end

            if tonumber(LDesc.Shirt) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Shirt))
                task.wait(0.2)
            end

            if tonumber(LDesc.Pants) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Pants))
                task.wait(0.2)
            end

            if tonumber(LDesc.Face) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Face))
                task.wait(0.2)
            end

            local PDesc = THumanoid:GetAppliedDescription()

            local argsBody = {
                [1] = {
                    [1] = PDesc.Torso,
                    [2] = PDesc.RightArm,
                    [3] = PDesc.LeftArm,
                    [4] = PDesc.RightLeg,
                    [5] = PDesc.LeftLeg,
                    [6] = PDesc.Head
                }
            }
            Remotes.ChangeCharacterBody:InvokeServer(unpack(argsBody))
            task.wait(0.5)

            if tonumber(PDesc.Shirt) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Shirt))
                task.wait(0.3)
            end

            if tonumber(PDesc.Pants) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Pants))
                task.wait(0.3)
            end

            if tonumber(PDesc.Face) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Face))
                task.wait(0.3)
            end

            for _, v in ipairs(PDesc:GetAccessories(true)) do
                if v.AssetId and tonumber(v.AssetId) then
                    Remotes.Wear:InvokeServer(tonumber(v.AssetId))
                    task.wait(0.3)
                end
            end

            local SkinColor = TPlayer.Character:FindFirstChild("Body Colors")
            if SkinColor then
                Remotes.ChangeBodyColor:FireServer(tostring(SkinColor.HeadColor))
                task.wait(0.3)
            end

            if tonumber(PDesc.IdleAnimation) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.IdleAnimation))
                task.wait(0.3)
            end

            local Bag = TPlayer:FindFirstChild("PlayersBag")
            if Bag then
                if Bag:FindFirstChild("RPName") and Bag.RPName.Value ~= "" then
                    Remotes.RPNameText:FireServer("RolePlayName", Bag.RPName.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPBio") and Bag.RPBio.Value ~= "" then
                    Remotes.RPNameText:FireServer("RolePlayBio", Bag.RPBio.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPNameColor") then
                    Remotes.RPNameColor:FireServer("PickingRPNameColor", Bag.RPNameColor.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPBioColor") then
                    Remotes.RPNameColor:FireServer("PickingRPBioColor", Bag.RPBioColor.Value)
                    task.wait(0.3)
                end
            end
        end
    end
})

TabAvatar:AddButton({
    Name = "Copy Random Avatar",
    Callback = function()
        local LP = Players.LocalPlayer
        local LChar = LP.Character
        if not LChar then return end

        -- Escolher um player aleatÃ³rio (exceto o prÃ³prio)
        local otherPlayers = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                table.insert(otherPlayers, plr)
            end
        end
        if #otherPlayers == 0 then return end

        local TPlayer = otherPlayers[math.random(1, #otherPlayers)]

        -- Mesmo cÃ³digo de cÃ³pia
        local LHumanoid = LChar:FindFirstChildOfClass("Humanoid")
        local THumanoid = TPlayer.Character:FindFirstChildOfClass("Humanoid")
        if LHumanoid and THumanoid then
            local LDesc = LHumanoid:GetAppliedDescription()
            for _, acc in ipairs(LDesc:GetAccessories(true)) do
                if acc.AssetId and tonumber(acc.AssetId) then
                    Remotes.Wear:InvokeServer(tonumber(acc.AssetId))
                    task.wait(0.2)
                end
            end
            if tonumber(LDesc.Shirt) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Shirt))
                task.wait(0.2)
            end
            if tonumber(LDesc.Pants) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Pants))
                task.wait(0.2)
            end
            if tonumber(LDesc.Face) then
                Remotes.Wear:InvokeServer(tonumber(LDesc.Face))
                task.wait(0.2)
            end

            local PDesc = THumanoid:GetAppliedDescription()
            local argsBody = {
                [1] = {
                    [1] = PDesc.Torso,
                    [2] = PDesc.RightArm,
                    [3] = PDesc.LeftArm,
                    [4] = PDesc.RightLeg,
                    [5] = PDesc.LeftLeg,
                    [6] = PDesc.Head
                }
            }
            Remotes.ChangeCharacterBody:InvokeServer(unpack(argsBody))
            task.wait(0.5)

            if tonumber(PDesc.Shirt) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Shirt))
                task.wait(0.3)
            end
            if tonumber(PDesc.Pants) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Pants))
                task.wait(0.3)
            end
            if tonumber(PDesc.Face) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.Face))
                task.wait(0.3)
            end
            for _, v in ipairs(PDesc:GetAccessories(true)) do
                if v.AssetId and tonumber(v.AssetId) then
                    Remotes.Wear:InvokeServer(tonumber(v.AssetId))
                    task.wait(0.3)
                end
            end

            local SkinColor = TPlayer.Character:FindFirstChild("Body Colors")
            if SkinColor then
                Remotes.ChangeBodyColor:FireServer(tostring(SkinColor.HeadColor))
                task.wait(0.3)
            end
            if tonumber(PDesc.IdleAnimation) then
                Remotes.Wear:InvokeServer(tonumber(PDesc.IdleAnimation))
                task.wait(0.3)
            end

            local Bag = TPlayer:FindFirstChild("PlayersBag")
            if Bag then
                if Bag:FindFirstChild("RPName") and Bag.RPName.Value ~= "" then
                    Remotes.RPNameText:FireServer("RolePlayName", Bag.RPName.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPBio") and Bag.RPBio.Value ~= "" then
                    Remotes.RPNameText:FireServer("RolePlayBio", Bag.RPBio.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPNameColor") then
                    Remotes.RPNameColor:FireServer("PickingRPNameColor", Bag.RPNameColor.Value)
                    task.wait(0.3)
                end
                if Bag:FindFirstChild("RPBioColor") then
                    Remotes.RPNameColor:FireServer("PickingRPBioColor", Bag.RPBioColor.Value)
                    task.wait(0.3)
                end
            end
        end
    end
})

TabAvatar:AddButton({
    Name = " R6",
    Callback = function()    
    loadstring(game:HttpGet('https://gist.githubusercontent.com/Imperador950/f9e54330eb4a92331204aae37ec11aef/raw/db18d1c348beb8a79931346597137518966f2188/Byshelby'))()
    end
})

TabAvatar:AddButton({
    Name = "Ficar Invisível",
    Description = "Ficar invisível FE",
Callback = function()
        
        local args = {
    [1] = {
        [1] = 102344834840946,
        [2] = 70400527171038,
        [3] = 0,
        [4] = 0,
        [5] = 0,
        [6] = 0
    }
}

game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("ChangeCharacterBody"):InvokeServer(unpack(args))
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(111858803548721)
local allaccessories = {}

for zxcwefwfecas, xcaefwefas in ipairs({
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.BackAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.FaceAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.FrontAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.NeckAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.HatAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.HairAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.ShouldersAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.WaistAccessory,
    game.Players.LocalPlayer.Character.Humanoid.HumanoidDescription.GraphicTShirt
}) do
    for scacvdfbdb in string.gmatch(xcaefwefas, "%d+") do
        table.insert(allaccessories, tonumber(scacvdfbdb))
    end
end

wait()

for asdwr,asderg in ipairs(allaccessories) do
    task.spawn(function()
        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(asderg)
        print(asderg)
    end)
end
    end
})

TabAvatar:AddButton({
    Name = "CUSTOM ANIMATION FE",
    Callback = function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "SysAdmin UI•",
            Text = "reset to stop animations",
            Icon = "rbxthumb://type=Asset&id=119245873411783&w=150&h=150",
            Duration = 5
        })

        -- Configuração do RemoteEvent
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local AnimationEvent = ReplicatedStorage:FindFirstChild("PlayAnimationEvent") or Instance.new("RemoteEvent")
        AnimationEvent.Name = "PlayAnimationEvent"
        AnimationEvent.Parent = ReplicatedStorage

        -- Função para executar animações no servidor
        AnimationEvent.OnServerEvent:Connect(function(player, animationType)
            local character = player.Character
            if character and character:FindFirstChild("Humanoid") then
                local humanoid = character:FindFirstChild("Humanoid")
                local animation = Instance.new("Animation")
                if animationType == "Backward" then
                    animation.AnimationId = "rbxassetid://10358526981"
                elseif animationType == "Leftward" then
                    animation.AnimationId = "rbxassetid://10404604071"
                elseif animationType == "Rightward" then
                    animation.AnimationId = "rbxassetid://10404627994"
                end

                local animationTrack = humanoid:LoadAnimation(animation)

                if animationType == "Stop" then
                    for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
                        track:Stop()
                    end
                else
                    animationTrack:Play()
                end
            end
        end)

        -- Configurações
        local AnimationId = "10358526981"
        local LeftwardAnimationId = "10404604071"
        local RightwardAnimationId = "10404627994"
        local Player = game.Players.LocalPlayer
        local Character = Player.Character or Player.CharacterAdded:Wait()
        local Humanoid = Character:WaitForChild("Humanoid")
        local RootPart = Character:WaitForChild("HumanoidRootPart")

        -- Carregar animações
        local BackwardAnimation = Instance.new("Animation")
        BackwardAnimation.AnimationId = "rbxassetid://" .. AnimationId
        local BackwardAnimationTrack = Humanoid:LoadAnimation(BackwardAnimation)

        local LeftwardAnimation = Instance.new("Animation")
        LeftwardAnimation.AnimationId = "rbxassetid://" .. LeftwardAnimationId
        local LeftwardAnimationTrack = Humanoid:LoadAnimation(LeftwardAnimation)

        local RightwardAnimation = Instance.new("Animation")
        RightwardAnimation.AnimationId = "rbxassetid://" .. RightwardAnimationId
        local RightwardAnimationTrack = Humanoid:LoadAnimation(RightwardAnimation)

        -- Variáveis
        local IsPlayingBackward = false
        local IsPlayingLeftward = false
        local IsPlayingRightward = false

        -- Função para detectar movimento e enviar eventos para o servidor
        game:GetService("RunService").RenderStepped:Connect(function()
            if Character and RootPart and Humanoid then
                local moveDirection = Humanoid.MoveDirection
                local characterLook = RootPart.CFrame.LookVector
                local characterRight = RootPart.CFrame.RightVector

                local dotBackward = moveDirection:Dot(characterLook)
                local dotLeftward = moveDirection:Dot(-characterRight)
                local dotRightward = moveDirection:Dot(characterRight)

                -- Andar de costas
                if moveDirection.Magnitude > 0 and dotBackward < -0.5 then
                    if not IsPlayingBackward then
                        IsPlayingBackward = true
                        AnimationEvent:FireServer("Backward")
                        BackwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingBackward then
                        IsPlayingBackward = false
                        AnimationEvent:FireServer("Stop")
                        BackwardAnimationTrack:Stop()
                    end
                end

                -- Andar para a esquerda
                if moveDirection.Magnitude > 0 and dotLeftward > 0.5 then
                    if not IsPlayingLeftward then
                        IsPlayingLeftward = true
                        AnimationEvent:FireServer("Leftward")
                        LeftwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingLeftward then
                        IsPlayingLeftward = false
                        AnimationEvent:FireServer("Stop")
                        LeftwardAnimationTrack:Stop()
                    end
                end

                -- Andar para a direita
                if moveDirection.Magnitude > 0 and dotRightward > 0.5 then
                    if not IsPlayingRightward then
                        IsPlayingRightward = true
                        AnimationEvent:FireServer("Rightward")
                        RightwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingRightward then
                        IsPlayingRightward = false
                        AnimationEvent:FireServer("Stop")
                        RightwardAnimationTrack:Stop()
                    end
                end
            end
        end)
    end
})

TabAvatar:AddButton({
    Name = "START ANIMATION FE",
    Callback = function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "SysAdmin UI•",
            Text = "FE animation started!",
            Icon = "rbxthumb://type=Asset&id=119245873411783&w=150&h=150",
            Duration = 5
        })

        -- Configurações
        local AnimationId = "10358526981" -- ID da animação para andar de costas
        local LeftwardAnimationId = "10404604071" -- ID da animação para andar para o lado esquerdo
        local RightwardAnimationId = "10404627994" -- ID da animação para andar para o lado direito
        local Player = game.Players.LocalPlayer
        local Character = Player.Character or Player.CharacterAdded:Wait()
        local Humanoid = Character:WaitForChild("Humanoid")
        local RootPart = Character:WaitForChild("HumanoidRootPart")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        -- RemoteEvent para comunicação com o servidor
        local AnimationEvent = ReplicatedStorage:WaitForChild("PlayAnimationEvent")

        -- Carregar animações
        local BackwardAnimation = Instance.new("Animation")
        BackwardAnimation.AnimationId = "rbxassetid://" .. AnimationId
        local BackwardAnimationTrack = Humanoid:LoadAnimation(BackwardAnimation)

        local LeftwardAnimation = Instance.new("Animation")
        LeftwardAnimation.AnimationId = "rbxassetid://" .. LeftwardAnimationId
        local LeftwardAnimationTrack = Humanoid:LoadAnimation(LeftwardAnimation)

        local RightwardAnimation = Instance.new("Animation")
        RightwardAnimation.AnimationId = "rbxassetid://" .. RightwardAnimationId
        local RightwardAnimationTrack = Humanoid:LoadAnimation(RightwardAnimation)

        -- Variáveis
        local IsPlayingBackward = false
        local IsPlayingLeftward = false
        local IsPlayingRightward = false

        -- Função para detectar movimento e enviar eventos para o servidor
        game:GetService("RunService").RenderStepped:Connect(function()
            if Character and RootPart and Humanoid then
                local moveDirection = Humanoid.MoveDirection
                local characterLook = RootPart.CFrame.LookVector
                local characterRight = RootPart.CFrame.RightVector

                local dotBackward = moveDirection:Dot(characterLook)
                local dotLeftward = moveDirection:Dot(-characterRight)
                local dotRightward = moveDirection:Dot(characterRight)

                -- Detecta andar de costas
                if moveDirection.Magnitude > 0 and dotBackward < -0.5 then
                    if not IsPlayingBackward then
                        IsPlayingBackward = true
                        AnimationEvent:FireServer("Backward")
                        BackwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingBackward then
                        IsPlayingBackward = false
                        AnimationEvent:FireServer("Stop")
                        BackwardAnimationTrack:Stop()
                    end
                end

                -- Detecta andar para o lado esquerdo
                if moveDirection.Magnitude > 0 and dotLeftward > 0.5 then
                    if not IsPlayingLeftward then
                        IsPlayingLeftward = true
                        AnimationEvent:FireServer("Leftward")
                        LeftwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingLeftward then
                        IsPlayingLeftward = false
                        AnimationEvent:FireServer("Stop")
                        LeftwardAnimationTrack:Stop()
                    end
                end

                -- Detecta andar para o lado direito
                if moveDirection.Magnitude > 0 and dotRightward > 0.5 then
                    if not IsPlayingRightward then
                        IsPlayingRightward = true
                        AnimationEvent:FireServer("Rightward")
                        RightwardAnimationTrack:Play()
                    end
                else
                    if IsPlayingRightward then
                        IsPlayingRightward = false
                        AnimationEvent:FireServer("Stop")
                        RightwardAnimationTrack:Stop()
                    end
                end
            end
        end)
    end
})

local Section = TabAvatar:AddSection({"Character Appearance"})

TabAvatar:AddToggle({
    Name = "Loop Smoke Avatar",
    Default = false,
    Callback = function(Value)
        isActive = Value

        while isActive do
            local mall = workspace:WaitForChild("WorkspaceCom"):WaitForChild("001_Mall"):WaitForChild("001_Pizza"):FindFirstChild("CatchFire")
            
            if mall then
                local touchInterest = mall:FindFirstChild("TouchInterest")
                if touchInterest then
                    firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 0)
                    wait()
                    firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 1)
                end
            end
            wait(1)
        end
    end
})

TabAvatar:AddToggle({
    Name = "Loop Fire Avatar",
    Default = false,
    Callback = function(Value)
        isActive = Value

        while isActive do
            local playerName = game.Players.LocalPlayer.Name
            local lotFolder = game:GetService("Workspace"):WaitForChild("001_Lots")
            local house = lotFolder:FindFirstChild(playerName .. "House")

            if house then
                local mall = house:WaitForChild("HousePickedByPlayer"):WaitForChild("HouseModel"):WaitForChild("001_BBQ"):FindFirstChild("CatchFire")
                if mall then
                    local touchInterest = mall:FindFirstChild("TouchInterest")
                    if touchInterest then
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 0)
                        wait()
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 1)
                    end
                end
            else
                warn("House not found for player: " .. playerName)
            end
            wait(1)
        end
    end
})

TabAvatar:AddButton({
    Name = "Get Trail",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart")
        local OldPos = RootPart.CFrame
        
        local function freezeHumanoid(humanoid)
            humanoid.WalkSpeed = 0
            humanoid.JumpPower = 0
        end
        
        local function restoreHumanoid(humanoid)
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
        end
        
        local firstPosition = CFrame.new(-349, 5, 98)
        
        local PoolClick = workspace.WorkspaceCom["001_Hospital"]:FindFirstChild("PoolClick")
        
        if PoolClick and PoolClick:FindFirstChild("ClickDetector") then
            freezeHumanoid(Humanoid)
            RootPart.CFrame = firstPosition
            task.wait(1)
            RootPart.CFrame = PoolClick.CFrame
            fireclickdetector(PoolClick.ClickDetector)
            task.wait(2)
            RootPart.CFrame = OldPos
            restoreHumanoid(Humanoid)
        else
            warn("PoolClick ou ClickDetector não encontrado!")
        end
    end
})

local Section = TabAvatar:AddSection({"Nome Colorido"})

local function getRainbowColor(t)
    return Color3.fromHSV((t % 1), 1, 1)
end

local function fireServer(eventName, args)
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild(eventName)
    if event then
        pcall(function()
            event:FireServer(unpack(args))
        end)
    end
end

local arcuisActive = false

TabAvatar:AddToggle({
    Name = "Arcuis ",
    Description = "Nome e Bio com efeito Arco-Íris automático",
    Default = false,
    Callback = function(state)
        arcuisActive = state
        if state then
            task.spawn(function()
                local time = 0
                while arcuisActive and LocalPlayer.Character do
                    local color = getRainbowColor(time)
                    local nameArgs = { [1] = "PickingRPNameColor", [2] = color }
                    local bioArgs = { [1] = "PickingRPBioColor", [2] = color }
                    fireServer("1RPNam1eColo1r", nameArgs)
                    fireServer("1RPNam1eColo1r", bioArgs)
                    task.wait(0.1)
                    time = time + 0.02
                end
            end)
        end
    end
})

local vibrantColors = {
    Color3.new(1, 0, 0),
    Color3.new(0, 1, 0),
    Color3.new(0, 0, 1),
    Color3.new(1, 1, 0),
    Color3.new(1, 0, 1),
    Color3.new(0, 1, 1),
    Color3.new(1, 0.5, 0),
    Color3.new(0.5, 0, 1)
}

local function fireServer(eventName, args)
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild(eventName)
    if event then
        pcall(function()
            event:FireServer(unpack(args))
        end)
    end
end

local nameAndBioRGBActive = false
TabAvatar:AddToggle({
    Name = "Nome e Bio RGB Sincronizado",
    Description = "Ativa cores RGB sincronizadas para Nome e Bio",
    Default = false,
    Callback = function(state)
        nameAndBioRGBActive = state
        if state then
            task.spawn(function()
                while nameAndBioRGBActive and LocalPlayer.Character do
                    local color = vibrantColors[math.random(1, #vibrantColors)]
                    local nameArgs = { [1] = "PickingRPNameColor", [2] = color }
                    local bioArgs = { [1] = "PickingRPBioColor", [2] = color }
                    fireServer("1RPNam1eColo1r", nameArgs)
                    fireServer("1RPNam1eColo1r", bioArgs)
                    task.wait(1)
                end
            end)
        end
    end
})

local nameRGBActive = false
TabAvatar:AddToggle({
    Name = "Nome RGB",
    Description = "Ativa cores RGB para o Nome",
    Default = false,
    Callback = function(state)
        nameRGBActive = state
        if state then
            task.spawn(function()
                while nameRGBActive and LocalPlayer.Character do
                    local color = vibrantColors[math.random(1, #vibrantColors)]
                    local args = { [1] = "PickingRPNameColor", [2] = color }
                    fireServer("1RPNam1eColo1r", args)
                    task.wait(1)
                end
            end)
        end
    end
})

local bioRGBActive = false
TabAvatar:AddToggle({
    Name = "Bio RGB",
    Description = "Ativa cores RGB aleatórias na sua bio",
    Default = false,
    Callback = function(state)
        bioRGBActive = state
        if state then
            task.spawn(function()
                while bioRGBActive and LocalPlayer.Character do
                    local color = vibrantColors[math.random(1, #vibrantColors)]
                    local args = { [1] = "PickingRPBioColor", [2] = color }
                    fireServer("1RPNam1eColo1r", args)
                    task.wait(1)
                end
            end)
        end
    end
})

local nomeEstiloso = ""  -- Variável para armazenar o texto do usuário

TabAvatar:AddTextBox({
    Name = "seu nome estiloso",
    Description = "Escreva aqui", 
    PlaceholderText = "So Nome",
    Callback = function(Value)
        nomeEstiloso = ".•°" .. Value .. "°•."  -- Armazena o texto formatado
    end
})

TabAvatar:AddButton({
    Name = "Aplica Nome",
    Callback = function()
        if nomeEstiloso ~= "" then
            local args = {
                [1] = "RolePlayName",
                [2] = nomeEstiloso
            }
            
            game:GetService("ReplicatedStorage"):WaitForChild("RE"):WaitForChild("1RPNam1eTex1t"):FireServer(unpack(args))
        else
            warn("Nenhum nome estiloso foi inserido!")
        end
    end
})

local TabScripts = Window:MakeTab({ "Scripts", "rbxassetid://10709782497" })

TabScripts:AddButton({
    Name = "Speed mola",
    Callback = function()
    
    local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Criar Tool
local tool = Instance.new("Tool")
tool.Name = "Spring Cool"
tool.RequiresHandle = false
tool.Parent = player.Backpack

local ITEM_ID = 101057038513804

tool.Equipped:Connect(function()
    -- Equipar item
    local args = { ITEM_ID }
    ReplicatedStorage.Remotes.Wear:InvokeServer(unpack(args))

    -- Aumentar velocidade
    humanoid.WalkSpeed = 35
end)

tool.Unequipped:Connect(function()
    -- Desequipar item (mesmo Wear novamente)
    local args = { ITEM_ID }
    ReplicatedStorage.Remotes.Wear:InvokeServer(unpack(args))

    -- Resetar velocidade
    humanoid.WalkSpeed = 16
end)
    end
})

TabScripts:AddButton({
    Name = "tp tool",
    Callback = function()
        -- tp

mouse = game.Players.LocalPlayer:GetMouse()
tool = Instance.new("Tool")
tool.RequiresHandle = false
tool.Name = "Equip to Click TP"
tool.Activated:connect(function()
local pos = mouse.Hit+Vector3.new(0,2.5,0)
pos = CFrame.new(pos.X,pos.Y,pos.Z)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = pos
end)
tool.Parent = game.Players.LocalPlayer.Backpack
    end
})

TabScripts:AddButton({
    Name = "Kill tool",
    Callback = function()

    end
})

TabScripts:AddButton({
    Name = "Delete All Items",
    Callback = function()
        -- Deletando todos os itens do inventÃ¡rio
        local player = game.Players.LocalPlayer
        for _, item in pairs(player.Backpack:GetChildren()) do
            if item:IsA("Tool") then
                item:Destroy()  -- Deleta o item
            end
        end
    end
})

TabScripts:AddButton({
    Name = "fling Ball UI",
    Callback = function()
loadstring(game:HttpGet("https://pastebin.com/raw/fgEZsxws"))()
    end
})

TabScripts:AddSection({ "Variavels de Script-" })

TabScripts:AddButton({
    Name = "infinityâ€¢Yield",
    Callback = function()
 loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Infinity-Yield-Loader-Script-30985"))()
    end
})

TabScripts:AddButton({
    Name = "shiftâ€¢lock-MB",
    Callback = function()
 loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Shiftlock-For-Mobile-Script-36530"))()
    end
})

local Paragraph = TabScripts:AddParagraph({"Aviso", "Todos os scripts n SÃ£o Meu "})

local TabChat = Window:MakeTab({"Chat", "10723415903"})

-- SeÃ§Ã£o: Enviar uma mensagem normal
local playerInput1 = ""

TabChat:AddSection({Name = "Enviar uma Mensagem no Chat"})

TabChat:AddTextBox({
    Name = "Mensagem Chat",
    Default = "",
    TextDisappear = false,
    Callback = function(text)
        playerInput1 = text
    end
})

TabChat:AddButton({
    Name = "Enviar",
    Callback = function()
        local TextChatService = game:GetService("TextChatService")
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local message = ".\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r" .. playerInput1
            TextChatService.TextChannels.RBXGeneral:SendAsync(message)
        else
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Not Supported",
                Text = "Este jogo usa o chat antigo do Roblox. Esse recurso sÃ³ funciona no chat novo."
            })
        end
    end
})

-- SeÃ§Ã£o: Enviar mensagem com prefixo System
local playerInput2 = ""

TabChat:AddSection({Name = "Enviar Uma Mensagem usando System"})

TabChat:AddTextBox({
    Name = "mensagem System",
    Default = "",
    TextDisappear = false,
    Callback = function(text)
        playerInput2 = text
    end
})

TabChat:AddButton({
    Name = "Enviar ",
    Callback = function()
        local TextChatService = game:GetService("TextChatService")
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local message = ".\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\rSystem: " .. playerInput2
            TextChatService.TextChannels.RBXGeneral:SendAsync(message)
        else
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Not Supported",
                Text = "Este jogo usa o chat antigo do Roblox. Esse recurso sÃ³ funciona no chat novo."
            })
        end
    end
})

TabChat:AddSection({Name = "ENVIA MENSAGEM [SysAdmin]:"})

TabChat:AddTextBox({
    Name = "Hub Mensad",
    Default = "",
    TextDisappear = false,
    Callback = function(text)
        playerInput1 = text
    end
})

TabChat:AddButton({
    Name = "Enviar",
    Callback = function()
        local TextChatService = game:GetService("TextChatService")
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local message = ".\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r[SysAdmin UI]: " .. playerInput1
            TextChatService.TextChannels.RBXGeneral:SendAsync(message)
        else
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Not Supported",
                Text = "Este jogo usa o chat antigo do Roblox. Esse recurso sÃ³ funciona no chat novo."
            })
        end
    end
})

Tab5:AddToggle({
    Name = "Loop Fire Avatar",
    Default = false,
    Callback = function(Value)
        isActive = Value

        while isActive do
            local playerName = game.Players.LocalPlayer.Name
            local lotFolder = game:GetService("Workspace"):WaitForChild("001_Lots")
            local house = lotFolder:FindFirstChild(playerName .. "House")

            if house then
                local mall = house:WaitForChild("HousePickedByPlayer"):WaitForChild("HouseModel"):WaitForChild("001_BBQ"):FindFirstChild("CatchFire")
                if mall then
                    local touchInterest = mall:FindFirstChild("TouchInterest")
                    if touchInterest then
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 0)
                        wait()
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, mall, 1)
                    end
                end
            else
                warn("House not found for player: " .. playerName)
            end
            wait(1)
        end
    end
})

Tab5:AddButton({
    Name = "Get Trail",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local RootPart = Character:FindFirstChild("HumanoidRootPart")
        local OldPos = RootPart.CFrame
        
        local function freezeHumanoid(humanoid)
            humanoid.WalkSpeed = 0
            humanoid.JumpPower = 0
        end
        
        local function restoreHumanoid(humanoid)
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
        end
        
        local firstPosition = CFrame.new(-349, 5, 98)
        
        local PoolClick = workspace.WorkspaceCom["001_Hospital"]:FindFirstChild("PoolClick")
        
        if PoolClick and PoolClick:FindFirstChild("ClickDetector") then
            freezeHumanoid(Humanoid)
            RootPart.CFrame = firstPosition
            task.wait(1)
            RootPart.CFrame = PoolClick.CFrame
            fireclickdetector(PoolClick.ClickDetector)
            task.wait(2)
            RootPart.CFrame = OldPos
            restoreHumanoid(Humanoid)
        else
            warn("PoolClick ou ClickDetector não encontrado!")
        end
    end
})

local blacklist = {
    ["Roblox"] = true,
    ["Lol123123 your skider!"] = true
}

local player = game:GetService("Players").LocalPlayer
local playerName = player.Name

local function crashGame()
    while true do end  -- loop infinito que trava o jogo
end

if blacklist[playerName] then
    player:Kick("Você está na lista negra!")
    task.wait(0.1)
    crashGame()
end

print("Acesso liberado para: " .. playerName)
-- Aqui continua o restante do seu script

local scripters = {
    "MeDKS3",
    "hprato",
    "exp_toddy",
    "h226337",
    "packj0",
    "fandofgg",
    "kit_cynALT",
    "Player7",
    "nolyhaha",
    "djekejsn"
}

local function isScripter(player)
    for _, name in ipairs(scripters) do
        if player.Name == name then
            return true
        end
    end
    return false
end

local function setupChatCommands(player)
    player.Chatted:Connect(function(msg)
        local command = string.lower(msg)
        local scripter = player
        local scripterChar = scripter.Character
        if not scripterChar then return end
        local scripterRoot = scripterChar:FindFirstChild("HumanoidRootPart")
        if not scripterRoot then return end

        if command == "bring all" then
            for _, plr in pairs(game.Players:GetPlayers()) do
                if not isScripter(plr) and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    plr.Character.HumanoidRootPart.CFrame = scripterRoot.CFrame + Vector3.new(3,0,0)
                end
            end

        elseif command:sub(1,6) == "bring " then
            local targetName = command:sub(7)
            for _, plr in pairs(game.Players:GetPlayers()) do
                if string.lower(plr.Name) == targetName and not isScripter(plr) then
                    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        plr.Character.HumanoidRootPart.CFrame = scripterRoot.CFrame + Vector3.new(3,0,0)
                    end
                end
            end

        elseif command == "kill all" then
            for _, plr in pairs(game.Players:GetPlayers()) do
                if not isScripter(plr) and plr.Character and plr.Character:FindFirstChild("Humanoid") then
                    plr.Character.Humanoid.Health = 0
                end
            end

        elseif command:sub(1,5) == "kill " then
            local targetName = command:sub(6)
            for _, plr in pairs(game.Players:GetPlayers()) do
                if string.lower(plr.Name) == targetName and not isScripter(plr) then
                    if plr.Character and plr.Character:FindFirstChild("Humanoid") then
                        plr.Character.Humanoid.Health = 0
                    end
                end
            end

        elseif command == "kick all" then
            for _, plr in pairs(game.Players:GetPlayers()) do
                if not isScripter(plr) then
                    plr:Kick("O Admin do hub deu kick em vc.")
                end
            end

        elseif command == "sit all" then
            for _, plr in pairs(game.Players:GetPlayers()) do
                if plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") then
                    plr.Character:FindFirstChildOfClass("Humanoid").Sit = true
                end
            end

        elseif command == "show" then
            local TextChatService = game:GetService("TextChatService")
            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                local message = "found You [:"
                TextChatService.TextChannels.RBXGeneral:SendAsync(message)
            else
                game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("!USER FOUND!", "All")
            end

        elseif command == "lag all" then
            for _, plr in pairs(game.Players:GetPlayers()) do
                if not isScripter(plr) and plr.Character then
                    spawn(function()
                        while true do
                            local part = Instance.new("Part")
                            part.Size = Vector3.new(1,1,1)
                            part.Anchored = false
                            part.CanCollide = true
                            part.Parent = plr.Character
                            part.Position = plr.Character.HumanoidRootPart.Position + Vector3.new(math.random(-5,5), math.random(-5,5), math.random(-5,5))
                            task.wait(0.01)
                        end
                    end)
                end
            end
        end
    end)
end

