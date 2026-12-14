local Dropdown = {}
function Dropdown.Criar(Pai, Cores, Nome, Opcoes, Callback)
    local Atual = Opcoes[1]
    local Botao = Instance.new("TextButton")
    Botao.Name = "Dropdown_" .. tostring(Nome)
    Botao.Size = UDim2.new(1, -12, 0, 36)
    Botao.BackgroundColor3 = Cores.FundoPainel
    Botao.TextColor3 = Cores.Lavanda
    Botao.TextSize = 12
    Botao.Font = Enum.Font.Gotham
    Botao.Text = tostring(Nome) .. ": " .. tostring(Atual or "Selecionar")
    Botao.Parent = Pai
    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
    local Indice = 0
    Botao.Activated:Connect(function()
        if #Opcoes == 0 then return end
        Indice = Indice % #Opcoes + 1
        Atual = Opcoes[Indice]
        Botao.Text = tostring(Nome) .. ": " .. tostring(Atual)
        if Callback then Callback(Atual) end
    end)
    return {Botao = Botao, GetSelecionado = function() return Atual end}
end
return Dropdown