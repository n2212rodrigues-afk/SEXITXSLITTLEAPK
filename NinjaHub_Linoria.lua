local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua"))()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function seguro(nome, funcao)
    local ok, erro = pcall(funcao)
    if not ok then
        warn("[Ninja Linoria - " .. nome .. "] " .. tostring(erro))
    end
    return ok
end

local function pegarHumanoide()
    local char = player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local config = { Velocidade = 16, Pulo = 50, Loop = false }

local function aplicarTudo()
    seguro("AplicarTudo", function()
        local h = pegarHumanoide()
        if h then
            h.WalkSpeed = config.Velocidade
            h.UseJumpPower = true
            h.JumpPower = config.Pulo
        end
    end)
end

local Window = Library:CreateWindow({
    Title = "Ninja Hub | Linoria UI",
    Center = true,
    AutoShow = true,
})

local Tab = Window:AddTab("Principal")
local Box = Tab:AddLeftGroupbox("Jogador")

Box:AddSlider("NinjaVelocidade", {
    Text = "Velocidade",
    Default = 16,
    Min = 16,
    Max = 200,
    Rounding = 0,
    Callback = function(valor)
        config.Velocidade = valor
        aplicarTudo()
    end,
})

Box:AddSlider("NinjaPulo", {
    Text = "Força do pulo",
    Default = 50,
    Min = 50,
    Max = 300,
    Rounding = 0,
    Callback = function(valor)
        config.Pulo = valor
        aplicarTudo()
    end,
})

Box:AddToggle("NinjaLoop", {
    Text = "Manter valores (loop)",
    Default = false,
    Callback = function(valor)
        config.Loop = valor
    end,
})

Box:AddButton("Fechar Ninja Hub", function()
    config.Loop = false
    Library:Unload()
end)

task.spawn(function()
    while task.wait(0.5) do
        if config.Loop then
            aplicarTudo()
        end
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    if config.Loop then
        aplicarTudo()
    end
end)
