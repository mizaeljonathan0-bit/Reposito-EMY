local Parede = {}

function Parede.Criar(Pagina, Cores)
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local player = Players.LocalPlayer

    local ativo = false
    local estadosOriginais = {}
    local personagem
    local conexao
    local conexaoRespawn

    local Card = Instance.new("Frame")
    Card.Name = "ParedeCard"
    Card.Size = UDim2.new(1, -10, 0, 82)
    Card.BackgroundColor3 = Cores.FundoSecundario
    Card.BorderSizePixel = 0
    Card.LayoutOrder = 2
    Card.Parent = Pagina
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)

    local Borda = Instance.new("UIStroke", Card)
    Borda.Color = Cores.Borda
    Borda.Thickness = 1

    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -16, 0, 20)
    Titulo.Position = UDim2.fromOffset(8, 5)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "Parede"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 13
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Card

    local Descricao = Instance.new("TextLabel")
    Descricao.Size = UDim2.new(1, -16, 0, 20)
    Descricao.Position = UDim2.fromOffset(8, 24)
    Descricao.BackgroundTransparency = 1
    Descricao.Text = "Permite atravessar paredes e objetos."
    Descricao.TextColor3 = Cores.TextoSecundario
    Descricao.TextSize = 10
    Descricao.Font = Enum.Font.Gotham
    Descricao.TextXAlignment = Enum.TextXAlignment.Left
    Descricao.Parent = Card

    local Toggle = Instance.new("TextButton")
    Toggle.Name = "InterruptorParede"
    Toggle.Size = UDim2.new(1, -16, 0, 27)
    Toggle.Position = UDim2.fromOffset(8, 49)
    Toggle.BackgroundColor3 = Cores.FundoPainel
    Toggle.BorderSizePixel = 0
    Toggle.Text = "DESLIGADO  ○"
    Toggle.TextColor3 = Color3.fromRGB(255, 130, 140)
    Toggle.TextSize = 11
    Toggle.Font = Enum.Font.GothamBold
    Toggle.Parent = Card
    Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 6)

    local function guardarEAlterar(parte)
        if not parte:IsA("BasePart") then return end
        if estadosOriginais[parte] == nil then
            estadosOriginais[parte] = parte.CanCollide
        end
        parte.CanCollide = false
    end

    local function restaurar()
        for parte, estado in pairs(estadosOriginais) do
            if parte and parte.Parent then
                parte.CanCollide = estado
            end
        end
        table.clear(estadosOriginais)
    end

    local function atualizarBotao()
        if ativo then
            Toggle.Text = "LIGADO  ●"
            Toggle.TextColor3 = Color3.fromRGB(140, 255, 170)
            Toggle.BackgroundColor3 = Cores.RoxoEscuro
        else
            Toggle.Text = "DESLIGADO  ○"
            Toggle.TextColor3 = Color3.fromRGB(255, 130, 140)
            Toggle.BackgroundColor3 = Cores.FundoPainel
        end
    end

    local function aplicar()
        if not personagem then return end
        for _, item in ipairs(personagem:GetDescendants()) do
            guardarEAlterar(item)
        end
    end

    local function definirAtivo(novoEstado)
        ativo = novoEstado
        if ativo then
            personagem = player.Character
            aplicar()
        else
            restaurar()
        end
        atualizarBotao()
    end

    conexao = RunService.Stepped:Connect(function()
        if ativo then
            personagem = player.Character
            aplicar()
        end
    end)

    conexaoRespawn = player.CharacterAdded:Connect(function(novoPersonagem)
        restaurar()
        personagem = novoPersonagem
        if ativo then
            task.wait(0.2)
            aplicar()
        end
    end)

    Toggle.Activated:Connect(function()
        definirAtivo(not ativo)
    end)

    atualizarBotao()
    return {
        Desligar = function()
            definirAtivo(false)
            if conexao then conexao:Disconnect() end
            if conexaoRespawn then conexaoRespawn:Disconnect() end
        end
    }
end

return Parede
