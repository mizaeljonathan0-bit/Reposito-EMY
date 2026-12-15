local Teleporte = {}

function Teleporte.Criar(Pagina, Cores)
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local backpack = player:WaitForChild("Backpack")
    local ativo = true
    local ferramenta

    local Card = Instance.new("Frame")
    Card.Name = "TeleporteCard"
    Card.Size = UDim2.new(1, -10, 0, 112)
    Card.BackgroundColor3 = Cores.FundoSecundario
    Card.BorderSizePixel = 0
    Card.LayoutOrder = 3
    Card.Parent = Pagina
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)
    local borda = Instance.new("UIStroke", Card)
    borda.Color = Cores.Borda
    borda.Thickness = 1

    local titulo = Instance.new("TextLabel")
    titulo.Size = UDim2.new(1, -16, 0, 20)
    titulo.Position = UDim2.fromOffset(8, 5)
    titulo.BackgroundTransparency = 1
    titulo.Text = "Teleporte"
    titulo.TextColor3 = Cores.Lavanda
    titulo.TextSize = 13
    titulo.Font = Enum.Font.GothamBold
    titulo.TextXAlignment = Enum.TextXAlignment.Left
    titulo.Parent = Card

    local descricao = Instance.new("TextLabel")
    descricao.Size = UDim2.new(1, -16, 0, 20)
    descricao.Position = UDim2.fromOffset(8, 24)
    descricao.BackgroundTransparency = 1
    descricao.Text = "Pegue a ferramenta e toque no chão para ir até lá."
    descricao.TextColor3 = Cores.TextoSecundario
    descricao.TextSize = 10
    descricao.Font = Enum.Font.Gotham
    descricao.TextXAlignment = Enum.TextXAlignment.Left
    descricao.Parent = Card

    local obter = Instance.new("TextButton")
    obter.Name = "ObterTeleporte"
    obter.Size = UDim2.new(0.56, -10, 0, 28)
    obter.Position = UDim2.fromOffset(8, 51)
    obter.BackgroundColor3 = Cores.RoxoEscuro
    obter.BorderSizePixel = 0
    obter.Text = "PEGAR TELEPORTE"
    obter.TextColor3 = Color3.new(1, 1, 1)
    obter.TextSize = 10
    obter.Font = Enum.Font.GothamBold
    obter.Parent = Card
    Instance.new("UICorner", obter).CornerRadius = UDim.new(0, 6)

    local alternar = Instance.new("TextButton")
    alternar.Name = "InterruptorTeleporte"
    alternar.Size = UDim2.new(0.44, -10, 0, 28)
    alternar.Position = UDim2.new(0.56, 2, 0, 51)
    alternar.BackgroundColor3 = Cores.FundoPainel
    alternar.BorderSizePixel = 0
    alternar.Text = "LIGADO ●"
    alternar.TextColor3 = Color3.fromRGB(140, 255, 170)
    alternar.TextSize = 10
    alternar.Font = Enum.Font.GothamBold
    alternar.Parent = Card
    Instance.new("UICorner", alternar).CornerRadius = UDim.new(0, 6)

    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, -16, 0, 20)
    info.Position = UDim2.fromOffset(8, 85)
    info.BackgroundTransparency = 1
    info.Text = "Toque em PEGAR para receber a ferramenta."
    info.TextColor3 = Cores.TextoSecundario
    info.TextSize = 9
    info.Font = Enum.Font.Gotham
    info.TextXAlignment = Enum.TextXAlignment.Left
    info.Parent = Card

    local function atualizar()
        alternar.Text = ativo and "LIGADO ●" or "DESLIGADO ○"
        alternar.TextColor3 = ativo and Color3.fromRGB(140, 255, 170) or Color3.fromRGB(255, 130, 140)
        alternar.BackgroundColor3 = ativo and Cores.RoxoEscuro or Cores.FundoPainel
        if ferramenta then ferramenta.Enabled = ativo end
    end

    local function criarFerramenta()
        local antiga = backpack:FindFirstChild("Teleport Tool")
        if antiga then antiga:Destroy() end
        local personagem = player.Character
        if personagem then
            local equipada = personagem:FindFirstChild("Teleport Tool")
            if equipada then equipada:Destroy() end
        end

        ferramenta = Instance.new("Tool")
        ferramenta.Name = "Teleport Tool"
        ferramenta.ToolTip = "Toque no local para se teleportar"
        ferramenta.RequiresHandle = false
        ferramenta.CanBeDropped = false
        ferramenta.Enabled = ativo
        ferramenta.Activated:Connect(function()
            if not ativo then return end
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local mouse = player:GetMouse()
            if not root or not mouse then
                info.Text = "Não foi possível encontrar seu personagem."
                return
            end
            local alvo = mouse.Hit.Position
            root.CFrame = CFrame.new(alvo + Vector3.new(0, 3, 0))
            info.Text = "Pronto! Você chegou ao destino."
        end)
        ferramenta.Parent = backpack
        local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid:EquipTool(ferramenta) end
        info.Text = "Ferramenta equipada! Toque no destino."
    end

    obter.Activated:Connect(criarFerramenta)
    alternar.Activated:Connect(function()
        ativo = not ativo
        atualizar()
        info.Text = ativo and "Teleporte ativado." or "Teleporte desligado."
    end)

    player.CharacterAdded:Connect(function()
        ferramenta = nil
        task.wait(1)
        info.Text = "Toque em PEGAR para receber a ferramenta novamente."
    end)

    atualizar()
    return {Desligar = function()
        ativo = false
        if ferramenta then ferramenta:Destroy() ferramenta = nil end
        atualizar()
    end}
end

return Teleporte
