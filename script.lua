-- Painel de teste para uso no seu próprio jogo.
-- Compatível com a interface padrão do Roblox: PlayerGui, Frames e TextButtons.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local antigo = PlayerGui:FindFirstChild("PainelFuturista")
if antigo then antigo:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PainelFuturista"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "Painel"
MainFrame.Size = UDim2.fromOffset(250, 350)
MainFrame.Position = UDim2.new(0, 30, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BackgroundTransparency = 0.08
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = MainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 200, 255)
mainStroke.Thickness = 2
mainStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 42)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "SCRIPT DE TESTE"
Title.TextColor3 = Color3.fromRGB(0, 220, 255)
Title.TextSize = 16
Title.Parent = MainFrame

local MinButton = Instance.new("TextButton")
MinButton.Name = "Minimizar"
MinButton.Size = UDim2.fromOffset(28, 24)
MinButton.Position = UDim2.new(1, -36, 0, 9)
MinButton.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
MinButton.BorderSizePixel = 0
MinButton.Font = Enum.Font.GothamBold
MinButton.Text = "-"
MinButton.TextColor3 = Color3.fromRGB(220, 220, 220)
MinButton.TextSize = 16
MinButton.Parent = MainFrame

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 5)
minCorner.Parent = MinButton

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -20, 0, 22)
hint.Position = UDim2.fromOffset(10, 42)
hint.BackgroundTransparency = 1
hint.Font = Enum.Font.Gotham
hint.Text = "Painel do seu próprio jogo"
hint.TextColor3 = Color3.fromRGB(170, 190, 205)
hint.TextSize = 10
hint.Parent = MainFrame

local function criarBotao(nome, y)
    local botao = Instance.new("TextButton")
    botao.Name = nome
    botao.Size = UDim2.new(0.84, 0, 0, 34)
    botao.Position = UDim2.new(0.08, 0, 0, y)
    botao.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
    botao.BackgroundTransparency = 0.1
    botao.BorderSizePixel = 0
    botao.Font = Enum.Font.Gotham
    botao.Text = nome .. " [OFF]"
    botao.TextColor3 = Color3.fromRGB(220, 220, 220)
    botao.TextSize = 11
    botao.AutoButtonColor = true
    botao.Parent = MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = botao

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0, 180, 220)
    stroke.Thickness = 1
    stroke.Parent = botao
    return botao
end

local BotaoFOV = criarBotao("Círculo FOV", 72)
local BotaoAimbot = criarBotao("Aimbot", 112)
local BotaoAimSalient = criarBotao("Aim Salient", 152)
local BotaoESP = criarBotao("ESP Colorida", 192)
local BotaoNoclip = criarBotao("Noclip", 232)
local BotaoInvisible = criarBotao("Invisível", 272)

local painelMinimizado = false
local tamanhoNormal = MainFrame.Size

MinButton.Activated:Connect(function()
    painelMinimizado = not painelMinimizado
    MainFrame.Size = painelMinimizado and UDim2.fromOffset(250, 48) or tamanhoNormal
    MinButton.Text = painelMinimizado and "+" or "-"

    for _, objeto in ipairs(MainFrame:GetChildren()) do
        if objeto ~= MinButton and objeto ~= Title and objeto ~= mainCorner and objeto ~= mainStroke then
            objeto.Visible = not painelMinimizado
        end
    end
end)

-- Círculo visual feito com UI padrão, sem Drawing.new().
local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVVisual"
FOVCircle.Size = UDim2.fromOffset(240, 240)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Visible = false
FOVCircle.Parent = ScreenGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = FOVCircle

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 50, 50)
fovStroke.Thickness = 2
fovStroke.Parent = FOVCircle

local estados = {
    [BotaoFOV] = false,
    [BotaoAimbot] = false,
    [BotaoAimSalient] = false,
    [BotaoESP] = false,
    [BotaoNoclip] = false,
    [BotaoInvisible] = false,
}

local function alternar(botao)
    estados[botao] = not estados[botao]
    botao.Text = botao.Name .. (estados[botao] and " [ON]" or " [OFF]")
    return estados[botao]
end

BotaoFOV.Activated:Connect(function()
    FOVCircle.Visible = alternar(BotaoFOV)
end)

-- Estados de teste; lógica de jogo deve ser implementada no seu próprio projeto.
for _, botao in ipairs({BotaoAimbot, BotaoAimSalient, BotaoESP, BotaoNoclip, BotaoInvisible}) do
    botao.Activated:Connect(function()
        alternar(botao)
    end)
end

-- Arrastar com mouse ou toque.
local arrastando = false
local inicioInput
local inicioPosicao

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        arrastando = true
        inicioInput = input.Position
        inicioPosicao = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not arrastando then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - inicioInput
        MainFrame.Position = UDim2.new(
            inicioPosicao.X.Scale,
            inicioPosicao.X.Offset + delta.X,
            inicioPosicao.Y.Scale,
            inicioPosicao.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        arrastando = false
    end
end)

RunService.RenderStepped:Connect(function()
    FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
end)
