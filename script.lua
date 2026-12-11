--[[
AVISO IMPORTANTE: Esse tipo de script é feito APENAS para testes e estudos no Roblox Studio em SEU PRÓPRIO JOGO!
USAR ISSO EM JOGOS DE OUTRAS PESSOAS PODE RESULTAR EM BANIMENTO DA SUA CONTA!
]]

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- CRIAÇÃO DO PAINEL FUTURISTA
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local UICorner = Instance.new("UICorner")
local UIStroke = Instance.new("UIStroke")

ScreenGui.Parent = game.CoreGui

MainFrame.Name = "PainelFuturista"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BackgroundTransparency = 0.2
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 240, 0, 320)
UICorner.Parent = MainFrame
UIStroke.Parent = MainFrame
UIStroke.Color = Color3.fromRGB(0, 200, 255)
UIStroke.Thickness = 2

Title.Name = "Titulo"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "SCRIPT DE TESTE"
Title.TextColor3 = Color3.fromRGB(0, 220, 255)
Title.TextSize = 16

-- FUNÇÃO PARA CRIAR BOTÕES
local function CriarBotao(nome, posicao)
    local Botao = Instance.new("TextButton")
    local Corner = Instance.new("UICorner")
    local Stroke = Instance.new("UIStroke")
    Botao.Parent = MainFrame
    Botao.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
    Botao.BackgroundTransparency = 0.3
    Botao.BorderSizePixel = 0
    Botao.Position = posicao
    Botao.Size = UDim2.new(0.85, 0, 0, 32)
    Botao.Font = Enum.Font.Gotham
    Botao.Text = nome .. " [OFF]"
    Botao.TextColor3 = Color3.fromRGB(220, 220, 220)
    Botao.TextSize = 11
    Corner.Parent = Botao
    Stroke.Parent = Botao
    Stroke.Color = Color3.fromRGB(0, 180, 220)
    Stroke.Thickness = 1
    return Botao
end

-- CRIA OS BOTÕES
local BotaoFOV = CriarBotao("Círculo FOV", UDim2.new(0.075, 0, 0.16, 0))
local BotaoAimbot = CriarBotao("Aimbot", UDim2.new(0.075, 0, 0.28, 0))
local BotaoAimSalient = CriarBotao("Aim Salient", UDim2.new(0.075, 0, 0.40, 0))
local BotaoESP = CriarBotao("ESP Colorida", UDim2.new(0.075, 0, 0.52, 0))
local BotaoNoclip = CriarBotao("Noclip", UDim2.new(0.075, 0, 0.64, 0))
local BotaoInvisible = CriarBotao("Invisível", UDim2.new(0.075, 0, 0.76, 0))

-- VARIAVEIS DE ESTADO
local FOVAtivo = false
local AimbotAtivo = false
local AimSalientAtivo = false
local ESPAtivo = false
local NoclipAtivo = false
local InvisivelAtivo = false

-- DESENHA O CÍRCULO DE FOV
local FOVCircle = Drawing.new("Circle")
FOVCircle.Radius = 120
FOVCircle.Thickness = 2
FOVCircle.Color = Color3.fromRGB(255, 50, 50)
FOVCircle.Visible = false

RunService.RenderStepped:Connect(function()
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
end)

-- SISTEMA DE NOCLIP
RunService.Stepped:Connect(function()
    local Char = LocalPlayer.Character
    if Char and NoclipAtivo then
        for _, Parte in ipairs(Char:GetChildren()) do
            if Parte:IsA("Part") or Parte:IsA("MeshPart") then
                Parte.CanCollide = false
            end
        end
    elseif Char then
        for _, Parte in ipairs(Char:GetChildren()) do
            if Parte:IsA("Part") or Parte:IsA("MeshPart") then
                Parte.CanCollide = true
            end
        end
    end
end)

-- SISTEMA DE INVISIBILIDADE
local function AtualizarInvisibilidade()
    local Char = LocalPlayer.Character
    if Char then
        for _, Parte in ipairs(Char:GetChildren()) do
            if Parte:IsA("Part") or Parte:IsA("MeshPart") then
                Parte.Transparency = InvisivelAtivo and 1 or 0
            end
        end
    end
end
LocalPlayer.CharacterAdded:Connect(AtualizarInvisibilidade)

-- BOTÃO FOV
BotaoFOV.MouseButton1Click:Connect(function()
    FOVAtivo = not FOVAtivo
    FOVCircle.Visible = FOVAtivo
    BotaoFOV.Text = FOVAtivo and "Círculo FOV [ON]" or "Círculo FOV [OFF]"
end)

-- BOTÃO AIMBOT
BotaoAimbot.MouseButton1Click:Connect(function()
    AimbotAtivo = not AimbotAtivo
    BotaoAimbot.Text = AimbotAtivo and "Aimbot [ON]" or "Aimbot [OFF]"
end)

-- BOTÃO AIM SALIENT
BotaoAimSalient.MouseButton1Click:Connect(function()
    AimSalientAtivo = not AimSalientAtivo
    BotaoAimSalient.Text = AimSalientAtivo and "Aim Salient [ON]" or "Aim Salient [OFF]"
end)

-- BOTÃO ESP
BotaoESP.MouseButton1Click:Connect(function()
    ESPAtivo = not ESPAtivo
    BotaoESP.Text = ESPAtivo and "ESP Colorida [ON]" or "ESP Colorida [OFF]"
end)

-- BOTÃO NOCLIP
BotaoNoclip.MouseButton1Click:Connect(function()
    NoclipAtivo = not NoclipAtivo
    BotaoNoclip.Text = NoclipAtivo and "Noclip [ON]" or "Noclip [OFF]"
end)

-- BOTÃO INVISÍVEL
BotaoInvisible.MouseButton1Click:Connect(function()
    InvisivelAtivo = not InvisivelAtivo
    BotaoInvisible.Text = InvisivelAtivo and "Invisível [ON]" or "Invisível [OFF]"
    AtualizarInvisibilidade()
end)

-- SISTEMA DE ARRASTAR O PAINEL
local Arrastando = false
local InicioPosicao = nil
local InicioMouse = nil

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Arrastando = true
        InicioPosicao = MainFrame.AbsolutePosition
        InicioMouse = input.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Arrastando and input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = input.Position - InicioMouse
        MainFrame.Position = UDim2.new(0, InicioPosicao.X + Delta.X, 0, InicioPosicao.Y + Delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Arrastando = false
    end
end)
