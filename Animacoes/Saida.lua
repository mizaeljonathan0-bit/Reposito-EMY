local Saida = {}
local TweenService = game:GetService("TweenService")
function Saida.Executar(Janela)
    local Animacao = TweenService:Create(Janela, TweenInfo.new(0.25), {BackgroundTransparency = 1})
    Animacao:Play()
    Animacao.Completed:Connect(function() Janela.Visible = false; Janela.BackgroundTransparency = 0 end)
    return Animacao
end
return Saida