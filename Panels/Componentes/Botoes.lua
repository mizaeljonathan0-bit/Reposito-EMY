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
        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 8)
        local Borda = Instance.new("UIStroke", Botao)
        Borda.Color = Cores.Borda
        Borda.Thickness = 1
        Borda.Transparency = 0.18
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
            local Borda = Item:FindFirstChildOfClass("UIStroke")
            if Borda then
                Borda.Color = Ativo and Cores.Destaque or Cores.Borda
                Borda.Thickness = Ativo and 1.5 or 1
            end
        end
    end
    function Sistema.GetSelecionado() return Selecionado end
    return Sistema
end
return Botoes