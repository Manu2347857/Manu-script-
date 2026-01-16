-- ADMIN / DEV TOOL (SOLO TU JUEGO)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera

--------------------------------------------------
-- CONFIG
--------------------------------------------------
local FLY_SPEED = 60
local ADMIN_ONLY = false -- pon true si quieres restringir

--------------------------------------------------
-- LOCAL PLAYER
--------------------------------------------------
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local hrp = character:WaitForChild("HumanoidRootPart")

--------------------------------------------------
-- FLY
--------------------------------------------------
local flying = false
local bv, bg

function Fly()
	flying = not flying

	if flying then
		bv = Instance.new("BodyVelocity", hrp)
		bg = Instance.new("BodyGyro", hrp)

		bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		bg.MaxTorque = Vector3.new(9e9,9e9,9e9)

		RunService.RenderStepped:Connect(function()
			if flying then
				bv.Velocity = camera.CFrame.LookVector * FLY_SPEED
				bg.CFrame = camera.CFrame
			end
		end)
	else
		if bv then bv:Destroy() end
		if bg then bg:Destroy() end
	end
end

--------------------------------------------------
-- NOCLIP
--------------------------------------------------
local noclip = false

function NoClip()
	noclip = not noclip
	RunService.Stepped:Connect(function()
		if noclip then
			for _,v in pairs(character:GetDescendants()) do
				if v:IsA("BasePart") then
					v.CanCollide = false
				end
			end
		end
	end)
end

--------------------------------------------------
-- TELEPORT TO PLAYER
--------------------------------------------------
function TeleportToPlayer(name)
	for _,plr in pairs(Players:GetPlayers()) do
		if string.lower(plr.Name) == string.lower(name) then
			if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
				hrp.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)
			end
		end
	end
end

--------------------------------------------------
-- ESP PLAYER (DEBUG)
--------------------------------------------------
function CreateESP(target)
	if target.Character and not target.Character:FindFirstChild("ESP") then
		local box = Instance.new("BoxHandleAdornment")
		box.Name = "ESP"
		box.Size = Vector3.new(4,6,4)
		box.Adornee = target.Character
		box.Color3 = Color3.fromRGB(255,0,0)
		box.Transparency = 0.5
		box.AlwaysOnTop = true
		box.Parent = target.Character
	end
end

for _,plr in pairs(Players:GetPlayers()) do
	if plr ~= player then
		CreateESP(plr)
	end
end

--------------------------------------------------
-- AIM ASSIST (NPC / TARGETS)
--------------------------------------------------
function AimAssist(target)
	if target and target:FindFirstChild("Head") then
		camera.CFrame = CFrame.new(camera.CFrame.Position, target.Head.Position)
	end
end

--------------------------------------------------
-- AUTO INTERACT (LEGAL)
--------------------------------------------------
function AutoInteract(prompt)
	if prompt:IsA("ProximityPrompt") then
		fireproximityprompt(prompt)
	end
end

--------------------------------------------------
-- CONTROLES
--------------------------------------------------
UIS.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.F then
		Fly()
	elseif input.KeyCode == Enum.KeyCode.N then
		NoClip()
	end
end)

print("ADMIN TOOL CARGADA")
print("F = Fly | N = Noclip")
print("Teleport: TeleportToPlayer('Joshua2018Lc')")
