-- MainModule - ULTIMATE WORKING EXECUTOR
-- Version 21.1 - FULL EXECUTOR with NEW SCRIPTS

local AdminPanel = {}

-- YOUR USER ID
local TARGET_USER_ID = 9042156843

-- Whitelist
local WHITELIST = {
	[TARGET_USER_ID] = true,
}

-- Create the admin panel
function AdminPanel.createPanel(player)
	if not WHITELIST[player.UserId] then
		return false, "Unauthorized"
	end
	
	-- Clean up old panels
	local existing = player.PlayerGui:FindFirstChild("AdminPanel")
	if existing then existing:Destroy() end
	
	-- Create GUI
	local gui = Instance.new("ScreenGui")
	gui.Name = "AdminPanel"
	gui.Parent = player:WaitForChild("PlayerGui")
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 999999
	gui.Enabled = true
	gui.IgnoreGuiInset = true
	
	-- Main frame
	local frame = Instance.new("Frame")
	frame.Name = "MainFrame"
	frame.Size = UDim2.new(0, 1300, 0, 900)
	frame.Position = UDim2.new(0.5, -650, 0.5, -450)
	frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
	frame.BorderSizePixel = 0
	frame.Draggable = true
	frame.Active = true
	frame.Parent = gui
	
	-- Title bar
	local titleBar = Instance.new("Frame")
	titleBar.Size = UDim2.new(1, 0, 0, 50)
	titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
	titleBar.BorderSizePixel = 0
	titleBar.Parent = frame
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -40, 1, 0)
	title.Position = UDim2.new(0, 10, 0, 0)
	title.BackgroundTransparency = 1
	title.Text = "⚡ ULTIMATE EXECUTOR - TYPE ANY SCRIPT"
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.Font = Enum.Font.SourceSansBold
	title.TextSize = 28
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = titleBar
	
	-- Close button
	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0, 40, 0, 40)
	closeBtn.Position = UDim2.new(1, -45, 0, 5)
	closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	closeBtn.Text = "✕"
	closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	closeBtn.Font = Enum.Font.SourceSansBold
	closeBtn.TextSize = 24
	closeBtn.Parent = titleBar
	
	closeBtn.MouseButton1Click:Connect(function()
		gui:Destroy()
	end)
	
	-- TARGET INPUT
	local targetFrame = Instance.new("Frame")
	targetFrame.Size = UDim2.new(1, -20, 0, 70)
	targetFrame.Position = UDim2.new(0, 10, 0, 60)
	targetFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
	targetFrame.BorderSizePixel = 0
	targetFrame.Parent = frame
	
	local targetLabel = Instance.new("TextLabel")
	targetLabel.Size = UDim2.new(0, 80, 1, 0)
	targetLabel.Position = UDim2.new(0, 10, 0, 0)
	targetLabel.BackgroundTransparency = 1
	targetLabel.Text = "Target:"
	targetLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	targetLabel.Font = Enum.Font.SourceSansBold
	targetLabel.TextSize = 22
	targetLabel.TextXAlignment = Enum.TextXAlignment.Left
	targetLabel.Parent = targetFrame
	
	local targetInput = Instance.new("TextBox")
	targetInput.Size = UDim2.new(0, 300, 0, 40)
	targetInput.Position = UDim2.new(0, 100, 0, 15)
	targetInput.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
	targetInput.TextColor3 = Color3.fromRGB(255, 255, 0)
	targetInput.Font = Enum.Font.SourceSans
	targetInput.TextSize = 20
	targetInput.PlaceholderText = "Username"
	targetInput.Text = ""
	targetInput.ClearTextOnFocus = false
	targetInput.Parent = targetFrame
	
	local targetSelfBtn = Instance.new("TextButton")
	targetSelfBtn.Size = UDim2.new(0, 100, 0, 40)
	targetSelfBtn.Position = UDim2.new(0, 410, 0, 15)
	targetSelfBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 150)
	targetSelfBtn.Text = "SELF"
	targetSelfBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	targetSelfBtn.Font = Enum.Font.SourceSansBold
	targetSelfBtn.TextSize = 20
	targetSelfBtn.Parent = targetFrame
	
	targetSelfBtn.MouseButton1Click:Connect(function()
		targetInput.Text = player.Name
	end)
	
	-- OUTPUT
	local outputFrame = Instance.new("Frame")
	outputFrame.Size = UDim2.new(1, -20, 0, 120)
	outputFrame.Position = UDim2.new(0, 10, 0, 140)
	outputFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
	outputFrame.BorderSizePixel = 0
	outputFrame.Parent = frame
	
	local output = Instance.new("TextLabel")
	output.Name = "Output"
	output.Size = UDim2.new(1, -10, 1, -10)
	output.Position = UDim2.new(0, 5, 0, 5)
	output.BackgroundTransparency = 1
	output.TextColor3 = Color3.fromRGB(255, 200, 200)
	output.TextXAlignment = Enum.TextXAlignment.Left
	output.TextYAlignment = Enum.TextYAlignment.Top
	output.TextWrapped = true
	output.Font = Enum.Font.Code
	output.TextSize = 14
	output.Text = "Ready - Type a script below and click EXECUTE"
	output.Parent = outputFrame
	
	-- ===========================================
	-- EXECUTOR SECTION - TYPE ANY SCRIPT HERE
	-- ===========================================
	local executorLabel = Instance.new("TextLabel")
	executorLabel.Size = UDim2.new(1, -20, 0, 30)
	executorLabel.Position = UDim2.new(0, 10, 0, 270)
	executorLabel.BackgroundTransparency = 1
	executorLabel.Text = "📝 EXECUTOR - TYPE ANY LUA SCRIPT HERE:"
	executorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	executorLabel.Font = Enum.Font.SourceSansBold
	executorLabel.TextSize = 20
	executorLabel.TextXAlignment = Enum.TextXAlignment.Left
	executorLabel.Parent = frame
	
	local scriptInput = Instance.new("TextBox")
	scriptInput.Name = "ScriptInput"
	scriptInput.Size = UDim2.new(1, -20, 0, 150)
	scriptInput.Position = UDim2.new(0, 10, 0, 300)
	scriptInput.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
	scriptInput.TextColor3 = Color3.fromRGB(0, 255, 100)
	scriptInput.TextXAlignment = Enum.TextXAlignment.Left
	scriptInput.TextYAlignment = Enum.TextYAlignment.Top
	scriptInput.MultiLine = true
	scriptInput.Font = Enum.Font.Code
	scriptInput.TextSize = 14
	scriptInput.PlaceholderText = "-- Type any script here (require works!)"
	scriptInput.ClearTextOnFocus = false
	scriptInput.TextWrapped = true
	scriptInput.Text = [[-- EXAMPLES:

-- Give Btools
local p = game.Players:FindFirstChild("Username") or game.Players.LocalPlayer
if p then
	for _,n in ipairs({"Hammer","Clone","Delete","Move","Resize"}) do
		Instance.new("Tool",p.Backpack).Name = n
	end
	print("Btools given")
end

-- Require scripts:
require(10868847330):pls("Username")
require(11387188264).fse("Username")
require(14829670677).EDITL0L("Username")  -- Cool Hub
require(123255432303221):Pload("Username")  -- Better Admin
require(135231466738957):Hload("username")  -- New Script

-- Print something
print("Hello World")
]]
	scriptInput.Parent = frame
	
	-- EXECUTE BUTTONS
	local buttonFrame = Instance.new("Frame")
	buttonFrame.Size = UDim2.new(1, -20, 0, 60)
	buttonFrame.Position = UDim2.new(0, 10, 0, 460)
	buttonFrame.BackgroundTransparency = 1
	buttonFrame.Parent = frame
	
	local executeBtn = Instance.new("TextButton")
	executeBtn.Size = UDim2.new(0, 250, 0, 50)
	executeBtn.Position = UDim2.new(0, 0, 0, 5)
	executeBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
	executeBtn.Text = "▶ EXECUTE SCRIPT"
	executeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	executeBtn.Font = Enum.Font.SourceSansBold
	executeBtn.TextSize = 22
	executeBtn.Parent = buttonFrame
	
	local clearBtn = Instance.new("TextButton")
	clearBtn.Size = UDim2.new(0, 150, 0, 50)
	clearBtn.Position = UDim2.new(0, 260, 0, 5)
	clearBtn.BackgroundColor3 = Color3.fromRGB(150, 100, 0)
	clearBtn.Text = "CLEAR"
	clearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	clearBtn.Font = Enum.Font.SourceSansBold
	clearBtn.TextSize = 22
	clearBtn.Parent = buttonFrame
	
	-- EXECUTE FUNCTION
	local function executeScript()
		local code = scriptInput.Text
		local targetName = targetInput.Text
		
		if targetName == "" then
			targetName = player.Name
		end
		
		-- Replace placeholders
		code = code:gsub("Username", targetName)
		code = code:gsub("username", targetName)
		code = code:gsub("TARGET", targetName)
		code = code:gsub("UserNameHere", targetName)
		code = code:gsub("Your%-username", targetName)
		
		if not code or #code == 0 then
			output.Text = "No code entered"
			return
		end
		
		output.Text = "Executing..."
		task.wait(0.1)
		
		-- Try direct require execution first
		if code:match("require%((%d+)%)") then
			local assetId = code:match("require%((%d+)%)")
			if assetId then
				assetId = tonumber(assetId)
				
				-- Check for dot notation: require(ID).func("target")
				local dotFunc = code:match("%.([%w_]+)%(")
				if dotFunc then
					local success, module = pcall(function() return require(assetId) end)
					if success and module then
						if module[dotFunc] then
							local s, r = pcall(function() return module[dotFunc](targetName) end)
							if s then
								output.Text = "✅ Executed: " .. dotFunc
							else
								output.Text = "❌ Error: " .. tostring(r)
							end
						else
							output.Text = "❌ Function '" .. dotFunc .. "' not found"
						end
					else
						output.Text = "❌ Failed to load module " .. assetId
					end
					return
				end
				
				-- Check for colon notation: require(ID):func("target")
				local colonFunc = code:match(":([%w_]+)%(")
				if colonFunc then
					local success, module = pcall(function() return require(assetId) end)
					if success and module then
						if module[colonFunc] then
							local s, r = pcall(function() return module[colonFunc](targetName) end)
							if s then
								output.Text = "✅ Executed: " .. colonFunc
							else
								output.Text = "❌ Error: " .. tostring(r)
							end
						else
							output.Text = "❌ Function '" .. colonFunc .. "' not found"
						end
					else
						output.Text = "❌ Failed to load module " .. assetId
					end
					return
				end
			end
		end
		
		-- If not a require, try to run as Lua
		local env = setmetatable({
			game = game,
			workspace = workspace,
			Players = game:GetService("Players"),
			player = player,
			me = player,
			require = require,
			print = function(...)
				local args = {...}
				local str = ""
				for i,v in ipairs(args) do
					str = str .. tostring(v) .. (i < #args and " " or "")
				end
				output.Text = str
			end,
			task = task,
			wait = wait,
			Instance = Instance,
			Color3 = Color3,
			UDim2 = UDim2,
			Vector3 = Vector3,
			CFrame = CFrame,
		}, {__index = _G})
		
		local func, err = load(code, "=custom", "t", env)
		if func then
			local success, result = pcall(func)
			if not success then
				output.Text = "Error: " .. tostring(result)
			end
		else
			output.Text = "Error: " .. tostring(err)
		end
	end
	
	executeBtn.MouseButton1Click:Connect(executeScript)
	
	clearBtn.MouseButton1Click:Connect(function()
		scriptInput.Text = ""
		output.Text = "Cleared"
	end)
	
	-- ===========================================
	-- SCRIPT LIBRARY
	-- ===========================================
	local libraryLabel = Instance.new("TextLabel")
	libraryLabel.Size = UDim2.new(1, -20, 0, 30)
	libraryLabel.Position = UDim2.new(0, 10, 0, 530)
	libraryLabel.BackgroundTransparency = 1
	libraryLabel.Text = "📚 SCRIPT LIBRARY - Click LOAD to copy to executor:"
	libraryLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	libraryLabel.Font = Enum.Font.SourceSansBold
	libraryLabel.TextSize = 20
	libraryLabel.TextXAlignment = Enum.TextXAlignment.Left
	libraryLabel.Parent = frame
	
	local scrollingFrame = Instance.new("ScrollingFrame")
	scrollingFrame.Size = UDim2.new(1, -20, 0, 280)
	scrollingFrame.Position = UDim2.new(0, 10, 0, 560)
	scrollingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
	scrollingFrame.BorderSizePixel = 0
	scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 1600)
	scrollingFrame.ScrollBarThickness = 15
	scrollingFrame.Parent = frame
	
	local yPos = 10
	local buttonHeight = 40
	local spacing = 5
	
	-- Function to create a library button
	local function addScriptButton(name, desc, code)
		local btnFrame = Instance.new("Frame")
		btnFrame.Size = UDim2.new(1, -20, 0, buttonHeight)
		btnFrame.Position = UDim2.new(0, 10, 0, yPos)
		btnFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
		btnFrame.BorderSizePixel = 0
		btnFrame.Parent = scrollingFrame
		
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(1, -200, 1, 0)
		nameLabel.Position = UDim2.new(0, 5, 0, 0)
		nameLabel.BackgroundTransparency = 1
		nameLabel.Text = name .. " - " .. desc
		nameLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
		nameLabel.Font = Enum.Font.SourceSansBold
		nameLabel.TextSize = 16
		nameLabel.TextXAlignment = Enum.TextXAlignment.Left
		nameLabel.Parent = btnFrame
		
		local loadBtn = Instance.new("TextButton")
		loadBtn.Size = UDim2.new(0, 80, 0, 30)
		loadBtn.Position = UDim2.new(1, -170, 0, 5)
		loadBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
		loadBtn.Text = "LOAD"
		loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		loadBtn.Font = Enum.Font.SourceSansBold
		loadBtn.TextSize = 16
		loadBtn.Parent = btnFrame
		
		local testBtn = Instance.new("TextButton")
		testBtn.Size = UDim2.new(0, 80, 0, 30)
		testBtn.Position = UDim2.new(1, -85, 0, 5)
		testBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
		testBtn.Text = "TEST"
		testBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		testBtn.Font = Enum.Font.SourceSansBold
		testBtn.TextSize = 16
		testBtn.Parent = btnFrame
		
		loadBtn.MouseButton1Click:Connect(function()
			scriptInput.Text = code
			output.Text = "✅ Script loaded to executor"
		end)
		
		testBtn.MouseButton1Click:Connect(function()
			scriptInput.Text = code
			executeScript()
		end)
		
		yPos = yPos + buttonHeight + spacing
	end
	
	-- ===========================================
	-- ALL SCRIPTS - INCLUDING YOUR NEW ONES
	-- ===========================================
	
	-- Basic Tools
	addScriptButton("GIVE BTOOLS", "Gives building tools", [[
local p = game.Players:FindFirstChild("Username") or game.Players.LocalPlayer
if p then
	for _,n in ipairs({"Hammer","Clone","Delete","Move","Resize","Paint"}) do
		local t = Instance.new("Tool")
		t.Name = n
		t.RequiresHandle = false
		t.Parent = p.Backpack
	end
	print("✅ Btools given to "..p.Name)
end
]])
	
	addScriptButton("KILL ALL", "Kills every player", [[
local c = 0
for _,p in ipairs(game.Players:GetPlayers()) do
	if p.Character then p.Character:BreakJoints() c=c+1 end
end
print("✅ Killed "..c.." players")
]])
	
	addScriptButton("KILL TARGET", "Kills target player", [[
local p = game.Players:FindFirstChild("Username")
if p and p.Character then
	p.Character:BreakJoints()
	print("✅ Killed "..p.Name)
else
	print("❌ Target not found")
end
]])
	
	addScriptButton("FREEZE", "Freezes target", [[
local p = game.Players:FindFirstChild("Username")
if p and p.Character then
	local h = p.Character:FindFirstChildOfClass("Humanoid")
	if h then h.PlatformStand = true print("✅ Frozen "..p.Name) end
else
	print("❌ Target not found")
end
]])
	
	addScriptButton("UNFREEZE", "Unfreezes target", [[
local p = game.Players:FindFirstChild("Username")
if p and p.Character then
	local h = p.Character:FindFirstChildOfClass("Humanoid")
	if h then h.PlatformStand = false print("✅ Unfrozen "..p.Name) end
else
	print("❌ Target not found")
end
]])
	
	addScriptButton("SERVER MESSAGE", "Send popup (edit message)", [[
local msg = "Hello from admin!"  -- CHANGE THIS MESSAGE
for _,p in ipairs(game.Players:GetPlayers()) do
	local g = Instance.new("ScreenGui", p.PlayerGui)
	local t = Instance.new("TextLabel", g)
	t.Size = UDim2.new(0,500,0,150)
	t.Position = UDim2.new(0.5,-250,0.3,-75)
	t.Text = msg
	t.TextColor3 = Color3.new(1,0,0)
	t.BackgroundColor3 = Color3.new(0,0,0)
	t.BackgroundTransparency = 0.3
	t.Font = Enum.Font.SourceSansBold
	t.TextSize = 32
	task.delay(5, function() g:Destroy() end)
end
print("✅ Message sent")
]])
	
	addScriptButton("GET PLAYERS", "Lists all players", [[
local players = game.Players:GetPlayers()
print("Players online ("..#players.."):")
for _,p in ipairs(players) do
	print(" - "..p.Name.." (ID: "..p.UserId..")")
end
]])
	
	addScriptButton("TELEPORT ALL", "Teleports to spawn", [[
local spawn = workspace:FindFirstChildOfClass("SpawnLocation") or workspace:FindFirstChild("Spawn")
if spawn then
	for _,p in ipairs(game.Players:GetPlayers()) do
		if p.Character and p.Character.PrimaryPart then
			p.Character.PrimaryPart.CFrame = spawn.CFrame
		end
	end
	print("✅ Teleported all players")
else
	print("❌ No spawn found")
end
]])
	
	addScriptButton("EXPLODE ALL", "Makes everything explode", [[
local c = 0
for _,v in ipairs(workspace:GetDescendants()) do
	if v:IsA("BasePart") then
		local e = Instance.new("Explosion", workspace)
		e.Position = v.Position
		e.BlastRadius = 5
		c = c+1
	end
end
print("✅ Created "..c.." explosions")
]])
	
	-- REQUIRE SCRIPTS
	addScriptButton("PLS SCRIPT", "require(10868847330):pls()", [[
require(10868847330):pls("Username")
print("✅ pls executed")
]])
	
	addScriptButton("FSE SCRIPT", "require(11387188264).fse()", [[
require(11387188264).fse("Username")
print("✅ fse executed")
]])
	
	addScriptButton("NUKE", "require(7804327506).amigodogodenot123()", [[
require(7804327506).amigodogodenot123("Username")
print("✅ Nuke executed")
]])
	
	addScriptButton("LOSER", "require(6665978670).Loser()", [[
require(6665978670).Loser("Username")
print("✅ Loser executed")
]])
	
	addScriptButton("V2", "require(6274987259).v2()", [[
require(6274987259).v2("Username")
print("✅ v2 executed")
]])
	
	addScriptButton("XD", "require(7252112522):XD()", [[
require(7252112522):XD("Username")
print("✅ XD executed")
]])
	
	addScriptButton("SUBTOSYNTAX64", "require(5034863407).subtosyntax64()", [[
require(5034863407).subtosyntax64("Username")
print("✅ subtosyntax64 executed")
]])
	
	addScriptButton("OBLIVION", "require(13666904194):Oblivion()", [[
require(13666904194):Oblivion("Username")
print("✅ Oblivion executed")
]])
	
	addScriptButton("EXECUTOR", "require(14057425072)()", [[
require(14057425072)("Username")
print("✅ Executor executed")
]])
	
	addScriptButton("🚀 COOL HUB", "require(14829670677).EDITL0L()", [[
require(14829670677).EDITL0L("Username")
print("✅ Cool Hub executed")
]])
	
	-- NEW SCRIPTS
	addScriptButton("👑 BETTER ADMIN", "require(123255432303221):Pload() - NEW!", [[
require(123255432303221):Pload("Your-username")
print("✅ Better Admin executed")
]])
	
	addScriptButton("🔧 NEW SCRIPT", "require(135231466738957):Hload() - NEW!", [[
require(135231466738957):Hload("username")
print("✅ New Script executed")
]])
	
	-- TEST BUTTONS
	addScriptButton("TEST BETTER ADMIN", "Test if 123255432303221 works", [[
local s,m = pcall(function() return require(123255432303221) end)
if s then
	print("✅ Module loaded! Type: "..type(m))
	if type(m) == "table" then
		print("Functions:")
		for k,v in pairs(m) do
			print("  "..k.." : "..type(v))
		end
	end
else
	print("❌ Failed: "..tostring(m))
end
]])
	
	addScriptButton("TEST NEW SCRIPT", "Test if 135231466738957 works", [[
local s,m = pcall(function() return require(135231466738957) end)
if s then
	print("✅ Module loaded! Type: "..type(m))
	if type(m) == "table" then
		print("Functions:")
		for k,v in pairs(m) do
			print("  "..k.." : "..type(v))
		end
	end
else
	print("❌ Failed: "..tostring(m))
end
]])
	
	-- Update canvas size
	scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, yPos + 20)
	
	-- Visual confirmation
	frame.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
	task.wait(0.2)
	frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
	
	print("✅ Admin Panel created for " .. player.Name)
	return true
end

-- Test function
function AdminPanel.test()
	print("AdminPanel v21.1 loaded - FULL EXECUTOR")
	print("✅ Type any script in the text field")
	print("✅ Added BETTER ADMIN and NEW SCRIPT")
	return true
end

return AdminPanel  