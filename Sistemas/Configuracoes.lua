local Configuracoes = {}

function Configuracoes.Criar(Pagina, Cores, Janela)
    local Titulo = Instance.new("TextLabel")
    Titulo.Size = UDim2.new(1, -10, 0, 30)
    Titulo.BackgroundTransparency = 1
    Titulo.Text = "Aparência do painel"
    Titulo.TextColor3 = Cores.Lavanda
    Titulo.TextSize = 15
    Titulo.Font = Enum.Font.GothamBold
    Titulo.TextXAlignment = Enum.TextXAlignment.Left
    Titulo.Parent = Pagina

    local Estado = {Tamanho = "Normal"}
    local Tamanhos = {
        {Nome = "Pequeno", X = 0.38, Y = 0.51},
        {Nome = "Normal", X = 0.473, Y = 0.632},
        {Nome = "Grande", X = 0.56, Y = 0.75}
    }

    for _, Item in ipairs(Tamanhos) do
        local Botao = Instance.new("TextButton")
        Botao.Size = UDim2.new(1, -10, 0, 34)
        Botao.BackgroundColor3 = Cores.FundoPainel
        Botao.Text = "Tamanho " .. Item.Nome
        Botao.TextColor3 = Cores.TextoPrincipal
        Botao.TextSize = 12
        Botao.Font = Enum.Font.Gotham
        Botao.Parent = Pagina
        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

        Botao.Activated:Connect(function()
            Janela.Size = UDim2.new(Item.X, 0, Item.Y, 0)
            Estado.Tamanho = Item.Nome
        end)
    end

    return Estado
end

return Configuracoes
