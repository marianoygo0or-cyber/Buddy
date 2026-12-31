-- ============================================
-- Interface ESP Linha - Toggle Simples
-- ============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Cores
local CORES = {
    fundo = Color3.fromRGB(17, 17, 22),
    header = Color3.fromRGB(22, 22, 28),
    ativo = Color3.fromRGB(255, 45, 120),
    inativo = Color3.fromRGB(60, 60, 70),
    texto = Color3.fromRGB(255, 255, 255),
}

-- Estado
local espAtivo = false
local beams = {}

-- 1) ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ESP_Linha_GUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- 2) Frame principal (pequeno)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 70)
frame.Position = UDim2.new(0, 20, 0.5, -35)
frame.BackgroundColor3 = CORES.fundo
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 8)
frameCorner.Parent = frame

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(40, 40, 50)
frameStroke.Thickness = 1
frameStroke.Parent = frame

-- 3) Título
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -20, 0, 25)
titulo.Position = UDim2.new(0, 10, 0, 5)
titulo.BackgroundTransparency = 1
titulo.Text = "🎯 ESP Linha"
titulo.TextColor3 = CORES.texto
titulo.TextSize = 14
titulo.Font = Enum.Font.GothamBold
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.Parent = frame

-- 4) Alavanca (Toggle)
local toggleFrame = Instance.new("Frame")
toggleFrame.Size = UDim2.new(0, 40, 0, 20)
toggleFrame.Position = UDim2.new(1, -50, 0, 35)
toggleFrame.BackgroundColor3 = CORES.inativo
toggleFrame.BorderSizePixel = 0
toggleFrame.Parent = frame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(1, 0)
toggleCorner.Parent = toggleFrame

local toggleCircle = Instance.new("Frame")
toggleCircle.Size = UDim2.new(0, 16, 0, 16)
toggleCircle.Position = UDim2.new(0, 2, 0.5, -8)
toggleCircle.BackgroundColor3 = Color3.new(1, 1, 1)
toggleCircle.BorderSizePixel = 0
toggleCircle.Parent = toggleFrame

local circleCorner = Instance.new("UICorner")
circleCorner.CornerRadius = UDim.new(1, 0)
circleCorner.Parent = toggleCircle

-- Botão invisível para capturar clique
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, 0, 1, 0)
toggleBtn.BackgroundTransparency = 1
toggleBtn.Text = ""
toggleBtn.Parent = toggleFrame

-- 5) Texto de status
local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(0, 150, 0, 20)
statusText.Position = UDim2.new(0, 10, 0, 35)
statusText.BackgroundTransparency = 1
statusText.Text = "Desativado"
statusText.TextColor3 = Color3.fromRGB(180, 180, 190)
statusText.TextSize = 13
statusText.Font = Enum.Font.Gotham
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.Parent = frame

-- ============================================
-- FUNÇÕES ESP
-- ============================================

local function criarAttachment(playerObj)
    if playerObj == player then return end
    
    local char = playerObj.Character
    if not char then return end
    
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    -- Remove beam antigo se existir
    if beams[playerObj] then
        beams[playerObj]:Destroy()
        beams[playerObj] = nil
    end
    
    -- Attachment do outro jogador
    local att0 = Instance.new("Attachment")
    att0.Name = "ESP_Attachment"
    att0.Parent = root
    
    -- Attachment do jogador local
    local localChar = player.Character
    if not localChar then return end
    local localRoot = localChar:FindFirstChild("HumanoidRootPart")
    if not localRoot then return end
    
    local att1 = Instance.new("Attachment")
    att1.Name = "ESP_Attachment_Local"
    att1.Parent = localRoot
    
    -- Beam (linha)
    local beam = Instance.new("Beam")
    beam.Attachment0 = att0
    beam.Attachment1 = att1
    beam.Color = ColorSequence.new(Color3.fromRGB(255, 45, 120))
    beam.Width0 = 0.1
    beam.Width1 = 0.1
    beam.Transparency = NumberSequence.new(0.3)
    beam.LightEmission = 0.5
    beam.FaceCamera = true
    beam.Parent = root
    
    beams[playerObj] = beam
end

local function removerTodosBeams()
    for _, beam in pairs(beams) do
        if beam then
            beam:Destroy()
        end
    end
    beams = {}
end

local function atualizarESP()
    if not espAtivo then return end
    
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            if not beams[p] then
                criarAttachment(p)
            end
        end
    end
end

-- ============================================
-- EVENTOS
-- ============================================

-- Toggle click
toggleBtn.MouseButton1Click:Connect(function()
    espAtivo = not espAtivo
    
    if espAtivo then
        -- Ativar
        TweenService:Create(toggleFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = CORES.ativo
        }):Play()
        TweenService:Create(toggleCircle, TweenInfo.new(0.2), {
            Position = UDim2.new(1, -18, 0.5, -8)
        }):Play()
        statusText.Text = "Ativado"
        statusText.TextColor3 = CORES.ativo
        
        -- Criar beams
        for _, p in pairs(Players:GetPlayers()) do
            criarAttachment(p)
        end
    else
        -- Desativar
        TweenService:Create(toggleFrame, TweenInfo.new(0.2), {
            BackgroundColor3 = CORES.inativo
        }):Play()
        TweenService:Create(toggleCircle, TweenInfo.new(0.2), {
            Position = UDim2.new(0, 2, 0.5, -8)
        }):Play()
        statusText.Text = "Desativado"
        statusText.TextColor3 = Color3.fromRGB(180, 180, 190)
        
        -- Remover beams
        removerTodosBeams()
    end
end)

-- Quando jogador entra
Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        task.wait(1)
        if espAtivo then
            criarAttachment(p)
        end
    end)
end)

-- Quando personagem respawn
player.CharacterAdded:Connect(function()
    task.wait(1)
    if espAtivo then
        removerTodosBeams()
        for _, p in pairs(Players:GetPlayers()) do
            criarAttachment(p)
        end
    end
end)

-- Atualizar beams a cada frame
RunService.RenderStepped:Connect(function()
    if espAtivo then
        atualizarESP()
    end
end)

print("✅ Interface ESP Linha carregada!")
