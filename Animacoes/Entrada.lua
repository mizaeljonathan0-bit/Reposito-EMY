local Entrada = {}
local TweenService = game:GetService("TweenService")
function Entrada.Executar(Janela)
    Janela.Visible = true
    local Tamanho = Janela.Size
    Janela.BackgroundTransparency = 1
    local Animacao = TweenService:Create(Janela, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = Tamanho, BackgroundTransparency = 0})
    Animacao:Play()
    return Animacao
end
return Entrada