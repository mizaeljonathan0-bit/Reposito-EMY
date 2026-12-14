local Botoes = {}
local TweenService = game:GetService("TweenService")
function Botoes.Aplicar(Botao, Cores)
    local Original = Botao.BackgroundColor3
    Botao.MouseEnter:Connect(function() TweenService:Create(Botao, TweenInfo.new(0.15), {BackgroundColor3 = Cores.RoxoEscuro}):Play() end)
    Botao.MouseLeave:Connect(function() TweenService:Create(Botao, TweenInfo.new(0.15), {BackgroundColor3 = Original}):Play() end)
end
return Botoes