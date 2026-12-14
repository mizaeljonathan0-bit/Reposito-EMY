local Minimizar = {}
function Minimizar.Criar(ScreenGui, Janela, Cores)
    local Botao = Instance.new("TextButton")
    Botao.Name = "BotaoMinimizar"
    Botao.Size = UDim2.fromOffset(34, 30)
    Botao.Position = UDim2.new(1, -40, 0, 6)
    Botao.BackgroundColor3 = Cores.RoxoEscuro
    Botao.Text = "—"
    Botao.TextColor3 = Cores.TextoPrincipal
    Botao.TextSize = 18
    Botao.Parent = Janela:FindFirstChild("Cabecalho")
    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

    local Restaurar = Instance.new("TextButton")
    Restaurar.Name = "RestaurarPainel"
    Restaurar.Size = UDim2.fromOffset(48, 42)
    Restaurar.Position = UDim2.new(0, 12, 0.5, -21)
    Restaurar.BackgroundColor3 = Cores.RoxoEscuro
    Restaurar.Text = "SG"
    Restaurar.TextColor3 = Cores.TextoPrincipal
    Restaurar.Font = Enum.Font.GothamBold
    Restaurar.TextSize = 13
    Restaurar.Visible = false
    Restaurar.Parent = ScreenGui
    Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(0, 10)

    Botao.Activated:Connect(function()
        Janela.Visible = false
        Restaurar.Visible = true
    end)
    Restaurar.Activated:Connect(function()
        Janela.Visible = true
        Restaurar.Visible = false
    end)
    return {Botao = Botao, Restaurar = Restaurar}
end
return Minimizar