local Navegacao = {}
function Navegacao.Criar(Conteudo, Cores)
    local Sistema = {Paginas = {}, Categorias = {"Inicio", "Funcoes", "Visual", "Configuracoes"}, PaginaAtual = nil}
    local LarguraSidebar = 112
    for _, Nome in ipairs(Sistema.Categorias) do
        local Pagina = Instance.new("ScrollingFrame")
        Pagina.Name = Nome .. "Page"
        Pagina.Position = UDim2.new(0, LarguraSidebar + 8, 0, 8)
        Pagina.Size = UDim2.new(1, -LarguraSidebar - 16, 1, -16)
        Pagina.BackgroundTransparency = 1
        Pagina.BorderSizePixel = 0
        Pagina.ScrollBarThickness = 3
        Pagina.ScrollBarImageColor3 = Cores.RoxoNeon
        Pagina.AutomaticCanvasSize = Enum.AutomaticSize.Y
        Pagina.CanvasSize = UDim2.new()
        Pagina.Visible = false
        Pagina.Parent = Conteudo
        local Layout = Instance.new("UIListLayout", Pagina)
        Layout.Padding = UDim.new(0, 8)
        Layout.SortOrder = Enum.SortOrder.LayoutOrder
        local Padding = Instance.new("UIPadding", Pagina)
        Padding.PaddingTop = UDim.new(0, 5)
        Padding.PaddingLeft = UDim.new(0, 5)
        Padding.PaddingRight = UDim.new(0, 5)
        Sistema.Paginas[Nome] = Pagina
    end
    function Sistema.TrocarPagina(Nome)
        if not Sistema.Paginas[Nome] then return end
        for _, Pagina in pairs(Sistema.Paginas) do Pagina.Visible = false end
        Sistema.Paginas[Nome].Visible = true
        Sistema.PaginaAtual = Nome
        return Sistema.Paginas[Nome]
    end
    return Sistema
end
return Navegacao