local Painel = {}
function Painel.Criar(PlayerGui, Cores)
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
    Janela.Size = UDim2.fromScale(0.82, 0.68)
    Janela.BackgroundColor3 = Cores.FundoPrincipal
    Janela.BorderSizePixel = 0
    Janela.ClipsDescendants = true
    Janela.Parent = Gui
    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
    local Stroke = Instance.new("UIStroke", Janela)
    Stroke.Color = Cores.RoxoNeon
    Stroke.Thickness = 1.5

    local Limite = Instance.new("UISizeConstraint", Janela)
    Limite.MinSize = Vector2.new(280, 220)
    Limite.MaxSize = Vector2.new(850, 650)

    local Barra = Instance.new("Frame")
    Barra.Name = "Cabecalho"
    Barra.Size = UDim2.new(1, 0, 0, 42)
    Barra.BackgroundColor3 = Cores.FundoSecundario
    Barra.BorderSizePixel = 0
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
    Titulo.Size = UDim2.new(1, -64, 1, 0)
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

    return {ScreenGui = Gui, Janela = Janela, Cabecalho = Barra, Conteudo = Conteudo}
end
return Painel
