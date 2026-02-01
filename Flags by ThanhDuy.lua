--// ThanhDuy FPS Boost FLAGS
--// Client Side - All Games

if not game:IsLoaded() then game.Loaded:Wait() end
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Thông báo
pcall(function()
	game.StarterGui:SetCore("SendNotification", {
		Title = "ThanhDuy Flags",
		Text = "Following TikTok ThanhDuy đẳng cấp",
		Duration = 4
	})
end)

-- FLAGS
local FLAGS = {
	RemoveParticles = true,
	RemoveTrails = true,
	RemoveBeams = true,
	RemoveDecals = true,
	DisableShadows = true,
	LowGraphics = true,
	AutoClean = true
}

-- Lighting FPS boost
if FLAGS.LowGraphics then
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 9e9
	Lighting.Brightness = 1
	Lighting.ExposureCompensation = 0
end

-- Xoá hiệu ứng nặng
local function CleanObject(obj)
	if FLAGS.RemoveParticles and obj:IsA("ParticleEmitter") then
		obj.Enabled = false
	end
	if FLAGS.RemoveTrails and obj:IsA("Trail") then
		obj.Enabled = false
	end
	if FLAGS.RemoveBeams and obj:IsA("Beam") then
		obj.Enabled = false
	end
	if FLAGS.RemoveDecals and (obj:IsA("Decal") or obj:IsA("Texture")) then
		obj:Destroy()
	end
end

-- Quét toàn map
for _,v in pairs(game:GetDescendants()) do
	pcall(function()
		CleanObject(v)
	end)
end

-- Tự động xoá hiệu ứng mới sinh
if FLAGS.AutoClean then
	game.DescendantAdded:Connect(function(v)
		task.wait()
		pcall(function()
			CleanObject(v)
		end)
	end)
end

-- Nhân vật
local function OnCharacter(char)
	for _,v in pairs(char:GetDescendants()) do
		pcall(function()
			CleanObject(v)
		end)
	end
end

if LocalPlayer.Character then
	OnCharacter(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(OnCharacter)

-- Ưu tiên FPS
RunService:Set3dRenderingEnabled(true)
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01