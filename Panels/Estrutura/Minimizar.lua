local Minimizar = {}

function Minimizar.Criar(ScreenGui, Janela, Cores)
    local UserInputService = game:GetService("UserInputService")

    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoMinimizar"
    Botao.Size = UDim2.fromOffset(34, 30)
    Botao.Position = UDim2.new(1, -40, 0, 6)
    Botao.BackgroundColor3 = Cores.RoxoEscuro
    Botao.BorderSizePixel = 0
    Botao.Text = "—"
    Botao.TextColor3 = Cores.TextoPrincipal
    Botao.TextSize = 18
    Botao.Parent = Janela:FindFirstChild("Cabecalho")
    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 8)
    local BotaoBorda = Instance.new("UIStroke", Botao)
    BotaoBorda.Color = Cores.Destaque
    BotaoBorda.Thickness = 1

    local Restaurar = Instance.new("TextButton")
    Restaurar.Name = "RestaurarPainel"
    Restaurar.Size = UDim2.fromOffset(46, 46)
    Restaurar.AnchorPoint = Vector2.new(0, 0.5)
    Restaurar.Position = UDim2.new(0, 12, 0.5, 0)
    Restaurar.BackgroundColor3 = Cores.FundoSecundario
    Restaurar.BorderSizePixel = 0
    Restaurar.Text = ""
    Restaurar.Visible = false
    Restaurar.Active = true
    Restaurar.Parent = ScreenGui
    Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(1, 0)

    local Borda = Instance.new("UIStroke", Restaurar)
    Borda.Color = Cores.RoxoNeon
    Borda.Thickness = 2

    local Imagem = Instance.new("ImageLabel")
    Imagem.Name = "IconeRestaurar"
    Imagem.Size = UDim2.new(1, -8, 1, -8)
    Imagem.Position = UDim2.fromOffset(4, 4)
    Imagem.BackgroundTransparency = 1
    Imagem.Image = "rbxassetid://136767637590825"
    Imagem.ScaleType = Enum.ScaleType.Crop
    Imagem.Parent = Restaurar
    Instance.new("UICorner", Imagem).CornerRadius = UDim.new(1, 0)

    local Arrastando = false
    local EntradaAtiva
    local InicioToque
    local InicioBotao
    local FoiArrastado = false

    local function Mover(Input)
        if not Arrastando then return end
        local Delta = Input.Position - InicioToque
        if Delta.Magnitude > 6 then FoiArrastado = true end
        local Camera = workspace.CurrentCamera
        if not Camera then return end
        local Tela = Camera.ViewportSize
        local Tamanho = Restaurar.AbsoluteSize
        local X = math.clamp(InicioBotao.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
        local Y = math.clamp(InicioBotao.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
        Restaurar.Position = UDim2.fromOffset(X, Y + Tamanho.Y / 2)
    end

    Restaurar.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Arrastando = true
            FoiArrastado = false
            EntradaAtiva = Input
            InicioToque = Input.Position
            InicioBotao = Restaurar.AbsolutePosition
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseMovement then
            Mover(Input)
        end
    end)

    UserInputService.TouchMoved:Connect(function(Input)
        if Input == EntradaAtiva then Mover(Input) end
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Arrastando and (Input == EntradaAtiva
        or Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch) then
            Arrastando = false
            EntradaAtiva = nil
        end
    end)

    Botao.Activated:Connect(function()
        Janela.Visible = false
        Restaurar.Visible = true
    end)

    Restaurar.Activated:Connect(function()
        if FoiArrastado then
            FoiArrastado = false
            return
        end
        Janela.Visible = true
        Restaurar.Visible = false
    end)

    return {Botao = Botao, Restaurar = Restaurar}
end

return Minimizar
