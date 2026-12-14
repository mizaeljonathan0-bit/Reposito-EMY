local Painel = {}

function Painel.Criar(PlayerGui, Cores)
    local UserInputService = game:GetService("UserInputService")

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "ShadowGardenUI"
    Gui.ResetOnSpawn = false
    Gui.IgnoreGuiInset = true
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    Gui.Parent = PlayerGui

    local Janela = Instance.new("Frame")
    Janela.Name = "JanelaPrincipal"
    Janela.AnchorPoint = Vector2.new(0.5, 0.5)
    Janela.Position = UDim2.fromScale(0.5, 0.5)
    Janela.BackgroundColor3 = Cores.FundoPrincipal
    Janela.BorderSizePixel = 0
    Janela.ClipsDescendants = true
    Janela.Parent = Gui
    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
    local Stroke = Instance.new("UIStroke", Janela)
    Stroke.Color = Cores.RoxoNeon
    Stroke.Thickness = 1.5

    -- Mesmo padrão compacto do SHADOW GARDEN original.
    local function AtualizarTamanho()
        local Camera = workspace.CurrentCamera
        if not Camera then return end
        local Tela = Camera.ViewportSize
        local Largura, Altura

        if Tela.X > Tela.Y then
            Largura = math.min(Tela.X * 0.46, 760)
            Altura = math.min(Tela.Y * 0.68, 500)
        else
            Largura = Tela.X * 0.86
            Altura = Tela.Y * 0.64
        end

        Janela.Size = UDim2.fromOffset(math.floor(Largura), math.floor(Altura))
        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
            Janela.Position = UDim2.fromScale(0.5, 0.5)
        end
    end

    AtualizarTamanho()
    local Camera = workspace.CurrentCamera
    if Camera then
        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
    end

    local Barra = Instance.new("Frame")
    Barra.Name = "Cabecalho"
    Barra.Size = UDim2.new(1, 0, 0, 42)
    Barra.BackgroundColor3 = Cores.FundoSecundario
    Barra.BorderSizePixel = 0
    Barra.Active = true
    Barra.Parent = Janela

    local Imagem = Instance.new("ImageLabel")
    Imagem.Name = "ImagemMiniDivas"
    Imagem.Size = UDim2.fromOffset(30, 30)
    Imagem.Position = UDim2.fromOffset(8, 6)
    Imagem.BackgroundTransparency = 1
    Imagem.Image = "rbxassetid://136767637590825"
    Imagem.ScaleType = Enum.ScaleType.Crop
    Imagem.Parent = Barra
    Instance.new("UICorner", Imagem).CornerRadius = UDim.new(0, 8)

    local Titulo = Instance.new("TextLabel")
    Titulo.Name = "Titulo"
    Titulo.Size = UDim2.new(1, -104, 1, 0)
    Titulo.Position = UDim2.fromOffset(46, 0)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "SHADOW GARDEN"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextSize = 16
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Barra

    local Conteudo = Instance.new("Frame")
    Conteudo.Name = "Conteudo"
    Conteudo.Position = UDim2.fromOffset(0, 42)
    Conteudo.Size = UDim2.new(1, 0, 1, -42)
    Conteudo.BackgroundTransparency = 1
    Conteudo.Parent = Janela

    -- Arrastar o painel pelo cabeçalho, com mouse ou toque.
    local Arrastando = false
    local EntradaAtiva
    local InicioToque
    local InicioJanela

    Barra.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch then
            Arrastando = true
            EntradaAtiva = Input
            InicioToque = Input.Position
            InicioJanela = Janela.AbsolutePosition
            Janela.AnchorPoint = Vector2.new(0, 0)
            Janela.Position = UDim2.fromOffset(InicioJanela.X, InicioJanela.Y)
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if not Arrastando then return end
        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
        and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        local Delta = Input.Position - InicioToque
        local Tela = workspace.CurrentCamera.ViewportSize
        local Tamanho = Janela.AbsoluteSize
        local X = math.clamp(InicioJanela.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
        local Y = math.clamp(InicioJanela.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
        Janela.Position = UDim2.fromOffset(X, Y)
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Arrastando and (Input == EntradaAtiva
        or Input.UserInputType == Enum.UserInputType.MouseButton1
        or Input.UserInputType == Enum.UserInputType.Touch) then
            Arrastando = false
            EntradaAtiva = nil
        end
    end)

    return {ScreenGui = Gui, Janela = Janela, Cabecalho = Barra, Conteudo = Conteudo}
end

return Painel
