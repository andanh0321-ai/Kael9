local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
local ToggleBtn = Instance.new("TextButton", ScreenGui)

ToggleBtn.Size = UDim2.new(0, 150, 0, 50)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
ToggleBtn.Text = "Kill Aura: OFF"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)

local active = false
local range = 100

ToggleBtn.MouseButton1Click:Connect(function()
	active = not active
	ToggleBtn.Text = active and "Kill Aura: ON" or "Kill Aura: OFF"
	ToggleBtn.BackgroundColor3 = active and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
end)

RunService.Heartbeat:Connect(function()
	if not active or not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
	
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("Humanoid") and obj.Health > 0 then
			local model = obj.Parent
			if model:IsA("Model") and model ~= LocalPlayer.Character then
				if not Players:GetPlayerFromCharacter(model) then
					local rootPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
					
					if rootPart then
						local dist = (LocalPlayer.Character.HumanoidRootPart.Position - rootPart.Position).Magnitude
						if dist <= range then
							obj.Health = 0
							obj:ChangeState(Enum.HumanoidStateType.Dead)
							
							for _, part in pairs(model:GetChildren()) do
								if part:IsA("BasePart") then
									part.CanCollide = false
									part.CanTouch = false
									part:BreakJoints()
								end
							end
							
							if rootPart:IsA("BasePart") then
								rootPart.Velocity = Vector3.new(0, -100, 0)
							end
						end
					end
				end
			end
		end
	end
end)