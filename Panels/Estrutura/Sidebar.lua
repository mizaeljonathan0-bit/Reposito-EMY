local Sidebar = {}
function Sidebar.Criar(Janela, Cores)
    local Barra = Instance.new("Frame")
    Barra.Name = "Sidebar"
    Barra.Size = UDim2.new(0, 112, 1, 0)
    Barra.BackgroundColor3 = Cores.FundoSecundario
    Barra.BorderSizePixel = 0
    Barra.Parent = Janela

    local Lista = Instance.new("ScrollingFrame")
    Lista.Name = "ListaCategorias"
    Lista.Position = UDim2.fromOffset(6, 10)
    Lista.Size = UDim2.new(1, -12, 1, -20)
    Lista.BackgroundTransparency = 1
    Lista.BorderSizePixel = 0
    Lista.ScrollBarThickness = 2
    Lista.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Lista.CanvasSize = UDim2.new()
    Lista.Parent = Barra

    local Layout = Instance.new("UIListLayout", Lista)
    Layout.Padding = UDim.new(0, 7)
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    return {Barra = Barra, Lista = Lista}
end
return Sidebar