--=====================================================================
--  NORMALNIY HUB  V2  ·  classic 2006 console
--  Надёжная сборка: рабочие кнопки, свои декали на разделах, смайлы на скриптах.
--
--  ⬇ ВСТАВЬ RAW-ССЫЛКУ НА ЭТОТ ФАЙЛ (для автозапуска после перезахода)
local HUB_URL = ""
--=====================================================================

local BRAND       = "NORMALNIY HUB"
local VERSION     = "V2"
local CLOSE_IMAGE = "rbxassetid://5198838756"
local SMILEY      = "rbxasset://textures/face.png"

local NAV_DECAL = {
	hub  = "rbxassetid://122705988048265",
	my   = "rbxassetid://101594405332988",
	auto = "rbxassetid://106941087702129",
	srv  = "rbxassetid://9692125179",
	cfg  = "rbxassetid://96541224",
}

local CLASSIC = {
	face  = SMILEY,
	sky   = "rbxasset://textures/sky/sky512_ft.tex",
	skyUp = "rbxasset://textures/sky/sky512_up.tex",
	spark = "rbxasset://textures/particles/sparkles_main.dds",
	fire  = "rbxasset://textures/particles/fire_main.dds",
	smoke = "rbxasset://textures/particles/smoke_main.dds",
	water = "rbxasset://textures/water/normal_01.dds",
}

--=========================== ОДНО ОКНО ===============================
do
	local okEnv, env = pcall(function()
		if typeof(getgenv) == "function" then
			return getgenv()
		end
		return shared
	end)
	if not okEnv or type(env) ~= "table" then
		env = _G
	end

	local function isHub(obj)
		if not obj:IsA("ScreenGui") then
			return false
		end
		if obj:FindFirstChild("NH_V2_MARK") then
			return true
		end
		local n = string.lower(obj.Name)
		if string.sub(n, 1, 9) ~= "normalniy" then
			return false
		end
		if n:find("hub") or n:find("exe") or n:find("_v") or n:find("error") then
			return true
		end
		return false
	end

	local function parents()
		local list = {}
		pcall(function()
			if typeof(gethui) == "function" then
				local h = gethui()
				if typeof(h) == "Instance" then
					table.insert(list, h)
				end
			end
		end)
		pcall(function()
			table.insert(list, game:GetService("CoreGui"))
		end)
		pcall(function()
			local lp = game:GetService("Players").LocalPlayer
			local pg = lp and lp:FindFirstChildOfClass("PlayerGui")
			if pg then
				table.insert(list, pg)
			end
		end)
		return list
	end

	local function collect()
		local found, seen = {}, {}
		for _, p in ipairs(parents()) do
			local ok, kids = pcall(function()
				return p:GetChildren()
			end)
			if ok and kids then
				for _, o in ipairs(kids) do
					if not seen[o] and isHub(o) then
						seen[o] = true
						table.insert(found, o)
					end
				end
			end
		end
		return found
	end

	local existing = collect()
	local hasV2 = false
	for _, o in ipairs(existing) do
		if o:FindFirstChild("NH_V2_MARK") then
			hasV2 = true
		end
	end

	if hasV2 and (os.time() - (env.__NH_LAST_START or 0)) <= 4 then
		return
	end
	env.__NH_LAST_START = os.time()

	for _, o in ipairs(existing) do
		pcall(function()
			o:Destroy()
		end)
	end

	if env.__NH_CONNS then
		for _, c in ipairs(env.__NH_CONNS) do
			pcall(function()
				c:Disconnect()
			end)
		end
	end
	env.__NH_CONNS = {}

	for _, p in ipairs(parents()) do
		local ok, c = pcall(function()
			return p.ChildAdded:Connect(function(child)
				if isHub(child) and not child:FindFirstChild("NH_V2_MARK") then
					task.defer(function()
						pcall(function()
							child:Destroy()
						end)
					end)
				end
			end)
		end)
		if ok and c then
			table.insert(env.__NH_CONNS, c)
		end
	end
end

--=========================== СЕРВИСЫ =================================
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local GuiService       = game:GetService("GuiService")
local SoundService     = game:GetService("SoundService")
local ContentProvider  = game:GetService("ContentProvider")
local TeleportService  = game:GetService("TeleportService")
local VirtualUser      = game:GetService("VirtualUser")
local Lighting         = game:GetService("Lighting")
local CoreGui          = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local PLACE_ID    = tostring(game.PlaceId)

local genv = _G
pcall(function()
	if typeof(getgenv) == "function" then
		genv = getgenv()
	end
end)

if genv.__NormalniyHub and genv.__NormalniyHub.Destroy then
	pcall(genv.__NormalniyHub.Destroy)
	genv.__NormalniyHub = nil
end

--=========================== ПАЛИТРА =================================
local C = {
	void    = Color3.fromRGB(7, 9, 8),
	bg      = Color3.fromRGB(12, 15, 14),
	surface = Color3.fromRGB(19, 24, 22),
	raised  = Color3.fromRGB(26, 33, 30),
	hover   = Color3.fromRGB(35, 45, 41),
	line    = Color3.fromRGB(55, 70, 64),
	text    = Color3.fromRGB(238, 245, 241),
	dim     = Color3.fromRGB(152, 168, 160),
	faint   = Color3.fromRGB(110, 126, 118),
	ok      = Color3.fromRGB(0, 255, 120),
	warn    = Color3.fromRGB(255, 200, 0),
	bad     = Color3.fromRGB(255, 70, 70),
	info    = Color3.fromRGB(0, 160, 255),
	magenta = Color3.fromRGB(255, 84, 190),
	violet  = Color3.fromRGB(170, 80, 255),
}

--=========================== СКРИПТЫ =================================
local SCRIPTS_DATA = {
	{Name = "Bot Script",           Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/bosa.lua"},
	{Name = "Infinity Yield",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"},
	{Name = "Rostickk Hub",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/SHEDEVR.lua"},
	{Name = "NormalniyMM2",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/V5.lua"},
	{Name = "Teleport (TAB)",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Teleport.lua"},
	{Name = "Dex Explorer",         Tag = "Утилиты", Url = "https://raw.githubusercontent.com/peyton2465/Dex/master/out.lua"},
	{Name = "Калл Ростислава",      Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/RostickkBS_Menu.lua"},
	{Name = "Ultimate Fling GUI",   Tag = "Утилиты", Url = "https://raw.githubusercontent.com/sypcerr/scripts/refs/heads/main/UFGUI"},
	{Name = "Полигон для скриптов", Tag = "Тест",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Poligonterstov.lua"},
	{Name = "Анимации",             Tag = "Визуал",  Url = "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"},
	{Name = "Прицел",               Tag = "Визуал",  Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Pricel.lua"},
	{Name = "Legends of speed",     Tag = "Читы",  Url = "https://pastefy.app/IzSlcopX/raw"},
	{Name = "Admin panel",          Tag = "Читы",  Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/menu.lua"},
	{Name = "Копирование Игрока",          Tag = "Утилиты",  Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/copying.lua"},	
}
local CATEGORIES = {"Все", "Читы", "Утилиты", "Визуал", "Тест"}

--=========================== УТИЛИТЫ =================================
local function trim(s)
	local str = tostring(s or "")
	str = str:gsub("^%s+", "")
	str = str:gsub("%s+$", "")
	return str
end

local function hostOf(u)
	return tostring(u):match("^https?://([^/]+)") or "ссылка"
end

local orderCounters = setmetatable({}, {__mode = "k"})

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do
		pcall(function()
			o[k] = v
		end)
	end
	if parent then
		local lay = parent:FindFirstChildOfClass("UIListLayout") or parent:FindFirstChildOfClass("UIGridLayout")
		if lay and o:IsA("GuiObject") then
			orderCounters[parent] = (orderCounters[parent] or 0) + 1
			o.LayoutOrder = orderCounters[parent]
		end
		o.Parent = parent
	end
	return o
end

local function corner(o, r)
	return new("UICorner", {CornerRadius = UDim.new(0, r or 10)}, o)
end

--=========================== КОНФИГ ==================================
local FOLDER = "NormalniyHub"
local FILE   = FOLDER .. "/config.json"
local canSave = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"

local function makeSlot(src, on, alpha, mode, tint, rot, size)
	return {Src = src, On = on, Alpha = alpha, Mode = mode, Tint = tint, Rot = rot, Size = size}
end

local DEFAULTS = {
	Version = VERSION,
	Theme = {R = 0, G = 255, B = 120},
	Rainbow = false,
	RainbowSpeed = 6,
	SidebarWide = true,
	IconStyle = "classic",
	Art = {
		hero  = makeSlot(CLASSIC.sky, true, 0.55, "crop", false, 0, 240),
		bg    = makeSlot("proc:studs", true, 0.16, "tile", true, 0, 46),
		logo  = makeSlot(CLASSIC.face, true, 1.0, "fit", false, 0, 24),
		cards = makeSlot("proc:studs", true, 0.10, "tile", true, 0, 40),
		Aurora = true,
		Grain = true,
		Glow = 0.88,
		Vignette = 0.80,
		Gallery = {},
	},
	Window = {W = 580, H = 660, Scale = 1, Corner = 16, Transparency = 0.04, Blur = false, Lock = false},
	Dense = false,
	Position = {XS = 0.5, XO = -290, YS = 0.5, YO = -330},
	Animations = true,
	AnimSpeed = 1,
	NeonPulse = true,
	Sounds = true,
	Volume = 0.35,
	Notifications = true,
	NotifyTime = 3,
	AntiAFK = true,
	StartMode = "open",
	SavePosition = true,
	ToggleKey = "F1",
	SortMode = "manual",
	AutoInjectEnabled = true,
	AutoInject = {},
	AutoRun = {},
	QueueOnTeleport = true,
	HubUrl = "",
	AutoRejoin = true,
	RejoinDelay = 0,
	RejoinTries = 8,
	RejoinAnyServer = true,
	RejoinFallbackAfter = 2,
	SavedJobId = "",
	Presets = {},
	MyScripts = {},
}

local function deepCopy(t)
	if type(t) ~= "table" then
		return t
	end
	local r = {}
	for k, v in pairs(t) do
		r[k] = deepCopy(v)
	end
	return r
end

local function applySaved(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" then
			dst[k] = deepCopy(v)
		else
			dst[k] = v
		end
	end
end

local cfg = deepCopy(DEFAULTS)

if canSave then
	pcall(function()
		if not isfile(FILE) then
			return
		end
		local data = HttpService:JSONDecode(readfile(FILE))
		if type(data) ~= "table" then
			return
		end
		if type(data.Window) ~= "table" then
			local w = deepCopy(DEFAULTS.Window)
			if type(data.UIScale) == "number" then
				w.Scale = data.UIScale
			end
			if type(data.BgTransparency) == "number" then
				w.Transparency = data.BgTransparency
			end
			data.Window = w
		end
		data.UIScale = nil
		data.BgTransparency = nil
		data.StartHidden = nil
		data.Decal = nil
		applySaved(cfg, data)
	end)
end

cfg.Version = VERSION

local function fillDefaults(key)
	if type(cfg[key]) ~= "table" then
		cfg[key] = deepCopy(DEFAULTS[key])
	end
	for k, v in pairs(DEFAULTS[key]) do
		if cfg[key][k] == nil then
			cfg[key][k] = deepCopy(v)
		end
	end
end

fillDefaults("Window")
fillDefaults("Theme")
fillDefaults("Position")
fillDefaults("Art")

for _, s in ipairs({"hero", "bg", "logo", "cards"}) do
	if type(cfg.Art[s]) ~= "table" then
		cfg.Art[s] = deepCopy(DEFAULTS.Art[s])
	end
	for k, v in pairs(DEFAULTS.Art[s]) do
		if cfg.Art[s][k] == nil then
			cfg.Art[s][k] = v
		end
	end
end

for _, k in ipairs({"MyScripts", "AutoInject", "AutoRun", "Presets"}) do
	if type(cfg[k]) ~= "table" then
		cfg[k] = {}
	end
end
if type(cfg.Art.Gallery) ~= "table" then
	cfg.Art.Gallery = {}
end

cfg.Window.Transparency = math.clamp(tonumber(cfg.Window.Transparency) or 0.04, 0, 0.4)
cfg.Window.Scale        = math.clamp(tonumber(cfg.Window.Scale) or 1, 0.7, 1.6)
cfg.AnimSpeed           = math.clamp(tonumber(cfg.AnimSpeed) or 1, 0.5, 2.5)
cfg.Volume              = math.clamp(tonumber(cfg.Volume) or 0.35, 0, 1)
cfg.RejoinDelay         = math.clamp(tonumber(cfg.RejoinDelay) or 0, 0, 10)
cfg.RejoinTries         = math.clamp(math.floor(tonumber(cfg.RejoinTries) or 8), 1, 15)
cfg.RejoinFallbackAfter = math.clamp(math.floor(tonumber(cfg.RejoinFallbackAfter) or 2), 1, 6)

local Hub = {}

local function saveNow()
	if not canSave then
		if Hub.onSave then
			Hub.onSave(false)
		end
		return false
	end
	pcall(function()
		if typeof(makefolder) == "function" then
			if typeof(isfolder) ~= "function" or not isfolder(FOLDER) then
				makefolder(FOLDER)
			end
		end
	end)
	local ok = pcall(function()
		writefile(FILE, HttpService:JSONEncode(cfg))
	end)
	if Hub.onSave then
		Hub.onSave(ok)
	end
	return ok
end

local saveQueued = false
local function save()
	if not canSave or saveQueued then
		return
	end
	saveQueued = true
	task.delay(0.4, function()
		saveQueued = false
		saveNow()
	end)
end

local function tw(o, t, props)
	if not o or not o.Parent then
		return
	end
	if not cfg.Animations then
		for k, v in pairs(props) do
			pcall(function()
				o[k] = v
			end)
		end
		return
	end
	pcall(function()
		local info = TweenInfo.new(math.max(0.01, t / cfg.AnimSpeed), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		TweenService:Create(o, info, props):Play()
	end)
end

local function notify(t, b, d, a, f)
	if Hub.notify then
		Hub.notify(t, b, d, a, f)
	end
end

local function play(n)
	if Hub.play then
		Hub.play(n)
	end
end

local function hubUrl()
	local u = trim(HUB_URL)
	if u == "" then
		u = trim(cfg.HubUrl or "")
	end
	return u
end

local function loaderCode()
	local u = hubUrl()
	if u == "" then
		return nil
	end
	return string.format('loadstring(game:HttpGet("%s"))() -- NORMALNIY HUB V2', u)
end

local function setupQueue()
	if not cfg.QueueOnTeleport then
		return
	end
	local code = loaderCode()
	if not code then
		return
	end
	local q = queue_on_teleport
	if not q and syn then
		q = syn.queue_on_teleport
	end
	if typeof(q) == "function" then
		pcall(q, code)
	end
end

local function execUrl(url, label, onState)
	url = trim(url)

	local function fail(m)
		notify("Не запустилось", m, 5)
		play("bad")
		if onState then
			onState("error")
		end
	end

	if url == "" then
		fail("Пустая ссылка — вставь URL скрипта")
		return
	end
	if not url:match("^https?://") then
		fail("Адрес должен начинаться с http:// или https://")
		return
	end
	if typeof(loadstring) ~= "function" then
		fail("Экзекутор не поддерживает loadstring")
		return
	end

	if onState then
		onState("loading")
	end

	task.spawn(function()
		local ok, src = pcall(function()
			return game:HttpGet(url)
		end)
		if not ok or type(src) ~= "string" or #src < 3 then
			fail(tostring(src):sub(1, 110))
			return
		end
		local fn, err = loadstring(src)
		if not fn then
			fail(tostring(err):sub(1, 110))
			return
		end
		local ok2, err2 = pcall(fn)
		if ok2 then
			notify("Запущено", label or "скрипт", math.max(2, cfg.NotifyTime))
			play("ok")
			if onState then
				onState("ok")
			end
		else
			fail(tostring(err2):sub(1, 110))
		end
	end)
end

local function runAutoInject()
	if not cfg.AutoInjectEnabled then
		return
	end
	for _, e in ipairs(cfg.AutoInject) do
		local pid = tostring(e.PlaceId)
		if e.Enabled and (pid == PLACE_ID or pid == "*") then
			execUrl(e.Url, "Автоинжект [" .. pid .. "]")
			task.wait(0.35)
		end
	end
	for _, u in ipairs(cfg.AutoRun) do
		execUrl(u, "Автозапуск")
		task.wait(0.35)
	end
end

--=========================== КОНСОЛЬ =================================
local function createHub()
	local connections = {}
	local alive = true
	local errorLog = {}

	local function conn(sig, fn)
		local ok, c = pcall(function()
			return sig:Connect(fn)
		end)
		if ok and c then
			table.insert(connections, c)
		end
	end

	local function logError(where, err)
		table.insert(errorLog, os.date("%H:%M") .. " • " .. where .. ": " .. tostring(err))
		if #errorLog > 40 then
			table.remove(errorLog, 1)
		end
	end

	-- ---------- тема ----------
	local theme = Color3.fromRGB(cfg.Theme.R, cfg.Theme.G, cfg.Theme.B)
	local bindings = {}
	local refreshers = {}
	local accentTexts = {}
	local gradients = {}
	local densityRows = {}
	local pageLayouts = {}
	local windowRefreshers = {}
	local applyArt
	local applyIconStyle
	local rebuildMy

	local function contrast(c)
		local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
		if lum > 0.58 then
			return Color3.fromRGB(7, 12, 9)
		end
		return Color3.new(1, 1, 1)
	end

	local function accent2(c)
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + 0.16) % 1, math.clamp(s * 0.8 + 0.2, 0, 1), math.clamp(v * 0.9 + 0.1, 0, 1))
	end

	local function setTheme(c)
		theme = c
		for i = #bindings, 1, -1 do
			local b = bindings[i]
			if b[1] and b[1].Parent then
				pcall(function()
					b[1][b[2]] = c
				end)
			else
				table.remove(bindings, i)
			end
		end
		for i = #accentTexts, 1, -1 do
			local o = accentTexts[i]
			if o.Parent then
				o.TextColor3 = contrast(c)
			else
				table.remove(accentTexts, i)
			end
		end
		for i = #gradients, 1, -1 do
			local g = gradients[i]
			if g.Parent then
				g.Color = ColorSequence.new(c, accent2(c))
			else
				table.remove(gradients, i)
			end
		end
		for i = #refreshers, 1, -1 do
			local r = refreshers[i]
			if typeof(r[1]) == "Instance" and r[1].Parent then
				local ok, err = pcall(r[2])
				if not ok then
					logError("refresh", err)
					table.remove(refreshers, i)
				end
			else
				table.remove(refreshers, i)
			end
		end
		if applyArt then
			pcall(applyArt)
		end
	end

	local function bindTheme(o, prop)
		table.insert(bindings, {o, prop})
		pcall(function()
			o[prop] = theme
		end)
	end

	local function bindGradient(g)
		table.insert(gradients, g)
		g.Color = ColorSequence.new(theme, accent2(theme))
	end

	-- ---------- окно ----------
	local guiParent = CoreGui
	pcall(function()
		if typeof(gethui) == "function" then
			guiParent = gethui()
		end
	end)

	local sg = new("ScreenGui", {
		Name = "NormalniyHub_V2",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 9999,
	})
	new("StringValue", {Name = "NH_V2_MARK", Value = VERSION}, sg)

	local placed = pcall(function()
		sg.Parent = guiParent
	end)
	if not placed or not sg.Parent then
		sg.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local inset = GuiService:GetGuiInset()

	local function inputXY(i)
		if i.UserInputType == Enum.UserInputType.Touch then
			return Vector2.new(i.Position.X, i.Position.Y) + inset
		end
		local m = UserInputService:GetMouseLocation()
		return Vector2.new(m.X, m.Y) + inset
	end

	local function viewport()
		local cam = workspace.CurrentCamera
		if cam then
			return cam.ViewportSize
		end
		return Vector2.new(1280, 720)
	end

	local probeCache = {}
	local function probeImage(src, cb)
		if probeCache[src] ~= nil then
			cb(probeCache[src])
			return
		end
		task.spawn(function()
			local img = new("ImageLabel", {
				Image = src,
				Size = UDim2.new(0, 2, 0, 2),
				BackgroundTransparency = 1,
				Visible = false,
			}, sg)
			local ok = pcall(function()
				ContentProvider:PreloadAsync({img})
			end)
			local status
			pcall(function()
				status = ContentProvider:GetAssetFetchStatus(src)
			end)
			pcall(function()
				img:Destroy()
			end)
			local good = ok
			if typeof(status) == "EnumItem" and status.Name == "Failure" then
				good = false
			end
			probeCache[src] = good
			if alive then
				cb(good)
			end
		end)
	end

	local frame = new("Frame", {
		Name = "MainFrame",
		Size = UDim2.new(0, cfg.Window.W, 0, cfg.Window.H),
		Position = UDim2.new(cfg.Position.XS, cfg.Position.XO, cfg.Position.YS, cfg.Position.YO),
		BackgroundColor3 = C.bg,
		BackgroundTransparency = cfg.Window.Transparency,
		ClipsDescendants = true,
		BorderSizePixel = 0,
		Active = true,
		ZIndex = 2,
	}, sg)
	local frameCorner = corner(frame, cfg.Window.Corner)
	local mainStroke = new("UIStroke", {Thickness = 1.6, Transparency = 0.3}, frame)
	bindTheme(mainStroke, "Color")
	local uiScale = new("UIScale", {Scale = cfg.Window.Scale}, frame)

	-- ---------- фон ----------
	local art = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1}, frame)

	local auroraA = new("Frame", {
		Size = UDim2.new(1.7, 0, 1.05, 0),
		Position = UDim2.new(-0.35, 0, -0.16, 0),
		Rotation = 12,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
	}, art)
	corner(auroraA, 70)
	bindGradient(new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.12),
			NumberSequenceKeypoint.new(1, 0.96),
		}),
	}, auroraA))

	local auroraB = new("Frame", {
		Size = UDim2.new(1.5, 0, 0.85, 0),
		Position = UDim2.new(-0.25, 0, 0.42, 0),
		Rotation = -9,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.95,
		BorderSizePixel = 0,
	}, art)
	corner(auroraB, 70)
	bindGradient(new("UIGradient", {
		Rotation = 180,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.18),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, auroraB))

	local bgHost = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true}, art)
	local bgImg = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Tile}, bgHost)

	local topGlow = new("Frame", {
		Size = UDim2.new(1, 0, 0, 160),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = cfg.Art.Glow,
		BorderSizePixel = 0,
	}, art)
	local glowCorner = corner(topGlow, cfg.Window.Corner)
	bindGradient(new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.28),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, topGlow))

	local grainHost = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true}, art)
	new("ImageLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Image = CLASSIC.spark,
		ScaleType = Enum.ScaleType.Tile,
		TileSize = UDim2.new(0, 110, 0, 110),
		ImageTransparency = 0.95,
	}, grainHost)

	local vignette = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = cfg.Art.Vignette,
		BorderSizePixel = 0,
	}, art)
	new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.4),
			NumberSequenceKeypoint.new(0.5, 1),
			NumberSequenceKeypoint.new(1, 0.62),
		}),
	}, vignette)

	local blur = new("BlurEffect", {Name = "NormalniyHubBlur", Size = 0, Enabled = false}, Lighting)

	-- ---------- подсказки ----------
	local tip = new("TextLabel", {
		Visible = false,
		ZIndex = 95,
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = C.raised,
		BackgroundTransparency = 0.02,
		Text = "",
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		TextColor3 = C.text,
		BorderSizePixel = 0,
	}, sg)
	corner(tip, 7)
	new("UIPadding", {
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 5),
		PaddingLeft = UDim.new(0, 9),
		PaddingRight = UDim.new(0, 9),
	}, tip)
	bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.3}, tip), "Color")

	local function attachTip(o, text, side)
		o.MouseEnter:Connect(function()
			if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
				return
			end
			tip.Text = text
			tip.Visible = true
			task.defer(function()
				if not o.Parent then
					tip.Visible = false
					return
				end
				if side == "right" then
					tip.Position = UDim2.new(0, o.AbsolutePosition.X + o.AbsoluteSize.X + 8, 0, o.AbsolutePosition.Y + o.AbsoluteSize.Y / 2 - tip.AbsoluteSize.Y / 2)
				else
					tip.Position = UDim2.new(0, o.AbsolutePosition.X + o.AbsoluteSize.X / 2 - tip.AbsoluteSize.X / 2, 0, o.AbsolutePosition.Y + o.AbsoluteSize.Y + 7)
				end
			end)
		end)
		o.MouseLeave:Connect(function()
			tip.Visible = false
		end)
	end

	-- ---------- шапка ----------
	local header = new("Frame", {Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, ZIndex = 4}, frame)
	local dragZone = new("Frame", {Size = UDim2.new(1, -122, 1, 0), BackgroundTransparency = 1, Active = true}, header)

	local logoHost = new("Frame", {
		Size = UDim2.new(0, 32, 0, 32),
		Position = UDim2.new(0, 13, 0, 12),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, dragZone)
	corner(logoHost, 10)
	bindGradient(new("UIGradient", {Rotation = 45}, logoHost))
	local logoImg = new("ImageLabel", {
		Size = UDim2.new(0, 24, 0, 24),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundTransparency = 1,
		Image = "",
		ScaleType = Enum.ScaleType.Fit,
	}, logoHost)
	local logoMark = new("Frame", {
		Size = UDim2.new(0, 14, 0, 14),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundTransparency = 1,
		Visible = false,
	}, logoHost)
	corner(logoMark, 4)
	local logoMarkStroke = new("UIStroke", {Thickness = 3}, logoMark)

	local title = new("TextLabel", {
		Size = UDim2.new(1, -66, 0, 18),
		Position = UDim2.new(0, 54, 0, 12),
		BackgroundTransparency = 1,
		Text = BRAND,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, dragZone)
	bindTheme(title, "TextColor3")

	local vChip = new("Frame", {
		Size = UDim2.new(0, 26, 0, 14),
		Position = UDim2.new(0, 54, 0, 31),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	}, dragZone)
	corner(vChip, 7)
	bindGradient(new("UIGradient", {}, vChip))
	local vTxt = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = VERSION,
		Font = Enum.Font.GothamBlack,
		TextSize = 9,
	}, vChip)
	vTxt.TextColor3 = contrast(theme)
	table.insert(accentTexts, vTxt)

	local netPill = new("Frame", {
		Size = UDim2.new(0, 116, 0, 16),
		Position = UDim2.new(0, 86, 0, 30),
		BackgroundColor3 = C.surface,
		BorderSizePixel = 0,
	}, dragZone)
	corner(netPill, 8)
	local netStroke = new("UIStroke", {Thickness = 1, Transparency = 0.45, Color = C.ok}, netPill)
	local netDot = new("Frame", {
		Size = UDim2.new(0, 5, 0, 5),
		Position = UDim2.new(0, 7, 0.5, -2.5),
		BackgroundColor3 = C.ok,
		BorderSizePixel = 0,
	}, netPill)
	corner(netDot, 3)
	local netTxt = new("TextLabel", {
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.new(0, 16, 0, 0),
		BackgroundTransparency = 1,
		Text = "В СЕТИ",
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = C.dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, netPill)

	local function setNet(kind, text)
		local col = C.dim
		if kind == "ok" then
			col = C.ok
		elseif kind == "busy" then
			col = C.info
		elseif kind == "bad" then
			col = C.bad
		end
		netStroke.Color = col
		netDot.BackgroundColor3 = col
		netTxt.Text = text
	end

	local function iconBtn(txt, xOff, tipText)
		local b = new("TextButton", {
			Size = UDim2.new(0, 26, 0, 26),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, xOff, 0, 28),
			BackgroundTransparency = 1,
			Text = txt,
			Font = Enum.Font.GothamBold,
			TextSize = 17,
			TextColor3 = C.dim,
			AutoButtonColor = false,
		}, header)
		b.MouseEnter:Connect(function()
			tw(b, 0.15, {Size = UDim2.new(0, 30, 0, 30), TextColor3 = theme})
		end)
		b.MouseLeave:Connect(function()
			tw(b, 0.15, {Size = UDim2.new(0, 26, 0, 26), TextColor3 = C.dim})
		end)
		if tipText then
			attachTip(b, tipText)
		end
		return b
	end

	local soundBtn = iconBtn("♪", -100, "Звуки Roblox 2006")
	local soundSlash = new("Frame", {
		Size = UDim2.new(0, 2, 0, 20),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 45,
		BackgroundColor3 = C.bad,
		BorderSizePixel = 0,
		Visible = not cfg.Sounds,
	}, soundBtn)
	corner(soundSlash, 1)

	local minBtn  = iconBtn("–", -68, "Свернуть")
	local gearBtn = iconBtn("⚙", -36, "Настройки")

	local closeBtn = new("ImageButton", {
		Size = UDim2.new(0, 24, 0, 24),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -14, 0, 28),
		BackgroundTransparency = 1,
		Image = CLOSE_IMAGE,
		ScaleType = Enum.ScaleType.Fit,
		AutoButtonColor = false,
	}, header)
	local closeFallback = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "×",
		Font = Enum.Font.GothamBold,
		TextSize = 21,
		TextColor3 = C.bad,
		Visible = false,
	}, closeBtn)
	attachTip(closeBtn, "Закрыть (всё сохранится)")
	closeBtn.MouseEnter:Connect(function()
		tw(closeBtn, 0.15, {Size = UDim2.new(0, 29, 0, 29)})
	end)
	closeBtn.MouseLeave:Connect(function()
		tw(closeBtn, 0.15, {Size = UDim2.new(0, 24, 0, 24)})
	end)
	probeImage(CLOSE_IMAGE, function(good)
		if not closeBtn.Parent then
			return
		end
		if not good then
			closeBtn.Image = ""
			closeFallback.Visible = true
		end
	end)

	gearBtn.MouseEnter:Connect(function()
		tw(gearBtn, 0.35, {Rotation = 90})
	end)
	gearBtn.MouseLeave:Connect(function()
		tw(gearBtn, 0.35, {Rotation = 0})
	end)

	local headerLine = new("Frame", {
		Size = UDim2.new(1, -24, 0, 1),
		Position = UDim2.new(0, 12, 0, 55),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		ZIndex = 4,
	}, frame)
	bindGradient(new("UIGradient", {}, headerLine))

	-- ---------- иконки ----------
	local function makeIcon(parent, kind)
		local host = new("Frame", {Size = UDim2.new(0, 24, 0, 24), BackgroundTransparency = 1}, parent)
		local img = new("ImageLabel", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Image = "",
			ScaleType = Enum.ScaleType.Fit,
			Visible = false,
		}, host)
		local vec = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1}, host)
		local fills = {}
		local strokes = {}

		local function bar(props, r)
			local o = new("Frame", props, vec)
			o.BorderSizePixel = 0
			if r then
				corner(o, r)
			end
			table.insert(fills, o)
			return o
		end

		local function ring(props, th)
			local o = new("Frame", props, vec)
			o.BackgroundTransparency = 1
			new("UICorner", {CornerRadius = UDim.new(1, 0)}, o)
			local s = new("UIStroke", {Thickness = th or 2}, o)
			table.insert(strokes, s)
			return o
		end

		if kind == "grid" then
			local spots = {{0, 0}, {13, 0}, {0, 13}, {13, 13}}
			for _, p in ipairs(spots) do
				bar({Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0, p[1], 0, p[2])}, 2)
			end
		elseif kind == "list" then
			for i = 0, 2 do
				bar({Size = UDim2.new(0, 4, 0, 4), Position = UDim2.new(0, 0, 0, 3 + i * 8)}, 2)
				bar({Size = UDim2.new(0, 16, 0, 4), Position = UDim2.new(0, 8, 0, 3 + i * 8)}, 2)
			end
		elseif kind == "auto" then
			ring({Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0, 1, 0, 1)}, 2)
			bar({Size = UDim2.new(0, 2, 0, 8), Position = UDim2.new(0, 11, 0, 5)}, 1)
			bar({Size = UDim2.new(0, 7, 0, 2), Position = UDim2.new(0, 11, 0, 11)}, 1)
		elseif kind == "server" then
			for i = 0, 2 do
				bar({Size = UDim2.new(0, 23, 0, 6), Position = UDim2.new(0, 0, 0, 1 + i * 9)}, 2)
				local d = new("Frame", {
					Size = UDim2.new(0, 2, 0, 2),
					Position = UDim2.new(0, 4, 0, 3 + i * 9),
					BackgroundColor3 = C.bg,
					BorderSizePixel = 0,
				}, vec)
				corner(d, 1)
			end
		else
			for i = 0, 2 do
				bar({Size = UDim2.new(0, 23, 0, 2), Position = UDim2.new(0, 0, 0, 5 + i * 8)}, 1)
			end
			local xs = {4, 13, 8}
			for i, x in ipairs(xs) do
				bar({Size = UDim2.new(0, 6, 0, 6), Position = UDim2.new(0, x, 0, 3 + (i - 1) * 8)}, 3)
			end
		end

		local api = {}
		function api.setImage(src)
			img.Image = src
			img.Visible = true
			vec.Visible = false
		end
		function api.setVector()
			img.Visible = false
			vec.Visible = true
		end
		function api.paint(col)
			img.ImageColor3 = Color3.new(1, 1, 1)
			for _, o in ipairs(fills) do
				o.BackgroundColor3 = col
			end
			for _, s in ipairs(strokes) do
				s.Color = col
			end
		end
		api.host = host
		return api
	end

	-- ---------- панель ----------
	local rail = new("Frame", {
		Size = UDim2.new(0, 152, 1, -82),
		Position = UDim2.new(0, 0, 0, 56),
		BackgroundColor3 = C.void,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		ZIndex = 4,
		ClipsDescendants = true,
	}, frame)
	new("Frame", {
		Size = UDim2.new(0, 1, 1, 0),
		Position = UDim2.new(1, -1, 0, 0),
		BackgroundColor3 = C.line,
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
	}, rail)
	local railBar = new("Frame", {
		Size = UDim2.new(0, 3, 0, 26),
		Position = UDim2.new(0, 0, 0, 17),
		BackgroundColor3 = theme,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, rail)
	corner(railBar, 2)
	bindTheme(railBar, "BackgroundColor3")

	local canvas = new("CanvasGroup", {
		Size = UDim2.new(1, -152, 1, -132),
		Position = UDim2.new(0, 152, 0, 104),
		BackgroundTransparency = 1,
		ZIndex = 3,
	}, frame)

	local pageHead = new("Frame", {
		Size = UDim2.new(1, -152, 0, 48),
		Position = UDim2.new(0, 152, 0, 56),
		BackgroundTransparency = 1,
		ZIndex = 4,
	}, frame)
	local phTitle = new("TextLabel", {
		Size = UDim2.new(1, -110, 0, 20),
		Position = UDim2.new(0, 14, 0, 8),
		BackgroundTransparency = 1,
		Text = "Библиотека",
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, pageHead)
	local phSub = new("TextLabel", {
		Size = UDim2.new(1, -110, 0, 14),
		Position = UDim2.new(0, 14, 0, 28),
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextColor3 = C.faint,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, pageHead)
	local phPill = new("Frame", {
		Size = UDim2.new(0, 84, 0, 22),
		Position = UDim2.new(1, -96, 0, 12),
		BackgroundColor3 = C.surface,
		BorderSizePixel = 0,
	}, pageHead)
	corner(phPill, 11)
	bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.45}, phPill), "Color")
	local phPillTxt = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
	}, phPill)
	bindTheme(phPillTxt, "TextColor3")

	local function makePage()
		local p = new("ScrollingFrame", {
			Size = UDim2.new(1, -22, 1, 0),
			Position = UDim2.new(0, 12, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 5,
			ScrollBarImageTransparency = 0.15,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false,
		}, canvas)
		local lay = new("UIListLayout", {
			Padding = UDim.new(0, cfg.Dense and 5 or 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, p)
		table.insert(pageLayouts, lay)
		new("UIPadding", {PaddingBottom = UDim.new(0, 16), PaddingRight = UDim.new(0, 9)}, p)
		bindTheme(p, "ScrollBarImageColor3")
		return p
	end

	local pageHub  = makePage()
	local pageMy   = makePage()
	local pageAuto = makePage()
	local pageSrv  = makePage()
	local pageCfg  = makePage()
	pageMy.Size = UDim2.new(1, -22, 1, -92)

	local NAV = {
		{key = "hub",  icon = "grid",   label = "Библиотека",  sub = "Встроенные скрипты и баннер"},
		{key = "my",   icon = "list",   label = "Мои скрипты", sub = "Личная коллекция ссылок"},
		{key = "auto", icon = "auto",   label = "Автоматика",  sub = "Автоинжект по Place ID"},
		{key = "srv",  icon = "server", label = "Серверы",     sub = "Перезаход и список серверов"},
		{key = "cfg",  icon = "slider", label = "Арт и опции", sub = "Декали, окно, поведение, данные"},
	}

	local pages = {hub = pageHub, my = pageMy, auto = pageAuto, srv = pageSrv, cfg = pageCfg}
	local navBtns = {}
	local currentTab = "hub"
	local switching = false
	local quickBox, quickBar, keyBtn, tpStatusLbl = nil, nil, nil, nil
	local listening = false
	local minimized = false
	local heroStats

	local function paintNav()
		for _, n in ipairs(NAV) do
			local e = navBtns[n.key]
			if e then
				local on = (n.key == currentTab)
				if on then
					e.btn.BackgroundColor3 = C.hover
					e.btn.BackgroundTransparency = 0
					e.label.TextColor3 = theme
					e.stroke.Transparency = 0.25
					e.stroke.Color = theme
					e.icon.paint(theme)
				else
					e.btn.BackgroundColor3 = C.surface
					e.btn.BackgroundTransparency = 0.55
					e.label.TextColor3 = C.dim
					e.stroke.Transparency = 0.8
					e.stroke.Color = C.line
					e.icon.paint(C.dim)
				end
			end
		end
		local e = navBtns[currentTab]
		if e then
			tw(railBar, 0.22, {Position = UDim2.new(0, 0, 0, e.btn.Position.Y.Offset + 7)})
		end
	end

	local function setPageHead()
		for _, n in ipairs(NAV) do
			if n.key == currentTab then
				phTitle.Text = n.label
				phSub.Text = n.sub
			end
		end
		if currentTab == "hub" then
			phPillTxt.Text = #SCRIPTS_DATA .. " скриптов"
		elseif currentTab == "my" then
			phPillTxt.Text = #cfg.MyScripts .. " своих"
		elseif currentTab == "auto" then
			phPillTxt.Text = #cfg.AutoInject .. " правил"
		elseif currentTab == "srv" then
			phPillTxt.Text = "телепорт"
		else
			phPillTxt.Text = VERSION
		end
	end

	local function switchTab(name)
		if switching or name == currentTab or not pages[name] then
			return
		end
		switching = true
		play("click")

		local function apply()
			for k, p in pairs(pages) do
				p.Visible = (k == name)
			end
			if quickBox then
				quickBox.Visible = (name == "my")
			end
			if quickBar then
				quickBar.Visible = (name == "my")
			end
			currentTab = name
			paintNav()
			setPageHead()
		end

		if cfg.Animations then
			tw(canvas, 0.12, {GroupTransparency = 1})
			task.delay(0.13, function()
				if not alive then
					return
				end
				apply()
				tw(canvas, 0.2, {GroupTransparency = 0})
				task.delay(0.22, function()
					switching = false
				end)
			end)
		else
			apply()
			switching = false
		end
	end
	Hub.switchTab = switchTab

	for i, n in ipairs(NAV) do
		local b = new("TextButton", {
			Size = UDim2.new(0, 136, 0, 40),
			Position = UDim2.new(0, 8, 0, 10 + (i - 1) * 44),
			BackgroundColor3 = C.surface,
			BackgroundTransparency = 0.55,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			ZIndex = 5,
		}, rail)
		corner(b, 11)
		local st = new("UIStroke", {Thickness = 1, Transparency = 0.8, Color = C.line}, b)
		local ic = makeIcon(b, n.icon)
		ic.host.Position = UDim2.new(0, 9, 0.5, -12)
		ic.host.ZIndex = 6
		local lb = new("TextLabel", {
			Size = UDim2.new(1, -46, 1, 0),
			Position = UDim2.new(0, 42, 0, 0),
			BackgroundTransparency = 1,
			Text = n.label,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = C.dim,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 6,
		}, b)
		navBtns[n.key] = {btn = b, label = lb, stroke = st, icon = ic}
		attachTip(b, n.label, "right")
		b.MouseEnter:Connect(function()
			if currentTab ~= n.key then
				tw(b, 0.15, {BackgroundTransparency = 0.2})
			end
		end)
		b.MouseLeave:Connect(function()
			if currentTab ~= n.key then
				tw(b, 0.15, {BackgroundTransparency = 0.55})
			end
		end)
		b.MouseButton1Click:Connect(function()
			switchTab(n.key)
		end)
	end

	local railFoot = new("TextLabel", {
		Size = UDim2.new(1, -20, 0, 16),
		Position = UDim2.new(0, 10, 1, -66),
		BackgroundTransparency = 1,
		Text = "звуки и декали 2006",
		Font = Enum.Font.Gotham,
		TextSize = 9,
		TextColor3 = C.faint,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
	}, rail)

	local collapseBtn = new("TextButton", {
		Size = UDim2.new(0, 136, 0, 30),
		Position = UDim2.new(0, 8, 1, -42),
		BackgroundColor3 = C.surface,
		Text = "‹  Свернуть панель",
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		TextColor3 = C.dim,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 5,
	}, rail)
	corner(collapseBtn, 9)
	bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.6}, collapseBtn), "Color")

	local footer = new("TextLabel", {
		Size = UDim2.new(1, -192, 0, 20),
		Position = UDim2.new(0, 164, 1, -25),
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextColor3 = C.faint,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 4,
	}, frame)

	local saveState = "автосохранение"
	if not canSave then
		saveState = "запись недоступна"
	end

	local function refreshFooter()
		footer.Text = VERSION .. "  •  " .. PLACE_ID .. "  •  " .. saveState
	end
	Hub.onSave = function(ok)
		if not alive then
			return
		end
		if ok then
			saveState = "сохранено " .. os.date("%H:%M")
		else
			saveState = "ошибка записи"
		end
		refreshFooter()
	end
	refreshFooter()

	local grip = new("Frame", {
		Size = UDim2.new(0, 22, 0, 22),
		Position = UDim2.new(1, -25, 1, -25),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 6,
	}, frame)
	local gripDots = {}
	local gripSpots = {{1,-4,1,-4},{1,-9,1,-4},{1,-4,1,-9},{1,-14,1,-4},{1,-9,1,-9},{1,-4,1,-14}}
	for _, p in ipairs(gripSpots) do
		local d = new("Frame", {
			Size = UDim2.new(0, 2, 0, 2),
			Position = UDim2.new(p[1], p[2], p[3], p[4]),
			BackgroundColor3 = theme,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
		}, grip)
		corner(d, 1)
		bindTheme(d, "BackgroundColor3")
		table.insert(gripDots, d)
	end
	attachTip(grip, "Тяни — размер окна")

	local function railWidth()
		if cfg.SidebarWide and cfg.Window.W >= 470 then
			return 152
		end
		return 56
	end

	local function applyRail()
		local w = railWidth()
		local wide = w > 100
		rail.Size = UDim2.new(0, w, 1, -82)
		canvas.Position = UDim2.new(0, w, 0, 104)
		canvas.Size = UDim2.new(1, -w, 1, -132)
		pageHead.Position = UDim2.new(0, w, 0, 56)
		pageHead.Size = UDim2.new(1, -w, 0, 48)
		footer.Position = UDim2.new(0, w + 12, 1, -25)
		footer.Size = UDim2.new(1, -w - 40, 0, 20)
		for i, n in ipairs(NAV) do
			local e = navBtns[n.key]
			e.btn.Size = UDim2.new(0, w - 16, 0, 40)
			e.btn.Position = UDim2.new(0, 8, 0, 10 + (i - 1) * 44)
			e.label.Visible = wide
			if wide then
				e.icon.host.Position = UDim2.new(0, 9, 0.5, -12)
			else
				e.icon.host.Position = UDim2.new(0.5, -12, 0.5, -12)
			end
		end
		collapseBtn.Size = UDim2.new(0, w - 16, 0, 30)
		if wide then
			collapseBtn.Text = "‹  Свернуть панель"
		else
			collapseBtn.Text = "›"
		end
		railFoot.Visible = wide
		paintNav()
	end

	collapseBtn.MouseButton1Click:Connect(function()
		cfg.SidebarWide = not cfg.SidebarWide
		applyRail()
		save()
		play("switch")
	end)

	applyIconStyle = function()
		for _, n in ipairs(NAV) do
			local e = navBtns[n.key]
			if e then
				e.icon.setVector()
				if cfg.IconStyle == "classic" then
					local src = NAV_DECAL[n.key]
					probeImage(src, function(good)
						if not alive or not e.btn.Parent then
							return
						end
						if cfg.IconStyle ~= "classic" then
							return
						end
						if good then
							e.icon.setImage(src)
							paintNav()
						end
					end)
				end
			end
		end
		paintNav()
	end

	local function clampPosition()
		local V = viewport()
		local s = uiScale.Scale
		local w = cfg.Window.W * s
		local h = cfg.Window.H * s
		local p = frame.Position
		local px = math.clamp(p.X.Scale * V.X + p.X.Offset, 6, math.max(6, V.X - w - 6))
		local py = math.clamp(p.Y.Scale * V.Y + p.Y.Offset, 6, math.max(6, V.Y - h - 6))
		frame.Position = UDim2.new(p.X.Scale, px - p.X.Scale * V.X, p.Y.Scale, py - p.Y.Scale * V.Y)
	end

	local function applyWindow()
		local V = viewport()
		local s = cfg.Window.Scale
		local hiW = math.max(380, math.min(880, (V.X - 20) / s))
		local hiH = math.max(430, math.min(1000, (V.Y - 20) / s))
		cfg.Window.W = math.clamp(cfg.Window.W, math.min(400, hiW), hiW)
		cfg.Window.H = math.clamp(cfg.Window.H, math.min(470, hiH), hiH)
		local h = cfg.Window.H
		if minimized then
			h = 56
		end
		frame.Size = UDim2.new(0, cfg.Window.W, 0, h)
		uiScale.Scale = s
		frameCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		glowCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		frame.BackgroundTransparency = cfg.Window.Transparency
		applyRail()
		for _, f in ipairs(windowRefreshers) do
			pcall(f)
		end
		clampPosition()
	end

	local function setWindowSize(w, h)
		cfg.Window.W = w
		cfg.Window.H = h
		applyWindow()
		save()
	end

	-- ---------- звук ----------
	local soundGroup = new("SoundGroup", {Name = "NormalniyHubSFX", Volume = 0}, SoundService)
	local soundPool = {}
	local SOUND_IDS = {
		click  = "rbxasset://sounds/clickfast.wav",
		switch = "rbxasset://sounds/switch.wav",
		ok     = "rbxasset://sounds/electronicpingshort.wav",
		bad    = "rbxasset://sounds/bass.wav",
		swoosh = "rbxasset://sounds/swoosh.wav",
	}
	for name, id in pairs(SOUND_IDS) do
		soundPool[name] = new("Sound", {Name = "NH_" .. name, SoundId = id, Volume = 0.6, SoundGroup = soundGroup}, SoundService)
	end

	Hub.play = function(n)
		if not cfg.Sounds or not alive then
			return
		end
		local s = soundPool[n]
		if s then
			pcall(function()
				s.TimePosition = 0
				s:Play()
			end)
		end
	end

	local function applySound()
		if cfg.Sounds then
			soundGroup.Volume = cfg.Volume
		else
			soundGroup.Volume = 0
		end
		soundSlash.Visible = not cfg.Sounds
		if cfg.Sounds then
			soundBtn.TextColor3 = theme
		else
			soundBtn.TextColor3 = C.faint
		end
	end
	table.insert(refreshers, {soundBtn, applySound})
	applySound()

	soundBtn.MouseButton1Click:Connect(function()
		cfg.Sounds = not cfg.Sounds
		applySound()
		save()
		if cfg.Sounds then
			play("switch")
		end
	end)

	-- ---------- конструкторы ----------
	local function section(parent, text)
		local w = new("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1}, parent)
		local l = new("TextLabel", {
			Size = UDim2.new(1, -14, 1, 0),
			BackgroundTransparency = 1,
			Text = text,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, w)
		bindTheme(l, "TextColor3")
		new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 1, -1),
			BackgroundColor3 = C.line,
			BackgroundTransparency = 0.45,
			BorderSizePixel = 0,
		}, w)
		return w
	end

	local function hint(parent, text)
		return new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = text,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextColor3 = C.faint,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextWrapped = true,
		}, parent)
	end

	local function button(parent, text, cb, accent)
		local bg = C.raised
		local fg = C.text
		if accent then
			bg = theme
			fg = contrast(theme)
		end
		local b = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = bg,
			Text = text,
			TextColor3 = fg,
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, parent)
		corner(b, 10)
		if accent then
			bindTheme(b, "BackgroundColor3")
			table.insert(accentTexts, b)
			bindGradient(new("UIGradient", {
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.18),
					NumberSequenceKeypoint.new(1, 0),
				}),
			}, b))
		else
			local s = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = C.line}, b)
			b.MouseEnter:Connect(function()
				tw(b, 0.15, {BackgroundColor3 = C.hover})
				s.Color = theme
				s.Transparency = 0.2
			end)
			b.MouseLeave:Connect(function()
				tw(b, 0.15, {BackgroundColor3 = C.raised})
				s.Color = C.line
				s.Transparency = 0.5
			end)
		end
		b.MouseButton1Click:Connect(function()
			play("click")
			if cfg.Animations then
				tw(b, 0.07, {Size = UDim2.new(1, -6, 0, 36)})
				task.delay(0.08, function()
					tw(b, 0.1, {Size = UDim2.new(1, 0, 0, 38)})
				end)
			end
			local ok, err = pcall(cb)
			if not ok then
				logError("кнопка", err)
				notify("Ошибка действия", tostring(err):sub(1, 110), 5)
			end
		end)
		return b
	end

	local function smallBtn(parent, text, cb, width)
		local w = width or 0.5
		local b = new("TextButton", {
			Size = UDim2.new(w, -4, 1, 0),
			BackgroundColor3 = C.hover,
			Text = text,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = C.text,
			AutoButtonColor = false,
			BorderSizePixel = 0,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		corner(b, 9)
		local s = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = C.line}, b)
		b.MouseEnter:Connect(function()
			s.Color = theme
			s.Transparency = 0.15
		end)
		b.MouseLeave:Connect(function()
			s.Color = C.line
			s.Transparency = 0.5
		end)
		b.MouseButton1Click:Connect(function()
			play("click")
			local ok, err = pcall(cb)
			if not ok then
				logError("кнопка", err)
				notify("Ошибка", tostring(err):sub(1, 110), 5)
			end
		end)
		return b
	end

	local function btnRow(parent, h)
		local r = new("Frame", {Size = UDim2.new(1, 0, 0, h or 34), BackgroundTransparency = 1}, parent)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 7),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, r)
		return r
	end

	local function toggle(parent, text, get, set)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -76, 1, 0),
			Position = UDim2.new(0, 12, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local track = new("TextButton", {
			Size = UDim2.new(0, 44, 0, 22),
			Position = UDim2.new(1, -56, 0.5, -11),
			BackgroundColor3 = C.line,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, f)
		corner(track, 11)
		local knob = new("Frame", {
			Size = UDim2.new(0, 16, 0, 16),
			Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
		}, track)
		corner(knob, 8)

		local function render(anim)
			local on = get() and true or false
			local bg = C.line
			local pos = UDim2.new(0, 3, 0.5, -8)
			if on then
				bg = theme
				pos = UDim2.new(1, -19, 0.5, -8)
			end
			if anim then
				tw(track, 0.16, {BackgroundColor3 = bg})
				tw(knob, 0.16, {Position = pos})
			else
				track.BackgroundColor3 = bg
				knob.Position = pos
			end
		end

		track.MouseButton1Click:Connect(function()
			local ok, err = pcall(function()
				set(not get())
			end)
			if not ok then
				logError("тумблер", err)
			end
			render(true)
			save()
			play("switch")
		end)
		table.insert(refreshers, {track, function()
			render(false)
		end})
		render(false)
		return function()
			render(false)
		end
	end

	local function slider(parent, text, min, max, get, set, fmt)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -104, 0, 22),
			Position = UDim2.new(0, 12, 0, 4),
			BackgroundTransparency = 1,
			Text = text,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local vl = new("TextLabel", {
			Size = UDim2.new(0, 92, 0, 22),
			Position = UDim2.new(1, -104, 0, 4),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, f)
		bindTheme(vl, "TextColor3")
		local track = new("Frame", {
			Size = UDim2.new(1, -24, 0, 6),
			Position = UDim2.new(0, 12, 0, 34),
			BackgroundColor3 = C.line,
			BorderSizePixel = 0,
		}, f)
		corner(track, 3)
		local fill = new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		corner(fill, 3)
		bindGradient(new("UIGradient", {}, fill))
		local knob = new("Frame", {
			Size = UDim2.new(0, 14, 0, 14),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 3,
		}, track)
		corner(knob, 7)
		local hit = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 30),
			Position = UDim2.new(0, 0, 0, -12),
			BackgroundTransparency = 1,
			Text = "",
		}, track)

		local function render()
			local a = math.clamp((get() - min) / (max - min), 0, 1)
			fill.Size = UDim2.new(a, 0, 1, 0)
			knob.Position = UDim2.new(a, 0, 0.5, 0)
			if fmt then
				vl.Text = fmt(get())
			else
				vl.Text = tostring(math.floor(get() * 100) / 100)
			end
		end

		local dragging = false
		local function upd(i)
			local p = inputXY(i)
			local a = math.clamp((p.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
			local ok, err = pcall(function()
				set(min + (max - min) * a)
			end)
			if not ok then
				logError("слайдер", err)
			end
			render()
		end

		hit.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				if parent:IsA("ScrollingFrame") then
					parent.ScrollingEnabled = false
				end
				upd(i)
			end
		end)
		conn(UserInputService.InputChanged, function(i)
			if not dragging then
				return
			end
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				upd(i)
			end
		end)
		conn(UserInputService.InputEnded, function(i)
			if not dragging then
				return
			end
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
				if parent:IsA("ScrollingFrame") then
					parent.ScrollingEnabled = true
				end
				save()
			end
		end)
		render()
		return render
	end

	local function input(parent, ph, def)
		local box = new("TextBox", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundColor3 = C.surface,
			Text = def or "",
			PlaceholderText = ph,
			PlaceholderColor3 = C.faint,
			TextColor3 = C.text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		corner(box, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, box)
		local s = new("UIStroke", {Thickness = 1, Color = C.line, Transparency = 0.35}, box)
		box.Focused:Connect(function()
			s.Color = theme
			s.Transparency = 0
		end)
		box.FocusLost:Connect(function()
			s.Color = C.line
			s.Transparency = 0.35
		end)
		return box
	end

	local function segmented(parent, label, options, get, set)
		local wrap = new("Frame", {Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(wrap, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -24, 0, 20),
			Position = UDim2.new(0, 12, 0, 4),
			BackgroundTransparency = 1,
			Text = label,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, wrap)
		local bar = new("Frame", {
			Size = UDim2.new(1, -20, 0, 26),
			Position = UDim2.new(0, 10, 0, 26),
			BackgroundTransparency = 1,
		}, wrap)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, bar)
		local btns = {}

		local function render()
			for _, e in ipairs(btns) do
				if e.value == get() then
					e.b.BackgroundColor3 = theme
					e.b.TextColor3 = contrast(theme)
				else
					e.b.BackgroundColor3 = C.hover
					e.b.TextColor3 = C.dim
				end
			end
		end

		for _, o in ipairs(options) do
			local b = new("TextButton", {
				Size = UDim2.new(1 / #options, -4, 1, 0),
				BackgroundColor3 = C.hover,
				Text = o[1],
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = C.dim,
				AutoButtonColor = false,
				BorderSizePixel = 0,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, bar)
			corner(b, 8)
			table.insert(btns, {b = b, value = o[2]})
			b.MouseButton1Click:Connect(function()
				local ok, err = pcall(function()
					set(o[2])
				end)
				if not ok then
					logError("сегмент", err)
				end
				render()
				save()
				play("click")
			end)
		end
		table.insert(refreshers, {wrap, render})
		render()
		return render
	end

	local function holder(parent)
		local h = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
		}, parent)
		new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, h)
		return h
	end

	local function clearHolder(h)
		for _, c in ipairs(h:GetChildren()) do
			if c:IsA("GuiObject") then
				c:Destroy()
			end
		end
	end

	local function emptyLabel(h, t)
		new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = t,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextColor3 = C.faint,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextWrapped = true,
		}, h)
	end

	local function applyDensity()
		for i = #densityRows, 1, -1 do
			local d = densityRows[i]
			if d[1] and d[1].Parent then
				local h = d[2]
				if cfg.Dense then
					h = math.floor(h * 0.84)
				end
				d[1].Size = UDim2.new(1, 0, 0, h)
			else
				table.remove(densityRows, i)
			end
		end
		for _, l in ipairs(pageLayouts) do
			if l.Parent then
				local pad = 8
				if cfg.Dense then
					pad = 5
				end
				l.Padding = UDim.new(0, pad)
			end
		end
	end

	-- ---------- уведомления ----------
	local toastHolder = new("Frame", {
		Size = UDim2.new(0, 262, 0, 0),
		Position = UDim2.new(1, -274, 0, 12),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 85,
	}, sg)
	new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, toastHolder)

	Hub.notify = function(t, body, dur, actionText, actionFn)
		if not cfg.Notifications or not alive then
			return
		end
		dur = dur or cfg.NotifyTime
		local n = 0
		for _, c in ipairs(toastHolder:GetChildren()) do
			if c:IsA("Frame") then
				n = n + 1
				if n > 4 then
					c:Destroy()
				end
			end
		end
		local card = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = C.surface,
			BackgroundTransparency = 0.02,
			BorderSizePixel = 0,
			ZIndex = 85,
		}, toastHolder)
		corner(card, 11)
		bindTheme(new("UIStroke", {Thickness = 1.4, Transparency = 0.25}, card), "Color")
		new("UIPadding", {
			PaddingTop = UDim.new(0, 9),
			PaddingBottom = UDim.new(0, 9),
			PaddingLeft = UDim.new(0, 11),
			PaddingRight = UDim.new(0, 11),
		}, card)
		new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, card)
		local tl = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = tostring(t),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 86,
		}, card)
		bindTheme(tl, "TextColor3")
		if body and tostring(body) ~= "" then
			new("TextLabel", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Text = tostring(body),
				Font = Enum.Font.Gotham,
				TextSize = 11,
				TextWrapped = true,
				TextColor3 = C.dim,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 86,
			}, card)
		end
		local closed = false
		local function close()
			if closed or not card.Parent then
				return
			end
			closed = true
			tw(card, 0.22, {BackgroundTransparency = 1})
			task.delay(0.24, function()
				if card.Parent then
					card:Destroy()
				end
			end)
		end
		if actionText then
			local ab = new("TextButton", {
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundColor3 = C.hover,
				Text = actionText,
				Font = Enum.Font.GothamBold,
				TextSize = 11,
				TextColor3 = theme,
				AutoButtonColor = false,
				BorderSizePixel = 0,
				ZIndex = 86,
			}, card)
			corner(ab, 8)
			bindTheme(ab, "TextColor3")
			ab.MouseButton1Click:Connect(function()
				play("click")
				if actionFn then
					pcall(actionFn)
				end
				close()
			end)
		end
		card.BackgroundTransparency = 1
		tw(card, 0.2, {BackgroundTransparency = 0.02})
		task.delay(dur, close)
	end

	-- ---------- модальные ----------
	local scrim = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(3, 5, 4),
		BackgroundTransparency = 0.6,
		Visible = false,
		Active = true,
		ZIndex = 60,
		BorderSizePixel = 0,
	}, frame)
	local modalOpen = false

	local function openModal(titleText, height, build)
		if modalOpen then
			return
		end
		modalOpen = true
		scrim.Visible = true
		scrim.BackgroundTransparency = 1
		tw(scrim, 0.18, {BackgroundTransparency = 0.62})
		local card = new("Frame", {
			Size = UDim2.new(1, -36, 0, height),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			BackgroundColor3 = C.raised,
			BorderSizePixel = 0,
			ZIndex = 61,
		}, scrim)
		corner(card, 14)
		bindTheme(new("UIStroke", {Thickness = 1.6, Transparency = 0.2}, card), "Color")
		local tl = new("TextLabel", {
			Size = UDim2.new(1, -24, 0, 24),
			Position = UDim2.new(0, 12, 0, 12),
			BackgroundTransparency = 1,
			Text = titleText,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 62,
		}, card)
		bindTheme(tl, "TextColor3")
		local body = new("ScrollingFrame", {
			Size = UDim2.new(1, -24, 1, -54),
			Position = UDim2.new(0, 12, 0, 42),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 4,
			ScrollBarImageTransparency = 0.2,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ZIndex = 62,
		}, card)
		new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, body)
		new("UIPadding", {PaddingRight = UDim.new(0, 7), PaddingBottom = UDim.new(0, 6)}, body)
		bindTheme(body, "ScrollBarImageColor3")

		local function close()
			if not card.Parent then
				return
			end
			modalOpen = false
			tw(scrim, 0.15, {BackgroundTransparency = 1})
			task.delay(0.16, function()
				scrim.Visible = false
				if card.Parent then
					card:Destroy()
				end
			end)
		end

		local ok, err = pcall(build, body, close)
		if not ok then
			logError("окно", err)
			close()
		end
		play("swoosh")
		return close
	end

	local function confirm(t, body, okText, onOk)
		openModal(t, 200, function(b, close)
			hint(b, body)
			button(b, okText, function()
				close()
				play("switch")
				onOk()
			end, true)
			button(b, "Отмена", close)
		end)
	end

	local function buildPage(page, name, fn)
		local ok, err = pcall(fn)
		if ok then
			return
		end
		logError(name, err)
		clearHolder(page)
		local card = new("Frame", {Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = Color3.fromRGB(52, 20, 22), BorderSizePixel = 0}, page)
		corner(card, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -20, 1, -16),
			Position = UDim2.new(0, 10, 0, 8),
			BackgroundTransparency = 1,
			Text = "Раздел «" .. name .. "» не собрался:\n" .. tostring(err):sub(1, 150),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextColor3 = C.bad,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
		}, card)
	end

	-- ---------- арт ----------
	local ART_SLOTS = {"hero", "bg", "logo", "cards"}
	local SLOT_NAMES = {hero = "Баннер", bg = "Фон", logo = "Логотип", cards = "Карточки"}
	local artTargets = {
		hero = {},
		bg = {{host = bgHost, img = bgImg}},
		logo = {{host = logoHost, img = logoImg}},
		cards = {},
	}
	local procFrames = {}

	local function modeEnum(m)
		if m == "stretch" then
			return Enum.ScaleType.Stretch
		end
		if m == "tile" then
			return Enum.ScaleType.Tile
		end
		if m == "crop" then
			return Enum.ScaleType.Crop
		end
		return Enum.ScaleType.Fit
	end

	local function clearProc(key)
		if procFrames[key] then
			for _, f in ipairs(procFrames[key]) do
				pcall(function()
					f:Destroy()
				end)
			end
			procFrames[key] = nil
		end
	end

	local function buildProc(key, host, kind, conf, light)
		local f = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true}, host)
		procFrames[key] = procFrames[key] or {}
		table.insert(procFrames[key], f)
		local col = C.text
		if conf.Tint then
			col = theme
		end
		local tr = math.clamp(1 - conf.Alpha * 0.9, 0.04, 0.98)

		local function bar(props, r)
			local o = new("Frame", props, f)
			o.BackgroundColor3 = col
			o.BackgroundTransparency = tr
			o.BorderSizePixel = 0
			if r then
				corner(o, r)
			end
			return o
		end

		local function ringAt(size, x, y, rot, thick)
			local r = new("Frame", {
				Size = UDim2.new(size, 0, size, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(x, 0, y, 0),
				BackgroundTransparency = 1,
				Rotation = rot or 0,
			}, f)
			new("UICorner", {CornerRadius = UDim.new(1, 0)}, r)
			new("UIStroke", {Thickness = thick or 1.5, Transparency = tr, Color = col}, r)
			table.insert(procFrames[key], r)
			return r
		end

		if kind == "studs" then
			local n = 7
			if light then
				n = 3
			end
			for x = 1, n do
				for y = 1, n do
					local s = 1 / (n + 1) * 0.55
					ringAt(s, x / (n + 1), y / (n + 1), 0, 1.5)
				end
			end
		elseif kind == "base" then
			local n = 8
			if light then
				n = 4
			end
			for i = 1, n do
				bar({Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, i / (n + 1), 0)})
				bar({Size = UDim2.new(0, 2, 1, 0), Position = UDim2.new(i / (n + 1), 0, 0, 0)})
			end
		elseif kind == "grid" then
			local n = 11
			if light then
				n = 5
			end
			for i = 1, n do
				bar({Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, i / (n + 1), 0)})
				bar({Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(i / (n + 1), 0, 0, 0)})
			end
		elseif kind == "diag" then
			local n = 9
			if light then
				n = 4
			end
			for i = 1, n do
				bar({Size = UDim2.new(0, 2, 2.2, 0), Position = UDim2.new(i / (n + 1), 0, -0.6, 0), Rotation = 24})
			end
		elseif kind == "rings" then
			local n = 6
			if light then
				n = 3
			end
			for i = 1, n do
				ringAt(0.22 + i * 0.16, 0.5, 0.5, conf.Rot, 1.4)
			end
		elseif kind == "dots" then
			local n = 8
			if light then
				n = 4
			end
			for x = 1, n do
				for y = 1, n do
					bar({Size = UDim2.new(0, 3, 0, 3), Position = UDim2.new(x / (n + 1), 0, y / (n + 1), 0)}, 2)
				end
			end
		elseif kind == "wave" then
			local n = 10
			if light then
				n = 4
			end
			for i = 1, n do
				bar({
					Size = UDim2.new(1, 0, 0, 2),
					Position = UDim2.new(0, 0, i / (n + 1), math.sin(i * 0.9) * 8),
					Rotation = math.sin(i) * 3,
				})
			end
		end
		return f
	end

	applyArt = function()
		for _, key in ipairs(ART_SLOTS) do
			local conf = cfg.Art[key]
			clearProc(key)
			local targets = artTargets[key] or {}
			for idx, t in ipairs(targets) do
				local isProc = string.sub(conf.Src, 1, 5) == "proc:"
				if t.img and t.img.Parent then
					if (not conf.On) or conf.Src == "proc:none" or isProc then
						t.img.Visible = false
					else
						t.img.Visible = true
						t.img.Image = conf.Src
						t.img.ImageTransparency = math.clamp(1 - conf.Alpha, 0, 1)
						if conf.Tint then
							t.img.ImageColor3 = theme
						else
							t.img.ImageColor3 = Color3.new(1, 1, 1)
						end
						t.img.ScaleType = modeEnum(conf.Mode)
						local ts = math.max(20, conf.Size)
						t.img.TileSize = UDim2.new(0, ts, 0, ts)
						t.img.Rotation = conf.Rot
						if conf.Mode == "fit" then
							t.img.AnchorPoint = Vector2.new(0.5, 0.5)
							t.img.Position = UDim2.new(0.5, 0, 0.5, 0)
							t.img.Size = UDim2.new(0, conf.Size, 0, conf.Size)
						else
							t.img.AnchorPoint = Vector2.new(0, 0)
							t.img.Position = UDim2.new(0, 0, 0, 0)
							t.img.Size = UDim2.new(1, 0, 1, 0)
						end
					end
				end
				if conf.On and isProc and conf.Src ~= "proc:none" and t.host and t.host.Parent then
					buildProc(key .. idx, t.host, string.sub(conf.Src, 6), conf, key == "cards")
				end
			end
		end
		local l = cfg.Art.logo
		local logoIsImage = l.On and l.Src ~= "proc:none" and string.sub(l.Src, 1, 5) ~= "proc:"
		logoMark.Visible = not logoIsImage
		logoMarkStroke.Color = contrast(theme)
		auroraA.Visible = cfg.Art.Aurora
		auroraB.Visible = cfg.Art.Aurora
		grainHost.Visible = cfg.Art.Grain
		topGlow.BackgroundTransparency = cfg.Art.Glow
		vignette.BackgroundTransparency = cfg.Art.Vignette
	end

	local function registerCardArt(host, img)
		table.insert(artTargets.cards, {host = host, img = img})
	end

	-- ================= БИБЛИОТЕКА =================
	buildPage(pageHub, "ХАБ", function()
		local hero = new("Frame", {
			Size = UDim2.new(1, 0, 0, 124),
			BackgroundColor3 = C.surface,
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, pageHub)
		corner(hero, 13)
		local heroImg = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop}, hero)
		table.insert(artTargets.hero, {host = hero, img = heroImg})
		local heroTint = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.5, BorderSizePixel = 0}, hero)
		bindGradient(new("UIGradient", {
			Rotation = 18,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.15),
				NumberSequenceKeypoint.new(1, 0.85),
			}),
		}, heroTint))
		local heroDark = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(4, 7, 5), BackgroundTransparency = 0.28, BorderSizePixel = 0}, hero)
		new("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.92),
				NumberSequenceKeypoint.new(1, 0.02),
			}),
		}, heroDark)
		bindTheme(new("UIStroke", {Thickness = 1.3, Transparency = 0.3}, hero), "Color")

		new("TextLabel", {
			Size = UDim2.new(1, -28, 0, 25),
			Position = UDim2.new(0, 15, 0, 14),
			BackgroundTransparency = 1,
			Text = BRAND,
			Font = Enum.Font.GothamBlack,
			TextSize = 20,
			TextColor3 = Color3.new(1, 1, 1),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, hero)

		local hc = new("Frame", {Size = UDim2.new(0, 30, 0, 17), Position = UDim2.new(0, 15, 0, 43), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, hero)
		corner(hc, 8)
		bindGradient(new("UIGradient", {}, hc))
		local hct = new("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = VERSION, Font = Enum.Font.GothamBlack, TextSize = 10}, hc)
		hct.TextColor3 = contrast(theme)
		table.insert(accentTexts, hct)

		new("TextLabel", {
			Size = UDim2.new(0, 190, 0, 17),
			Position = UDim2.new(0, 51, 0, 43),
			BackgroundTransparency = 1,
			Text = "классика Roblox 2006",
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = Color3.fromRGB(228, 238, 232),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, hero)

		heroStats = new("TextLabel", {
			Size = UDim2.new(1, -136, 0, 16),
			Position = UDim2.new(0, 15, 1, -28),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = Color3.fromRGB(206, 220, 212),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, hero)

		local rnd = new("TextButton", {
			Size = UDim2.new(0, 106, 0, 27),
			Position = UDim2.new(1, -120, 1, -35),
			BackgroundColor3 = Color3.new(1, 1, 1),
			Text = "СЛУЧАЙНЫЙ",
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, hero)
		corner(rnd, 9)
		bindTheme(rnd, "BackgroundColor3")
		table.insert(accentTexts, rnd)
		bindGradient(new("UIGradient", {}, rnd))
		rnd.MouseButton1Click:Connect(function()
			local d = SCRIPTS_DATA[math.random(1, #SCRIPTS_DATA)]
			play("click")
			execUrl(d.Url, d.Name)
		end)
		attachTip(rnd, "Запустить случайный скрипт")

		local kpi = new("Frame", {Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1}, pageHub)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, kpi)
		local kpiRefs = {}
		local kpiDefs = {{"ВСТРОЕННЫЕ", C.ok}, {"МОИ", C.warn}, {"АВТОИНЖЕКТ", C.info}}
		for _, d in ipairs(kpiDefs) do
			local card = new("Frame", {Size = UDim2.new(0.333, -5, 1, 0), BackgroundColor3 = C.surface, BorderSizePixel = 0}, kpi)
			corner(card, 11)
			new("UIStroke", {Thickness = 1, Transparency = 0.6, Color = C.line}, card)
			local ab = new("Frame", {Size = UDim2.new(0, 3, 0, 22), Position = UDim2.new(0, 9, 0.5, -11), BackgroundColor3 = d[2], BorderSizePixel = 0}, card)
			corner(ab, 2)
			local num = new("TextLabel", {
				Size = UDim2.new(1, -22, 0, 22),
				Position = UDim2.new(0, 18, 0, 8),
				BackgroundTransparency = 1,
				Text = "0",
				Font = Enum.Font.GothamBlack,
				TextSize = 17,
				TextColor3 = C.text,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, card)
			new("TextLabel", {
				Size = UDim2.new(1, -22, 0, 12),
				Position = UDim2.new(0, 18, 0, 31),
				BackgroundTransparency = 1,
				Text = d[1],
				Font = Enum.Font.GothamBold,
				TextSize = 8,
				TextColor3 = C.faint,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, card)
			table.insert(kpiRefs, num)
		end

		Hub.refreshKPI = function()
			kpiRefs[1].Text = tostring(#SCRIPTS_DATA)
			kpiRefs[2].Text = tostring(#cfg.MyScripts)
			kpiRefs[3].Text = tostring(#cfg.AutoInject)
			if heroStats and heroStats.Parent then
				heroStats.Text = #SCRIPTS_DATA .. " встроенных  •  " .. #cfg.MyScripts .. " моих  •  " .. #cfg.AutoInject .. " правил"
			end
		end
		Hub.refreshKPI()

		local artRow = btnRow(pageHub, 32)
		smallBtn(artRow, "Сменить арт", function()
			local pool = {"proc:studs", "proc:base", "proc:rings", "proc:grid", "proc:dots", CLASSIC.sky, CLASSIC.water}
			cfg.Art.bg.Src = pool[math.random(1, #pool)]
			cfg.Art.bg.Rot = math.random(-25, 25)
			applyArt()
			save()
			notify("Арт обновлён", cfg.Art.bg.Src, 2)
		end, 1 / 3)
		smallBtn(artRow, "Случайный цвет", function()
			cfg.Rainbow = false
			local c = Color3.fromHSV(math.random(), 0.8 + math.random() * 0.2, 1)
			cfg.Theme = {R = math.floor(c.R * 255 + 0.5), G = math.floor(c.G * 255 + 0.5), B = math.floor(c.B * 255 + 0.5)}
			setTheme(c)
			save()
		end, 1 / 3)
		smallBtn(artRow, "Арт-директор", function()
			switchTab("cfg")
		end, 1 / 3)

		slider(pageHub, "Насыщенность баннера", 0, 1, function()
			return cfg.Art.hero.Alpha
		end, function(v)
			cfg.Art.hero.Alpha = math.floor(v * 100) / 100
			applyArt()
		end, function(v)
			return math.floor(v * 100) .. "%"
		end)

		section(pageHub, "КАТАЛОГ")
		local hubSearch = input(pageHub, "Поиск по названию...")
		local chipBar = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1}, pageHub)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, chipBar)
		local hubCount = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = C.faint,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, pageHub)
		local hubList = holder(pageHub)
		local hubCategory = "Все"
		local hubRows = {}
		local chips = {}

		local function filterHub()
			local q = string.lower(trim(hubSearch.Text))
			local shown = 0
			for _, r in ipairs(hubRows) do
				local okCat = (hubCategory == "Все" or r.tag == hubCategory)
				local okQ = (q == "" or string.find(string.lower(r.name), q, 1, true) ~= nil)
				r.frame.Visible = okCat and okQ
				if r.frame.Visible then
					shown = shown + 1
				end
			end
			hubCount.Text = shown .. " из " .. #SCRIPTS_DATA .. "   •   " .. hubCategory
			for _, c in ipairs(chips) do
				if c.name == hubCategory then
					c.b.BackgroundColor3 = theme
					c.b.TextColor3 = contrast(theme)
				else
					c.b.BackgroundColor3 = C.raised
					c.b.TextColor3 = C.dim
				end
			end
			local e = hubList:FindFirstChild("EmptyState")
			if shown == 0 and not e then
				new("TextLabel", {
					Name = "EmptyState",
					Size = UDim2.new(1, 0, 0, 44),
					BackgroundTransparency = 1,
					LayoutOrder = 999,
					Text = "Ничего не найдено. Очисти поиск или выбери «Все».",
					Font = Enum.Font.Gotham,
					TextSize = 11,
					TextColor3 = C.faint,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
				}, hubList)
			elseif shown > 0 and e then
				e:Destroy()
			end
		end

		for _, name in ipairs(CATEGORIES) do
			local b = new("TextButton", {
				Size = UDim2.new(0.2, -4, 1, 0),
				BackgroundColor3 = C.raised,
				Text = name,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = C.dim,
				AutoButtonColor = false,
				BorderSizePixel = 0,
			}, chipBar)
			corner(b, 13)
			table.insert(chips, {b = b, name = name})
			b.MouseButton1Click:Connect(function()
				hubCategory = name
				filterHub()
				play("click")
			end)
		end
		table.insert(refreshers, {chipBar, filterHub})

		for _, data in ipairs(SCRIPTS_DATA) do
			local card = new("TextButton", {
				Size = UDim2.new(1, 0, 0, 56),
				BackgroundColor3 = C.surface,
				Text = "",
				AutoButtonColor = false,
				BorderSizePixel = 0,
				ClipsDescendants = true,
			}, hubList)
			corner(card, 11)
			local ci = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Tile}, card)
			registerCardArt(card, ci)
			local st = new("UIStroke", {Thickness = 1, Transparency = 0.6, Color = C.line}, card)

			local mono = new("Frame", {
				Size = UDim2.new(0, 34, 0, 34),
				Position = UDim2.new(0, 10, 0.5, -17),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 0.12,
				BorderSizePixel = 0,
				ClipsDescendants = true,
			}, card)
			corner(mono, 10)
			bindGradient(new("UIGradient", {Rotation = 45}, mono))
			new("ImageLabel", {
				Size = UDim2.new(0, 26, 0, 26),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				BackgroundTransparency = 1,
				Image = SMILEY,
				ScaleType = Enum.ScaleType.Fit,
			}, mono)

			new("TextLabel", {
				Size = UDim2.new(1, -106, 0, 17),
				Position = UDim2.new(0, 52, 0, 10),
				BackgroundTransparency = 1,
				Text = data.Name,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = C.text,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, card)
			local tagLbl = new("TextLabel", {
				Size = UDim2.new(1, -106, 0, 14),
				Position = UDim2.new(0, 52, 0, 28),
				BackgroundTransparency = 1,
				Text = data.Tag .. "  •  " .. hostOf(data.Url),
				Font = Enum.Font.Gotham,
				TextSize = 10,
				TextColor3 = C.faint,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, card)
			local run = new("TextLabel", {
				Size = UDim2.new(0, 32, 0, 30),
				Position = UDim2.new(1, -42, 0.5, -15),
				BackgroundColor3 = theme,
				Text = "▶",
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = contrast(theme),
			}, card)
			corner(run, 9)
			bindTheme(run, "BackgroundColor3")
			table.insert(accentTexts, run)

			local busy = false
			card.MouseButton1Click:Connect(function()
				if busy then
					return
				end
				play("click")
				execUrl(data.Url, data.Name, function(state)
					if not card.Parent then
						return
					end
					if state == "loading" then
						busy = true
						run.Text = "•"
						tagLbl.Text = "загрузка..."
						tagLbl.TextColor3 = theme
					elseif state == "ok" then
						run.Text = "✓"
						tagLbl.Text = "запущено"
						tagLbl.TextColor3 = C.ok
						tw(card, 0.15, {BackgroundColor3 = Color3.fromRGB(18, 46, 30)})
						task.delay(2.2, function()
							if not card.Parent then
								return
							end
							busy = false
							run.Text = "▶"
							tagLbl.Text = data.Tag .. "  •  " .. hostOf(data.Url)
							tagLbl.TextColor3 = C.faint
							tw(card, 0.2, {BackgroundColor3 = C.surface})
						end)
					else
						busy = false
						run.Text = "▶"
						tagLbl.Text = "ошибка — смотри уведомление"
						tagLbl.TextColor3 = C.bad
						task.delay(2.4, function()
							if not card.Parent then
								return
							end
							tagLbl.Text = data.Tag .. "  •  " .. hostOf(data.Url)
							tagLbl.TextColor3 = C.faint
						end)
					end
				end)
			end)
			card.MouseEnter:Connect(function()
				tw(card, 0.15, {BackgroundColor3 = C.raised})
				st.Color = theme
				st.Transparency = 0.28
				tw(mono, 0.15, {BackgroundTransparency = 0})
			end)
			card.MouseLeave:Connect(function()
				tw(card, 0.15, {BackgroundColor3 = C.surface})
				st.Color = C.line
				st.Transparency = 0.6
				tw(mono, 0.15, {BackgroundTransparency = 0.12})
			end)
			table.insert(densityRows, {card, 56})
			table.insert(hubRows, {frame = card, name = data.Name, tag = data.Tag})
		end

		hubSearch:GetPropertyChangedSignal("Text"):Connect(filterHub)
		filterHub()
		applyDensity()
		applyArt()
	end)

	-- ================= МОИ =================
	buildPage(pageMy, "МОИ", function()
		hint(pageMy, "Вставь ссылку внизу и нажми «Сохранить». Коллекция живёт в конфиге и переживает перезаход.")
		segmented(pageMy, "Сортировка", {{"Порядок", "manual"}, {"Имя", "name"}, {"Недавние", "recent"}}, function()
			return cfg.SortMode
		end, function(v)
			cfg.SortMode = v
			if rebuildMy then
				rebuildMy()
			end
		end)
		local mySearch = input(pageMy, "Поиск в моих скриптах...")
		local myCount = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = "",
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = C.faint,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, pageMy)
		local myList = holder(pageMy)

		local function autoName(url)
			local last = url:match("([^/]+)$") or "Скрипт"
			last = last:gsub("%.lua$", "")
			last = last:gsub("%%20", " ")
			last = last:gsub("[_%-]", " ")
			last = trim(last)
			if last == "" then
				last = "Скрипт"
			end
			return string.sub(last, 1, 30)
		end

		local function editScript(index)
			local s = cfg.MyScripts[index]
			if not s then
				return
			end
			openModal("Изменить скрипт", 310, function(b, close)
				local nameBox = input(b, "Название", s.Name)
				local urlBox = input(b, "https://...", s.Url)
				button(b, "Сохранить изменения", function()
					local n = trim(nameBox.Text)
					local u = trim(urlBox.Text)
					if u == "" then
						notify("Пустая ссылка", "Поле URL не может быть пустым", 4)
						return
					end
					if n ~= "" then
						s.Name = n
					else
						s.Name = autoName(u)
					end
					s.Url = u
					saveNow()
					close()
					rebuildMy()
					notify("Сохранено", s.Name, 2.5)
				end, true)
				local mr = btnRow(b, 34)
				smallBtn(mr, "Выше", function()
					if index > 1 then
						local tmp = cfg.MyScripts[index]
						cfg.MyScripts[index] = cfg.MyScripts[index - 1]
						cfg.MyScripts[index - 1] = tmp
						saveNow()
						close()
						rebuildMy()
					end
				end)
				smallBtn(mr, "Ниже", function()
					if index < #cfg.MyScripts then
						local tmp = cfg.MyScripts[index]
						cfg.MyScripts[index] = cfg.MyScripts[index + 1]
						cfg.MyScripts[index + 1] = tmp
						saveNow()
						close()
						rebuildMy()
					end
				end)
				button(b, "Удалить скрипт", function()
					close()
					confirm("Удалить «" .. tostring(s.Name) .. "»?", "Вернуть можно кнопкой «Отменить» в уведомлении.", "Удалить", function()
						local removed = table.remove(cfg.MyScripts, index)
						saveNow()
						rebuildMy()
						notify("Удалено", removed and removed.Name or "", 6, "Отменить", function()
							table.insert(cfg.MyScripts, math.min(index, #cfg.MyScripts + 1), removed)
							saveNow()
							rebuildMy()
						end)
					end)
				end)
				button(b, "Закрыть", close)
			end)
		end

		rebuildMy = function()
			clearHolder(myList)
			local order = {}
			for i, s in ipairs(cfg.MyScripts) do
				table.insert(order, {s = s, i = i})
			end
			table.sort(order, function(a, b)
				local fa = a.s.Fav and true or false
				local fb = b.s.Fav and true or false
				if fa ~= fb then
					return fa
				end
				if cfg.SortMode == "name" then
					return string.lower(tostring(a.s.Name)) < string.lower(tostring(b.s.Name))
				end
				if cfg.SortMode == "recent" then
					return (a.s.Last or 0) > (b.s.Last or 0)
				end
				return a.i < b.i
			end)

			local q = string.lower(trim(mySearch.Text))
			local shown = 0
			for _, e in ipairs(order) do
				local s = e.s
				local idx = e.i
				local match = q == ""
					or string.find(string.lower(tostring(s.Name)), q, 1, true) ~= nil
					or string.find(string.lower(tostring(s.Url)), q, 1, true) ~= nil
				if match then
					shown = shown + 1
					local card = new("TextButton", {
						Size = UDim2.new(1, 0, 0, 56),
						BackgroundColor3 = C.surface,
						Text = "",
						AutoButtonColor = false,
						BorderSizePixel = 0,
						ClipsDescendants = true,
					}, myList)
					corner(card, 11)
					local ci = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Tile}, card)
					registerCardArt(card, ci)
					local st = new("UIStroke", {Thickness = 1, Transparency = 0.6, Color = C.line}, card)

					local mono = new("Frame", {
						Size = UDim2.new(0, 30, 0, 30),
						Position = UDim2.new(0, 10, 0.5, -15),
						BackgroundColor3 = Color3.new(1, 1, 1),
						BackgroundTransparency = 0.12,
						BorderSizePixel = 0,
						ClipsDescendants = true,
					}, card)
					corner(mono, 9)
					bindGradient(new("UIGradient", {Rotation = 45}, mono))
					new("ImageLabel", {
						Size = UDim2.new(0, 22, 0, 22),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						BackgroundTransparency = 1,
						Image = SMILEY,
						ScaleType = Enum.ScaleType.Fit,
					}, mono)

					local runs = s.Runs or 0
					local suffix = ""
					if runs > 0 then
						suffix = "   ×" .. runs
					end
					local nameLbl = new("TextLabel", {
						Size = UDim2.new(1, -128, 0, 17),
						Position = UDim2.new(0, 48, 0, 10),
						BackgroundTransparency = 1,
						Text = tostring(s.Name) .. suffix,
						Font = Enum.Font.GothamBold,
						TextSize = 12,
						TextColor3 = C.text,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, card)
					local urlLbl = new("TextLabel", {
						Size = UDim2.new(1, -128, 0, 14),
						Position = UDim2.new(0, 48, 0, 28),
						BackgroundTransparency = 1,
						Text = tostring(s.Url),
						Font = Enum.Font.Gotham,
						TextSize = 10,
						TextColor3 = C.faint,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, card)

					local favTxt = "☆"
					local favCol = C.dim
					if s.Fav then
						favTxt = "★"
						favCol = C.warn
					end
					local fav = new("TextButton", {
						Size = UDim2.new(0, 28, 0, 28),
						Position = UDim2.new(1, -74, 0.5, -14),
						BackgroundColor3 = C.hover,
						Text = favTxt,
						Font = Enum.Font.GothamBold,
						TextSize = 13,
						TextColor3 = favCol,
						AutoButtonColor = false,
						BorderSizePixel = 0,
						ZIndex = 3,
					}, card)
					corner(fav, 8)
					fav.MouseButton1Click:Connect(function()
						s.Fav = not s.Fav
						save()
						rebuildMy()
						play("switch")
					end)
					local edit = new("TextButton", {
						Size = UDim2.new(0, 28, 0, 28),
						Position = UDim2.new(1, -40, 0.5, -14),
						BackgroundColor3 = C.hover,
						Text = "…",
						Font = Enum.Font.GothamBold,
						TextSize = 15,
						TextColor3 = C.dim,
						AutoButtonColor = false,
						BorderSizePixel = 0,
						ZIndex = 3,
					}, card)
					corner(edit, 8)
					edit.MouseButton1Click:Connect(function()
						play("click")
						editScript(idx)
					end)

					card.MouseButton1Click:Connect(function()
						s.Runs = (s.Runs or 0) + 1
						s.Last = os.time()
						save()
						nameLbl.Text = tostring(s.Name) .. "   ×" .. s.Runs
						play("click")
						execUrl(s.Url, s.Name, function(state)
							if not card.Parent then
								return
							end
							if state == "loading" then
								urlLbl.Text = "загрузка..."
								urlLbl.TextColor3 = theme
							elseif state == "ok" then
								urlLbl.Text = "запущено"
								urlLbl.TextColor3 = C.ok
								tw(card, 0.15, {BackgroundColor3 = Color3.fromRGB(18, 46, 30)})
								task.delay(2.2, function()
									if not card.Parent then
										return
									end
									urlLbl.Text = tostring(s.Url)
									urlLbl.TextColor3 = C.faint
									tw(card, 0.2, {BackgroundColor3 = C.surface})
								end)
							else
								urlLbl.Text = "ошибка — смотри уведомление"
								urlLbl.TextColor3 = C.bad
								task.delay(2.4, function()
									if card.Parent then
										urlLbl.Text = tostring(s.Url)
										urlLbl.TextColor3 = C.faint
									end
								end)
							end
						end)
					end)
					card.MouseEnter:Connect(function()
						tw(card, 0.15, {BackgroundColor3 = C.raised})
						st.Color = theme
						st.Transparency = 0.28
					end)
					card.MouseLeave:Connect(function()
						tw(card, 0.15, {BackgroundColor3 = C.surface})
						st.Color = C.line
						st.Transparency = 0.6
					end)
				end
			end

			myCount.Text = shown .. " из " .. #cfg.MyScripts .. "   •   избранное сверху"
			if shown == 0 then
				if #cfg.MyScripts == 0 then
					emptyLabel(myList, "Пока пусто. Вставь ссылку внизу → «Сохранить». Название придумаю сам, переименовать — через «…».")
				else
					emptyLabel(myList, "По этому запросу ничего нет — очисти поиск.")
				end
			end
			setPageHead()
			if Hub.refreshKPI then
				Hub.refreshKPI()
			end
			applyArt()
		end

		mySearch:GetPropertyChangedSignal("Text"):Connect(function()
			rebuildMy()
		end)

		quickBox = new("TextBox", {
			Size = UDim2.new(1, -22, 0, 36),
			Position = UDim2.new(0, 12, 1, -86),
			BackgroundColor3 = C.surface,
			Text = "",
			PlaceholderText = "Ссылка на скрипт: https://...",
			PlaceholderColor3 = C.faint,
			TextColor3 = C.text,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0,
			Visible = false,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 4,
		}, canvas)
		corner(quickBox, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, quickBox)
		local qs = new("UIStroke", {Thickness = 1, Transparency = 0.35, Color = C.line}, quickBox)
		quickBox.Focused:Connect(function()
			qs.Color = theme
			qs.Transparency = 0
		end)
		quickBox.FocusLost:Connect(function()
			qs.Color = C.line
			qs.Transparency = 0.35
		end)

		quickBar = btnRow(canvas, 38)
		quickBar.Size = UDim2.new(1, -22, 0, 38)
		quickBar.Position = UDim2.new(0, 12, 1, -44)
		quickBar.Visible = false
		quickBar.ZIndex = 4

		local runBtn = new("TextButton", {
			Size = UDim2.new(0.5, -4, 1, 0),
			BackgroundColor3 = theme,
			Text = "ЗАПУСТИТЬ",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, quickBar)
		corner(runBtn, 10)
		bindTheme(runBtn, "BackgroundColor3")
		table.insert(accentTexts, runBtn)
		bindGradient(new("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.18),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}, runBtn))

		local saveBtn = new("TextButton", {
			Size = UDim2.new(0.5, -4, 1, 0),
			BackgroundColor3 = C.hover,
			Text = "СОХРАНИТЬ",
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.text,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, quickBar)
		corner(saveBtn, 10)
		bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.35}, saveBtn), "Color")

		runBtn.MouseButton1Click:Connect(function()
			play("click")
			execUrl(quickBox.Text, "Своя ссылка")
		end)
		saveBtn.MouseButton1Click:Connect(function()
			local u = trim(quickBox.Text)
			if not u:match("^https?://") then
				notify("Нужна ссылка", "Адрес должен начинаться с http:// или https://", 4)
				play("bad")
				return
			end
			for _, s in ipairs(cfg.MyScripts) do
				if s.Url == u then
					notify("Уже сохранено", s.Name, 3)
					play("bad")
					return
				end
			end
			local nm = autoName(u)
			table.insert(cfg.MyScripts, {Name = nm, Url = u, Fav = false, Runs = 0, Last = 0})
			quickBox.Text = ""
			saveNow()
			rebuildMy()
			play("ok")
			notify("Добавлено в «МОИ»", nm, 3)
		end)

		rebuildMy()
	end)

	-- ================= АВТОМАТИКА =================
	buildPage(pageAuto, "АВТО", function()
		local pidCard = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.surface, BorderSizePixel = 0}, pageAuto)
		corner(pidCard, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -112, 1, 0),
			Position = UDim2.new(0, 12, 0, 0),
			BackgroundTransparency = 1,
			Text = "PlaceId: " .. PLACE_ID,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, pidCard)
		local cp = new("TextButton", {
			Size = UDim2.new(0, 92, 0, 26),
			Position = UDim2.new(1, -102, 0.5, -13),
			BackgroundColor3 = C.hover,
			Text = "Скопировать",
			Font = Enum.Font.GothamMedium,
			TextSize = 10,
			TextColor3 = C.text,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, pidCard)
		corner(cp, 8)
		cp.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then
				pcall(setclipboard, PLACE_ID)
			end
			play("click")
			notify("PlaceId скопирован", PLACE_ID, 2.5)
		end)

		section(pageAuto, "ПРАВИЛА ЗАПУСКА")
		hint(pageAuto, "Скрипт сам запустится при заходе в нужный плейс. Звёздочка * = любой плейс.")
		toggle(pageAuto, "Автоинжект включён", function()
			return cfg.AutoInjectEnabled
		end, function(v)
			cfg.AutoInjectEnabled = v
		end)
		local aiPlace = input(pageAuto, "Place ID (или *)")
		local fr = btnRow(pageAuto, 30)
		smallBtn(fr, "Текущий плейс", function()
			aiPlace.Text = PLACE_ID
		end)
		smallBtn(fr, "Любой (*)", function()
			aiPlace.Text = "*"
		end)
		local aiUrl = input(pageAuto, "https://raw.../script.lua")
		local aiHolder = holder(pageAuto)
		local rebuildAuto

		rebuildAuto = function()
			clearHolder(aiHolder)
			if #cfg.AutoInject == 0 then
				emptyLabel(aiHolder, "Правил нет — добавь первое кнопкой ниже.")
				return
			end
			for i, e in ipairs(cfg.AutoInject) do
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = C.surface, BorderSizePixel = 0}, aiHolder)
				corner(f, 10)
				local head = "PlaceId " .. tostring(e.PlaceId)
				if tostring(e.PlaceId) == "*" then
					head = "ЛЮБОЙ ПЛЕЙС"
				end
				if tostring(e.PlaceId) == PLACE_ID then
					head = head .. "  • ты здесь"
				end
				local nm = new("TextLabel", {
					Size = UDim2.new(1, -118, 0, 18),
					Position = UDim2.new(0, 12, 0, 6),
					BackgroundTransparency = 1,
					Text = head,
					Font = Enum.Font.GothamBold,
					TextSize = 11,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
				}, f)
				bindTheme(nm, "TextColor3")
				new("TextLabel", {
					Size = UDim2.new(1, -118, 0, 14),
					Position = UDim2.new(0, 12, 0, 25),
					BackgroundTransparency = 1,
					Text = tostring(e.Url),
					Font = Enum.Font.Gotham,
					TextSize = 10,
					TextColor3 = C.faint,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
				}, f)
				local tgl = new("TextButton", {
					Size = UDim2.new(0, 34, 0, 26),
					Position = UDim2.new(1, -106, 0.5, -13),
					BackgroundColor3 = C.hover,
					Text = e.Enabled and "ON" or "OFF",
					Font = Enum.Font.GothamBold,
					TextSize = 10,
					AutoButtonColor = false,
					BorderSizePixel = 0,
					TextColor3 = e.Enabled and theme or C.dim,
				}, f)
				corner(tgl, 7)
				tgl.MouseButton1Click:Connect(function()
					e.Enabled = not e.Enabled
					if e.Enabled then
						tgl.Text = "ON"
						tgl.TextColor3 = theme
					else
						tgl.Text = "OFF"
						tgl.TextColor3 = C.dim
					end
					save()
					play("switch")
				end)
				table.insert(refreshers, {tgl, function()
					if e.Enabled then
						tgl.TextColor3 = theme
					end
				end})
				local run = new("TextButton", {
					Size = UDim2.new(0, 28, 0, 26),
					Position = UDim2.new(1, -68, 0.5, -13),
					BackgroundColor3 = C.hover,
					Text = "▶",
					Font = Enum.Font.GothamBold,
					TextSize = 11,
					TextColor3 = C.text,
					AutoButtonColor = false,
					BorderSizePixel = 0,
				}, f)
				corner(run, 7)
				run.MouseButton1Click:Connect(function()
					play("click")
					execUrl(e.Url, "Автоинжект")
				end)
				local del = new("TextButton", {
					Size = UDim2.new(0, 26, 0, 26),
					Position = UDim2.new(1, -36, 0.5, -13),
					BackgroundColor3 = Color3.fromRGB(52, 22, 24),
					Text = "×",
					Font = Enum.Font.GothamBold,
					TextSize = 15,
					TextColor3 = C.bad,
					AutoButtonColor = false,
					BorderSizePixel = 0,
				}, f)
				corner(del, 7)
				del.MouseButton1Click:Connect(function()
					local removed = table.remove(cfg.AutoInject, i)
					saveNow()
					rebuildAuto()
					setPageHead()
					play("switch")
					if Hub.refreshKPI then
						Hub.refreshKPI()
					end
					notify("Правило удалено", tostring(removed and removed.PlaceId), 6, "Отменить", function()
						table.insert(cfg.AutoInject, math.min(i, #cfg.AutoInject + 1), removed)
						saveNow()
						rebuildAuto()
						setPageHead()
						if Hub.refreshKPI then
							Hub.refreshKPI()
						end
					end)
				end)
			end
		end

		button(pageAuto, "ДОБАВИТЬ ПРАВИЛО", function()
			local pid = trim(aiPlace.Text)
			local url = trim(aiUrl.Text)
			if pid == "" or url == "" then
				notify("Заполни оба поля", "Place ID и ссылка на скрипт", 4)
				return
			end
			if pid ~= "*" and not tonumber(pid) then
				notify("Неверный Place ID", "Только цифры или *", 4)
				return
			end
			if not url:match("^https?://") then
				notify("Нужна ссылка", "http:// или https://", 4)
				return
			end
			table.insert(cfg.AutoInject, {PlaceId = pid, Url = url, Enabled = true})
			aiPlace.Text = ""
			aiUrl.Text = ""
			saveNow()
			rebuildAuto()
			setPageHead()
			play("ok")
			if Hub.refreshKPI then
				Hub.refreshKPI()
			end
			local msg = "PlaceId " .. pid
			if pid == "*" then
				msg = "для всех плейсов"
			end
			notify("Правило добавлено", msg, 3)
		end, true)
		rebuildAuto()

		section(pageAuto, "ЗАПУСКАТЬ ВСЕГДА")
		local arHolder = holder(pageAuto)
		local rebuildRun
		rebuildRun = function()
			clearHolder(arHolder)
			if #cfg.AutoRun == 0 then
				emptyLabel(arHolder, "Пусто. Эти ссылки запускаются в любом плейсе при старте хаба.")
				return
			end
			for i, u in ipairs(cfg.AutoRun) do
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.surface, BorderSizePixel = 0}, arHolder)
				corner(f, 10)
				local hit = new("TextButton", {
					Size = UDim2.new(1, -46, 1, 0),
					Position = UDim2.new(0, 12, 0, 0),
					BackgroundTransparency = 1,
					Text = u,
					Font = Enum.Font.Gotham,
					TextSize = 11,
					TextColor3 = C.text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					AutoButtonColor = false,
				}, f)
				hit.MouseButton1Click:Connect(function()
					play("click")
					execUrl(u, "Автозапуск")
				end)
				local del = new("TextButton", {
					Size = UDim2.new(0, 26, 0, 26),
					Position = UDim2.new(1, -34, 0.5, -13),
					BackgroundColor3 = Color3.fromRGB(52, 22, 24),
					Text = "×",
					Font = Enum.Font.GothamBold,
					TextSize = 15,
					TextColor3 = C.bad,
					AutoButtonColor = false,
					BorderSizePixel = 0,
				}, f)
				corner(del, 7)
				del.MouseButton1Click:Connect(function()
					local removed = table.remove(cfg.AutoRun, i)
					saveNow()
					rebuildRun()
					play("switch")
					notify("Удалено", "", 6, "Отменить", function()
						table.insert(cfg.AutoRun, math.min(i, #cfg.AutoRun + 1), removed)
						saveNow()
						rebuildRun()
					end)
				end)
			end
		end
		local arUrl = input(pageAuto, "https://raw.../script.lua")
		button(pageAuto, "ДОБАВИТЬ В АВТОЗАПУСК", function()
			local u = trim(arUrl.Text)
			if not u:match("^https?://") then
				notify("Нужна ссылка", "http:// или https://", 4)
				return
			end
			table.insert(cfg.AutoRun, u)
			arUrl.Text = ""
			saveNow()
			rebuildRun()
			play("ok")
			notify("Добавлено", "будет запускаться всегда", 3)
		end)
		rebuildRun()

		section(pageAuto, "AUTOEXEC")
		if hubUrl() ~= "" then
			hint(pageAuto, "Ссылка хаба задана:\n" .. hubUrl())
		else
			hint(pageAuto, "Ссылка хаба не задана. Впиши её в верхнюю строку скрипта HUB_URL — тогда хаб вернётся сам после перезахода.")
		end
		toggle(pageAuto, "Перезапуск при телепорте", function()
			return cfg.QueueOnTeleport
		end, function(v)
			cfg.QueueOnTeleport = v
			setupQueue()
		end)
		button(pageAuto, "СКОПИРОВАТЬ ЛОАДЕР", function()
			local code = loaderCode()
			if not code then
				notify("Сначала укажи HUB_URL", "Верхняя строка скрипта", 5)
				return
			end
			if typeof(setclipboard) == "function" then
				pcall(setclipboard, code)
			end
			notify("Лоадер скопирован", "Сохрани как .lua в папку autoexec", 6)
		end)
		button(pageAuto, "УСТАНОВИТЬ В AUTOEXEC", function()
			local code = loaderCode()
			if not code then
				notify("Сначала укажи HUB_URL", "Верхняя строка скрипта", 5)
				return
			end
			if not canSave then
				notify("Нет доступа к файлам", "Положи лоадер вручную", 5)
				return
			end
			local ok = false
			local folders = {"autoexec", "Autoexec", "AutoExec"}
			for _, folderName in ipairs(folders) do
				local wrote = pcall(function()
					writefile(folderName .. "/NormalniyHubV2.lua", code)
				end)
				if wrote then
					ok = true
					break
				end
			end
			if ok then
				play("ok")
				notify("Установлено", "Хаб запустится сам после перезахода", 6)
			else
				play("bad")
				notify("Не получилось", "Положи лоадер в autoexec вручную", 6)
			end
		end, true)
	end)

	-- ================= ТЕЛЕПОРТ =================
	local TP = {busy = false, cancel = false, failed = false}
	local lastJobId = game.JobId
	local lastPlaceId = game.PlaceId

	local function tpSay(t)
		if tpStatusLbl and tpStatusLbl.Parent then
			tpStatusLbl.Text = "Статус: " .. t
		end
	end

	local function rawTeleport(mode, jobId)
		local ok, err
		if mode == "same" or mode == "job" then
			ok, err = pcall(function()
				local o = Instance.new("TeleportOptions")
				o.ServerInstanceId = jobId
				TeleportService:TeleportAsync(lastPlaceId, {LocalPlayer}, o)
			end)
			if not ok then
				ok, err = pcall(function()
					TeleportService:TeleportToPlaceInstance(lastPlaceId, jobId, LocalPlayer)
				end)
			end
		else
			ok, err = pcall(function()
				TeleportService:TeleportAsync(lastPlaceId, {LocalPlayer})
			end)
			if not ok then
				ok, err = pcall(function()
					TeleportService:Teleport(lastPlaceId, LocalPlayer)
				end)
			end
		end
		return ok, err
	end

	local function startTeleport(mode, jobId, reason)
		if TP.busy then
			notify("Уже подключаюсь", "Дождись попытки или нажми «Стоп»", 3)
			return
		end
		if (mode == "same" or mode == "job") and (not jobId or jobId == "") then
			notify("Нет JobId", "Сервер ещё не определился — попробуй «Другой сервер»", 4)
			return
		end
		TP.busy = true
		TP.cancel = false
		TP.failed = false
		setupQueue()
		saveNow()
		setNet("busy", "ТЕЛЕПОРТ")
		notify("Перезаход", reason or "Подключаюсь к серверу", 3)
		play("swoosh")

		task.spawn(function()
			if cfg.RejoinDelay > 0 then
				tpSay("пауза " .. cfg.RejoinDelay .. " с")
				task.wait(cfg.RejoinDelay)
			end
			local current = mode
			local maxTries = math.max(1, math.floor(cfg.RejoinTries))
			for i = 1, maxTries do
				if not alive or TP.cancel then
					break
				end
				TP.failed = false
				local label = " • тот же сервер"
				if current == "other" then
					label = " • другой сервер"
				end
				tpSay("попытка " .. i .. "/" .. maxTries .. label)
				local ok, err = rawTeleport(current, jobId)
				if not ok then
					TP.failed = true
					tpSay("отказ: " .. tostring(err):sub(1, 46))
				else
					tpSay("телепорт запущен — жду сервер")
				end
				local t0 = os.clock()
				while alive and not TP.cancel and (os.clock() - t0) < 5 do
					if TP.failed then
						break
					end
					task.wait(0.15)
				end
				if not alive then
					return
				end
				if TP.cancel then
					break
				end
				if current == "same" and cfg.RejoinAnyServer and i >= cfg.RejoinFallbackAfter then
					current = "other"
					tpSay("тот сервер недоступен — беру другой")
				end
				task.wait(0.35)
			end
			TP.busy = false
			if alive then
				if TP.cancel then
					tpSay("остановлено вручную")
					setNet("ok", "В СЕТИ")
				else
					tpSay("не удалось — попробуй ещё раз")
					setNet("bad", "НЕТ СВЯЗИ")
					notify("Перезаход не удался", "Сервер закрыт или экзекутор блокирует телепорт", 6)
					play("bad")
				end
			end
		end)
	end

	conn(TeleportService.TeleportInitFailed, function(plr, result)
		if plr ~= LocalPlayer then
			return
		end
		TP.failed = true
		tpSay("отклонено: " .. tostring(result))
		if not TP.busy and cfg.AutoRejoin then
			task.delay(0.4, function()
				if alive and not TP.busy then
					local mode = "same"
					if cfg.RejoinAnyServer then
						mode = "other"
					end
					startTeleport(mode, lastJobId, "Повтор телепорта")
				end
			end)
		end
	end)

	pcall(function()
		conn(LocalPlayer.OnTeleport, function(state)
			if state == Enum.TeleportState.Failed then
				TP.failed = true
				tpSay("сбой телепорта")
			elseif state == Enum.TeleportState.Started or state == Enum.TeleportState.InProgress then
				setNet("busy", "ПЕРЕХОД")
				tpSay("переход на сервер...")
			end
		end)
	end)

	local function kickDetected(msg)
		if not cfg.AutoRejoin or TP.busy then
			return
		end
		setNet("bad", "КИК")
		startTeleport("same", lastJobId, "Кик: " .. tostring(msg):sub(1, 60))
	end

	task.spawn(function()
		while alive do
			if game.JobId ~= "" then
				lastJobId = game.JobId
			end
			task.wait(0.6)
			if cfg.AutoRejoin and not TP.busy then
				local ok, msg = pcall(function()
					return GuiService:GetErrorMessage()
				end)
				if ok and type(msg) == "string" and msg ~= "" then
					kickDetected(msg)
				end
			end
		end
	end)

	conn(GuiService.ErrorMessageChanged, function(msg)
		local m = tostring(msg or "")
		if m ~= "" then
			task.delay(0.15, function()
				kickDetected(m)
			end)
		end
	end)

	task.spawn(function()
		local overlay
		pcall(function()
			local pg = CoreGui:WaitForChild("RobloxPromptGui", 15)
			if pg then
				overlay = pg:WaitForChild("promptOverlay", 15)
			end
		end)
		if not overlay or not alive then
			return
		end
		conn(overlay.ChildAdded, function(child)
			if child.Name ~= "ErrorPrompt" then
				return
			end
			task.spawn(function()
				task.wait(0.35)
				local parts = {}
				pcall(function()
					for _, d in ipairs(child:GetDescendants()) do
						if d:IsA("TextLabel") and d.Text ~= "" then
							table.insert(parts, d.Text)
						end
					end
				end)
				kickDetected(table.concat(parts, " "))
			end)
		end)
	end)

	buildPage(pageSrv, "СЕРВЕР", function()
		local jc = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.surface, BorderSizePixel = 0}, pageSrv)
		corner(jc, 10)
		local jobText = "—"
		if game.JobId ~= "" then
			jobText = string.sub(game.JobId, 1, 14) .. "..."
		end
		new("TextLabel", {
			Size = UDim2.new(1, -112, 1, 0),
			Position = UDim2.new(0, 12, 0, 0),
			BackgroundTransparency = 1,
			Text = "JobId: " .. jobText,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, jc)
		local cj = new("TextButton", {
			Size = UDim2.new(0, 92, 0, 26),
			Position = UDim2.new(1, -102, 0.5, -13),
			BackgroundColor3 = C.hover,
			Text = "Скопировать",
			Font = Enum.Font.GothamMedium,
			TextSize = 10,
			TextColor3 = C.text,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, jc)
		corner(cj, 8)
		cj.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then
				pcall(setclipboard, game.JobId)
			end
			play("click")
			notify("JobId скопирован", game.JobId, 4)
		end)

		button(pageSrv, "ПЕРЕЗАЙТИ НА ТОТ ЖЕ СЕРВЕР", function()
			local job = lastJobId
			if job == "" then
				job = game.JobId
			end
			startTeleport("same", job, "Мгновенный перезаход")
		end, true)

		local sr = btnRow(pageSrv, 34)
		smallBtn(sr, "Другой сервер", function()
			startTeleport("other", nil, "Ищу другой сервер")
		end)
		smallBtn(sr, "Стоп", function()
			if TP.busy then
				TP.cancel = true
				tpSay("останавливаю...")
			else
				notify("Нечего останавливать", "", 2)
			end
		end)

		local sr2 = btnRow(pageSrv, 34)
		smallBtn(sr2, "Запомнить сервер", function()
			cfg.SavedJobId = game.JobId
			saveNow()
			play("ok")
			notify("Сервер запомнен", string.sub(game.JobId, 1, 22) .. "...", 4)
		end)
		smallBtn(sr2, "Вернуться к нему", function()
			if trim(cfg.SavedJobId) == "" then
				notify("Нет сохранённого сервера", "Нажми «Запомнить сервер»", 4)
				return
			end
			startTeleport("job", cfg.SavedJobId, "Возврат к сохранённому")
		end)

		tpStatusLbl = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = "Статус: ожидание",
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = C.faint,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, pageSrv)

		section(pageSrv, "СПИСОК СЕРВЕРОВ")
		local srvHolder = holder(pageSrv)
		local srvState = hint(pageSrv, "Нажми «Обновить» — покажу публичные серверы этого плейса.")

		local function loadServers()
			clearHolder(srvHolder)
			srvState.Text = "Загружаю список..."
			task.spawn(function()
				local url = "https://games.roblox.com/v1/games/" .. PLACE_ID .. "/servers/Public?sortOrder=Asc&limit=12&excludeFullGames=true"
				local ok, body = pcall(function()
					return game:HttpGet(url)
				end)
				local ok2, data = pcall(function()
					return HttpService:JSONDecode(body)
				end)
				if not alive then
					return
				end
				if not ok or not ok2 or type(data) ~= "table" or type(data.data) ~= "table" or #data.data == 0 then
					srvState.Text = "Список недоступен в этом экзекуторе. «Другой сервер» работает без API."
					return
				end
				srvState.Text = "Найдено серверов: " .. #data.data
				for _, s in ipairs(data.data) do
					local f = new("Frame", {Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.surface, BorderSizePixel = 0}, srvHolder)
					corner(f, 10)
					new("UIStroke", {Thickness = 1, Transparency = 0.65, Color = C.line}, f)
					local load = tonumber(s.playing) or 0
					local cap = tonumber(s.maxPlayers) or 1
					local col = C.ok
					if load / cap > 0.8 then
						col = C.warn
					end
					new("Frame", {Size = UDim2.new(0, 3, 0, 22), Position = UDim2.new(0, 9, 0.5, -11), BackgroundColor3 = col, BorderSizePixel = 0}, f)
					new("TextLabel", {
						Size = UDim2.new(1, -108, 0, 16),
						Position = UDim2.new(0, 18, 0, 6),
						BackgroundTransparency = 1,
						Text = "Игроков " .. load .. " / " .. cap .. "   •   пинг " .. tostring(s.ping or "?"),
						Font = Enum.Font.GothamBold,
						TextSize = 11,
						TextColor3 = C.text,
						TextXAlignment = Enum.TextXAlignment.Left,
					}, f)
					new("TextLabel", {
						Size = UDim2.new(1, -108, 0, 13),
						Position = UDim2.new(0, 18, 0, 23),
						BackgroundTransparency = 1,
						Text = string.sub(tostring(s.id), 1, 26),
						Font = Enum.Font.Gotham,
						TextSize = 9,
						TextColor3 = C.faint,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, f)
					local join = new("TextButton", {
						Size = UDim2.new(0, 74, 0, 26),
						Position = UDim2.new(1, -84, 0.5, -13),
						BackgroundColor3 = theme,
						Text = "ЗАЙТИ",
						Font = Enum.Font.GothamBold,
						TextSize = 10,
						AutoButtonColor = false,
						BorderSizePixel = 0,
					}, f)
					corner(join, 8)
					bindTheme(join, "BackgroundColor3")
					table.insert(accentTexts, join)
					join.MouseButton1Click:Connect(function()
						startTeleport("job", tostring(s.id), "Захожу на выбранный сервер")
					end)
				end
			end)
		end
		button(pageSrv, "ОБНОВИТЬ СПИСОК", loadServers)

		section(pageSrv, "АВТОПЕРЕЗАХОД")
		toggle(pageSrv, "Возвращаться при кике", function()
			return cfg.AutoRejoin
		end, function(v)
			cfg.AutoRejoin = v
		end)
		slider(pageSrv, "Пауза перед возвратом", 0, 10, function()
			return cfg.RejoinDelay
		end, function(v)
			cfg.RejoinDelay = math.floor(v)
		end, function(v)
			return math.floor(v) .. " с"
		end)
		slider(pageSrv, "Попыток", 1, 15, function()
			return cfg.RejoinTries
		end, function(v)
			cfg.RejoinTries = math.floor(v)
		end, function(v)
			return math.floor(v) .. " раз"
		end)
		slider(pageSrv, "С какой попытки брать другой", 1, 6, function()
			return cfg.RejoinFallbackAfter
		end, function(v)
			cfg.RejoinFallbackAfter = math.floor(v)
		end, function(v)
			return "с " .. math.floor(v) .. "-й"
		end)
		toggle(pageSrv, "Если сервер закрыт — любой другой", function()
			return cfg.RejoinAnyServer
		end, function(v)
			cfg.RejoinAnyServer = v
		end)
		local jobBox = input(pageSrv, "JobId сервера, куда зайти", cfg.SavedJobId)
		button(pageSrv, "ЗАЙТИ ПО JOB ID", function()
			local j = trim(jobBox.Text)
			if j == "" then
				notify("Пустой JobId", "Вставь id сервера", 4)
				return
			end
			cfg.SavedJobId = j
			saveNow()
			startTeleport("job", j, "Захожу по JobId")
		end)
		hint(pageSrv, "Перезаход стартует сразу: TeleportAsync, при отказе мгновенный повтор, со 2-й попытки другой сервер. Кик ловится тремя детекторами за доли секунды.")
	end)

	-- ================= АРТ И ОПЦИИ =================
	buildPage(pageCfg, "ОПЦИИ", function()
		section(pageCfg, "ЦВЕТ СИСТЕМЫ")
		local hue, sat, val = theme:ToHSV()
		local rainbowRefresh

		local pf = new("Frame", {Size = UDim2.new(1, 0, 0, 148), BackgroundTransparency = 1}, pageCfg)
		local sv = new("Frame", {Size = UDim2.new(1, -34, 1, 0), BackgroundColor3 = Color3.fromHSV(hue, 1, 1), BorderSizePixel = 0, Active = true}, pf)
		corner(sv, 8)
		local wo = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, sv)
		corner(wo, 8)
		new("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}, wo)
		local bo = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, sv)
		corner(bo, 8)
		new("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}, bo)
		local cur = new("Frame", {Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 5}, sv)
		corner(cur, 7)
		new("UIStroke", {Thickness = 2, Color = Color3.new(1, 1, 1)}, cur)

		local hb = new("Frame", {Size = UDim2.new(0, 22, 1, 0), Position = UDim2.new(1, -22, 0, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true}, pf)
		corner(hb, 8)
		new("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)),
				ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
				ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
				ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
				ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
				ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
				ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
			}),
		}, hb)
		local hk = new("Frame", {Size = UDim2.new(1, 6, 0, 6), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5}, hb)
		corner(hk, 3)
		new("UIStroke", {Thickness = 1, Color = C.bg}, hk)

		local hexRow = new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1}, pageCfg)
		local preview = new("Frame", {Size = UDim2.new(0, 44, 1, 0), BackgroundColor3 = theme, BorderSizePixel = 0}, hexRow)
		corner(preview, 9)
		local hexBox = new("TextBox", {
			Size = UDim2.new(1, -52, 1, 0),
			Position = UDim2.new(0, 52, 0, 0),
			BackgroundColor3 = C.surface,
			Text = "#00FF78",
			TextColor3 = C.text,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			ClearTextOnFocus = false,
			BorderSizePixel = 0,
		}, hexRow)
		corner(hexBox, 9)

		local rgbRow = btnRow(pageCfg, 34)
		local function numBox(ph)
			local b = new("TextBox", {
				Size = UDim2.new(0.333, -5, 1, 0),
				BackgroundColor3 = C.surface,
				Text = "",
				PlaceholderText = ph,
				PlaceholderColor3 = C.faint,
				TextColor3 = C.text,
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				ClearTextOnFocus = false,
				BorderSizePixel = 0,
			}, rgbRow)
			corner(b, 9)
			return b
		end
		local rB = numBox("R")
		local gB = numBox("G")
		local bB = numBox("B")

		local updating = false
		local function refreshPicker(apply)
			updating = true
			sv.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			cur.Position = UDim2.new(sat, 0, 1 - val, 0)
			hk.Position = UDim2.new(0.5, 0, hue, 0)
			local c = Color3.fromHSV(hue, sat, val)
			local R = math.floor(c.R * 255 + 0.5)
			local G = math.floor(c.G * 255 + 0.5)
			local B = math.floor(c.B * 255 + 0.5)
			preview.BackgroundColor3 = c
			rB.Text = tostring(R)
			gB.Text = tostring(G)
			bB.Text = tostring(B)
			hexBox.Text = string.format("#%02X%02X%02X", R, G, B)
			updating = false
			if apply then
				if cfg.Rainbow then
					cfg.Rainbow = false
					if rainbowRefresh then
						rainbowRefresh()
					end
				end
				cfg.Theme = {R = R, G = G, B = B}
				setTheme(c)
				save()
			end
		end

		local function pick(c)
			hue, sat, val = c:ToHSV()
			refreshPicker(true)
		end

		local svD = false
		local huD = false
		local function svU(i)
			local p = inputXY(i)
			sat = math.clamp((p.X - sv.AbsolutePosition.X) / math.max(1, sv.AbsoluteSize.X), 0, 1)
			val = 1 - math.clamp((p.Y - sv.AbsolutePosition.Y) / math.max(1, sv.AbsoluteSize.Y), 0, 1)
			refreshPicker(true)
		end
		local function huU(i)
			local p = inputXY(i)
			hue = math.clamp((p.Y - hb.AbsolutePosition.Y) / math.max(1, hb.AbsoluteSize.Y), 0, 1)
			refreshPicker(true)
		end

		sv.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				svD = true
				pageCfg.ScrollingEnabled = false
				svU(i)
			end
		end)
		hb.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				huD = true
				pageCfg.ScrollingEnabled = false
				huU(i)
			end
		end)
		conn(UserInputService.InputChanged, function(i)
			if not (svD or huD) then
				return
			end
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				if svD then
					svU(i)
				else
					huU(i)
				end
			end
		end)
		conn(UserInputService.InputEnded, function(i)
			if not (svD or huD) then
				return
			end
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				svD = false
				huD = false
				pageCfg.ScrollingEnabled = true
				save()
			end
		end)

		local function fromRGB()
			if updating then
				return
			end
			local r = math.clamp(tonumber(rB.Text) or 0, 0, 255)
			local g = math.clamp(tonumber(gB.Text) or 0, 0, 255)
			local b = math.clamp(tonumber(bB.Text) or 0, 0, 255)
			pick(Color3.fromRGB(r, g, b))
		end
		rB.FocusLost:Connect(fromRGB)
		gB.FocusLost:Connect(fromRGB)
		bB.FocusLost:Connect(fromRGB)
		hexBox.FocusLost:Connect(function()
			if updating then
				return
			end
			local h = trim(hexBox.Text):gsub("#", "")
			if #h == 6 and h:match("^%x%x%x%x%x%x$") then
				pick(Color3.fromRGB(tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)))
			else
				refreshPicker(false)
			end
		end)
		refreshPicker(false)

		local ph = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, pageCfg)
		new("UIGridLayout", {CellSize = UDim2.new(0, 30, 0, 28), CellPadding = UDim2.new(0, 6, 0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, ph)
		local BASE = {
			{0, 255, 120}, {0, 160, 255}, {255, 200, 0}, {255, 60, 60},
			{170, 80, 255}, {0, 230, 220}, {255, 255, 255}, {255, 84, 190},
		}
		local function rebuildPresets()
			clearHolder(ph)
			for _, c in ipairs(BASE) do
				local col = Color3.fromRGB(c[1], c[2], c[3])
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, ph)
				corner(b, 8)
				b.MouseButton1Click:Connect(function()
					play("click")
					pick(col)
				end)
			end
			for i, c in ipairs(cfg.Presets) do
				local col = Color3.fromRGB(c.R, c.G, c.B)
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, ph)
				corner(b, 8)
				new("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.45}, b)
				b.MouseButton1Click:Connect(function()
					play("click")
					pick(col)
				end)
				b.MouseButton2Click:Connect(function()
					table.remove(cfg.Presets, i)
					save()
					rebuildPresets()
					play("switch")
					notify("Пресет удалён", "", 2)
				end)
			end
		end
		rebuildPresets()

		local cr = btnRow(pageCfg, 34)
		smallBtn(cr, "Сохранить пресет", function()
			local c = Color3.fromHSV(hue, sat, val)
			table.insert(cfg.Presets, {
				R = math.floor(c.R * 255 + 0.5),
				G = math.floor(c.G * 255 + 0.5),
				B = math.floor(c.B * 255 + 0.5),
			})
			if #cfg.Presets > 24 then
				table.remove(cfg.Presets, 1)
			end
			save()
			rebuildPresets()
			notify("Пресет сохранён", "ПКМ по цвету — удалить", 3)
		end)
		smallBtn(cr, "Случайный цвет", function()
			pick(Color3.fromHSV(math.random(), 0.75 + math.random() * 0.25, 1))
		end)
		rainbowRefresh = toggle(pageCfg, "Радуга (плавный RGB)", function()
			return cfg.Rainbow
		end, function(v)
			cfg.Rainbow = v
		end)
		slider(pageCfg, "Скорость радуги", 1, 20, function()
			return cfg.RainbowSpeed
		end, function(v)
			cfg.RainbowSpeed = math.floor(v * 10 + 0.5) / 10
		end, function(v)
			return string.format("%.1f с", v)
		end)

		section(pageCfg, "ПАНЕЛЬ И ИКОНКИ")
		segmented(pageCfg, "Иконки разделов", {{"Декали (свои)", "classic"}, {"Векторные", "vector"}}, function()
			return cfg.IconStyle
		end, function(v)
			cfg.IconStyle = v
			applyIconStyle()
		end)
		toggle(pageCfg, "Панель с текстом", function()
			return cfg.SidebarWide
		end, function(v)
			cfg.SidebarWide = v
			applyRail()
		end)
		hint(pageCfg, "На разделах стоят твои декали. На карточках скриптов — смайлик 2006. Если картинка недоступна, включается векторная иконка без букв.")

		section(pageCfg, "АРТ-ДИРЕКТОР · 4 СЛОЯ")
		local activeSlot = "hero"
		local slotChips = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1}, pageCfg)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, slotChips)
		local slotBtns = {}
		local idBox
		local slotStatus
		local slotControls = {}

		local function refreshSlotUI()
			for _, k in ipairs(ART_SLOTS) do
				local e = slotBtns[k]
				if e then
					if k == activeSlot then
						e.BackgroundColor3 = theme
						e.TextColor3 = contrast(theme)
					else
						e.BackgroundColor3 = C.raised
						e.TextColor3 = C.dim
					end
				end
			end
			local c = cfg.Art[activeSlot]
			if idBox then
				if string.sub(c.Src, 1, 5) == "proc:" then
					idBox.Text = c.Src
				else
					idBox.Text = tostring(c.Src):gsub("rbxassetid://", "")
				end
			end
			if slotStatus then
				local state = "выключен"
				if c.On then
					state = "включён"
				end
				slotStatus.Text = SLOT_NAMES[activeSlot] .. "  •  " .. state .. "  •  " .. c.Src
			end
			for _, f in ipairs(slotControls) do
				pcall(f)
			end
		end

		for _, k in ipairs(ART_SLOTS) do
			local b = new("TextButton", {
				Size = UDim2.new(0.25, -4, 1, 0),
				BackgroundColor3 = C.raised,
				Text = SLOT_NAMES[k],
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextColor3 = C.dim,
				AutoButtonColor = false,
				BorderSizePixel = 0,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, slotChips)
			corner(b, 13)
			slotBtns[k] = b
			b.MouseButton1Click:Connect(function()
				activeSlot = k
				refreshSlotUI()
				play("click")
			end)
		end

		slotStatus = hint(pageCfg, "")
		idBox = input(pageCfg, "ID декали или proc:studs", cfg.Art.hero.Src)

		button(pageCfg, "ПРИМЕНИТЬ К СЛОЮ", function()
			local raw = trim(idBox.Text)
			local src
			if string.sub(raw, 1, 5) == "proc:" then
				src = raw
			elseif string.sub(raw, 1, 11) == "rbxasset://" then
				src = raw
			else
				local id = raw:gsub("%D", "")
				if id == "" then
					notify("Пустой ID", "Вставь числовой id или proc:studs", 4)
					return
				end
				src = "rbxassetid://" .. id
			end
			cfg.Art[activeSlot].Src = src
			cfg.Art[activeSlot].On = true
			applyArt()
			saveNow()
			refreshSlotUI()
			play("ok")
			notify("Слой обновлён", SLOT_NAMES[activeSlot] .. " → " .. src, 3)
			if string.sub(src, 1, 5) ~= "proc:" then
				probeImage(src, function(good)
					if not good then
						notify("Декаль не загрузилась", "Выбери другую из галереи или proc: — слой останется с градиентом.", 7)
						play("bad")
					end
				end)
			end
		end, true)

		local galleryHost = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, pageCfg)
		new("UIGridLayout", {CellSize = UDim2.new(0, 46, 0, 40), CellPadding = UDim2.new(0, 6, 0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, galleryHost)
		local PROC_LIST = {"proc:studs", "proc:base", "proc:rings", "proc:grid", "proc:diag", "proc:dots", "proc:wave", "proc:none"}
		local IMG_LIST = {CLASSIC.face, CLASSIC.sky, CLASSIC.skyUp, CLASSIC.spark, CLASSIC.fire, CLASSIC.smoke, CLASSIC.water, CLOSE_IMAGE}

		local function tileFor(src)
			local b = new("TextButton", {BackgroundColor3 = C.raised, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, galleryHost)
			corner(b, 9)
			local st = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = C.line}, b)
			if string.sub(src, 1, 5) == "proc:" then
				local kind = string.sub(src, 6)
				local mini = new("Frame", {Size = UDim2.new(1, -8, 1, -8), Position = UDim2.new(0, 4, 0, 4), BackgroundTransparency = 1, ClipsDescendants = true}, b)
				if kind == "none" then
					new("Frame", {
						Size = UDim2.new(0, 16, 0, 2),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						BackgroundColor3 = C.faint,
						BorderSizePixel = 0,
					}, mini)
				else
					local key = "mini_" .. kind .. "_" .. tostring(#galleryHost:GetChildren())
					buildProc(key, mini, kind, {Tint = true, Alpha = 0.95, Rot = 0}, true)
				end
			else
				new("ImageLabel", {
					Size = UDim2.new(1, -8, 1, -8),
					Position = UDim2.new(0, 4, 0, 4),
					BackgroundTransparency = 1,
					Image = src,
					ScaleType = Enum.ScaleType.Fit,
				}, b)
			end
			b.MouseEnter:Connect(function()
				st.Color = theme
				st.Transparency = 0.1
			end)
			b.MouseLeave:Connect(function()
				st.Color = C.line
				st.Transparency = 0.5
			end)
			b.MouseButton1Click:Connect(function()
				cfg.Art[activeSlot].Src = src
				cfg.Art[activeSlot].On = true
				applyArt()
				save()
				refreshSlotUI()
				play("click")
			end)
			return b
		end

		local function rebuildGallery()
			clearHolder(galleryHost)
			for _, p in ipairs(PROC_LIST) do
				tileFor(p)
			end
			for _, s in ipairs(IMG_LIST) do
				local btn = tileFor(s)
				probeImage(s, function(good)
					if not good and btn.Parent then
						pcall(function()
							btn:Destroy()
						end)
					end
				end)
			end
			for _, s in ipairs(cfg.Art.Gallery) do
				tileFor(s)
			end
		end
		rebuildGallery()

		local gr = btnRow(pageCfg, 32)
		smallBtn(gr, "Добавить ID в галерею", function()
			local id = trim(idBox.Text):gsub("%D", "")
			if id == "" then
				notify("Нужен ID", "Вставь числовой id картинки", 3)
				return
			end
			local src = "rbxassetid://" .. id
			for _, v in ipairs(cfg.Art.Gallery) do
				if v == src then
					notify("Уже в галерее", "", 2)
					return
				end
			end
			table.insert(cfg.Art.Gallery, src)
			if #cfg.Art.Gallery > 18 then
				table.remove(cfg.Art.Gallery, 1)
			end
			save()
			rebuildGallery()
			play("ok")
		end)
		smallBtn(gr, "Случайный арт всем", function()
			local pool = {"proc:studs", "proc:base", "proc:rings", "proc:grid", "proc:dots", "proc:wave"}
			for _, k in ipairs(ART_SLOTS) do
				if k ~= "logo" then
					cfg.Art[k].Src = pool[math.random(1, #pool)]
					cfg.Art[k].Rot = math.random(-25, 25)
					cfg.Art[k].On = true
				end
			end
			applyArt()
			save()
			refreshSlotUI()
			play("switch")
		end)

		table.insert(slotControls, segmented(pageCfg, "Режим слоя", {{"Fit", "fit"}, {"Crop", "crop"}, {"Tile", "tile"}, {"Растянуть", "stretch"}}, function()
			return cfg.Art[activeSlot].Mode
		end, function(v)
			cfg.Art[activeSlot].Mode = v
			applyArt()
		end))
		table.insert(slotControls, slider(pageCfg, "Видимость слоя", 0, 1, function()
			return cfg.Art[activeSlot].Alpha
		end, function(v)
			cfg.Art[activeSlot].Alpha = math.floor(v * 100) / 100
			applyArt()
		end, function(v)
			return math.floor(v * 100) .. "%"
		end))
		table.insert(slotControls, slider(pageCfg, "Размер / плитка", 20, 460, function()
			return cfg.Art[activeSlot].Size
		end, function(v)
			cfg.Art[activeSlot].Size = math.floor(v)
			applyArt()
		end, function(v)
			return math.floor(v) .. " px"
		end))
		table.insert(slotControls, slider(pageCfg, "Поворот", -180, 180, function()
			return cfg.Art[activeSlot].Rot
		end, function(v)
			cfg.Art[activeSlot].Rot = math.floor(v)
			applyArt()
		end, function(v)
			return math.floor(v) .. "°"
		end))

		toggle(pageCfg, "Слой включён", function()
			return cfg.Art[activeSlot].On
		end, function(v)
			cfg.Art[activeSlot].On = v
			applyArt()
			refreshSlotUI()
		end)
		toggle(pageCfg, "Тонировать в цвет темы", function()
			return cfg.Art[activeSlot].Tint
		end, function(v)
			cfg.Art[activeSlot].Tint = v
			applyArt()
		end)
		toggle(pageCfg, "Живой фон (аврора)", function()
			return cfg.Art.Aurora
		end, function(v)
			cfg.Art.Aurora = v
			applyArt()
		end)
		toggle(pageCfg, "Зерно поверх фона", function()
			return cfg.Art.Grain
		end, function(v)
			cfg.Art.Grain = v
			applyArt()
		end)
		slider(pageCfg, "Свечение сверху", 0.5, 1, function()
			return cfg.Art.Glow
		end, function(v)
			cfg.Art.Glow = math.floor(v * 100) / 100
			applyArt()
		end, function(v)
			return math.floor((1 - v) * 100) .. "%"
		end)
		slider(pageCfg, "Виньетка", 0.4, 1, function()
			return cfg.Art.Vignette
		end, function(v)
			cfg.Art.Vignette = math.floor(v * 100) / 100
			applyArt()
		end, function(v)
			return math.floor((1 - v) * 100) .. "%"
		end)

		local ar2 = btnRow(pageCfg, 34)
		smallBtn(ar2, "Сбросить арт", function()
			cfg.Art = deepCopy(DEFAULTS.Art)
			applyArt()
			refreshSlotUI()
			rebuildGallery()
			save()
			notify("Арт сброшен", "", 2.5)
		end)
		smallBtn(ar2, "Пресет «2006»", function()
			cfg.Art.hero.Src = CLASSIC.sky
			cfg.Art.hero.Alpha = 0.55
			cfg.Art.hero.Mode = "crop"
			cfg.Art.hero.Tint = false
			cfg.Art.bg.Src = "proc:studs"
			cfg.Art.bg.Alpha = 0.16
			cfg.Art.bg.Mode = "tile"
			cfg.Art.bg.Size = 46
			cfg.Art.logo.Src = CLASSIC.face
			cfg.Art.logo.Alpha = 1
			cfg.Art.logo.Tint = false
			cfg.Art.logo.Mode = "fit"
			cfg.Art.logo.Size = 24
			cfg.Art.cards.Src = "proc:studs"
			cfg.Art.cards.Alpha = 0.1
			cfg.Art.cards.Mode = "tile"
			cfg.Art.cards.Size = 40
			cfg.Art.Grain = true
			cfg.Art.Aurora = true
			cfg.Art.Glow = 0.88
			cfg.Art.Vignette = 0.8
			cfg.IconStyle = "classic"
			cfg.SidebarWide = true
			cfg.Theme = {R = 0, G = 255, B = 120}
			setTheme(Color3.fromRGB(0, 255, 120))
			applyIconStyle()
			applyRail()
			refreshSlotUI()
			save()
			play("ok")
			notify("Пресет 2006 применён", "Небо, смайл, studs и родной зелёный", 3)
		end)
		refreshSlotUI()

		section(pageCfg, "ОКНО")
		local wR = slider(pageCfg, "Ширина", 400, 800, function()
			return cfg.Window.W
		end, function(v)
			cfg.Window.W = math.floor(v)
			applyWindow()
		end, function(v)
			return math.floor(v) .. " px"
		end)
		local hR = slider(pageCfg, "Высота", 470, 940, function()
			return cfg.Window.H
		end, function(v)
			cfg.Window.H = math.floor(v)
			applyWindow()
		end, function(v)
			return math.floor(v) .. " px"
		end)
		local sR = slider(pageCfg, "Масштаб", 0.7, 1.6, function()
			return cfg.Window.Scale
		end, function(v)
			cfg.Window.Scale = math.floor(v * 100 + 0.5) / 100
			applyWindow()
		end, function(v)
			return string.format("x%.2f", v)
		end)
		windowRefreshers = {wR, hR, sR}
		hint(pageCfg, "Тяни за точки в правом нижнем углу — размер меняется мышью или пальцем.")

		local r1 = btnRow(pageCfg, 34)
		smallBtn(r1, "Компакт", function()
			setWindowSize(420, 560)
		end)
		smallBtn(r1, "Стандарт", function()
			setWindowSize(580, 660)
		end)
		local r2 = btnRow(pageCfg, 34)
		smallBtn(r2, "Большой", function()
			setWindowSize(700, 820)
		end)
		smallBtn(r2, "Вписать в экран", function()
			local V = viewport()
			local s = cfg.Window.Scale
			setWindowSize(math.floor((V.X - 28) / s), math.floor((V.Y - 28) / s))
			frame.Position = UDim2.new(0, 14, 0, 14)
			cfg.Position = {XS = 0, XO = 14, YS = 0, YO = 14}
			clampPosition()
			save()
		end)
		slider(pageCfg, "Скругление", 0, 26, function()
			return cfg.Window.Corner
		end, function(v)
			cfg.Window.Corner = math.floor(v)
			applyWindow()
		end, function(v)
			return math.floor(v) .. " px"
		end)
		slider(pageCfg, "Прозрачность окна", 0, 0.4, function()
			return cfg.Window.Transparency
		end, function(v)
			cfg.Window.Transparency = math.floor(v * 100) / 100
			applyWindow()
		end, function(v)
			return math.floor(v * 100) .. "%"
		end)
		segmented(pageCfg, "Плотность списков", {{"Свободно", false}, {"Плотно", true}}, function()
			return cfg.Dense
		end, function(v)
			cfg.Dense = v
			applyDensity()
		end)
		toggle(pageCfg, "Размытие фона игры", function()
			return cfg.Window.Blur
		end, function(v)
			cfg.Window.Blur = v
			blur.Enabled = v and frame.Visible and not minimized
			local size = 0
			if blur.Enabled then
				size = 14
			end
			tw(blur, 0.25, {Size = size})
		end)
		toggle(pageCfg, "Зафиксировать окно", function()
			return cfg.Window.Lock
		end, function(v)
			cfg.Window.Lock = v
			for _, d in ipairs(gripDots) do
				if v then
					d.BackgroundTransparency = 0.75
				else
					d.BackgroundTransparency = 0.25
				end
			end
		end)

		section(pageCfg, "ПОВЕДЕНИЕ")
		toggle(pageCfg, "Анимации", function()
			return cfg.Animations
		end, function(v)
			cfg.Animations = v
		end)
		slider(pageCfg, "Скорость анимаций", 0.5, 2.5, function()
			return cfg.AnimSpeed
		end, function(v)
			cfg.AnimSpeed = math.floor(v * 10 + 0.5) / 10
		end, function(v)
			return string.format("x%.1f", v)
		end)
		toggle(pageCfg, "Пульсация неона", function()
			return cfg.NeonPulse
		end, function(v)
			cfg.NeonPulse = v
		end)
		toggle(pageCfg, "Звуки интерфейса", function()
			return cfg.Sounds
		end, function(v)
			cfg.Sounds = v
			applySound()
		end)
		slider(pageCfg, "Громкость", 0, 1, function()
			return cfg.Volume
		end, function(v)
			cfg.Volume = math.floor(v * 100) / 100
			applySound()
		end, function(v)
			return math.floor(v * 100) .. "%"
		end)
		toggle(pageCfg, "Уведомления", function()
			return cfg.Notifications
		end, function(v)
			cfg.Notifications = v
		end)
		slider(pageCfg, "Время уведомлений", 1.5, 8, function()
			return cfg.NotifyTime
		end, function(v)
			cfg.NotifyTime = math.floor(v * 10 + 0.5) / 10
		end, function(v)
			return string.format("%.1f с", v)
		end)
		toggle(pageCfg, "Анти-AFK", function()
			return cfg.AntiAFK
		end, function(v)
			cfg.AntiAFK = v
		end)
		segmented(pageCfg, "При запуске", {{"Открыто", "open"}, {"Свёрнуто", "mini"}, {"Скрыто", "hidden"}}, function()
			return cfg.StartMode
		end, function(v)
			cfg.StartMode = v
		end)
		toggle(pageCfg, "Запоминать позицию", function()
			return cfg.SavePosition
		end, function(v)
			cfg.SavePosition = v
		end)
		keyBtn = button(pageCfg, "Клавиша скрытия: " .. cfg.ToggleKey, function()
			listening = true
			keyBtn.Text = "Нажми любую клавишу..."
		end)
		button(pageCfg, "Сбросить позицию окна", function()
			cfg.Position = deepCopy(DEFAULTS.Position)
			frame.Position = UDim2.new(cfg.Position.XS, cfg.Position.XO, cfg.Position.YS, cfg.Position.YO)
			clampPosition()
			save()
		end)

		section(pageCfg, "ДАННЫЕ")
		button(pageCfg, "СОХРАНИТЬ СЕЙЧАС", function()
			local ok = saveNow()
			if ok then
				notify("Сохранено", FILE, 4)
			else
				notify("Не удалось сохранить", "Экзекутор не даёт писать файлы", 4)
			end
		end, true)
		button(pageCfg, "Скопировать конфиг", function()
			if typeof(setclipboard) == "function" then
				pcall(setclipboard, HttpService:JSONEncode(cfg))
			end
			notify("Конфиг скопирован", "Все настройки и скрипты в буфере", 5)
		end)
		local importBox = input(pageCfg, "Вставь JSON конфига")
		button(pageCfg, "Импортировать конфиг", function()
			local ok, d = pcall(function()
				return HttpService:JSONDecode(trim(importBox.Text))
			end)
			if not ok or type(d) ~= "table" then
				notify("Не читается", "Скопируй весь JSON целиком", 5)
				return
			end
			applySaved(cfg, d)
			cfg.Version = VERSION
			saveNow()
			notify("Импортировано", "Перезапускаю интерфейс...", 3)
			task.delay(0.5, function()
				if Hub.reload then
					Hub.reload()
				end
			end)
		end)
		button(pageCfg, "Сбросить оформление", function()
			confirm("Сбросить оформление?", "Цвет, арт, окно и поведение станут стандартными. Скрипты и правила останутся.", "Сбросить", function()
				local keep = {
					MyScripts = cfg.MyScripts,
					AutoInject = cfg.AutoInject,
					AutoRun = cfg.AutoRun,
					Presets = cfg.Presets,
					AutoInjectEnabled = cfg.AutoInjectEnabled,
					QueueOnTeleport = cfg.QueueOnTeleport,
					HubUrl = cfg.HubUrl,
					SavedJobId = cfg.SavedJobId,
				}
				cfg = deepCopy(DEFAULTS)
				for k, v in pairs(keep) do
					cfg[k] = v
				end
				saveNow()
				task.delay(0.3, function()
					if Hub.reload then
						Hub.reload()
					end
				end)
			end)
		end)
		button(pageCfg, "Удалить все данные", function()
			confirm("Стереть всё?", "Удалятся скрипты, правила, пресеты и настройки. Отменить нельзя.", "Стереть всё", function()
				cfg = deepCopy(DEFAULTS)
				saveNow()
				task.delay(0.3, function()
					if Hub.reload then
						Hub.reload()
					end
				end)
			end)
		end)
		button(pageCfg, "Журнал ошибок", function()
			openModal("Журнал", 280, function(b, close)
				if #errorLog == 0 then
					hint(b, "Ошибок нет — всё собралось чисто.")
				else
					hint(b, "Записей: " .. #errorLog)
				end
				for i = #errorLog, 1, -1 do
					hint(b, errorLog[i])
				end
				button(b, "Закрыть", close)
			end)
		end)
		local fileLine = "Экзекутор без writefile — настройки не переживут перезаход."
		if canSave then
			fileLine = "Файл настроек: " .. FILE
		end
		hint(pageCfg, fileLine .. "\n" .. BRAND .. " " .. VERSION .. "  •  PlaceId " .. PLACE_ID)
		applyArt()
	end)

	-- ---------- перетаскивание ----------
	local dragging = false
	local dragStart = nil
	local startPos = nil

	dragZone.InputBegan:Connect(function(i)
		if cfg.Window.Lock then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = i.Position
			startPos = frame.Position
		end
	end)
	conn(UserInputService.InputChanged, function(i)
		if not dragging then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			local d = i.Position - dragStart
			local s = uiScale.Scale
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X / s, startPos.Y.Scale, startPos.Y.Offset + d.Y / s)
			clampPosition()
		end
	end)
	conn(UserInputService.InputEnded, function(i)
		if not dragging then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
			if cfg.SavePosition then
				local p = frame.Position
				cfg.Position = {XS = p.X.Scale, XO = p.X.Offset, YS = p.Y.Scale, YO = p.Y.Offset}
				save()
			end
		end
	end)

	local resizing = false
	local resizeStart = nil
	local startSize = nil

	grip.InputBegan:Connect(function(i)
		if cfg.Window.Lock then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			resizing = true
			resizeStart = i.Position
			startSize = Vector2.new(cfg.Window.W, cfg.Window.H)
			for _, d in ipairs(gripDots) do
				d.BackgroundTransparency = 0
			end
		end
	end)
	conn(UserInputService.InputChanged, function(i)
		if not resizing then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			local d = (i.Position - resizeStart) / uiScale.Scale
			cfg.Window.W = startSize.X + d.X
			cfg.Window.H = startSize.Y + d.Y
			applyWindow()
		end
	end)
	conn(UserInputService.InputEnded, function(i)
		if not resizing then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			resizing = false
			for _, d in ipairs(gripDots) do
				if cfg.Window.Lock then
					d.BackgroundTransparency = 0.75
				else
					d.BackgroundTransparency = 0.25
				end
			end
			save()
		end
	end)

	local function applyVisibility()
		blur.Enabled = cfg.Window.Blur and frame.Visible and not minimized
		local size = 0
		if blur.Enabled then
			size = 14
		end
		tw(blur, 0.25, {Size = size})
	end

	minBtn.MouseButton1Click:Connect(function()
		minimized = not minimized
		local h = cfg.Window.H
		if minimized then
			h = 56
		end
		local target = UDim2.new(0, cfg.Window.W, 0, h)
		if cfg.Animations then
			pcall(function()
				TweenService:Create(frame, TweenInfo.new(0.3 / cfg.AnimSpeed, Enum.EasingStyle.Quad), {Size = target}):Play()
			end)
		else
			frame.Size = target
		end
		if minimized then
			minBtn.Text = "+"
		else
			minBtn.Text = "–"
		end
		applyVisibility()
		play("swoosh")
	end)

	conn(UserInputService.InputBegan, function(i, processed)
		if listening then
			if i.UserInputType == Enum.UserInputType.Keyboard then
				if i.KeyCode ~= Enum.KeyCode.Unknown and i.KeyCode ~= Enum.KeyCode.Escape then
					cfg.ToggleKey = i.KeyCode.Name
					save()
				end
				listening = false
				if keyBtn then
					keyBtn.Text = "Клавиша скрытия: " .. cfg.ToggleKey
				end
			end
			return
		end
		if processed then
			return
		end
		if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == cfg.ToggleKey then
			frame.Visible = not frame.Visible
			applyVisibility()
			play("swoosh")
		end
	end)

	-- ---------- цикл ----------
	local t = 0
	local rAcc = 0
	local rPhase = 0

	conn(RunService.RenderStepped, function(dt)
		t = t + dt
		if cfg.Rainbow then
			rAcc = rAcc + dt
			if rAcc >= 1 / 30 then
				rPhase = (rPhase + rAcc / math.max(0.5, cfg.RainbowSpeed)) % 1
				rAcc = 0
				setTheme(Color3.fromHSV(rPhase, 0.85, 1))
			end
		else
			rAcc = 0
		end
		if cfg.NeonPulse then
			mainStroke.Transparency = 0.28 + math.sin(t * 3.1) * 0.12
			if cfg.Art.Aurora then
				topGlow.BackgroundTransparency = cfg.Art.Glow + math.sin(t * 1.7) * 0.03
			end
		else
			mainStroke.Transparency = 0.34
		end
		if cfg.Art.Aurora then
			auroraA.Rotation = 12 + math.sin(t * 0.22) * 6
			auroraB.Rotation = -9 + math.cos(t * 0.18) * 5
		end
		if TP.busy then
			netDot.BackgroundTransparency = 0.3 + math.sin(t * 8) * 0.3
		else
			netDot.BackgroundTransparency = 0
		end
	end)

	conn(LocalPlayer.Idled, function()
		if not cfg.AntiAFK then
			return
		end
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end)

	conn(Players.PlayerRemoving, function(p)
		if p == LocalPlayer then
			saveNow()
		end
	end)

	pcall(function()
		game:BindToClose(function()
			saveNow()
		end)
	end)

	local cam = workspace.CurrentCamera
	if cam then
		conn(cam:GetPropertyChangedSignal("ViewportSize"), function()
			if alive then
				applyWindow()
			end
		end)
	end

	-- ---------- старт ----------
	minimized = (cfg.StartMode == "mini")
	if minimized then
		minBtn.Text = "+"
	else
		minBtn.Text = "–"
	end
	frame.Visible = (cfg.StartMode ~= "hidden")
	pageHub.Visible = true

	applyWindow()
	applyDensity()
	applyVisibility()
	applyArt()
	applyIconStyle()
	setPageHead()

	if cfg.Animations and frame.Visible then
		local th = cfg.Window.H
		if minimized then
			th = 56
		end
		frame.Size = UDim2.new(0, cfg.Window.W, 0, 0)
		canvas.GroupTransparency = 1
		pcall(function()
			local info = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
			TweenService:Create(frame, info, {Size = UDim2.new(0, cfg.Window.W, 0, th)}):Play()
		end)
		task.delay(0.3, function()
			if alive then
				tw(canvas, 0.3, {GroupTransparency = 0})
			end
		end)
		play("swoosh")
	else
		canvas.GroupTransparency = 0
	end

	local function destroy()
		alive = false
		saveNow()
		for _, c in ipairs(connections) do
			pcall(function()
				c:Disconnect()
			end)
		end
		connections = {}
		pcall(function()
			blur:Destroy()
		end)
		for _, s in pairs(soundPool) do
			pcall(function()
				s:Destroy()
			end)
		end
		pcall(function()
			soundGroup:Destroy()
		end)
		if sg then
			sg:Destroy()
		end
		Hub.notify = nil
		Hub.play = nil
		Hub.onSave = nil
		Hub.refreshKPI = nil
	end

	Hub.Destroy = destroy
	Hub.reload = function()
		destroy()
		createHub()
	end
	genv.__NormalniyHub = Hub

	closeBtn.MouseButton1Click:Connect(function()
		play("swoosh")
		saveNow()
		notify("Хаб закрыт", "Настройки сохранены", 3)
		task.delay(0.25, destroy)
	end)

	task.spawn(function()
		task.wait(0.7)
		if not alive then
			return
		end
		runAutoInject()
		if #errorLog > 0 then
			notify("Что-то не собралось", "ОПЦИИ → «Журнал ошибок» покажет детали", 8)
		else
			notify(BRAND .. " " .. VERSION, "Свои декали на разделах, смайлы на скриптах. Всё кликается.", 6)
		end
	end)
end

local ok, err = pcall(createHub)
if not ok then
	warn("[NORMALNIY HUB V2] " .. tostring(err))
	pcall(function()
		local pg = LocalPlayer:WaitForChild("PlayerGui")
		local g = Instance.new("ScreenGui")
		g.Name = "NormalniyHubError"
		g.ResetOnSpawn = false
		g.Parent = pg
		local f = Instance.new("Frame")
		f.Size = UDim2.new(0, 340, 0, 130)
		f.Position = UDim2.new(0.5, -170, 0.5, -65)
		f.BackgroundColor3 = Color3.fromRGB(28, 14, 16)
		f.BorderSizePixel = 0
		f.Parent = g
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 12)
		c.Parent = f
		local t = Instance.new("TextLabel")
		t.Size = UDim2.new(1, -20, 1, -20)
		t.Position = UDim2.new(0, 10, 0, 10)
		t.BackgroundTransparency = 1
		t.TextWrapped = true
		t.Font = Enum.Font.Gotham
		t.TextSize = 12
		t.TextColor3 = Color3.fromRGB(255, 170, 170)
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.TextYAlignment = Enum.TextYAlignment.Top
		t.Text = "NORMALNIY HUB V2 не запустился:\n" .. tostring(err)
		t.Parent = f
	end)
end

setupQueue()
