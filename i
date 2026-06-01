-- Configuration
local config = {
    -- Vitesse linéaire aléatoire
    velocityRandomization = 0.1,
    -- Intervalle de mise à jour de la vitesse linéaire
    velocityUpdateInterval = 0.1,
    -- Seuil de détection de la vitesse linéaire
    velocityDetectionThreshold = 10,
}

-- Fonction de spoofage de la vitesse linéaire
local function spoofVelocity(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        local realVelocity = hrp.AssemblyLinearVelocity
        local fakeVelocity = Vector3.new(
            realVelocity.X + (math.random(-config.velocityRandomization, config.velocityRandomization) * realVelocity.X),
            realVelocity.Y,
            realVelocity.Z + (math.random(-config.velocityRandomization, config.velocityRandomization) * realVelocity.Z)
        )
        hrp.AssemblyLinearVelocity = fakeVelocity
    end
end

-- Fonction de création d'un cadre déplaçable
local function createDraggableFrame(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = startPos + delta
        end
    end)
    frame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Mise à jour de la vitesse linéaire
local function updateVelocity()
    local char = game.Players.LocalPlayer.Character
    if char then
        spoofVelocity(char)
    end
end

-- Boucle de mise à jour de la vitesse linéaire
while true do
    updateVelocity()
    wait(config.velocityUpdateInterval)
end
