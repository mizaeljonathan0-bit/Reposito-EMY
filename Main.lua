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

local Cores = require(script.Parent.Config.Cores)
local Painel = require(script.Parent.Panels.Estrutura.Painel)
local Sidebar = require(script.Parent.Panels.Estrutura.Sidebar)
local CriadorBotoes = require(script.Parent.Panels.Componentes.Botoes)
local Minimizar = require(script.Parent.Panels.Estrutura.Minimizar)
local Navegacao = require(script.Parent.Sistemas.Navegacao)
local Configuracoes = require(script.Parent.Sistemas.Configuracoes)
local Notificacoes = require(script.Parent.Sistemas.Notificacoes)
local Entrada = require(script.Parent.Animacoes.Entrada)
local Transicoes = require(script.Parent.Animacoes.Transicoes)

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

Texto(Nav.Paginas.Inicio, "Bem-vindo", "Este é um painel independente. Adicione suas próprias funções em módulos separados.")
Texto(Nav.Paginas.Funcoes, "Suas funções", "Use esta página para organizar botões, seletores e recursos dos seus futuros projetos.")
Texto(Nav.Paginas.Visual, "Personalização", "Ajuste o tamanho do painel na aba Configurações.")
Texto(Nav.Paginas.Configuracoes, "Configurações", "Personalize a aparência da interface.")
Configuracoes.Criar(Nav.Paginas.Configuracoes, Cores, Janela)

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
