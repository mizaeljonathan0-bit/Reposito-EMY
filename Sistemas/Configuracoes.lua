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
    for _, Item in ipairs({{Nome="Pequeno", X=0.72, Y=0.65}, {Nome="Normal", X=0.82, Y=0.68}, {Nome="Grande", X=0.94, Y=0.82}}) do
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
            Janela.Size = UDim2.fromScale(Item.X, Item.Y)
            Estado.Tamanho = Item.Nome
        end)
    end
    return Estado
end
return Configuracoes