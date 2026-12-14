local Transicoes = {}
local TweenService = game:GetService("TweenService")
function Transicoes.Executar(Antiga, Nova)
    if Antiga and Antiga ~= Nova then Antiga.Visible = false end
    if not Nova then return end
    Nova.Visible = true
    Nova.Position = Nova.Position + UDim2.fromOffset(8, 0)
    local Tween = TweenService:Create(Nova, TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = Nova.Position - UDim2.fromOffset(8, 0)})
    Tween:Play()
    return Tween
end
return Transicoes