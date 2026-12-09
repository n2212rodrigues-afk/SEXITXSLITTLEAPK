local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/tlredz/Library/refs/heads/main/V5/Source.lua"))()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function seguro(nome, funcao)
    local ok, erro = pcall(funcao)
    if not ok then
        warn("[Ninja Redz - " .. nome .. "] " .. tostring(erro))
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

local Window = redzlib:MakeWindow({
    Title = "Ninja Hub",
    SubTitle = "Redz UI",
    SaveFolder = "NinjaRedz.json",
})

Window:AddMinimizeButton({
    Button = { Image = "rbxassetid://15298567397", BackgroundTransparency = 0 },
    Corner = { CornerRadius = UDim.new(35, 1) },
})

local Tab = Window:MakeTab({ "Principal", "Home" })

Tab:AddSection({ "Jogador" })

Tab:AddSlider({
    Name = "Velocidade",
    Min = 16,
    Max = 200,
    Increase = 1,
    Default = 16,
    Callback = function(valor)
        config.Velocidade = valor
        aplicarTudo()
    end,
})

Tab:AddSlider({
    Name = "Força do pulo",
    Min = 50,
    Max = 300,
    Increase = 1,
    Default = 50,
    Callback = function(valor)
        config.Pulo = valor
        aplicarTudo()
    end,
})

Tab:AddToggle({
    Name = "Manter valores (loop)",
    Default = false,
    Callback = function(valor)
        config.Loop = valor
    end,
})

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
