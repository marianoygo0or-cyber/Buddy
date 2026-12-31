-- ============================================
-- Interface KRLL X - Apenas Abas (Roblox)
-- ============================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Cores do tema
local CORES = {
    fundo = Color3.fromRGB(17, 17, 22),
    header = Color3.fromRGB(22, 22, 28),
    abaAtiva = Color3.fromRGB(255, 45, 120),    -- Rosa KRLL
    abaInativa = Color3.fromRGB(35, 35, 45),
    texto = Color3.fromRGB(255, 255, 255),
    textoSuave = Color3.fromRGB(180, 180, 190),
    destaque = Color3.fromRGB(255, 45, 120),
}

-- 1) ScreenGui principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KRLL_X_Interface"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- 2) Frame principal (janela)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 520, 0, 360)
mainFrame.Position = UDim2.new(0.5, -260, 0.5, -180)
mainFrame.BackgroundColor3 = CORES.fundo
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(40, 40, 50)
mainStroke.Thickness = 1
mainStroke.Parent = mainFrame

-- 3) Header (barra superior)
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = CORES.header
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 10)
headerCorner.Parent = header

-- "Cobre" os cantos de baixo do header
local headerFix = Instance.new("Frame")
headerFix.Size = UDim2.new(1, 0, 0, 10)
headerFix.Position = UDim2.new(0, 0, 1, -10)
headerFix.BackgroundColor3 = CORES.header
headerFix.BorderSizePixel = 0
headerFix.Parent = header

-- Logo / Título
local logo = Instance.new("TextLabel")
logo.Size = UDim2.new(0, 180, 1, 0)
logo.Position = UDim2.new(0, 15, 0, 0)
logo.BackgroundTransparency = 1
logo.Text = "🔥 KRLL X"
logo.TextColor3 = CORES.destaque
logo.TextSize = 20
logo.Font = Enum.Font.GothamBold
logo.TextXAlignment = Enum.TextXAlignment.Left
logo.Parent = header

-- Botão minimizar
local btnMin = Instance.new("TextButton")
btnMin.Size = UDim2.new(0, 30, 0, 30)
btnMin.Position = UDim2.new(1, -70, 0, 7)
btnMin.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
btnMin.Text = "—"
btnMin.TextColor3 = CORES.texto
btnMin.TextSize = 14
btnMin.Font = Enum.Font.GothamBold
btnMin.BorderSizePixel = 0
btnMin.Parent = header

local btnMinCorner = Instance.new("UICorner")
btnMinCorner.CornerRadius = UDim.new(0, 6)
btnMinCorner.Parent = btnMin

-- Botão fechar
local btnClose = Instance.new("TextButton")
btnClose.Size = UDim2.new(0, 30, 0, 30)
btnClose.Position = UDim2.new(1, -35, 0, 7)
btnClose.BackgroundColor3 = Color3.fromRGB(255, 60, 80)
btnClose.Text = "✕"
btnClose.TextColor3 = CORES.texto
btnClose.TextSize = 14
btnClose.Font = Enum.Font.GothamBold
btnClose.BorderSizePixel = 0
btnClose.Parent = header

local btnCloseCorner = Instance.new("UICorner")
btnCloseCorner.CornerRadius = UDim.new(0, 6)
btnCloseCorner.Parent = btnClose

-- 4) Container das abas
local abaContainer = Instance.new("Frame")
abaContainer.Name = "AbaContainer"
abaContainer.Size = UDim2.new(1, -20, 0, 40)
abaContainer.Position = UDim2.new(0, 10, 0, 55)
abaContainer.BackgroundTransparency = 1
abaContainer.Parent = mainFrame

local abaLayout = Instance.new("UIListLayout")
abaLayout.FillDirection = Enum.FillDirection.Horizontal
abaLayout.Padding = UDim.new(0, 6)
abaLayout.Parent = abaContainer

-- 5) Área de conteúdo (onde ficariam as opções)
local conteudo = Instance.new("Frame")
conteudo.Name = "Conteudo"
conteudo.Size = UDim2.new(1, -20, 1, -115)
conteudo.Position = UDim2.new(0, 10, 0, 105)
conteudo.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
conteudo.BorderSizePixel = 0
conteudo.Parent = mainFrame

local conteudoCorner = Instance.new("UICorner")
conteudoCorner.CornerRadius = UDim.new(0, 8)
conteudoCorner.Parent = conteudo

-- Texto placeholder dentro do conteúdo
local placeholder = Instance.new("TextLabel")
placeholder.Size = UDim2.new(1, 0, 1, 0)
placeholder.BackgroundTransparency = 1
placeholder.Text = "Conteúdo da aba selecionada"
placeholder.TextColor3 = CORES.textoSuave
placeholder.TextSize = 14
placeholder.Font = Enum.Font.Gotham
placeholder.Parent = conteudo

-- 6) Função para criar abas
local abas = {}
local abaAtiva = nil

local function criarAba(nome, icone)
    local aba = Instance.new("TextButton")
    aba.Name = "Aba_" .. nome
    aba.Size = UDim2.new(0, 90, 1, 0)
    aba.BackgroundColor3 = CORES.abaInativa
    aba.Text = (icone or "") .. " " .. nome
    aba.TextColor3 = CORES.textoSuave
    aba.TextSize = 13
    aba.Font = Enum.Font.GothamSemibold
    aba.BorderSizePixel = 0
    aba.AutoButtonColor = false
    aba.Parent = abaContainer

    local abaCorner = Instance.new("UICorner")
    abaCorner.CornerRadius = UDim.new(0, 6)
    abaCorner.Parent = aba

    -- Cria o frame de conteúdo dessa aba (vazio)
    local frameConteudo = Instance.new("Frame")
    frameConteudo.Name = "Conteudo_" .. nome
    frameConteudo.Size = UDim2.new(1, 0, 1, 0)
    frameConteudo.BackgroundTransparency = 1
    frameConteudo.Visible = false
    frameConteudo.Parent = conteudo

    abas[nome] = {
        botao = aba,
        frame = frameConteudo,
    }

    -- Evento de clique
    aba.MouseButton1Click:Connect(function()
        selecionarAba(nome)
    end)

    return aba
end

-- 7) Função para alternar abas
function selecionarAba(nome)
    for n, dados in pairs(abas) do
        if n == nome then
            -- Aba ativa
            TweenService:Create(dados.botao, TweenInfo.new(0.2), {
                BackgroundColor3 = CORES.abaAtiva,
                TextColor3 = CORES.texto,
            }):Play()
            dados.frame.Visible = true
            abaAtiva = nome
        else
            -- Aba inativa
            TweenService:Create(dados.botao, TweenInfo.new(0.2), {
                BackgroundColor3 = CORES.abaInativa,
                TextColor3 = CORES.textoSuave,
            }):Play()
            dados.frame.Visible = false
        end
    end
    placeholder.Text = "📂 Aba: " .. nome
end

-- 8) Cria as abas (estilo KRLL X)
criarAba("Main", "🏠")
criarAba("Combat", "⚔️")
criarAba("Visual", "👁️")
criarAba("Teleport", "📍")
criarAba("Player", "👤")
criarAba("Settings", "⚙️")

-- 9) Seleciona a primeira aba por padrão
selecionarAba("Main")

-- 10) Eventos dos botões do header
btnClose.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

btnMin.MouseButton1Click:Connect(function()
    local visivel = conteudo.Visible
    conteudo.Visible = not visivel
    abaContainer.Visible = not visivel
    mainFrame.Size = visivel
        and UDim2.new(0, 520, 0, 55)
        or UDim2.new(0, 520, 0, 360)
end)

print("✅ Interface KRLL X carregada!")
