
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
            FundoPrincipal = Color3.fromRGB(13, 9, 14),
            FundoSecundario = Color3.fromRGB(29, 14, 24),
            FundoPainel = Color3.fromRGB(42, 19, 34),
            RoxoNeon = Color3.fromRGB(255, 92, 168), -- Rosa principal
            RoxoEscuro = Color3.fromRGB(190, 45, 112), -- Rosa escuro
            Lavanda = Color3.fromRGB(255, 190, 220), -- Rosa claro
            TextoPrincipal = Color3.fromRGB(255, 255, 255),
            TextoSecundario = Color3.fromRGB(205, 170, 190),
            Borda = Color3.fromRGB(130, 45, 90),
            Destaque = Color3.fromRGB(255, 130, 190)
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

      end)(unpack(_vararg))
    end,
  }

  _modules['Main_backup.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)
        -- SHADOW GARDEN UI - painel independente
        local Players = game:GetService("Players")
        local Player = Players.LocalPlayer
        if not Player then error("Execute este painel em um ambiente com LocalPlayer.") end
        local PlayerGui = Player:WaitForChild("PlayerGui")

        <<<<<<< Updated upstream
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
        =======
        local Cores = require("Config/Cores")
        local Painel = require("Panels/Estrutura/Painel")
        local Sidebar = require("Panels/Estrutura/Sidebar")
        local CriadorBotoes = require("Panels/Componentes/Botoes")
        local Minimizar = require("Panels/Estrutura/Minimizar")
        local Navegacao = require("Sistemas/Navegacao")
        local Configuracoes = require("Sistemas/Configuracoes")
        local Notificacoes = require("Sistemas/Notificacoes")
        local Entrada = require("Animacoes/Entrada")
        local Transicoes = require("Animacoes/Transicoes")
        >>>>>>> Stashed changes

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
                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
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
            Botao.Text = "—"
            Botao.TextColor3 = Cores.TextoPrincipal
            Botao.TextSize = 18
            Botao.Parent = Janela:FindFirstChild("Cabecalho")
            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

            local Restaurar = Instance.new("TextButton")
            Restaurar.Name = "RestaurarPainel"
            Restaurar.Size = UDim2.fromOffset(48, 48)
            Restaurar.AnchorPoint = Vector2.new(0, 0.5)
            Restaurar.Position = UDim2.new(0, 12, 0.5, 0)
            Restaurar.BackgroundColor3 = Cores.RoxoEscuro
            Restaurar.Text = "SG"
            Restaurar.TextColor3 = Cores.TextoPrincipal
            Restaurar.Font = Enum.Font.GothamBold
            Restaurar.TextSize = 13
            Restaurar.Visible = false
            Restaurar.Active = true
            Restaurar.Parent = ScreenGui
            Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(1, 0)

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
            Janela.Size = UDim2.fromScale(0.82, 0.68)
            Janela.BackgroundColor3 = Cores.FundoPrincipal
            Janela.BorderSizePixel = 0
            Janela.ClipsDescendants = true
            Janela.Parent = Gui
            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
            local Stroke = Instance.new("UIStroke", Janela)
            Stroke.Color = Cores.RoxoNeon
            Stroke.Thickness = 1.5

            local Limite = Instance.new("UISizeConstraint", Janela)
            Limite.MinSize = Vector2.new(280, 220)
            Limite.MaxSize = Vector2.new(850, 650)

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
            Imagem.Position = UDim2.fromOffset(8, 6)
            Imagem.BackgroundTransparency = 1
            Imagem.Image = "rbxassetid://136767637590825"
            Imagem.ScaleType = Enum.ScaleType.Crop
            Imagem.Parent = Barra
            Instance.new("UICorner", Imagem).CornerRadius = UDim.new(0, 8)

            local Titulo = Instance.new("TextLabel")
            Titulo.Name = "Titulo"
            Titulo.Size = UDim2.new(1, -104, 1, 0)
            Titulo.Position = UDim2.fromOffset(46, 0)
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
            for _, Item in ipairs({{Nome="Pequeno", X=0.72, Y=0.65}, {Nome="Normal", X=0.82, Y=0.68}, {Nome="Grande", X=0.94, Y=0.82}}) do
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
                    Janela.Size = UDim2.fromScale(Item.X, Item.Y)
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

  _modules['bundle_final.lua'] = {
    cached = false,
    value = nil,
    load = function()
      return (function(...)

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
                    FundoPrincipal = Color3.fromRGB(13, 9, 14),
                    FundoSecundario = Color3.fromRGB(29, 14, 24),
                    FundoPainel = Color3.fromRGB(42, 19, 34),
                    RoxoNeon = Color3.fromRGB(255, 92, 168), -- Rosa principal
                    RoxoEscuro = Color3.fromRGB(190, 45, 112), -- Rosa escuro
                    Lavanda = Color3.fromRGB(255, 190, 220), -- Rosa claro
                    TextoPrincipal = Color3.fromRGB(255, 255, 255),
                    TextoSecundario = Color3.fromRGB(205, 170, 190),
                    Borda = Color3.fromRGB(130, 45, 90),
                    Destaque = Color3.fromRGB(255, 130, 190)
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

                local Cores = require("Config/Cores")
                local Painel = require("Panels/Estrutura/Painel")
                local Sidebar = require("Panels/Estrutura/Sidebar")
                local CriadorBotoes = require("Panels/Componentes/Botoes")
                local Minimizar = require("Panels/Estrutura/Minimizar")
                local Navegacao = require("Sistemas/Navegacao")
                local Configuracoes = require("Sistemas/Configuracoes")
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
                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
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
                    Botao.Text = "—"
                    Botao.TextColor3 = Cores.TextoPrincipal
                    Botao.TextSize = 18
                    Botao.Parent = Janela:FindFirstChild("Cabecalho")
                    Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

                    local Restaurar = Instance.new("TextButton")
                    Restaurar.Name = "RestaurarPainel"
                    Restaurar.Size = UDim2.fromOffset(48, 48)
                    Restaurar.AnchorPoint = Vector2.new(0, 0.5)
                    Restaurar.Position = UDim2.new(0, 12, 0.5, 0)
                    Restaurar.BackgroundColor3 = Cores.RoxoEscuro
                    Restaurar.Text = "SG"
                    Restaurar.TextColor3 = Cores.TextoPrincipal
                    Restaurar.Font = Enum.Font.GothamBold
                    Restaurar.TextSize = 13
                    Restaurar.Visible = false
                    Restaurar.Active = true
                    Restaurar.Parent = ScreenGui
                    Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(1, 0)

                    local Arrastando = false
                    local EntradaAtiva
                    local InicioToque
                    local InicioBotao
                    local FoiArrastado = false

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
                        if not Arrastando then return end
                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                        and Input.UserInputType ~= Enum.UserInputType.Touch then return end

                        local Delta = Input.Position - InicioToque
                        if Delta.Magnitude > 6 then FoiArrastado = true end

                        local Tela = workspace.CurrentCamera.ViewportSize
                        local Tamanho = Restaurar.AbsoluteSize
                        local X = math.clamp(InicioBotao.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                        local Y = math.clamp(InicioBotao.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                        Restaurar.Position = UDim2.fromOffset(X, Y + Tamanho.Y / 2)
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
                    Janela.BackgroundColor3 = Cores.FundoPrincipal
                    Janela.BorderSizePixel = 0
                    Janela.ClipsDescendants = true
                    Janela.Parent = Gui
                    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
                    local Stroke = Instance.new("UIStroke", Janela)
                    Stroke.Color = Cores.RoxoNeon
                    Stroke.Thickness = 1.5

                    -- Mesmo padrão compacto do SHADOW GARDEN original.
                    local function AtualizarTamanho()
                        local Camera = workspace.CurrentCamera
                        if not Camera then return end
                        local Tela = Camera.ViewportSize
                        local Largura, Altura

                        if Tela.X > Tela.Y then
                            Largura = math.min(Tela.X * 0.46, 760)
                            Altura = math.min(Tela.Y * 0.68, 500)
                        else
                            Largura = Tela.X * 0.86
                            Altura = Tela.Y * 0.64
                        end

                        Janela.Size = UDim2.fromOffset(math.floor(Largura), math.floor(Altura))
                        if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                            Janela.Position = UDim2.fromScale(0.5, 0.5)
                        end
                    end

                    AtualizarTamanho()
                    local Camera = workspace.CurrentCamera
                    if Camera then
                        Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                    end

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
                    Imagem.Position = UDim2.fromOffset(8, 6)
                    Imagem.BackgroundTransparency = 1
                    Imagem.Image = "rbxassetid://136767637590825"
                    Imagem.ScaleType = Enum.ScaleType.Crop
                    Imagem.Parent = Barra
                    Instance.new("UICorner", Imagem).CornerRadius = UDim.new(0, 8)

                    local Titulo = Instance.new("TextLabel")
                    Titulo.Name = "Titulo"
                    Titulo.Size = UDim2.new(1, -104, 1, 0)
                    Titulo.Position = UDim2.fromOffset(46, 0)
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

                    -- Arrastar o painel pelo cabeçalho, com mouse ou toque.
                    local Arrastando = false
                    local EntradaAtiva
                    local InicioToque
                    local InicioJanela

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
                        if not Arrastando then return end
                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                        and Input.UserInputType ~= Enum.UserInputType.Touch then return end

                        local Delta = Input.Position - InicioToque
                        local Tela = workspace.CurrentCamera.ViewportSize
                        local Tamanho = Janela.AbsoluteSize
                        local X = math.clamp(InicioJanela.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                        local Y = math.clamp(InicioJanela.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                        Janela.Position = UDim2.fromOffset(X, Y)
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
                    for _, Item in ipairs({{Nome="Pequeno", X=0.72, Y=0.65}, {Nome="Normal", X=0.82, Y=0.68}, {Nome="Grande", X=0.94, Y=0.82}}) do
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
                            Janela.Size = UDim2.fromScale(Item.X, Item.Y)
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

          _modules['bundle_final.lua'] = {
            cached = false,
            value = nil,
            load = function()
              return (function(...)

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
                            FundoPrincipal = Color3.fromRGB(13, 9, 14),
                            FundoSecundario = Color3.fromRGB(29, 14, 24),
                            FundoPainel = Color3.fromRGB(42, 19, 34),
                            RoxoNeon = Color3.fromRGB(255, 92, 168), -- Rosa principal
                            RoxoEscuro = Color3.fromRGB(190, 45, 112), -- Rosa escuro
                            Lavanda = Color3.fromRGB(255, 190, 220), -- Rosa claro
                            TextoPrincipal = Color3.fromRGB(255, 255, 255),
                            TextoSecundario = Color3.fromRGB(205, 170, 190),
                            Borda = Color3.fromRGB(130, 45, 90),
                            Destaque = Color3.fromRGB(255, 130, 190)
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

                        local Cores = require("Config/Cores")
                        local Painel = require("Panels/Estrutura/Painel")
                        local Sidebar = require("Panels/Estrutura/Sidebar")
                        local CriadorBotoes = require("Panels/Componentes/Botoes")
                        local Minimizar = require("Panels/Estrutura/Minimizar")
                        local Navegacao = require("Sistemas/Navegacao")
                        local Configuracoes = require("Sistemas/Configuracoes")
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
                                Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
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
                            Botao.Text = "—"
                            Botao.TextColor3 = Cores.TextoPrincipal
                            Botao.TextSize = 18
                            Botao.Parent = Janela:FindFirstChild("Cabecalho")
                            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)

                            local Restaurar = Instance.new("TextButton")
                            Restaurar.Name = "RestaurarPainel"
                            Restaurar.Size = UDim2.fromOffset(48, 48)
                            Restaurar.AnchorPoint = Vector2.new(0, 0.5)
                            Restaurar.Position = UDim2.new(0, 12, 0.5, 0)
                            Restaurar.BackgroundColor3 = Cores.RoxoEscuro
                            Restaurar.Text = "SG"
                            Restaurar.TextColor3 = Cores.TextoPrincipal
                            Restaurar.Font = Enum.Font.GothamBold
                            Restaurar.TextSize = 13
                            Restaurar.Visible = false
                            Restaurar.Active = true
                            Restaurar.Parent = ScreenGui
                            Instance.new("UICorner", Restaurar).CornerRadius = UDim.new(1, 0)

                            local Arrastando = false
                            local EntradaAtiva
                            local InicioToque
                            local InicioBotao
                            local FoiArrastado = false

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
                                if not Arrastando then return end
                                if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                and Input.UserInputType ~= Enum.UserInputType.Touch then return end

                                local Delta = Input.Position - InicioToque
                                if Delta.Magnitude > 6 then FoiArrastado = true end

                                local Tela = workspace.CurrentCamera.ViewportSize
                                local Tamanho = Restaurar.AbsoluteSize
                                local X = math.clamp(InicioBotao.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                local Y = math.clamp(InicioBotao.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                Restaurar.Position = UDim2.fromOffset(X, Y + Tamanho.Y / 2)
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
                            Janela.BackgroundColor3 = Cores.FundoPrincipal
                            Janela.BorderSizePixel = 0
                            Janela.ClipsDescendants = true
                            Janela.Parent = Gui
                            Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
                            local Stroke = Instance.new("UIStroke", Janela)
                            Stroke.Color = Cores.RoxoNeon
                            Stroke.Thickness = 1.5

                            -- Mesmo padrão compacto do SHADOW GARDEN original.
                            local function AtualizarTamanho()
                                local Camera = workspace.CurrentCamera
                                if not Camera then return end
                                local Tela = Camera.ViewportSize
                                local Largura, Altura

                                if Tela.X > Tela.Y then
                                    Largura = math.min(Tela.X * 0.46, 760)
                                    Altura = math.min(Tela.Y * 0.68, 500)
                                else
                                    Largura = Tela.X * 0.86
                                    Altura = Tela.Y * 0.64
                                end

                                Janela.Size = UDim2.fromOffset(math.floor(Largura), math.floor(Altura))
                                if Janela.AnchorPoint == Vector2.new(0.5, 0.5) then
                                    Janela.Position = UDim2.fromScale(0.5, 0.5)
                                end
                            end

                            AtualizarTamanho()
                            local Camera = workspace.CurrentCamera
                            if Camera then
                                Camera:GetPropertyChangedSignal("ViewportSize"):Connect(AtualizarTamanho)
                            end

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
                            Imagem.Position = UDim2.fromOffset(8, 6)
                            Imagem.BackgroundTransparency = 1
                            Imagem.Image = "rbxassetid://136767637590825"
                            Imagem.ScaleType = Enum.ScaleType.Crop
                            Imagem.Parent = Barra
                            Instance.new("UICorner", Imagem).CornerRadius = UDim.new(0, 8)

                            local Titulo = Instance.new("TextLabel")
                            Titulo.Name = "Titulo"
                            Titulo.Size = UDim2.new(1, -104, 1, 0)
                            Titulo.Position = UDim2.fromOffset(46, 0)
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

                            -- Arrastar o painel pelo cabeçalho, com mouse ou toque.
                            local Arrastando = false
                            local EntradaAtiva
                            local InicioToque
                            local InicioJanela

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
                                if not Arrastando then return end
                                if Input.UserInputType ~= Enum.UserInputType.MouseMovement
                                and Input.UserInputType ~= Enum.UserInputType.Touch then return end

                                local Delta = Input.Position - InicioToque
                                local Tela = workspace.CurrentCamera.ViewportSize
                                local Tamanho = Janela.AbsoluteSize
                                local X = math.clamp(InicioJanela.X + Delta.X, 0, math.max(0, Tela.X - Tamanho.X))
                                local Y = math.clamp(InicioJanela.Y + Delta.Y, 0, math.max(0, Tela.Y - Tamanho.Y))
                                Janela.Position = UDim2.fromOffset(X, Y)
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
                            for _, Item in ipairs({{Nome="Pequeno", X=0.72, Y=0.65}, {Nome="Normal", X=0.82, Y=0.68}, {Nome="Grande", X=0.94, Y=0.82}}) do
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
                                    Janela.Size = UDim2.fromScale(Item.X, Item.Y)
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

                  _modules['bundle_final.lua'] = {
                    cached = false,
                    value = nil,
                    load = function()
                      return (function(...)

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
                                    FundoPrincipal = Color3.fromRGB(13, 9, 14),
                                    FundoSecundario = Color3.fromRGB(29, 14, 24),
                                    FundoPainel = Color3.fromRGB(42, 19, 34),
                                    RoxoNeon = Color3.fromRGB(255, 92, 168), -- Rosa principal
                                    RoxoEscuro = Color3.fromRGB(190, 45, 112), -- Rosa escuro
                                    Lavanda = Color3.fromRGB(255, 190, 220), -- Rosa claro
                                    TextoPrincipal = Color3.fromRGB(255, 255, 255),
                                    TextoSecundario = Color3.fromRGB(205, 170, 190),
                                    Borda = Color3.fromRGB(130, 45, 90),
                                    Destaque = Color3.fromRGB(255, 130, 190)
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

                                local Cores = require("Config/Cores")
                                local Painel = require("Panels/Estrutura/Painel")
                                local Sidebar = require("Panels/Estrutura/Sidebar")
                                local CriadorBotoes = require("Panels/Componentes/Botoes")
                                local Minimizar = require("Panels/Estrutura/Minimizar")
                                local Navegacao = require("Sistemas/Navegacao")
                                local Configuracoes = require("Sistemas/Configuracoes")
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
                                        Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 7)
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
                                    Janela.Size = UDim2.fromScale(0.82, 0.68)
                                    Janela.BackgroundColor3 = Cores.FundoPrincipal
                                    Janela.BorderSizePixel = 0
                                    Janela.ClipsDescendants = true
                                    Janela.Parent = Gui
                                    Instance.new("UICorner", Janela).CornerRadius = UDim.new(0, 12)
                                    local Stroke = Instance.new("UIStroke", Janela)
                                    Stroke.Color = Cores.RoxoNeon
                                    Stroke.Thickness = 1.5

                                    local Limite = Instance.new("UISizeConstraint", Janela)
                                    Limite.MinSize = Vector2.new(280, 220)
                                    Limite.MaxSize = Vector2.new(850, 650)

                                    local Barra = Instance.new("Frame")
                                    Barra.Name = "Cabecalho"
                                    Barra.Size = UDim2.new(1, 0, 0, 42)
                                    Barra.BackgroundColor3 = Cores.FundoSecundario
                                    Barra.BorderSizePixel = 0
                                    Barra.Parent = Janela

                                    local Imagem = Instance.new("ImageLabel")
                                    Imagem.Name = "ImagemMiniDivas"
                                    Imagem.Size = UDim2.fromOffset(30, 30)
                                    Imagem.Position = UDim2.fromOffset(8, 6)
                                    Imagem.BackgroundTransparency = 1
                                    Imagem.Image = "rbxassetid://136767637590825"
                                    Imagem.ScaleType = Enum.ScaleType.Crop
                                    Imagem.Parent = Barra
                                    Instance.new("UICorner", Imagem).CornerRadius = UDim.new(0, 8)

                                    local Titulo = Instance.new("TextLabel")
                                    Titulo.Name = "Titulo"
                                    Titulo.Size = UDim2.new(1, -64, 1, 0)
                                    Titulo.Position = UDim2.fromOffset(46, 0)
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
                                    for _, Item in ipairs({{Nome="Pequeno", X=0.72, Y=0.65}, {Nome="Normal", X=0.82, Y=0.68}, {Nome="Grande", X=0.94, Y=0.82}}) do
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
                                            Janela.Size = UDim2.fromScale(Item.X, Item.Y)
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
                          _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                          _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                          _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']

                          return require('Main')
                        end)(require or function()
                        end, ...)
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
                  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
                  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
                  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
                  _modules['bundle_final'] = _modules['bundle_final.lua']

                  return require('Main')
                end)(require or function()
                end, ...)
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
          _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
          _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
          _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
          _modules['bundle_final'] = _modules['bundle_final.lua']

          return require('Main')
        end)(require or function()
        end, ...)
      end)(unpack(_vararg))
    end,
  }

  _modules['Animacoes/Botoes'] = _modules['Animacoes/Botoes.lua']
  _modules['Animacoes/Entrada'] = _modules['Animacoes/Entrada.lua']
  _modules['Animacoes/Saida'] = _modules['Animacoes/Saida.lua']
  _modules['Animacoes/Transicoes'] = _modules['Animacoes/Transicoes.lua']
  _modules['Config/Cores'] = _modules['Config/Cores.lua']
  _modules['Main'] = _modules['Main.lua']
  _modules['Main_backup'] = _modules['Main_backup.lua']
  _modules['Panels/Componentes/Botoes'] = _modules['Panels/Componentes/Botoes.lua']
  _modules['Panels/Componentes/Dropdown'] = _modules['Panels/Componentes/Dropdown.lua']
  _modules['Panels/Estrutura/Minimizar'] = _modules['Panels/Estrutura/Minimizar.lua']
  _modules['Panels/Estrutura/Painel'] = _modules['Panels/Estrutura/Painel.lua']
  _modules['Panels/Estrutura/Sidebar'] = _modules['Panels/Estrutura/Sidebar.lua']
  _modules['Sistemas/Configuracoes'] = _modules['Sistemas/Configuracoes.lua']
  _modules['Sistemas/Navegacao'] = _modules['Sistemas/Navegacao.lua']
  _modules['Sistemas/Notificacoes'] = _modules['Sistemas/Notificacoes.lua']
  _modules['bundle_final'] = _modules['bundle_final.lua']

  return require('Main')
end)(require or function()
end, ...)