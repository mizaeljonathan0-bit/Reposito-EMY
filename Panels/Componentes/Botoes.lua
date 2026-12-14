local Botoes = {}
function Botoes.Criar(Lista, Cores, Categorias, Callback)
    local Sistema = {Itens = {}}
    local Selecionado
    for Ordem, Nome in ipairs(Categorias) do
        local Botao = Instance.new("TextButton")
        Botao.Name = "Categoria_" .. Nome
        Botao.Size = UDim2.new(1, 0, 0, 34)
        Botao.BackgroundColor3 = Cores.FundoPainel
        Botao.BorderSizePixel = 0
        Botao.Text = Nome
        Botao.TextColor3 = Cores.TextoSecundario
        Botao.TextSize = 11
        Botao.Font = Enum.Font.GothamSemibold
        Botao.LayoutOrder = Ordem
        Botao.Parent = Lista
        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
        Botao.Activated:Connect(function()
            if Callback then Callback(Nome) end
            Sistema.Selecionar(Nome)
        end)
        Sistema.Itens[Nome] = Botao
    end
    function Sistema.Selecionar(Nome)
        Selecionado = Nome
        for Chave, Item in pairs(Sistema.Itens) do
            local Ativo = Chave == Nome
            Item.BackgroundColor3 = Ativo and Cores.RoxoEscuro or Cores.FundoPainel
            Item.TextColor3 = Ativo and Cores.Lavanda or Cores.TextoSecundario
        end
    end
    function Sistema.GetSelecionado() return Selecionado end
    return Sistema
end
return Botoes