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
