
return (function(oldRequire, ...)
  local _vararg = { ... }
  local _modules = {}

  local require = function(path)
    if _modules[path] == nil then
      local fallback
      pcall(function()
        fallback = oldRequire(path)
      end)
      if typeof(fallback) ~= 'nil' then
        return fallback
      end
      error('[bundler] module not found: ' .. path)
    end

    local mod = _modules[path]
    if mod.cached then
      return mod.value
    end

    mod.value = mod.load()
    mod.cached = true
    return mod.value
  end

  _modules['Animacoes/Botoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Botoes = {}
        local TweenService = game:GetService("TweenService")
        function Botoes.Aplicar(Botao, Cores)
            local Original = Botao.BackgroundColor3
            Botao.MouseEnter:Connect(function() TweenService:Create(Botao, TweenInfo.new(0.15), {BackgroundColor3 = Cores.RoxoEscuro}):Play() end)
            Botao.MouseLeave:Connect(function() TweenService:Create(Botao, TweenInfo.new(0.15), {BackgroundColor3 = Original}):Play() end)
        end
        return Botoes
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Entrada.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Saida.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Saida = {}
        local TweenService = game:GetService("TweenService")
        function Saida.Executar(Janela)
            local Animacao = TweenService:Create(Janela, TweenInfo.new(0.25), {BackgroundTransparency = 1})
            Animacao:Play()
            Animacao.Completed:Connect(function() Janela.Visible = false; Janela.BackgroundTransparency = 0 end)
            return Animacao
        end
        return Saida
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Transicoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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
      end)(unpack(_vararg))
    end,
  }

  _modules['Config/Cores.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Cores = {
            FundoPrincipal = Color3.fromRGB(16, 12, 20),
            FundoSecundario = Color3.fromRGB(31, 21, 35),
            FundoPainel = Color3.fromRGB(43, 28, 48),
            RoxoNeon = Color3.fromRGB(235, 75, 145),
            RoxoEscuro = Color3.fromRGB(155, 42, 98),
            Lavanda = Color3.fromRGB(255, 205, 230),
            TextoPrincipal = Color3.fromRGB(255, 248, 252),
            TextoSecundario = Color3.fromRGB(205, 180, 198),
            Borda = Color3.fromRGB(112, 61, 94),
            Destaque = Color3.fromRGB(255, 125, 185)
        }
        return Cores

      end)(unpack(_vararg))
    end,
  }

  _modules['Main.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/Botoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Botoes = {}
        function Botoes.Criar(Lista, Cores, Categorias, Callback)
            local Sistema = {Itens = {}}
            local Selecionado
            for Ordem, Nome in ipairs(Categorias) do
                local Botao = Instance.new("TextButton")
                Botao.Name = "Categoria_" .. Nome
                Botao.Size = UDim2.new(1, 0, 0, 34)
                Botao.BackgroundColor3 = Cores.FundoPainel
                Botao.BorderSizePixel = 0
                Botao.Text = Nome
                Botao.TextColor3 = Cores.TextoSecundario
                Botao.TextSize = 11
                Botao.Font = Enum.Font.GothamSemibold
                Botao.LayoutOrder = Ordem
                Botao.Parent = Lista
                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 8)
                local Borda = Instance.new("UIStroke", Botao)
                Borda.Color = Cores.Borda
                Borda.Thickness = 1
                Borda.Transparency = 0.18
                Botao.Activated:Connect(function()
                    if Callback then Callback(Nome) end
                    Sistema.Selecionar(Nome)
                end)
                Sistema.Itens[Nome] = Botao
            end
            function Sistema.Selecionar(Nome)
                Selecionado = Nome
                for Chave, Item in pairs(Sistema.Itens) do
                    local Ativo = Chave == Nome
                    Item.BackgroundColor3 = Ativo and Cores.RoxoEscuro or Cores.FundoPainel
                    Item.TextColor3 = Ativo and Cores.Lavanda or Cores.TextoSecundario
                    local Borda = Item:FindFirstChildOfClass("UIStroke")
                    if Borda then
                        Borda.Color = Ativo and Cores.Destaque or Cores.Borda
                        Borda.Thickness = Ativo and 1.5 or 1
                    end
                end
            end
            function Sistema.GetSelecionado() return Selecionado end
            return Sistema
        end
        return Botoes
      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Componentes/Dropdown.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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
      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Minimizar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Minimizar = {}

        function Minimizar.Criar(ScreenGui, Janela, Cores)
            local UserInputService = game:GetService("UserInputService")

            local Botao = Instance.new("TextButton")
            Botao.Name = "BotaoMinimizar"
            Botao.Size = UDim2.fromOffset(34, 30)
            Botao.Position = UDim2.new(1, -40, 0, 6)
            Botao.BackgroundColor3 = Cores.RoxoEscuro
            Botao.BorderSizePixel = 0
            Botao.Text = "—"
            Botao.TextColor3 = Cores.TextoPrincipal
            Botao.TextSize = 18
            Botao.Parent = Janela:FindFirstChild("Cabecalho")
            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 8)
            local BotaoBorda = Instance.new("UIStroke", Botao)
            BotaoBorda.Color = Cores.Destaque
            BotaoBorda.Thickness = 1

            local Restaurar = Instance.new("TextButton")
            Restaurar.Name = "RestaurarPainel"
            Restaurar.Size = UDim2.fromOffset(46, 46)
            Restaurar.AnchorPoint = Vector2.new(0, 0.5)
            Restaurar.Position = UDim2.new(0, 12, 0.5, 0)
            Restaurar.BackgroundColor3 = Cores.FundoSecundario
            Restaurar.BorderSizePixel = 0
            Restaurar.Text = ""
            Restaurar.Visible = false
            Restaurar.Active = true
            Restaurar.Parent = ScreenGui
            Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(1, 0)

            local Borda = Instance.new("UIStroke", Restaurar)
            Borda.Color = Cores.RoxoNeon
            Borda.Thickness = 2

            local Imagem = Instance.new("ImageLabel")
            Imagem.Name = "IconeRestaurar"
            Imagem.Size = UDim2.new(1, -8, 1, -8)
            Imagem.Position = UDim2.fromOffset(4, 4)
            Imagem.BackgroundTransparency = 1
            Imagem.Image = "rbxassetid://136767637590825"
            Imagem.ScaleType = Enum.ScaleType.Crop
            Imagem.Parent = Restaurar
            Instance.new("UICorner", Imagem).CornerRadius = UDim.new(1, 0)

            local Arrastando = false
            local EntradaAtiva
            local InicioToque
            local InicioBotao
            local FoiArrastado = false

            local function Mover(Input)
                if not Arrastando then return end
                local Delta = Input.Position - InicioToque
                if Delta.Magnitude > 6 then FoiArrastado = true end
                local Camera = workspace.CurrentCamera
                if not Camera then return end
                local Tela = Camera.ViewportSize
                local Tamanho = Restaurar.AbsoluteSize
                local X = math.clamp(InicioBotao.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                local Y = math.clamp(InicioBotao.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                Restaurar.Position = UDim2.fromOffset(X, Y + Tamanho.Y / 2)
            end

            Restaurar.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch then
                    Arrastando = true
                    FoiArrastado = false
                    EntradaAtiva = Input
                    InicioToque = Input.Position
                    InicioBotao = Restaurar.AbsolutePosition
                end
            end)

            UserInputService.InputChanged:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement then
                    Mover(Input)
                end
            end)

            UserInputService.TouchMoved:Connect(function(Input)
                if Input == EntradaAtiva then Mover(Input) end
            end)

            UserInputService.InputEnded:Connect(function(Input)
                if Arrastando and (Input == EntradaAtiva
                or Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch) then
                    Arrastando = false
                    EntradaAtiva = nil
                end
            end)

            Botao.Activated:Connect(function()
                Janela.Visible = false
                Restaurar.Visible = true
            end)

            Restaurar.Activated:Connect(function()
                if FoiArrastado then
                    FoiArrastado = false
                    return
                end
                Janela.Visible = true
                Restaurar.Visible = false
            end)

            return {Botao = Botao, Restaurar = Restaurar}
        end

        return Minimizar

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Painel.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Painel = {}

        function Painel.Criar(PlayerGui, Cores)
            local UserInputService = game:GetService("UserInputService")

            local Gui = Instance.new("ScreenGui")
            Gui.Name = "ShadowGardenUI"
            Gui.ResetOnSpawn = false
            Gui.IgnoreGuiInset = true
            Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            Gui.Parent = PlayerGui

            local Janela = Instance.new("Frame")
            Janela.Name = "JanelaPrincipal"
            Janela.AnchorPoint = Vector2.new(0.5, 0.5)
            Janela.Position = UDim2.fromScale(0.5, 0.5)
            Janela.Size = UDim2.new(0.473, 0, 0.632, 0)
            Janela.BackgroundColor3 = Cores.FundoPrincipal
            Janela.BorderSizePixel = 0
            Janela.ClipsDescendants = true
            Janela.Parent = Gui
            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)

            local Stroke = Instance.new("UIStroke", Janela)
            Stroke.Color = Cores.RoxoNeon
            Stroke.Thickness = 2
            Stroke.Transparency = 0.08

            local Barra = Instance.new("Frame")
            Barra.Name = "Cabecalho"
            Barra.Size = UDim2.new(1, 0, 0, 42)
            Barra.BackgroundColor3 = Cores.FundoSecundario
            Barra.BorderSizePixel = 0
            Barra.Active = true
            Barra.Parent = Janela

            local Imagem = Instance.new("ImageLabel")
            Imagem.Name = "ImagemMiniDivas"
            Imagem.Size = UDim2.fromOffset(30, 30)
            Imagem.Position = UDim2.fromOffset(120, 6)
            Imagem.BackgroundTransparency = 1
            Imagem.Image = "rbxassetid://136767637590825"
            Imagem.ScaleType = Enum.ScaleType.Crop
            Imagem.Parent = Barra
            Instance.new("UICorner", Imagem).CornerRadius = UDim.new(1, 0)
            local ImagemBorda = Instance.new("UIStroke", Imagem)
            ImagemBorda.Color = Cores.Destaque
            ImagemBorda.Thickness = 1.4

            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -190, 1, 0)
            Titulo.Position = UDim2.fromOffset(158, 0)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "SHADOW GARDEN"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextSize = 16
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Barra

            local Conteudo = Instance.new("Frame")
            Conteudo.Name = "Conteudo"
            Conteudo.Position = UDim2.fromOffset(0, 42)
            Conteudo.Size = UDim2.new(1, 0, 1, -42)
            Conteudo.BackgroundTransparency = 1
            Conteudo.Parent = Janela

            local Arrastando = false
            local EntradaAtiva
            local InicioToque
            local InicioJanela

            local function Mover(Input)
                if not Arrastando then return end
                local Delta = Input.Position - InicioToque
                local Tela = workspace.CurrentCamera.ViewportSize
                local Tamanho = Janela.AbsoluteSize
                local X = math.clamp(InicioJanela.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                local Y = math.clamp(InicioJanela.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                Janela.Position = UDim2.fromOffset(X, Y)
            end

            Barra.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch then
                    Arrastando = true
                    EntradaAtiva = Input
                    InicioToque = Input.Position
                    InicioJanela = Janela.AbsolutePosition
                    Janela.AnchorPoint = Vector2.new(0, 0)
                    Janela.Position = UDim2.fromOffset(InicioJanela.X, InicioJanela.Y)
                end
            end)

            UserInputService.InputChanged:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement then
                    Mover(Input)
                end
            end)

            UserInputService.TouchMoved:Connect(function(Input)
                if Input == EntradaAtiva then Mover(Input) end
            end)

            UserInputService.InputEnded:Connect(function(Input)
                if Arrastando and (Input == EntradaAtiva
                or Input.UserInputType == Enum.UserInputType.MouseButton1
                or Input.UserInputType == Enum.UserInputType.Touch) then
                    Arrastando = false
                    EntradaAtiva = nil
                end
            end)

            return {ScreenGui = Gui, Janela = Janela, Cabecalho = Barra, Conteudo = Conteudo}
        end

        return Painel

      end)(unpack(_vararg))
    end,
  }

  _modules['Panels/Estrutura/Sidebar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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
      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Parede.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Parede = {}

        function Parede.Criar(Pagina, Cores)
            local Players = game:GetService("Players")
            local RunService = game:GetService("RunService")
            local player = Players.LocalPlayer

            local ativo = false
            local estadosOriginais = {}
            local personagem
            local conexao
            local conexaoRespawn

            local Card = Instance.new("Frame")
            Card.Name = "ParedeCard"
            Card.Size = UDim2.new(1, -10, 0, 82)
            Card.BackgroundColor3 = Cores.FundoSecundario
            Card.BorderSizePixel = 0
            Card.LayoutOrder = 2
            Card.Parent = Pagina
            Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)

            local Borda = Instance.new("UIStroke", Card)
            Borda.Color = Cores.Borda
            Borda.Thickness = 1

            local Titulo = Instance.new("TextLabel")
            Titulo.Size = UDim2.new(1, -16, 0, 20)
            Titulo.Position = UDim2.fromOffset(8, 5)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "Parede"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 13
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Card

            local Descricao = Instance.new("TextLabel")
            Descricao.Size = UDim2.new(1, -16, 0, 20)
            Descricao.Position = UDim2.fromOffset(8, 24)
            Descricao.BackgroundTransparency = 1
            Descricao.Text = "Permite atravessar paredes e objetos."
            Descricao.TextColor3 = Cores.TextoSecundario
            Descricao.TextSize = 10
            Descricao.Font = Enum.Font.Gotham
            Descricao.TextXAlignment = Enum.TextXAlignment.Left
            Descricao.Parent = Card

            local Toggle = Instance.new("TextButton")
            Toggle.Name = "InterruptorParede"
            Toggle.Size = UDim2.new(1, -16, 0, 27)
            Toggle.Position = UDim2.fromOffset(8, 49)
            Toggle.BackgroundColor3 = Cores.FundoPainel
            Toggle.BorderSizePixel = 0
            Toggle.Text = "DESLIGADO  ○"
            Toggle.TextColor3 = Color3.fromRGB(255, 130, 140)
            Toggle.TextSize = 11
            Toggle.Font = Enum.Font.GothamBold
            Toggle.Parent = Card
            Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 6)

            local function guardarEAlterar(parte)
                if not parte:IsA("BasePart") then return end
                if estadosOriginais[parte] == nil then
                    estadosOriginais[parte] = parte.CanCollide
                end
                parte.CanCollide = false
            end

            local function restaurar()
                for parte, estado in pairs(estadosOriginais) do
                    if parte and parte.Parent then
                        parte.CanCollide = estado
                    end
                end
                table.clear(estadosOriginais)
            end

            local function atualizarBotao()
                if ativo then
                    Toggle.Text = "LIGADO  ●"
                    Toggle.TextColor3 = Color3.fromRGB(140, 255, 170)
                    Toggle.BackgroundColor3 = Cores.RoxoEscuro
                else
                    Toggle.Text = "DESLIGADO  ○"
                    Toggle.TextColor3 = Color3.fromRGB(255, 130, 140)
                    Toggle.BackgroundColor3 = Cores.FundoPainel
                end
            end

            local function aplicar()
                if not personagem then return end
                for _, item in ipairs(personagem:GetDescendants()) do
                    guardarEAlterar(item)
                end
            end

            local function definirAtivo(novoEstado)
                ativo = novoEstado
                if ativo then
                    personagem = player.Character
                    aplicar()
                else
                    restaurar()
                end
                atualizarBotao()
            end

            conexao = RunService.Stepped:Connect(function()
                if ativo then
                    personagem = player.Character
                    aplicar()
                end
            end)

            conexaoRespawn = player.CharacterAdded:Connect(function(novoPersonagem)
                restaurar()
                personagem = novoPersonagem
                if ativo then
                    task.wait(0.2)
                    aplicar()
                end
            end)

            Toggle.Activated:Connect(function()
                definirAtivo(not ativo)
            end)

            atualizarBotao()
            return {
                Desligar = function()
                    definirAtivo(false)
                    if conexao then conexao:Disconnect() end
                    if conexaoRespawn then conexaoRespawn:Disconnect() end
                end
            }
        end

        return Parede

      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Teleporte.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Teleporte = {}

        function Teleporte.Criar(Pagina, Cores)
            local Players = game:GetService("Players")
            local player = Players.LocalPlayer
            local backpack = player:WaitForChild("Backpack")
            local ativo = true
            local ferramenta

            local Card = Instance.new("Frame")
            Card.Name = "TeleporteCard"
            Card.Size = UDim2.new(1, -10, 0, 112)
            Card.BackgroundColor3 = Cores.FundoSecundario
            Card.BorderSizePixel = 0
            Card.LayoutOrder = 3
            Card.Parent = Pagina
            Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)
            local borda = Instance.new("UIStroke", Card)
            borda.Color = Cores.Borda
            borda.Thickness = 1

            local titulo = Instance.new("TextLabel")
            titulo.Size = UDim2.new(1, -16, 0, 20)
            titulo.Position = UDim2.fromOffset(8, 5)
            titulo.BackgroundTransparency = 1
            titulo.Text = "Teleporte"
            titulo.TextColor3 = Cores.Lavanda
            titulo.TextSize = 13
            titulo.Font = Enum.Font.GothamBold
            titulo.TextXAlignment = Enum.TextXAlignment.Left
            titulo.Parent = Card

            local descricao = Instance.new("TextLabel")
            descricao.Size = UDim2.new(1, -16, 0, 20)
            descricao.Position = UDim2.fromOffset(8, 24)
            descricao.BackgroundTransparency = 1
            descricao.Text = "Pegue a ferramenta e toque no chão para ir até lá."
            descricao.TextColor3 = Cores.TextoSecundario
            descricao.TextSize = 10
            descricao.Font = Enum.Font.Gotham
            descricao.TextXAlignment = Enum.TextXAlignment.Left
            descricao.Parent = Card

            local obter = Instance.new("TextButton")
            obter.Name = "ObterTeleporte"
            obter.Size = UDim2.new(0.56, -10, 0, 28)
            obter.Position = UDim2.fromOffset(8, 51)
            obter.BackgroundColor3 = Cores.RoxoEscuro
            obter.BorderSizePixel = 0
            obter.Text = "PEGAR TELEPORTE"
            obter.TextColor3 = Color3.new(1, 1, 1)
            obter.TextSize = 10
            obter.Font = Enum.Font.GothamBold
            obter.Parent = Card
            Instance.new("UICorner", obter).CornerRadius = UDim.new(0, 6)

            local alternar = Instance.new("TextButton")
            alternar.Name = "InterruptorTeleporte"
            alternar.Size = UDim2.new(0.44, -10, 0, 28)
            alternar.Position = UDim2.new(0.56, 2, 0, 51)
            alternar.BackgroundColor3 = Cores.FundoPainel
            alternar.BorderSizePixel = 0
            alternar.Text = "LIGADO ●"
            alternar.TextColor3 = Color3.fromRGB(140, 255, 170)
            alternar.TextSize = 10
            alternar.Font = Enum.Font.GothamBold
            alternar.Parent = Card
            Instance.new("UICorner", alternar).CornerRadius = UDim.new(0, 6)

            local info = Instance.new("TextLabel")
            info.Size = UDim2.new(1, -16, 0, 20)
            info.Position = UDim2.fromOffset(8, 85)
            info.BackgroundTransparency = 1
            info.Text = "Toque em PEGAR para receber a ferramenta."
            info.TextColor3 = Cores.TextoSecundario
            info.TextSize = 9
            info.Font = Enum.Font.Gotham
            info.TextXAlignment = Enum.TextXAlignment.Left
            info.Parent = Card

            local function atualizar()
                alternar.Text = ativo and "LIGADO ●" or "DESLIGADO ○"
                alternar.TextColor3 = ativo and Color3.fromRGB(140, 255, 170) or Color3.fromRGB(255, 130, 140)
                alternar.BackgroundColor3 = ativo and Cores.RoxoEscuro or Cores.FundoPainel
                if ferramenta then ferramenta.Enabled = ativo end
            end

            local function criarFerramenta()
                local antiga = backpack:FindFirstChild("Teleport Tool")
                if antiga then antiga:Destroy() end
                local personagem = player.Character
                if personagem then
                    local equipada = personagem:FindFirstChild("Teleport Tool")
                    if equipada then equipada:Destroy() end
                end

                ferramenta = Instance.new("Tool")
                ferramenta.Name = "Teleport Tool"
                ferramenta.ToolTip = "Toque no local para se teleportar"
                ferramenta.RequiresHandle = false
                ferramenta.CanBeDropped = false
                ferramenta.Enabled = ativo
                ferramenta.Activated:Connect(function()
                    if not ativo then return end
                    local character = player.Character
                    local root = character and character:FindFirstChild("HumanoidRootPart")
                    local mouse = player:GetMouse()
                    if not root or not mouse then
                        info.Text = "Não foi possível encontrar seu personagem."
                        return
                    end
                    local alvo = mouse.Hit.Position
                    root.CFrame = CFrame.new(alvo + Vector3.new(0, 3, 0))
                    info.Text = "Pronto! Você chegou ao destino."
                end)
                ferramenta.Parent = backpack
                local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then humanoid:EquipTool(ferramenta) end
                info.Text = "Ferramenta equipada! Toque no destino."
            end

            obter.Activated:Connect(criarFerramenta)
            alternar.Activated:Connect(function()
                ativo = not ativo
                atualizar()
                info.Text = ativo and "Teleporte ativado." or "Teleporte desligado."
            end)

            player.CharacterAdded:Connect(function()
                ferramenta = nil
                task.wait(1)
                info.Text = "Toque em PEGAR para receber a ferramenta novamente."
            end)

            atualizar()
            return {Desligar = function()
                ativo = false
                if ferramenta then ferramenta:Destroy() ferramenta = nil end
                atualizar()
            end}
        end

        return Teleporte

      end)(unpack(_vararg))
    end,
  }

  _modules['Scripts/Voar.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Voar = {}

        function Voar.Criar(Pagina, Cores)
            local Players = game:GetService("Players")
            local UserInputService = game:GetService("UserInputService")
            local RunService = game:GetService("RunService")
            local player = Players.LocalPlayer
            local character = player.Character or player.CharacterAdded:Wait()
            local hrp = character:WaitForChild("HumanoidRootPart")
            local VELOCIDADE = 50
            local flying = false
            local bodyVelocity, bodyGyro
            local keys = {Subir = false, Descer = false}
            local renderConnection
            local ControlModule

            pcall(function()
                local playerModule = player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10)
                ControlModule = require(playerModule:WaitForChild("ControlModule", 10))
            end)

            local Card = Instance.new("Frame")
            Card.Name = "VoarCard"
            Card.Size = UDim2.new(1, -10, 0, 88)
            Card.BackgroundColor3 = Cores.FundoSecundario
            Card.BorderSizePixel = 0
            Card.Parent = Pagina
            Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)
            local Stroke = Instance.new("UIStroke", Card)
            Stroke.Color = Cores.Borda
            Stroke.Thickness = 1

            local Toggle = Instance.new("TextButton")
            Toggle.Name = "InterruptorVoar"
            Toggle.Size = UDim2.new(1, -12, 0, 36)
            Toggle.Position = UDim2.fromOffset(6, 6)
            Toggle.BackgroundColor3 = Cores.FundoPainel
            Toggle.BorderSizePixel = 0
            Toggle.Text = "Voar (DESLIGADO)     ○"
            Toggle.TextColor3 = Cores.TextoPrincipal
            Toggle.TextSize = 13
            Toggle.Font = Enum.Font.GothamBold
            Toggle.Parent = Card
            Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 7)

            local function criarBotao(texto, x)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0.5, -9, 0, 34)
                b.Position = UDim2.new(x, x == 0 and 6 or 3, 0, 48)
                b.BackgroundColor3 = Cores.FundoPainel
                b.BorderSizePixel = 0
                b.Text = texto
                b.TextColor3 = Cores.Lavanda
                b.TextSize = 12
                b.Font = Enum.Font.GothamSemibold
                b.Parent = Card
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
                return b
            end

            local Subir = criarBotao("↑  Subir", 0)
            local Descer = criarBotao("↓  Descer", 0.5)

            local function atualizar()
                Toggle.Text = flying and "Voar (LIGADO)     ●" or "Voar (DESLIGADO)     ○"
                Toggle.TextColor3 = flying and Color3.fromRGB(120, 255, 150) or Cores.TextoPrincipal
                Toggle.BackgroundColor3 = flying and Cores.RoxoEscuro or Cores.FundoPainel
            end

            local function parar()
                flying = false
                if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
                if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
                if character then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    if humanoid then humanoid.PlatformStand = false end
                end
                atualizar()
            end

            local function iniciar()
                character = player.Character
                if not character then return end
                hrp = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart")
                if flying then return end
                flying = true
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then humanoid.PlatformStand = true end
                bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
                bodyVelocity.Velocity = Vector3.zero
                bodyVelocity.Parent = hrp
                bodyGyro = Instance.new("BodyGyro")
                bodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
                bodyGyro.P = 10000
                bodyGyro.D = 500
                bodyGyro.CFrame = hrp.CFrame
                bodyGyro.Parent = hrp
                atualizar()
            end

            Toggle.Activated:Connect(function()
                if flying then parar() else iniciar() end
            end)

            local function bindHold(button, key)
                button.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        keys[key] = true
                    end
                end)
                button.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        keys[key] = false
                    end
                end)
            end
            bindHold(Subir, "Subir")
            bindHold(Descer, "Descer")

            UserInputService.InputBegan:Connect(function(input, gp)
                if gp then return end
                if input.KeyCode == Enum.KeyCode.Space then keys.Subir = true end
                if input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.C then keys.Descer = true end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.KeyCode == Enum.KeyCode.Space then keys.Subir = false end
                if input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.C then keys.Descer = false end
            end)

            renderConnection = RunService.RenderStepped:Connect(function()
                if not flying or not bodyVelocity or not hrp or not hrp.Parent then return end
                local camera = workspace.CurrentCamera
                if not camera then return end
                local dir = Vector3.zero
                if ControlModule then
                    local ok, moveVector = pcall(function() return ControlModule:GetMoveVector() end)
                    if ok and moveVector and (moveVector.X ~= 0 or moveVector.Z ~= 0) then
                        dir = camera.CFrame.RightVector * moveVector.X - camera.CFrame.LookVector * moveVector.Z
                    end
                end
                if keys.Subir then dir += Vector3.new(0, 1, 0) end
                if keys.Descer then dir -= Vector3.new(0, 1, 0) end
                if dir.Magnitude > 0.1 then dir = dir.Unit else dir = Vector3.zero end
                bodyVelocity.Velocity = dir * VELOCIDADE
                bodyGyro.CFrame = CFrame.new(hrp.Position, hrp.Position + camera.CFrame.LookVector)
            end)

            player.CharacterAdded:Connect(function(char)
                parar()
                character = char
                hrp = char:WaitForChild("HumanoidRootPart")
            end)

            atualizar()
            return {Parar = parar}
        end

        return Voar

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Configuracoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Configuracoes = {}

        function Configuracoes.Criar(Pagina, Cores, Janela)
            local Titulo = Instance.new("TextLabel")
            Titulo.Size = UDim2.new(1, -10, 0, 30)
            Titulo.BackgroundTransparency = 1
            Titulo.Text = "Aparência do painel"
            Titulo.TextColor3 = Cores.Lavanda
            Titulo.TextSize = 15
            Titulo.Font = Enum.Font.GothamBold
            Titulo.TextXAlignment = Enum.TextXAlignment.Left
            Titulo.Parent = Pagina

            local Estado = {Tamanho = "Normal"}
            local Tamanhos = {
                {Nome = "Pequeno", X = 0.38, Y = 0.51},
                {Nome = "Normal", X = 0.473, Y = 0.632},
                {Nome = "Grande", X = 0.56, Y = 0.75}
            }

            for _, Item in ipairs(Tamanhos) do
                local Botao = Instance.new("TextButton")
                Botao.Size = UDim2.new(1, -10, 0, 34)
                Botao.BackgroundColor3 = Cores.FundoPainel
                Botao.Text = "Tamanho " .. Item.Nome
                Botao.TextColor3 = Cores.TextoPrincipal
                Botao.TextSize = 12
                Botao.Font = Enum.Font.Gotham
                Botao.Parent = Pagina
                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

                Botao.Activated:Connect(function()
                    Janela.Size = UDim2.new(Item.X, 0, Item.Y, 0)
                    Estado.Tamanho = Item.Nome
                end)
            end

            return Estado
        end

        return Configuracoes

      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Navegacao.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        local Navegacao = {}
        function Navegacao.Criar(Conteudo, Cores)
            local Sistema = {Paginas = {}, Categorias = {"Inicio", "Funcoes", "Visual", "Configuracoes"}, PaginaAtual = nil}
            local LarguraSidebar = 112
            for _, Nome in ipairs(Sistema.Categorias) do
                local Pagina = Instance.new("ScrollingFrame")
                Pagina.Name = Nome .. "Page"
                Pagina.Position = UDim2.new(0, LarguraSidebar + 8, 0, 8)
                Pagina.Size = UDim2.new(1, -LarguraSidebar - 16, 1, -16)
                Pagina.BackgroundTransparency = 1
                Pagina.BorderSizePixel = 0
                Pagina.ScrollBarThickness = 3
                Pagina.ScrollBarImageColor3 = Cores.RoxoNeon
                Pagina.AutomaticCanvasSize = Enum.AutomaticSize.Y
                Pagina.CanvasSize = UDim2.new()
                Pagina.Visible = false
                Pagina.Parent = Conteudo
                local Layout = Instance.new("UIListLayout", Pagina)
                Layout.Padding = UDim.new(0, 8)
                Layout.SortOrder = Enum.SortOrder.LayoutOrder
                local Padding = Instance.new("UIPadding", Pagina)
                Padding.PaddingTop = UDim.new(0, 5)
                Padding.PaddingLeft = UDim.new(0, 5)
                Padding.PaddingRight = UDim.new(0, 5)
                Sistema.Paginas[Nome] = Pagina
            end
            function Sistema.TrocarPagina(Nome)
                if not Sistema.Paginas[Nome] then return end
                for _, Pagina in pairs(Sistema.Paginas) do Pagina.Visible = false end
                Sistema.Paginas[Nome].Visible = true
                Sistema.PaginaAtual = Nome
                return Sistema.Paginas[Nome]
            end
            return Sistema
        end
        return Navegacao
      end)(unpack(_vararg))
    end,
  }

  _modules['Sistemas/Notificacoes.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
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
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
  _modules['Config/Cores'] = _modules['Config/Cores.lua']
  _modules['Main'] = _modules['Main.lua']
  _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
  _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
  _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
  _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
  _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
  _modules['Scripts/Parede'] = _modules['Scripts/Parede.lua']
  _modules['Scripts/Teleporte'] = _modules['Scripts/Teleporte.lua']
  _modules['Scripts/Voar'] = _modules['Scripts/Voar.lua']
  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']

  return require('Main')
end)(require or function()
end, ...)