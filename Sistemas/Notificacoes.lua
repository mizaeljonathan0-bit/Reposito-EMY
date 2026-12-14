local Notificacoes = {}
function Notificacoes.Criar(ScreenGui, Cores)
    local Sistema = {}
    function Sistema.Enviar(Mensagem, Tipo)
        local Caixa = Instance.new("TextLabel")
        Caixa.Name = "Notificacao"
        Caixa.AnchorPoint = Vector2.new(1, 0)
        Caixa.Position = UDim2.new(1, -12, 0, 12)
        Caixa.Size = UDim2.fromOffset(230, 48)
        Caixa.BackgroundColor3 = Cores.FundoPainel
        Caixa.TextColor3 = Cores.Lavanda
        Caixa.Text = tostring(Mensagem)
        Caixa.TextWrapped = true
        Caixa.TextSize = 12
        Caixa.Font = Enum.Font.GothamSemibold
        Caixa.Parent = ScreenGui
        Instance.new("UICorner", Caixa).CornerRadius = UDim.new(0, 8)
        local Stroke = Instance.new("UIStroke", Caixa)
        Stroke.Color = Tipo == "Erro" and Color3.fromRGB(220, 70, 80) or Cores.RoxoNeon
        task.delay(2.8, function() if Caixa.Parent then Caixa:Destroy() end end)
        return Caixa
    end
    return Sistema
end
return Notificacoes