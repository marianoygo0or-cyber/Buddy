-- ============================================
-- Interface Simples - Menu Interativo (Roblox)
-- ============================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 1) Cria a ScreenGui (container principal)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MinhaInterface"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- 2) Frame principal (janela)
local frame = Instance.new("Frame")
frame.Name = "MenuFrame"
frame.Size = UDim2.new(0, 320, 0, 260)
frame.Position = UDim2.new(0.5, -160, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Cantos arredondados
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- 3) Título
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0, 40)
titulo.BackgroundTransparency = 1
titulo.Text = "🎮 Menu Principal"
titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
titulo.TextSize = 22
titulo.Font = Enum.Font.GothamBold
titulo.Parent = frame

-- 4) Texto de feedback
local feedback = Instance.new("TextLabel")
feedback.Name = "Feedback"
feedback.Size = UDim2.new(1, -20, 0, 30)
feedback.Position = UDim2.new(0, 10, 0, 50)
feedback.BackgroundTransparency = 1
feedback.Text = "Escolha uma opção:"
feedback.TextColor3 = Color3.fromRGB(200, 200, 220)
feedback.TextSize = 16
feedback.Font = Enum.Font.Gotham
feedback.Parent = frame

-- 5) Função para criar botões
local function criarBotao(texto, cor, posicaoY, acao)
    local botao = Instance.new("TextButton")
    botao.Size = UDim2.new(1, -40, 0, 40)
    botao.Position = UDim2.new(0, 20, 0, posicaoY)
    botao.BackgroundColor3 = cor
    botao.TextColor3 = Color3.new(1, 1, 1)
    botao.Text = texto
    botao.TextSize = 16
    botao.Font = Enum.Font.GothamSemibold
    botao.BorderSizePixel = 0
    botao.AutoButtonColor = true
    botao.Parent = frame

    local botaoCorner = Instance.new("UICorner")
    botaoCorner.CornerRadius = UDim.new(0, 8)
    botaoCorner.Parent = botao

    -- Evento de clique
    botao.MouseButton1Click:Connect(function()
        feedback.Text = "✅ " .. acao()
    end)

    return botao
end

-- 6) Cria os botões
criarBotao("👋 Olá", Color3.fromRGB(76, 175, 80), 100, function()
    return "Olá, " .. player.Name .. "!"
end)

criarBotao("🕐 Hora atual", Color3.fromRGB(33, 150, 243), 150, function()
    return "Agora são: " .. os.date("%H:%M:%S")
end)

criarBotao("🎲 Número aleatório", Color3.fromRGB(255, 152, 0), 200, function()
    return "Número: " .. math.random(1, 100)
end)

-- 7) Botão de fechar
local fechar = Instance.new("TextButton")
fechar.Size = UDim2.new(0, 30, 0, 30)
fechar.Position = UDim2.new(1, -35, 0, 5)
fechar.BackgroundColor3 = Color3.fromRGB(244, 67, 54)
fechar.Text = "X"
fechar.TextColor3 = Color3.new(1, 1, 1)
fechar.TextSize = 16
fechar.Font = Enum.Font.GothamBold
fechar.BorderSizePixel = 0
fechar.Parent = frame

local fecharCorner = Instance.new("UICorner")
fecharCorner.CornerRadius = UDim.new(0, 15)
fecharCorner.Parent = fechar

fechar.MouseButton1Click:Connect(function()
    screenGui.Enabled = not screenGui.Enabled
end)

print("Interface carregada com sucesso!")
