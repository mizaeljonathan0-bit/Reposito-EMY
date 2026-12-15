-- SHADOW GARDEN UI - painel independente
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
if not Player then error("Execute este painel em um ambiente com LocalPlayer.") end
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove a versão anterior para evitar que uma interface antiga fique visível.
local InterfaceAntiga = PlayerGui:FindFirstChild("ShadowGardenUI")
if InterfaceAntiga then
    InterfaceAntiga:Destroy()
end

local Cores = require("Config/Cores")
local Painel = require("Panels/Estrutura/Painel")
local Sidebar = require("Panels/Estrutura/Sidebar")
local CriadorBotoes = require("Panels/Componentes/Botoes")
local Minimizar = require("Panels/Estrutura/Minimizar")
local Navegacao = require("Sistemas/Navegacao")
local Configuracoes = require("Sistemas/Configuracoes")
local Voar = require("Scripts/Voar")
local Parede = require("Scripts/Parede")
local Teleporte = require("Scripts/Teleporte")
local Notificacoes = require("Sistemas/Notificacoes")
local Entrada = require("Animacoes/Entrada")
local Transicoes = require("Animacoes/Transicoes")

local Interface = Painel.Criar(PlayerGui, Cores)
local Janela = Interface.Janela
local Notificar = Notificacoes.Criar(Interface.ScreenGui, Cores)
local Menu = Sidebar.Criar(Janela, Cores)
local Nav = Navegacao.Criar(Interface.Conteudo, Cores)

local function Texto(Pagina, Titulo, Descricao)
    local Cab = Instance.new("TextLabel")
    Cab.Size = UDim2.new(1, -10, 0, 30)
    Cab.BackgroundTransparency = 1
    Cab.Text = Titulo
    Cab.TextColor3 = Cores.Lavanda
    Cab.TextSize = 17
    Cab.Font = Enum.Font.GothamBold
    Cab.TextXAlignment = Enum.TextXAlignment.Left
    Cab.Parent = Pagina
    local Desc = Instance.new("TextLabel")
    Desc.Size = UDim2.new(1, -10, 0, 42)
    Desc.BackgroundTransparency = 1
    Desc.Text = Descricao
    Desc.TextColor3 = Cores.TextoSecundario
    Desc.TextSize = 12
    Desc.TextWrapped = true
    Desc.Font = Enum.Font.Gotham
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = Pagina
end

local BannerInicio = Instance.new("Frame")
BannerInicio.Name = "BannerInicio"
BannerInicio.Size = UDim2.new(1, -10, 0, 76)
BannerInicio.BackgroundColor3 = Cores.FundoSecundario
BannerInicio.BorderSizePixel = 0
BannerInicio.Parent = Nav.Paginas.Inicio
Instance.new("UICorner", BannerInicio).CornerRadius = UDim.new(0, 10)
local BannerBorda = Instance.new("UIStroke", BannerInicio)
BannerBorda.Color = Cores.Borda
BannerBorda.Thickness = 1.2

local LogoInicio = Instance.new("ImageLabel")
LogoInicio.Size = UDim2.fromOffset(58, 58)
LogoInicio.Position = UDim2.fromOffset(9, 9)
LogoInicio.BackgroundTransparency = 1
LogoInicio.Image = "rbxassetid://136767637590825"
LogoInicio.ScaleType = Enum.ScaleType.Crop
LogoInicio.Parent = BannerInicio
Instance.new("UICorner", LogoInicio).CornerRadius = UDim.new(0, 9)

local TituloInicio = Instance.new("TextLabel")
TituloInicio.Size = UDim2.new(1, -82, 0, 28)
TituloInicio.Position = UDim2.fromOffset(76, 10)
TituloInicio.BackgroundTransparency = 1
TituloInicio.Text = "SHADOW GARDEN"
TituloInicio.TextColor3 = Cores.Lavanda
TituloInicio.TextSize = 16
TituloInicio.Font = Enum.Font.GothamBold
TituloInicio.TextXAlignment = Enum.TextXAlignment.Left
TituloInicio.Parent = BannerInicio

local SubtituloInicio = Instance.new("TextLabel")
SubtituloInicio.Size = UDim2.new(1, -82, 0, 30)
SubtituloInicio.Position = UDim2.fromOffset(76, 36)
SubtituloInicio.BackgroundTransparency = 1
SubtituloInicio.Text = "Seu painel, do seu jeito."
SubtituloInicio.TextColor3 = Cores.TextoSecundario
SubtituloInicio.TextSize = 11
SubtituloInicio.Font = Enum.Font.Gotham
SubtituloInicio.TextXAlignment = Enum.TextXAlignment.Left
SubtituloInicio.Parent = BannerInicio

Texto(Nav.Paginas.Inicio, "Bem-vindo", "Este é um painel independente. Adicione suas próprias funções em módulos separados.")
Texto(Nav.Paginas.Funcoes, "Suas funções", "Use esta página para organizar botões, seletores e recursos dos seus futuros projetos.")
Texto(Nav.Paginas.Visual, "Personalização", "Ajuste o tamanho do painel na aba Configurações.")
Texto(Nav.Paginas.Configuracoes, "Configurações", "Personalize a aparência da interface.")
Configuracoes.Criar(Nav.Paginas.Configuracoes, Cores, Janela)
Voar.Criar(Nav.Paginas.Funcoes, Cores)
Parede.Criar(Nav.Paginas.Funcoes, Cores)
Teleporte.Criar(Nav.Paginas.Funcoes, Cores)

local EmTransicao = false
local function Trocar(Nome)
    if EmTransicao or Nome == Nav.PaginaAtual then return end
    local Antiga = Nav.Paginas[Nav.PaginaAtual]
    local Nova = Nav.Paginas[Nome]
    if not Nova then return end
    EmTransicao = true
    Transicoes.Executar(Antiga, Nova)
    Nav.PaginaAtual = Nome
    EmTransicao = false
end

local Botoes = CriadorBotoes.Criar(Menu.Lista, Cores, Nav.Categorias, Trocar)
Nav.TrocarPagina("Inicio")
Botoes.Selecionar("Inicio")
Minimizar.Criar(Interface.ScreenGui, Janela, Cores)
Entrada.Executar(Janela)
Notificar.Enviar("Painel carregado com sucesso!", "Sucesso")
print("SHADOW GARDEN UI carregado!")
