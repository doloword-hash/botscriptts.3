--=====================================================================
--  ███ NORMALNIY HUB  V2 ███
--  Одна вкладка — один смысл. Всё сохраняется само. Окно всегда одно.
--
--  ⬇ ВСТАВЬ RAW-ССЫЛКУ НА ЭТОТ ФАЙЛ (нужно для автозапуска после перезахода)
local HUB_URL = "https://raw.githubusercontent.com/doloword-hash/botscriptts.3/refs/heads/main/NORMALNIYHUB.lua"
--=====================================================================
local BRAND       = "NORMALNIY HUB"
local VERSION     = "V2"
local CLOSE_IMAGE = "rbxassetid://5198838756"
local DEFAULT_DECAL = "5198838756"

--===================== ANTI-DUPLICATE (окно всегда одно) =============
do
	local ABORT_WINDOW = 4
	local P, CG = game:GetService("Players"), game:GetService("CoreGui")
	local LP = P.LocalPlayer
	local env = (typeof(getgenv) == "function" and getgenv()) or shared or _G
	if type(env) ~= "table" then env = _G end
	env.__NH_ORDER = env.__NH_ORDER or setmetatable({}, {__mode = "k"})
	env.__NH_SEQ = env.__NH_SEQ or 0

	local function isHub(o)
		if not o:IsA("ScreenGui") then return false end
		if o:FindFirstChild("NH_V2_MARK") then return true end
		local n = string.lower(o.Name)
		if string.sub(n, 1, 9) ~= "normalniy" then return false end
		return (n:find("hub") or n:find("exe") or n:find("_v") or n:find("error")) and true or false
	end
	local function score(o)
		local s = env.__NH_ORDER[o] or 0
		if o:FindFirstChild("NH_V2_MARK") then s = s + 1e9 end
		return s
	end
	local function parents()
		local t = {}
		local ok, h = pcall(function() return gethui and gethui() end)
		if ok and typeof(h) == "Instance" then t[#t + 1] = h end
		pcall(function() if CG then t[#t + 1] = CG end end)
		pcall(function()
			local pg = LP and LP:FindFirstChildOfClass("PlayerGui")
			if pg then t[#t + 1] = pg end
		end)
		return t
	end
	local function collect()
		local found, seen = {}, {}
		for _, p in ipairs(parents()) do
			local ok, kids = pcall(function() return p:GetChildren() end)
			if ok and kids then
				for _, o in ipairs(kids) do
					if not seen[o] and isHub(o) then
						seen[o] = true
						if not env.__NH_ORDER[o] then
							env.__NH_SEQ = env.__NH_SEQ + 1
							env.__NH_ORDER[o] = env.__NH_SEQ
						end
						found[#found + 1] = o
					end
				end
			end
		end
		table.sort(found, function(a, b) return score(a) > score(b) end)
		return found
	end
	local function cleanup()
		local f = collect()
		for i = 2, #f do pcall(function() f[i]:Destroy() end) end
		return f[1]
	end

	local found = collect()
	local best = found[1]
	if best and best:FindFirstChild("NH_V2_MARK") and (os.time() - (env.__NH_LAST_START or 0)) <= ABORT_WINDOW then
		return
	end
	env.__NH_LAST_START = os.time()
	for _, o in ipairs(found) do pcall(function() o:Destroy() end) end

	if env.__NH_CONNS then
		for _, c in ipairs(env.__NH_CONNS) do pcall(function() c:Disconnect() end) end
	end
	env.__NH_CONNS = {}
	for _, p in ipairs(parents()) do
		local ok, c = pcall(function()
			return p.ChildAdded:Connect(function(ch)
				if isHub(ch) then task.defer(function() pcall(cleanup) end) end
			end)
		end)
		if ok and c then env.__NH_CONNS[#env.__NH_CONNS + 1] = c end
	end
	local token = {}
	env.__NH_TOKEN = token
	task.spawn(function()
		while env.__NH_TOKEN == token do task.wait(1); pcall(cleanup) end
	end)
end

--===================== СЕРВИСЫ =======================================
if not game:IsLoaded() then game.Loaded:Wait() end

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
local genv        = (typeof(getgenv) == "function" and getgenv()) or shared

if genv.__NormalniyHub and genv.__NormalniyHub.Destroy then
	pcall(genv.__NormalniyHub.Destroy)
	genv.__NormalniyHub = nil
end

--===================== ПАЛИТРА =======================================
local C = {
	bg      = Color3.fromRGB(10, 11, 14),
	surface = Color3.fromRGB(20, 22, 27),
	raised  = Color3.fromRGB(27, 29, 36),
	hover   = Color3.fromRGB(35, 38, 46),
	line    = Color3.fromRGB(58, 62, 72),
	text    = Color3.fromRGB(236, 239, 245),
	dim     = Color3.fromRGB(152, 158, 170),
	faint   = Color3.fromRGB(116, 122, 134),
	ok      = Color3.fromRGB(74, 222, 128),
	warn    = Color3.fromRGB(255, 190, 70),
	bad     = Color3.fromRGB(255, 107, 107),
	info    = Color3.fromRGB(96, 165, 250),
	magenta = Color3.fromRGB(255, 92, 190),
}

--===================== ВСТРОЕННЫЕ СКРИПТЫ ============================
local SCRIPTS_DATA = {
	{Name = "Bot Script",           Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/bosa.lua"},
	{Name = "Infinity Yield",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"},
	{Name = "Rostickk Hub",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/SHEDEVR.lua"},
	{Name = "NormalniyMM2",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/V5.lua"},
	{Name = "Teleport (TAB)",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Teleport.lua"},
	{Name = "Dex Explorer",         Tag = "Утилиты", Url = "https://raw.githubusercontent.com/peyton2465/Dex/master/out.lua"},
	{Name = "RostBS",      Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/RostickkBS_Menu.lua"},
	{Name = "Ultra Fling GUI",            Tag = "Утилиты",    Url = "https://raw.githubusercontent.com/sypcerr/scripts/refs/heads/main/UFGUI"},
	{Name = "Полигон для скриптов", Tag = "Тест",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Poligonterstov.lua"},
	{Name = "Анимации",             Tag = "Утилиты",  Url = "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"},
	{Name = "Прицел",               Tag = "Визуал",  Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Pricel.lua"},
	{Name = "Legends of speed",               Tag = "Читы",  Url = "https://pastefy.app/IzSlcopX/raw"},
}
local CATEGORIES = {"Все", "Читы", "Утилиты", "Визуал", "Тест"}

--===================== УТИЛИТЫ =======================================
local function trim(s) return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")) end
local function hostOf(u) return tostring(u):match("^https?://([^/]+)") or "ссылка" end

local orderCounters = setmetatable({}, {__mode = "k"})
local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do pcall(function() o[k] = v end) end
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
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 10)}, o) end

--===================== КОНФИГ ========================================
local FOLDER, FILE = "NormalniyHub", "NormalniyHub/config.json"
local canSave = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"

local DEFAULTS = {
	Version = VERSION,
	Theme = {R = 0, G = 255, B = 136},
	Rainbow = false, RainbowSpeed = 6,
	Decal = {Id = DEFAULT_DECAL, Show = true, Mode = "emblem", Opacity = 0.82, Size = 240, Rotation = -12, Tint = true, Aurora = true},
	Window = {W = 400, H = 620, Scale = 1, Corner = 16, Transparency = 0.05, Blur = false, Lock = false},
	Dense = false,
	Position = {XS = 0.5, XO = -200, YS = 0.5, YO = -310},
	Animations = true, AnimSpeed = 1, NeonPulse = true,
	Sounds = true, Volume = 0.35,
	Notifications = true, NotifyTime = 3,
	AntiAFK = true, StartMode = "open", SavePosition = true,
	ToggleKey = "F1", SortMode = "manual",
	AutoInjectEnabled = true, AutoInject = {}, AutoRun = {},
	QueueOnTeleport = true, HubUrl = "",
	AutoRejoin = true, RejoinDelay = 3, RejoinTries = 5, RejoinAnyServer = true, RejoinRetryOnFail = true, SavedJobId = "",
	Presets = {}, MyScripts = {},
}

local function deepCopy(t)
	if type(t) ~= "table" then return t end
	local r = {}
	for k, v in pairs(t) do r[k] = deepCopy(v) end
	return r
end
local function applySaved(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" then dst[k] = deepCopy(v) else dst[k] = v end
	end
end

local cfg = deepCopy(DEFAULTS)
if canSave then
	pcall(function()
		if not isfile(FILE) then return end
		local d = HttpService:JSONDecode(readfile(FILE))
		if type(d) ~= "table" then return end
		if type(d.Window) ~= "table" then
			local w = deepCopy(DEFAULTS.Window)
			if type(d.UIScale) == "number" then w.Scale = d.UIScale end
			if type(d.BgTransparency) == "number" then w.Transparency = d.BgTransparency end
			d.Window = w
		end
		d.UIScale, d.BgTransparency = nil, nil
		if d.StartHidden == true then d.StartMode = "hidden" end
		d.StartHidden = nil
		applySaved(cfg, d)
	end)
end
cfg.Version = VERSION
for _, key in ipairs({"Window", "Decal", "Theme", "Position"}) do
	if type(cfg[key]) ~= "table" then cfg[key] = deepCopy(DEFAULTS[key]) end
	for k, v in pairs(DEFAULTS[key]) do if cfg[key][k] == nil then cfg[key][k] = v end end
end
for _, key in ipairs({"MyScripts", "AutoInject", "AutoRun", "Presets"}) do
	if type(cfg[key]) ~= "table" then cfg[key] = {} end
end
cfg.Window.Transparency = math.clamp(tonumber(cfg.Window.Transparency) or 0.05, 0, 0.45)
cfg.Window.Scale        = math.clamp(tonumber(cfg.Window.Scale) or 1, 0.7, 1.6)
cfg.AnimSpeed           = math.clamp(tonumber(cfg.AnimSpeed) or 1, 0.5, 2.5)
cfg.Volume              = math.clamp(tonumber(cfg.Volume) or 0.35, 0, 1)
cfg.Decal.Opacity       = math.clamp(tonumber(cfg.Decal.Opacity) or 0.82, 0, 0.95)
cfg.Decal.Size          = math.clamp(tonumber(cfg.Decal.Size) or 240, 100, 460)

local Hub = {}
local function saveNow()
	if not canSave then if Hub.onSave then Hub.onSave(false) end return false end
	pcall(function()
		if typeof(makefolder) == "function" and (typeof(isfolder) ~= "function" or not isfolder(FOLDER)) then makefolder(FOLDER) end
	end)
	local ok = pcall(function() writefile(FILE, HttpService:JSONEncode(cfg)) end)
	if Hub.onSave then Hub.onSave(ok) end
	return ok
end
local saveQueued = false
local function save()
	if not canSave or saveQueued then return end
	saveQueued = true
	task.delay(0.45, function() saveQueued = false; saveNow() end)
end
local function tw(o, t, props)
	if not o or not o.Parent then return end
	if not cfg.Animations then
		for k, v in pairs(props) do pcall(function() o[k] = v end) end
		return
	end
	pcall(function()
		TweenService:Create(o, TweenInfo.new(math.max(0.01, t / cfg.AnimSpeed), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
	end)
end
local function notify(t, b, d, a, f) if Hub.notify then Hub.notify(t, b, d, a, f) end end
local function play(n) if Hub.play then Hub.play(n) end end

local function hubUrl()
	local u = trim(HUB_URL)
	if u == "" then u = trim(cfg.HubUrl or "") end
	return u
end
local function loaderCode()
	local u = hubUrl()
	if u == "" then return nil end
	return string.format('loadstring(game:HttpGet("%s"))() -- NORMALNIY HUB V2', u)
end
local function setupQueue()
	if not cfg.QueueOnTeleport then return end
	local code = loaderCode()
	if not code then return end
	local q = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
	if typeof(q) == "function" then pcall(q, code) end
end

local function execUrl(url, label, onState)
	url = trim(url)
	local function fail(m)
		notify("Не запустилось", m, 5); play("bad")
		if onState then onState("error") end
	end
	if url == "" then fail("Пустая ссылка — вставь URL скрипта") return end
	if not url:match("^https?://") then fail("Адрес должен начинаться с http:// или https://") return end
	if typeof(loadstring) ~= "function" then fail("Экзекутор не поддерживает loadstring") return end
	if onState then onState("loading") end
	task.spawn(function()
		local ok, src = pcall(function() return game:HttpGet(url) end)
		if not ok or type(src) ~= "string" or #src < 3 then fail(tostring(src):sub(1, 110)) return end
		local fn, err = loadstring(src)
		if not fn then fail(tostring(err):sub(1, 110)) return end
		local ok2, err2 = pcall(fn)
		if ok2 then
			notify("Запущено", label or "скрипт", math.max(2, cfg.NotifyTime)); play("ok")
			if onState then onState("ok") end
		else fail(tostring(err2):sub(1, 110)) end
	end)
end
local function runAutoInject()
	if not cfg.AutoInjectEnabled then return end
	for _, e in ipairs(cfg.AutoInject) do
		local pid = tostring(e.PlaceId)
		if e.Enabled and (pid == PLACE_ID or pid == "*") then
			execUrl(e.Url, "Автоинжект [" .. pid .. "]"); task.wait(0.4)
		end
	end
	for _, u in ipairs(cfg.AutoRun) do execUrl(u, "Автозапуск"); task.wait(0.4) end
end

--===================== ХАБ ===========================================
local function createHub()
	local connections, alive, errorLog = {}, true, {}
	local function conn(sig, fn)
		local ok, c = pcall(function() return sig:Connect(fn) end)
		if ok and c then connections[#connections + 1] = c end
	end
	local function logError(where, err)
		errorLog[#errorLog + 1] = os.date("%H:%M") .. " • " .. where .. ": " .. tostring(err)
		if #errorLog > 40 then table.remove(errorLog, 1) end
	end

	-- тема
	local theme = Color3.fromRGB(cfg.Theme.R, cfg.Theme.G, cfg.Theme.B)
	local bindings, refreshers, accentTexts, gradients = {}, {}, {}, {}
	local densityRows, pageLayouts, windowRefreshers = {}, {}, {}
	local function contrast(c)
		return (0.299 * c.R + 0.587 * c.G + 0.114 * c.B) > 0.58 and Color3.fromRGB(8, 10, 9) or Color3.new(1, 1, 1)
	end
	local function accent2(c)
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + 0.14) % 1, math.clamp(s * 0.85 + 0.15, 0, 1), math.clamp(v * 0.92 + 0.08, 0, 1))
	end
	local function setTheme(c)
		theme = c
		for i = #bindings, 1, -1 do
			local b = bindings[i]
			if b[1] and b[1].Parent then pcall(function() b[1][b[2]] = c end) else table.remove(bindings, i) end
		end
		for i = #accentTexts, 1, -1 do
			local o = accentTexts[i]
			if o.Parent then o.TextColor3 = contrast(c) else table.remove(accentTexts, i) end
		end
		for i = #gradients, 1, -1 do
			local g = gradients[i]
			if g.Parent then g.Color = ColorSequence.new(c, accent2(c)) else table.remove(gradients, i) end
		end
		for i = #refreshers, 1, -1 do
			local r = refreshers[i]
			if typeof(r[1]) == "Instance" and r[1].Parent then
				local ok, err = pcall(r[2])
				if not ok then logError("refresh", err); table.remove(refreshers, i) end
			else table.remove(refreshers, i) end
		end
	end
	local function bindTheme(o, p) bindings[#bindings + 1] = {o, p}; pcall(function() o[p] = theme end) end
	local function bindGradient(g) gradients[#gradients + 1] = g; g.Color = ColorSequence.new(theme, accent2(theme)) end

	-- окно
	local guiParent = CoreGui
	pcall(function() if typeof(gethui) == "function" then guiParent = gethui() end end)
	local sg = new("ScreenGui", {
		Name = "NormalniyHub_V2", ResetOnSpawn = false, IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 9999,
	})
	new("StringValue", {Name = "NH_V2_MARK", Value = VERSION}, sg)
	if not pcall(function() sg.Parent = guiParent end) or not sg.Parent then
		sg.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local inset = GuiService:GetGuiInset()
	local function inputXY(i)
		if i.UserInputType == Enum.UserInputType.Touch then return Vector2.new(i.Position.X, i.Position.Y) + inset end
		local m = UserInputService:GetMouseLocation()
		return Vector2.new(m.X, m.Y) + inset
	end
	local function viewport()
		local cam = workspace.CurrentCamera
		return cam and cam.ViewportSize or Vector2.new(1280, 720)
	end

	local frame = new("Frame", {
		Name = "MainFrame", Size = UDim2.new(0, cfg.Window.W, 0, cfg.Window.H),
		Position = UDim2.new(cfg.Position.XS, cfg.Position.XO, cfg.Position.YS, cfg.Position.YO),
		BackgroundColor3 = C.bg, BackgroundTransparency = cfg.Window.Transparency,
		ClipsDescendants = true, BorderSizePixel = 0, Active = true, ZIndex = 2,
	}, sg)
	local frameCorner = corner(frame, cfg.Window.Corner)
	local mainStroke = new("UIStroke", {Thickness = 2, Transparency = 0.34}, frame)
	bindTheme(mainStroke, "Color")
	local uiScale = new("UIScale", {Scale = cfg.Window.Scale}, frame)

	-- арт-слои
	local art = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1}, frame)
	local auroraA = new("Frame", {
		Size = UDim2.new(1.7, 0, 1.1, 0), Position = UDim2.new(-0.35, 0, -0.15, 0), Rotation = 12,
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0,
	}, art)
	corner(auroraA, 60)
	bindGradient(new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 0.95)})}, auroraA))
	local auroraB = new("Frame", {
		Size = UDim2.new(1.5, 0, 0.9, 0), Position = UDim2.new(-0.25, 0, 0.4, 0), Rotation = -9,
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.95, BorderSizePixel = 0,
	}, art)
	corner(auroraB, 60)
	bindGradient(new("UIGradient", {Rotation = 180, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1)})}, auroraB))
	local watermark = new("ImageLabel", {
		Size = UDim2.new(0, cfg.Decal.Size, 0, cfg.Decal.Size), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.56, 0), BackgroundTransparency = 1, Image = "",
		ScaleType = Enum.ScaleType.Fit, ImageTransparency = cfg.Decal.Opacity, ZIndex = 1,
	}, art)
	local topGlow = new("Frame", {Size = UDim2.new(1, 0, 0, 150), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, BorderSizePixel = 0}, art)
	local glowCorner = corner(topGlow, cfg.Window.Corner)
	bindGradient(new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1)})}, topGlow))
	local vignette = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.8, BorderSizePixel = 0}, art)
	new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(0.55, 1), NumberSequenceKeypoint.new(1, 0.7)})}, vignette)
	local blur = new("BlurEffect", {Name = "NormalniyHubBlur", Size = 0, Enabled = false}, Lighting)

	-- подсказки
	local tip = new("TextLabel", {
		Visible = false, ZIndex = 95, AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = C.raised, BackgroundTransparency = 0.03, Text = "", Font = Enum.Font.GothamMedium,
		TextSize = 11, TextColor3 = C.text, BorderSizePixel = 0,
	}, sg)
	corner(tip, 7)
	new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, tip)
	bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.35}, tip), "Color")
	local function attachTip(o, text)
		o.MouseEnter:Connect(function()
			if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then return end
			tip.Text = text; tip.Visible = true
			task.defer(function()
				if not o.Parent then tip.Visible = false return end
				tip.Position = UDim2.new(0, o.AbsolutePosition.X + o.AbsoluteSize.X / 2 - tip.AbsoluteSize.X / 2, 0, o.AbsolutePosition.Y + o.AbsoluteSize.Y + 6)
			end)
		end)
		o.MouseLeave:Connect(function() tip.Visible = false end)
	end

	-- шапка
	local header = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, ZIndex = 4}, frame)
	local dragZone = new("Frame", {Size = UDim2.new(1, -136, 1, 0), BackgroundTransparency = 1, Active = true}, header)
	local logo = new("Frame", {Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(0, 12, 0, 11), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, dragZone)
	corner(logo, 9)
	bindGradient(new("UIGradient", {Rotation = 45}, logo))
	local logoTxt = new("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "N", Font = Enum.Font.GothamBlack, TextSize = 17}, logo)
	accentTexts[#accentTexts + 1] = logoTxt
	logoTxt.TextColor3 = contrast(theme)
	local title = new("TextLabel", {
		Size = UDim2.new(1, -60, 0, 18), Position = UDim2.new(0, 50, 0, 10), BackgroundTransparency = 1,
		Text = BRAND, Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left,
	}, dragZone)
	bindTheme(title, "TextColor3")
	local vChip = new("Frame", {Size = UDim2.new(0, 26, 0, 14), Position = UDim2.new(0, 50, 0, 29), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, dragZone)
	corner(vChip, 7)
	bindGradient(new("UIGradient", {}, vChip))
	local vTxt = new("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = VERSION, Font = Enum.Font.GothamBlack, TextSize = 9}, vChip)
	vTxt.TextColor3 = contrast(theme)
	accentTexts[#accentTexts + 1] = vTxt
	new("TextLabel", {
		Size = UDim2.new(1, -92, 0, 14), Position = UDim2.new(0, 82, 0, 29), BackgroundTransparency = 1,
		Text = "всё сохраняется само", Font = Enum.Font.Gotham, TextSize = 9, TextColor3 = C.faint,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, dragZone)

	local function iconBtn(txt, xOff, tipText)
		local b = new("TextButton", {
			Size = UDim2.new(0, 26, 0, 26), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, xOff, 0, 26),
			BackgroundTransparency = 1, Text = txt, Font = Enum.Font.GothamBold, TextSize = 17,
			TextColor3 = C.dim, AutoButtonColor = false,
		}, header)
		b.MouseEnter:Connect(function() tw(b, 0.15, {Size = UDim2.new(0, 30, 0, 30), TextColor3 = theme}) end)
		b.MouseLeave:Connect(function() tw(b, 0.15, {Size = UDim2.new(0, 26, 0, 26), TextColor3 = C.dim}) end)
		if tipText then attachTip(b, tipText) end
		return b
	end
	local soundBtn = iconBtn("♪", -116, "Звук интерфейса")
	local soundSlash = new("Frame", {
		Size = UDim2.new(0, 2, 0, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 45, BackgroundColor3 = C.bad, BorderSizePixel = 0, Visible = not cfg.Sounds,
	}, soundBtn)
	corner(soundSlash, 1)
	local minBtn  = iconBtn("–", -84, "Свернуть")
	local gearBtn = iconBtn("⚙", -52, "Настройки")
	local closeBtn = new("ImageButton", {
		Size = UDim2.new(0, 26, 0, 26), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -20, 0, 26),
		BackgroundTransparency = 1, Image = CLOSE_IMAGE, ScaleType = Enum.ScaleType.Fit, AutoButtonColor = false,
	}, header)
	local closeFallback = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "×", Font = Enum.Font.GothamBold,
		TextSize = 22, TextColor3 = C.bad, Visible = false,
	}, closeBtn)
	attachTip(closeBtn, "Закрыть (всё сохранится)")
	closeBtn.MouseEnter:Connect(function() tw(closeBtn, 0.15, {Size = UDim2.new(0, 31, 0, 31)}) end)
	closeBtn.MouseLeave:Connect(function() tw(closeBtn, 0.15, {Size = UDim2.new(0, 26, 0, 26)}) end)
	task.spawn(function()
		local ok = pcall(function() ContentProvider:PreloadAsync({closeBtn}) end)
		local st
		pcall(function() st = ContentProvider:GetAssetFetchStatus(CLOSE_IMAGE) end)
		if not alive or not closeBtn.Parent then return end
		if (not ok) or (typeof(st) == "EnumItem" and st.Name == "Failure") then
			closeBtn.Image = ""; closeFallback.Visible = true
		end
	end)
	gearBtn.MouseEnter:Connect(function() tw(gearBtn, 0.35, {Rotation = 90}) end)
	gearBtn.MouseLeave:Connect(function() tw(gearBtn, 0.35, {Rotation = 0}) end)

	local headerLine = new("Frame", {
		Size = UDim2.new(1, -24, 0, 2), Position = UDim2.new(0, 12, 0, 51),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 4,
	}, frame)
	corner(headerLine, 1)
	bindGradient(new("UIGradient", {}, headerLine))

	-- страницы
	local canvas = new("CanvasGroup", {Size = UDim2.new(1, 0, 1, -124), Position = UDim2.new(0, 0, 0, 94), BackgroundTransparency = 1, ZIndex = 3}, frame)
	local function makePage()
		local p = new("ScrollingFrame", {
			Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1,
			BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageTransparency = 0.25,
			CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false,
		}, canvas)
		pageLayouts[#pageLayouts + 1] = new("UIListLayout", {Padding = UDim.new(0, cfg.Dense and 5 or 8), SortOrder = Enum.SortOrder.LayoutOrder}, p)
		new("UIPadding", {PaddingBottom = UDim.new(0, 16), PaddingRight = UDim.new(0, 7)}, p)
		bindTheme(p, "ScrollBarImageColor3")
		return p
	end
	local pageHub, pageMy, pageAuto, pageSrv, pageCfg = makePage(), makePage(), makePage(), makePage(), makePage()
	pageMy.Size = UDim2.new(1, -20, 1, -92)

	local tabBar = new("Frame", {Size = UDim2.new(1, -24, 0, 30), Position = UDim2.new(0, 12, 0, 57), BackgroundTransparency = 1, ZIndex = 4}, frame)
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, tabBar)
	local indicator = new("Frame", {Size = UDim2.new(0, 40, 0, 3), Position = UDim2.new(0, 12, 0, 88), BackgroundColor3 = theme, BorderSizePixel = 0, ZIndex = 4}, frame)
	corner(indicator, 2)
	bindGradient(new("UIGradient", {}, indicator))

	local pages = {hub = pageHub, my = pageMy, auto = pageAuto, srv = pageSrv, cfg = pageCfg}
	local tabs, currentTab, switching = {}, "hub", false
	local quickBox, quickBar, keyBtn, statusLbl = nil, nil, nil, nil
	local listening, minimized = false, false

	local function paintTabs()
		for k, b in pairs(tabs) do
			local on = (k == currentTab)
			b.BackgroundColor3 = on and C.hover or C.surface
			b.TextColor3 = on and theme or C.dim
		end
	end
	local function updateIndicator(animated)
		local b = tabs[currentTab]
		if not b or not b.Parent then return end
		local x, w = b.AbsolutePosition.X - frame.AbsolutePosition.X, b.AbsoluteSize.X
		local size, pos = UDim2.new(0, math.max(12, w * 0.6), 0, 3), UDim2.new(0, x + w * 0.2, 0, 88)
		if animated then tw(indicator, 0.22, {Size = size, Position = pos})
		else indicator.Size = size; indicator.Position = pos end
	end
	local function switchTab(name)
		if switching or name == currentTab or not pages[name] then return end
		switching = true; play("click")
		local function apply()
			for k, p in pairs(pages) do p.Visible = (k == name) end
			if quickBox then quickBox.Visible = (name == "my") end
			if quickBar then quickBar.Visible = (name == "my") end
			currentTab = name; paintTabs(); updateIndicator(true)
		end
		if cfg.Animations then
			tw(canvas, 0.13, {GroupTransparency = 1})
			task.delay(0.14, function()
				if not alive then return end
				apply(); tw(canvas, 0.18, {GroupTransparency = 0})
				task.delay(0.2, function() switching = false end)
			end)
		else apply(); switching = false end
	end
	Hub.switchTab = switchTab
	for _, d in ipairs({{"hub", "ХАБ"}, {"my", "МОИ"}, {"auto", "АВТО"}, {"srv", "СЕРВЕР"}, {"cfg", "ОПЦИИ"}}) do
		local b = new("TextButton", {
			Size = UDim2.new(0.2, -4, 1, 0), BackgroundColor3 = C.surface, Text = d[2], Font = Enum.Font.GothamBold,
			TextSize = 10, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0,
		}, tabBar)
		corner(b, 9)
		tabs[d[1]] = b
		b.MouseButton1Click:Connect(function() switchTab(d[1]) end)
	end
	refreshers[#refreshers + 1] = {frame, paintTabs}
	gearBtn.MouseButton1Click:Connect(function() switchTab(currentTab == "cfg" and "hub" or "cfg") end)
	pageHub.Visible = true; paintTabs()

	-- низ
	local footer = new("TextLabel", {
		Size = UDim2.new(1, -52, 0, 20), Position = UDim2.new(0, 14, 1, -25), BackgroundTransparency = 1,
		Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4,
	}, frame)
	local saveState = canSave and "автосохранение" or "запись файлов недоступна"
	local function refreshFooter() footer.Text = VERSION .. "  •  PlaceId " .. PLACE_ID .. "  •  " .. saveState end
	Hub.onSave = function(ok)
		if not alive then return end
		saveState = ok and ("сохранено " .. os.date("%H:%M")) or "ошибка записи"
		refreshFooter()
	end
	refreshFooter()
	local grip = new("Frame", {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -26, 1, -26), BackgroundTransparency = 1, Active = true, ZIndex = 5}, frame)
	local gripDots = {}
	for _, p in ipairs({{1,-4,1,-4},{1,-9,1,-4},{1,-4,1,-9},{1,-14,1,-4},{1,-9,1,-9},{1,-4,1,-14}}) do
		local d = new("Frame", {Size = UDim2.new(0, 2, 0, 2), Position = UDim2.new(p[1], p[2], p[3], p[4]), BackgroundColor3 = theme, BackgroundTransparency = 0.25, BorderSizePixel = 0}, grip)
		corner(d, 1); bindTheme(d, "BackgroundColor3"); gripDots[#gripDots + 1] = d
	end
	attachTip(grip, "Тяни — меняется размер окна")

	local function clampPosition()
		local V, s = viewport(), uiScale.Scale
		local w, h = cfg.Window.W * s, cfg.Window.H * s
		local p = frame.Position
		local px = math.clamp(p.X.Scale * V.X + p.X.Offset, 6, math.max(6, V.X - w - 6))
		local py = math.clamp(p.Y.Scale * V.Y + p.Y.Offset, 6, math.max(6, V.Y - h - 6))
		frame.Position = UDim2.new(p.X.Scale, px - p.X.Scale * V.X, p.Y.Scale, py - p.Y.Scale * V.Y)
	end
	local function applyWindow()
		local V, s = viewport(), cfg.Window.Scale
		local hiW = math.max(300, math.min(780, (V.X - 20) / s))
		local hiH = math.max(400, math.min(980, (V.Y - 20) / s))
		cfg.Window.W = math.clamp(cfg.Window.W, math.min(320, hiW), hiW)
		cfg.Window.H = math.clamp(cfg.Window.H, math.min(440, hiH), hiH)
		frame.Size = UDim2.new(0, cfg.Window.W, 0, minimized and 52 or cfg.Window.H)
		uiScale.Scale = s
		frameCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		glowCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		frame.BackgroundTransparency = cfg.Window.Transparency
		for _, f in ipairs(windowRefreshers) do pcall(f) end
		clampPosition()
	end
	local function setWindowSize(w, h) cfg.Window.W, cfg.Window.H = w, h; applyWindow(); updateIndicator(false); save() end

	-- звук
	local soundGroup = new("SoundGroup", {Name = "NormalniyHubSFX", Volume = cfg.Sounds and cfg.Volume or 0}, SoundService)
	local soundPool = {}
	for name, id in pairs({
		click = "rbxasset://sounds/clickfast.wav", switch = "rbxasset://sounds/switch.wav",
		ok = "rbxasset://sounds/electronicpingshort.wav", bad = "rbxasset://sounds/bass.wav",
		swoosh = "rbxasset://sounds/swoosh.wav",
	}) do
		soundPool[name] = new("Sound", {Name = "NH_" .. name, SoundId = id, Volume = 0.6, SoundGroup = soundGroup}, SoundService)
	end
	Hub.play = function(n)
		if not cfg.Sounds or not alive then return end
		local s = soundPool[n]
		if s then pcall(function() s.TimePosition = 0; s:Play() end) end
	end
	local function applySound()
		soundGroup.Volume = cfg.Sounds and cfg.Volume or 0
		soundSlash.Visible = not cfg.Sounds
		soundBtn.TextColor3 = cfg.Sounds and theme or C.faint
	end
	refreshers[#refreshers + 1] = {soundBtn, applySound}
	applySound()
	soundBtn.MouseButton1Click:Connect(function()
		cfg.Sounds = not cfg.Sounds; applySound(); save()
		if cfg.Sounds then play("switch") end
	end)

	-- конструкторы
	local function section(parent, text)
		local l = new("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left}, parent)
		bindTheme(l, "TextColor3")
		return l
	end
	local function hint(parent, text)
		return new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = text,
			Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		}, parent)
	end
	local function button(parent, text, cb, accent)
		local b = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = accent and theme or C.raised, Text = text,
			TextColor3 = accent and contrast(theme) or C.text, Font = Enum.Font.GothamMedium, TextSize = 13,
			AutoButtonColor = false, BorderSizePixel = 0,
		}, parent)
		corner(b, 10)
		if accent then
			bindTheme(b, "BackgroundColor3"); accentTexts[#accentTexts + 1] = b
			bindGradient(new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16), NumberSequenceKeypoint.new(1, 0)})}, b))
		else
			local s = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = C.line}, b)
			b.MouseEnter:Connect(function() tw(b, 0.15, {BackgroundColor3 = C.hover}); s.Color = theme; s.Transparency = 0.2 end)
			b.MouseLeave:Connect(function() tw(b, 0.15, {BackgroundColor3 = C.raised}); s.Color = C.line; s.Transparency = 0.5 end)
		end
		b.MouseButton1Click:Connect(function()
			play("click")
			if cfg.Animations then
				tw(b, 0.07, {Size = UDim2.new(1, -6, 0, 36)})
				task.delay(0.08, function() tw(b, 0.1, {Size = UDim2.new(1, 0, 0, 38)}) end)
			end
			local ok, err = pcall(cb)
			if not ok then logError("кнопка", err); notify("Ошибка действия", tostring(err):sub(1, 110), 5) end
		end)
		return b
	end
	local function smallBtn(parent, text, cb, width)
		local b = new("TextButton", {
			Size = UDim2.new(width or 0.5, -4, 1, 0), BackgroundColor3 = C.hover, Text = text, Font = Enum.Font.GothamMedium,
			TextSize = 11, TextColor3 = C.text, AutoButtonColor = false, BorderSizePixel = 0,
		}, parent)
		corner(b, 9)
		local s = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = C.line}, b)
		b.MouseEnter:Connect(function() s.Color = theme; s.Transparency = 0.15 end)
		b.MouseLeave:Connect(function() s.Color = C.line; s.Transparency = 0.5 end)
		b.MouseButton1Click:Connect(function()
			play("click")
			local ok, err = pcall(cb)
			if not ok then logError("кнопка", err); notify("Ошибка", tostring(err):sub(1, 110), 5) end
		end)
		return b
	end
	local function btnRow(parent, h)
		local r = new("Frame", {Size = UDim2.new(1, 0, 0, h or 34), BackgroundTransparency = 1}, parent)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}, r)
		return r
	end
	local function toggle(parent, text, get, set)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -76, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = text,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local track = new("TextButton", {
			Size = UDim2.new(0, 44, 0, 22), Position = UDim2.new(1, -56, 0.5, -11), BackgroundColor3 = C.line,
			Text = "", AutoButtonColor = false, BorderSizePixel = 0,
		}, f)
		corner(track, 11)
		local knob = new("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 3, 0.5, -8), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		corner(knob, 8)
		local function render(anim)
			local on = get() and true or false
			local bg = on and theme or C.line
			local pos = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
			if anim then tw(track, 0.16, {BackgroundColor3 = bg}); tw(knob, 0.16, {Position = pos})
			else track.BackgroundColor3 = bg; knob.Position = pos end
		end
		track.MouseButton1Click:Connect(function()
			local ok, err = pcall(function() set(not get()) end)
			if not ok then logError("тумблер", err) end
			render(true); save(); play("switch")
		end)
		refreshers[#refreshers + 1] = {track, function() render(false) end}
		render(false)
		return function() render(false) end
	end
	local function slider(parent, text, min, max, get, set, fmt)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -104, 0, 22), Position = UDim2.new(0, 12, 0, 4), BackgroundTransparency = 1, Text = text,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local vl = new("TextLabel", {Size = UDim2.new(0, 92, 0, 22), Position = UDim2.new(1, -104, 0, 4), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right}, f)
		bindTheme(vl, "TextColor3")
		local track = new("Frame", {Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 34), BackgroundColor3 = C.line, BorderSizePixel = 0}, f)
		corner(track, 3)
		local fill = new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		corner(fill, 3); bindGradient(new("UIGradient", {}, fill))
		local knob = new("Frame", {Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 3}, track)
		corner(knob, 7)
		local hit = new("TextButton", {Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 0, -12), BackgroundTransparency = 1, Text = ""}, track)
		local function render()
			local a = math.clamp((get() - min) / (max - min), 0, 1)
			fill.Size = UDim2.new(a, 0, 1, 0); knob.Position = UDim2.new(a, 0, 0.5, 0)
			vl.Text = fmt and fmt(get()) or tostring(math.floor(get() * 100) / 100)
		end
		local dragging = false
		local function upd(i)
			local p = inputXY(i)
			local a = math.clamp((p.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
			local ok, err = pcall(function() set(min + (max - min) * a) end)
			if not ok then logError("слайдер", err) end
			render()
		end
		hit.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				if parent:IsA("ScrollingFrame") then parent.ScrollingEnabled = false end
				upd(i)
			end
		end)
		conn(UserInputService.InputChanged, function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then upd(i) end
		end)
		conn(UserInputService.InputEnded, function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				if parent:IsA("ScrollingFrame") then parent.ScrollingEnabled = true end
				save()
			end
		end)
		render()
		return render
	end
	local function input(parent, ph, def)
		local box = new("TextBox", {
			Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.surface, Text = def or "", PlaceholderText = ph,
			PlaceholderColor3 = C.faint, TextColor3 = C.text, Font = Enum.Font.Gotham, TextSize = 12,
			ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		corner(box, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, box)
		local s = new("UIStroke", {Thickness = 1, Color = C.line, Transparency = 0.35}, box)
		box.Focused:Connect(function() s.Color = theme; s.Transparency = 0 end)
		box.FocusLost:Connect(function() s.Color = C.line; s.Transparency = 0.35 end)
		return box
	end
	local function segmented(parent, label, options, get, set)
		local wrap = new("Frame", {Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = C.surface, BorderSizePixel = 0}, parent)
		corner(wrap, 10)
		new("TextLabel", {Size = UDim2.new(1, -24, 0, 20), Position = UDim2.new(0, 12, 0, 4), BackgroundTransparency = 1, Text = label, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left}, wrap)
		local bar = new("Frame", {Size = UDim2.new(1, -20, 0, 26), Position = UDim2.new(0, 10, 0, 26), BackgroundTransparency = 1}, wrap)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, bar)
		local btns = {}
		local function render()
			for _, e in ipairs(btns) do
				local on = (e.value == get())
				e.b.BackgroundColor3 = on and theme or C.hover
				e.b.TextColor3 = on and contrast(theme) or C.dim
			end
		end
		for _, o in ipairs(options) do
			local b = new("TextButton", {
				Size = UDim2.new(1 / #options, -4, 1, 0), BackgroundColor3 = C.hover, Text = o[1], Font = Enum.Font.GothamBold,
				TextSize = 11, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0,
			}, bar)
			corner(b, 8)
			btns[#btns + 1] = {b = b, value = o[2]}
			b.MouseButton1Click:Connect(function()
				local ok, err = pcall(function() set(o[2]) end)
				if not ok then logError("сегмент", err) end
				render(); save(); play("click")
			end)
		end
		refreshers[#refreshers + 1] = {wrap, render}
		render()
		return render
	end
	local function holder(parent)
		local h = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, parent)
		new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, h)
		return h
	end
	local function clearHolder(h) for _, c in ipairs(h:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end end
	local function emptyLabel(h, t)
		new("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = t, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true}, h)
	end
	local function applyDensity()
		for i = #densityRows, 1, -1 do
			local d = densityRows[i]
			if d[1] and d[1].Parent then d[1].Size = UDim2.new(1, 0, 0, cfg.Dense and math.floor(d[2] * 0.84) or d[2])
			else table.remove(densityRows, i) end
		end
		for _, l in ipairs(pageLayouts) do if l.Parent then l.Padding = UDim.new(0, cfg.Dense and 5 or 8) end end
	end

	-- уведомления
	local toastHolder = new("Frame", {Size = UDim2.new(0, 258, 0, 0), Position = UDim2.new(1, -270, 0, 12), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 85}, sg)
	new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, toastHolder)
	Hub.notify = function(t, body, dur, actionText, actionFn)
		if not cfg.Notifications or not alive then return end
		dur = dur or cfg.NotifyTime
		local n = 0
		for _, c in ipairs(toastHolder:GetChildren()) do
			if c:IsA("Frame") then n += 1; if n > 4 then c:Destroy() end end
		end
		local card = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.surface, BackgroundTransparency = 0.03, BorderSizePixel = 0, ZIndex = 85}, toastHolder)
		corner(card, 11)
		bindTheme(new("UIStroke", {Thickness = 1.4, Transparency = 0.28}, card), "Color")
		new("UIPadding", {PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, card)
		new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, card)
		local tl = new("TextLabel", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = tostring(t), Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 86}, card)
		bindTheme(tl, "TextColor3")
		if body and tostring(body) ~= "" then
			new("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(body), Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 86}, card)
		end
		local closed = false
		local function close()
			if closed or not card.Parent then return end
			closed = true
			tw(card, 0.22, {BackgroundTransparency = 1})
			task.delay(0.24, function() if card.Parent then card:Destroy() end end)
		end
		if actionText then
			local ab = new("TextButton", {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = C.hover, Text = actionText, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = theme, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 86}, card)
			corner(ab, 8); bindTheme(ab, "TextColor3")
			ab.MouseButton1Click:Connect(function() play("click"); if actionFn then pcall(actionFn) end; close() end)
		end
		card.BackgroundTransparency = 1
		tw(card, 0.2, {BackgroundTransparency = 0.03})
		task.delay(dur, close)
	end

	-- модальные
	local scrim = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(3, 4, 6), BackgroundTransparency = 0.5, Visible = false, Active = true, ZIndex = 60, BorderSizePixel = 0}, frame)
	local modalOpen = false
	local function openModal(titleText, height, build)
		if modalOpen then return end
		modalOpen = true
		scrim.Visible = true; scrim.BackgroundTransparency = 1
		tw(scrim, 0.18, {BackgroundTransparency = 0.55})
		local card = new("Frame", {Size = UDim2.new(1, -36, 0, height), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = C.raised, BorderSizePixel = 0, ZIndex = 61}, scrim)
		corner(card, 14)
		bindTheme(new("UIStroke", {Thickness = 1.6, Transparency = 0.2}, card), "Color")
		local tl = new("TextLabel", {Size = UDim2.new(1, -24, 0, 24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1, Text = titleText, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 62}, card)
		bindTheme(tl, "TextColor3")
		local body = new("ScrollingFrame", {Size = UDim2.new(1, -24, 1, -54), Position = UDim2.new(0, 12, 0, 42), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.3, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 62}, card)
		new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, body)
		new("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, body)
		bindTheme(body, "ScrollBarImageColor3")
		local function close()
			if not card.Parent then return end
			modalOpen = false
			tw(scrim, 0.15, {BackgroundTransparency = 1})
			task.delay(0.16, function() scrim.Visible = false; if card.Parent then card:Destroy() end end)
		end
		local ok, err = pcall(build, body, close)
		if not ok then logError("окно", err); close() end
		play("swoosh")
		return close
	end
	local function confirm(t, body, okText, onOk)
		openModal(t, 196, function(b, close)
			hint(b, body)
			button(b, okText, function() close(); play("switch"); onOk() end, true)
			button(b, "Отмена", close)
		end)
	end
	local function buildPage(page, name, fn)
		local ok, err = pcall(fn)
		if ok then return end
		logError(name, err); clearHolder(page)
		local card = new("Frame", {Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = Color3.fromRGB(52, 22, 27), BorderSizePixel = 0}, page)
		corner(card, 10)
		new("TextLabel", {Size = UDim2.new(1, -20, 1, -16), Position = UDim2.new(0, 10, 0, 8), BackgroundTransparency = 1, Text = "Раздел «" .. name .. "» не собрался:\n" .. tostring(err):sub(1, 150), Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.bad, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, card)
	end

	--===================== ДЕКАЛИ / АРТ ================================
	local decalLayers, decalOk, decalStatus = {}, true, nil
	local function decalUrl(id)
		local d = tostring(id or ""):gsub("%D", "")
		if d == "" then return nil end
		return "rbxassetid://" .. d
	end
	local function modeEnum(m)
		if m == "stretch" then return Enum.ScaleType.Stretch end
		if m == "tile" then return Enum.ScaleType.Tile end
		return Enum.ScaleType.Fit
	end
	local function applyDecal()
		local url = decalUrl(cfg.Decal.Id)
		local show = cfg.Decal.Show and url ~= nil and decalOk
		watermark.Image = url or ""
		watermark.Visible = show
		watermark.ImageTransparency = math.clamp(cfg.Decal.Opacity + 0.08, 0, 0.97)
		watermark.ImageColor3 = cfg.Decal.Tint and theme or Color3.new(1, 1, 1)
		watermark.ScaleType = modeEnum(cfg.Decal.Mode)
		watermark.TileSize = UDim2.new(0, math.max(60, cfg.Decal.Size * 0.5), 0, math.max(60, cfg.Decal.Size * 0.5))
		watermark.Size = UDim2.new(0, cfg.Decal.Size, 0, cfg.Decal.Size)
		for _, img in ipairs(decalLayers) do
			if img.Parent then
				img.Image = url or ""
				img.Visible = show
				img.ImageTransparency = cfg.Decal.Opacity
				img.ImageColor3 = cfg.Decal.Tint and theme or Color3.new(1, 1, 1)
				img.ScaleType = (cfg.Decal.Mode == "emblem") and Enum.ScaleType.Crop or modeEnum(cfg.Decal.Mode)
				img.TileSize = UDim2.new(0, math.max(60, cfg.Decal.Size * 0.5), 0, math.max(60, cfg.Decal.Size * 0.5))
			end
		end
		auroraA.Visible = cfg.Decal.Aurora
		auroraB.Visible = cfg.Decal.Aurora
		if decalStatus and decalStatus.Parent then
			decalStatus.Text = (not cfg.Decal.Show) and "Декаль выключена — работает градиентный арт"
				or (decalOk and "Декаль активна в меню" or "Декаль не загрузилась — работает градиентный арт")
			decalStatus.TextColor3 = (cfg.Decal.Show and not decalOk) and C.warn or C.faint
		end
	end
	local function loadDecal(silent)
		local url = decalUrl(cfg.Decal.Id)
		if not url then decalOk = false; applyDecal(); return end
		decalOk = true; applyDecal()
		task.spawn(function()
			local ok = pcall(function() ContentProvider:PreloadAsync({watermark}) end)
			local st
			pcall(function() st = ContentProvider:GetAssetFetchStatus(url) end)
			local good = ok and not (typeof(st) == "EnumItem" and st.Name == "Failure")
			if not alive then return end
			decalOk = good
			applyDecal()
			if not good and not silent then
				notify("Декаль не найдена", "ID " .. tostring(cfg.Decal.Id) .. " не загрузился. Оставил градиентный арт.", 6)
				play("bad")
			elseif good and not silent then
				notify("Декаль применена", "ID " .. tostring(cfg.Decal.Id), 3); play("ok")
			end
		end)
	end
	refreshers[#refreshers + 1] = {frame, function() applyDecal() end}

	--===================== ХАБ =========================================
	local heroStats
	buildPage(pageHub, "ХАБ", function()
		local hero = new("Frame", {Size = UDim2.new(1, 0, 0, 116), BackgroundColor3 = C.surface, BorderSizePixel = 0, ClipsDescendants = true}, pageHub)
		corner(hero, 13)
		local heroDecal = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "", ImageTransparency = cfg.Decal.Opacity, ScaleType = Enum.ScaleType.Crop}, hero)
		decalLayers[#decalLayers + 1] = heroDecal
		local heroTint = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.35, BorderSizePixel = 0}, hero)
		bindGradient(new("UIGradient", {Rotation = 20, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0.75)})}, heroTint))
		local heroDark = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(6, 7, 9), BackgroundTransparency = 0.35, BorderSizePixel = 0}, hero)
		new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.85), NumberSequenceKeypoint.new(1, 0.1)})}, heroDark)
		for i = 1, 3 do
			local ln = new("Frame", {Size = UDim2.new(0, 2, 0, 220), Position = UDim2.new(0, 40 + i * 74, 0, -50), Rotation = 22, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.86, BorderSizePixel = 0}, hero)
			bindTheme(ln, "BackgroundColor3")
		end
		bindTheme(new("UIStroke", {Thickness = 1.4, Transparency = 0.35}, hero), "Color")
		new("TextLabel", {Size = UDim2.new(1, -28, 0, 24), Position = UDim2.new(0, 14, 0, 14), BackgroundTransparency = 1, Text = BRAND, Font = Enum.Font.GothamBlack, TextSize = 19, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Left}, hero)
		local hc = new("Frame", {Size = UDim2.new(0, 30, 0, 17), Position = UDim2.new(0, 14, 0, 42), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, hero)
		corner(hc, 8); bindGradient(new("UIGradient", {}, hc))
		local hct = new("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = VERSION, Font = Enum.Font.GothamBlack, TextSize = 10, TextColor3 = contrast(theme)}, hc)
		accentTexts[#accentTexts + 1] = hct
		new("TextLabel", {Size = UDim2.new(0, 150, 0, 17), Position = UDim2.new(0, 50, 0, 42), BackgroundTransparency = 1, Text = "готов к работе", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.fromRGB(228, 232, 240), TextXAlignment = Enum.TextXAlignment.Left}, hero)
		heroStats = new("TextLabel", {Size = UDim2.new(1, -130, 0, 16), Position = UDim2.new(0, 14, 1, -28), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(206, 212, 224), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, hero)
		local rnd = new("TextButton", {Size = UDim2.new(0, 104, 0, 26), Position = UDim2.new(1, -118, 1, -34), BackgroundColor3 = Color3.new(1, 1, 1), Text = "СЛУЧАЙНЫЙ", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = contrast(theme), AutoButtonColor = false, BorderSizePixel = 0}, hero)
		corner(rnd, 8); bindTheme(rnd, "BackgroundColor3"); accentTexts[#accentTexts + 1] = rnd
		bindGradient(new("UIGradient", {}, rnd))
		rnd.MouseButton1Click:Connect(function()
			local d = SCRIPTS_DATA[math.random(1, #SCRIPTS_DATA)]
			play("click"); execUrl(d.Url, d.Name)
		end)
		attachTip(rnd, "Запустить случайный встроенный скрипт")

		local artRow = btnRow(pageHub, 32)
		smallBtn(artRow, "Режим арта", function()
			local order = {"emblem", "stretch", "tile"}
			local i = 1
			for k, v in ipairs(order) do if v == cfg.Decal.Mode then i = k end end
			cfg.Decal.Mode = order[(i % #order) + 1]
			applyDecal(); save()
			notify("Режим арта", cfg.Decal.Mode == "emblem" and "Эмблема" or (cfg.Decal.Mode == "stretch" and "Растянуть" or "Плитка"), 2)
		end, 1 / 3)
		smallBtn(artRow, "Случайный арт", function()
			cfg.Decal.Rotation = math.random(-30, 30)
			cfg.Decal.Size = math.random(170, 330)
			cfg.Decal.Opacity = math.random(60, 90) / 100
			cfg.Decal.Show = true; decalOk = true
			applyDecal(); loadDecal(true); save()
		end, 1 / 3)
		smallBtn(artRow, cfg.Decal.Show and "Скрыть декаль" or "Показать декаль", function()
			cfg.Decal.Show = not cfg.Decal.Show
			if cfg.Decal.Show then decalOk = true; loadDecal(true) end
			applyDecal(); save()
			for _, c in ipairs(artRow:GetChildren()) do
				if c:IsA("TextButton") and (c.Text == "Скрыть декаль" or c.Text == "Показать декаль") then
					c.Text = cfg.Decal.Show and "Скрыть декаль" or "Показать декаль"
				end
			end
		end, 1 / 3)
		slider(pageHub, "Прозрачность декали", 0, 0.95, function() return cfg.Decal.Opacity end,
			function(v) cfg.Decal.Opacity = math.floor(v * 100) / 100; applyDecal() end,
			function(v) return math.floor(v * 100) .. "%" end)

		section(pageHub, "ВСТРОЕННЫЕ СКРИПТЫ")
		local hubSearch = input(pageHub, "Поиск по названию...")
		local chipBar = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1}, pageHub)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, chipBar)
		local hubCount = new("TextLabel", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left}, pageHub)
		local hubList = holder(pageHub)
		local hubCategory, hubRows, chips = "Все", {}, {}

		local function filterHub()
			local q = trim(hubSearch.Text):lower()
			local shown = 0
			for _, r in ipairs(hubRows) do
				local vis = (hubCategory == "Все" or r.tag == hubCategory) and (q == "" or r.name:lower():find(q, 1, true) ~= nil)
				r.frame.Visible = vis
				if vis then shown += 1 end
			end
			hubCount.Text = shown .. " из " .. #SCRIPTS_DATA .. "   •   фильтр: " .. hubCategory
			for _, c in ipairs(chips) do
				local on = c.name == hubCategory
				c.b.BackgroundColor3 = on and theme or C.raised
				c.b.TextColor3 = on and contrast(theme) or C.dim
			end
			local e = hubList:FindFirstChild("EmptyState")
			if shown == 0 and not e then
				new("TextLabel", {Name = "EmptyState", Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = 999, Text = "Ничего не найдено. Очисти поиск или выбери «Все».", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.faint, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, hubList)
			elseif shown > 0 and e then e:Destroy() end
		end
		for _, name in ipairs(CATEGORIES) do
			local b = new("TextButton", {Size = UDim2.new(0.2, -4, 1, 0), BackgroundColor3 = C.raised, Text = name, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0}, chipBar)
			corner(b, 13)
			chips[#chips + 1] = {b = b, name = name}
			b.MouseButton1Click:Connect(function() hubCategory = name; filterHub(); play("click") end)
		end
		refreshers[#refreshers + 1] = {chipBar, filterHub}

		for i, data in ipairs(SCRIPTS_DATA) do
			local f = new("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = C.surface, BorderSizePixel = 0}, hubList)
			corner(f, 11)
			local st = new("UIStroke", {Thickness = 1, Transparency = 0.6, Color = C.line}, f)
			local mono = new("Frame", {Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 9, 0.5, -17), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.15, BorderSizePixel = 0}, f)
			corner(mono, 10); bindGradient(new("UIGradient", {Rotation = 45}, mono))
			local mt = new("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = string.upper(data.Name:sub(1, 1)), Font = Enum.Font.GothamBlack, TextSize = 15}, mono)
			accentTexts[#accentTexts + 1] = mt; mt.TextColor3 = contrast(theme)
			new("TextLabel", {Size = UDim2.new(1, -104, 0, 17), Position = UDim2.new(0, 51, 0, 9), BackgroundTransparency = 1, Text = data.Name, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
			local tagLbl = new("TextLabel", {Size = UDim2.new(1, -104, 0, 14), Position = UDim2.new(0, 51, 0, 27), BackgroundTransparency = 1, Text = data.Tag .. "  •  " .. hostOf(data.Url), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
			local run = new("TextButton", {Size = UDim2.new(0, 32, 0, 30), Position = UDim2.new(1, -40, 0.5, -15), BackgroundColor3 = theme, Text = "▶", Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0}, f)
			corner(run, 9); bindTheme(run, "BackgroundColor3"); accentTexts[#accentTexts + 1] = run
			local hit = new("TextButton", {Size = UDim2.new(1, -48, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, f)
			local busy = false
			local function doRun()
				if busy then return end
				play("click")
				execUrl(data.Url, data.Name, function(state)
					if not f.Parent then return end
					if state == "loading" then
						busy = true; run.Text = "•"; tagLbl.Text = "загрузка..."; tagLbl.TextColor3 = theme
					elseif state == "ok" then
						run.Text = "✓"; tagLbl.Text = "запущено"; tagLbl.TextColor3 = C.ok
						tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(24, 44, 33)})
						task.delay(2.2, function()
							if not f.Parent then return end
							busy = false; run.Text = "▶"; tagLbl.Text = data.Tag .. "  •  " .. hostOf(data.Url)
							tagLbl.TextColor3 = C.faint; tw(f, 0.2, {BackgroundColor3 = C.surface})
						end)
					else
						busy = false; run.Text = "▶"; tagLbl.Text = "ошибка — смотри уведомление"; tagLbl.TextColor3 = C.bad
						task.delay(2.4, function()
							if not f.Parent then return end
							tagLbl.Text = data.Tag .. "  •  " .. hostOf(data.Url); tagLbl.TextColor3 = C.faint
						end)
					end
				end)
			end
			hit.MouseButton1Click:Connect(doRun); run.MouseButton1Click:Connect(doRun)
			hit.MouseEnter:Connect(function() tw(f, 0.15, {BackgroundColor3 = C.raised}); st.Color = theme; st.Transparency = 0.3; tw(mono, 0.15, {BackgroundTransparency = 0}) end)
			hit.MouseLeave:Connect(function() tw(f, 0.15, {BackgroundColor3 = C.surface}); st.Color = C.line; st.Transparency = 0.6; tw(mono, 0.15, {BackgroundTransparency = 0.15}) end)
			densityRows[#densityRows + 1] = {f, 54}
			hubRows[#hubRows + 1] = {frame = f, name = data.Name, tag = data.Tag}
		end
		hubSearch:GetPropertyChangedSignal("Text"):Connect(filterHub)
		filterHub(); applyDensity(); applyDecal(); loadDecal(true)
	end)

	--===================== МОИ =========================================
	local rebuildMy
	buildPage(pageMy, "МОИ", function()
		section(pageMy, "МОИ СКРИПТЫ")
		hint(pageMy, "Вставь ссылку внизу и нажми «Сохранить». Список живёт в конфиге и остаётся после перезахода.")
		segmented(pageMy, "Сортировка", {{"Порядок", "manual"}, {"Имя", "name"}, {"Недавние", "recent"}},
			function() return cfg.SortMode end, function(v) cfg.SortMode = v; if rebuildMy then rebuildMy() end end)
		local mySearch = input(pageMy, "Поиск в моих скриптах...")
		local myCount = new("TextLabel", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left}, pageMy)
		local myList = holder(pageMy)

		local function autoName(url)
			local last = url:match("([^/]+)$") or "Скрипт"
			last = trim((last:gsub("%.lua$", ""):gsub("%%20", " "):gsub("[_%-]", " ")))
			if last == "" then last = "Скрипт" end
			return last:sub(1, 30)
		end
		local function updateMyTab()
			if tabs.my then tabs.my.Text = "МОИ (" .. #cfg.MyScripts .. ")" end
			if heroStats and heroStats.Parent then
				heroStats.Text = #SCRIPTS_DATA .. " встроенных  •  " .. #cfg.MyScripts .. " моих  •  " .. #cfg.AutoInject .. " автоинжектов"
			end
		end
		local function editScript(index)
			local s = cfg.MyScripts[index]
			if not s then return end
			openModal("Изменить скрипт", 306, function(b, close)
				local nameBox = input(b, "Название", s.Name)
				local urlBox = input(b, "https://...", s.Url)
				button(b, "Сохранить изменения", function()
					local n, u = trim(nameBox.Text), trim(urlBox.Text)
					if u == "" then notify("Пустая ссылка", "Поле URL не может быть пустым", 4) return end
					s.Name = (n ~= "" and n or autoName(u)); s.Url = u
					saveNow(); close(); rebuildMy(); notify("Сохранено", s.Name, 2.5)
				end, true)
				local mr = btnRow(b, 34)
				smallBtn(mr, "Выше", function()
					if index > 1 then
						cfg.MyScripts[index], cfg.MyScripts[index - 1] = cfg.MyScripts[index - 1], cfg.MyScripts[index]
						saveNow(); close(); rebuildMy()
					end
				end)
				smallBtn(mr, "Ниже", function()
					if index < #cfg.MyScripts then
						cfg.MyScripts[index], cfg.MyScripts[index + 1] = cfg.MyScripts[index + 1], cfg.MyScripts[index]
						saveNow(); close(); rebuildMy()
					end
				end)
				button(b, "Удалить скрипт", function()
					close()
					confirm("Удалить «" .. tostring(s.Name) .. "»?", "Скрипт исчезнет из списка. Вернуть можно кнопкой «Отменить» в уведомлении.", "Удалить", function()
						local removed = table.remove(cfg.MyScripts, index)
						saveNow(); rebuildMy()
						notify("Удалено", removed and removed.Name or "", 6, "Отменить", function()
							table.insert(cfg.MyScripts, math.min(index, #cfg.MyScripts + 1), removed)
							saveNow(); rebuildMy()
						end)
					end)
				end)
				button(b, "Закрыть", close)
			end)
		end
		rebuildMy = function()
			clearHolder(myList)
			local order = {}
			for i, s in ipairs(cfg.MyScripts) do order[#order + 1] = {s = s, i = i} end
			table.sort(order, function(a, b)
				local fa, fb = a.s.Fav and true or false, b.s.Fav and true or false
				if fa ~= fb then return fa end
				if cfg.SortMode == "name" then return tostring(a.s.Name):lower() < tostring(b.s.Name):lower() end
				if cfg.SortMode == "recent" then return (a.s.Last or 0) > (b.s.Last or 0) end
				return a.i < b.i
			end)
			local q, shown = trim(mySearch.Text):lower(), 0
			for _, e in ipairs(order) do
				local s, idx = e.s, e.i
				if q == "" or tostring(s.Name):lower():find(q, 1, true) or tostring(s.Url):lower():find(q, 1, true) then
					shown += 1
					local f = new("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = C.surface, BorderSizePixel = 0}, myList)
					corner(f, 11)
					local st = new("UIStroke", {Thickness = 1, Transparency = 0.6, Color = C.line}, f)
					local hit = new("TextButton", {Size = UDim2.new(1, -78, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, f)
					local nameLbl = new("TextLabel", {Size = UDim2.new(1, -98, 0, 17), Position = UDim2.new(0, 12, 0, 9), BackgroundTransparency = 1, Text = tostring(s.Name) .. ((s.Runs or 0) > 0 and ("   ×" .. s.Runs) or ""), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
					local urlLbl = new("TextLabel", {Size = UDim2.new(1, -98, 0, 14), Position = UDim2.new(0, 12, 0, 27), BackgroundTransparency = 1, Text = tostring(s.Url), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
					local fav = new("TextButton", {Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -72, 0.5, -14), BackgroundColor3 = C.hover, Text = s.Fav and "★" or "☆", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = s.Fav and C.warn or C.dim, AutoButtonColor = false, BorderSizePixel = 0}, f)
					corner(fav, 8)
					fav.MouseButton1Click:Connect(function() s.Fav = not s.Fav; save(); rebuildMy(); play("switch") end)
					local edit = new("TextButton", {Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -38, 0.5, -14), BackgroundColor3 = C.hover, Text = "…", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = C.dim, AutoButtonColor = false, BorderSizePixel = 0}, f)
					corner(edit, 8)
					edit.MouseButton1Click:Connect(function() play("click"); editScript(idx) end)
					local function doRun()
						s.Runs = (s.Runs or 0) + 1; s.Last = os.time(); save()
						nameLbl.Text = tostring(s.Name) .. "   ×" .. s.Runs
						play("click")
						execUrl(s.Url, s.Name, function(state)
							if not f.Parent then return end
							if state == "loading" then urlLbl.Text = "загрузка..."; urlLbl.TextColor3 = theme
							elseif state == "ok" then
								urlLbl.Text = "запущено"; urlLbl.TextColor3 = C.ok
								tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(24, 44, 33)})
								task.delay(2.2, function()
									if not f.Parent then return end
									urlLbl.Text = tostring(s.Url); urlLbl.TextColor3 = C.faint
									tw(f, 0.2, {BackgroundColor3 = C.surface})
								end)
							else
								urlLbl.Text = "ошибка — смотри уведомление"; urlLbl.TextColor3 = C.bad
								task.delay(2.4, function() if f.Parent then urlLbl.Text = tostring(s.Url); urlLbl.TextColor3 = C.faint end end)
							end
						end)
					end
					hit.MouseButton1Click:Connect(doRun)
					hit.MouseEnter:Connect(function() tw(f, 0.15, {BackgroundColor3 = C.raised}); st.Color = theme; st.Transparency = 0.3 end)
					hit.MouseLeave:Connect(function() tw(f, 0.15, {BackgroundColor3 = C.surface}); st.Color = C.line; st.Transparency = 0.6 end)
				end
			end
			myCount.Text = shown .. " из " .. #cfg.MyScripts .. "   •   избранное сверху"
			if shown == 0 then
				emptyLabel(myList, #cfg.MyScripts == 0 and "Пока пусто. Вставь ссылку внизу → «Сохранить». Название придумаю сам, переименовать — через «…»." or "По этому запросу ничего нет — очисти поиск.")
			end
			updateMyTab()
		end
		mySearch:GetPropertyChangedSignal("Text"):Connect(function() rebuildMy() end)

		quickBox = new("TextBox", {
			Size = UDim2.new(1, -20, 0, 36), Position = UDim2.new(0, 10, 1, -86), BackgroundColor3 = C.surface,
			Text = "", PlaceholderText = "Ссылка на скрипт: https://...", PlaceholderColor3 = C.faint, TextColor3 = C.text,
			Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0, Visible = false, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4,
		}, canvas)
		corner(quickBox, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, quickBox)
		local qs = new("UIStroke", {Thickness = 1, Transparency = 0.35, Color = C.line}, quickBox)
		quickBox.Focused:Connect(function() qs.Color = theme; qs.Transparency = 0 end)
		quickBox.FocusLost:Connect(function() qs.Color = C.line; qs.Transparency = 0.35 end)
		quickBar = btnRow(canvas, 38)
		quickBar.Size = UDim2.new(1, -20, 0, 38)
		quickBar.Position = UDim2.new(0, 10, 1, -44)
		quickBar.Visible = false; quickBar.ZIndex = 4
		local runBtn = new("TextButton", {Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = theme, Text = "ЗАПУСТИТЬ", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = contrast(theme), AutoButtonColor = false, BorderSizePixel = 0}, quickBar)
		corner(runBtn, 10); bindTheme(runBtn, "BackgroundColor3"); accentTexts[#accentTexts + 1] = runBtn
		bindGradient(new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16), NumberSequenceKeypoint.new(1, 0)})}, runBtn))
		local saveBtn = new("TextButton", {Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = C.hover, Text = "СОХРАНИТЬ", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text, AutoButtonColor = false, BorderSizePixel = 0}, quickBar)
		corner(saveBtn, 10); bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.35}, saveBtn), "Color")
		runBtn.MouseButton1Click:Connect(function() play("click"); execUrl(quickBox.Text, "Своя ссылка") end)
		saveBtn.MouseButton1Click:Connect(function()
			local u = trim(quickBox.Text)
			if not u:match("^https?://") then notify("Нужна ссылка", "Адрес должен начинаться с http:// или https://", 4); play("bad") return end
			for _, s in ipairs(cfg.MyScripts) do if s.Url == u then notify("Уже сохранено", s.Name, 3); play("bad") return end end
			local nm = autoName(u)
			table.insert(cfg.MyScripts, {Name = nm, Url = u, Fav = false, Runs = 0, Last = 0})
			quickBox.Text = ""; saveNow(); rebuildMy(); play("ok")
			notify("Добавлено в «МОИ»", nm, 3)
		end)
		rebuildMy()
	end)

	--===================== АВТО ========================================
	buildPage(pageAuto, "АВТО", function()
		section(pageAuto, "ТЕКУЩИЙ ПЛЕЙС")
		local pidCard = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.surface, BorderSizePixel = 0}, pageAuto)
		corner(pidCard, 10)
		new("TextLabel", {Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "PlaceId: " .. PLACE_ID, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left}, pidCard)
		local cp = new("TextButton", {Size = UDim2.new(0, 92, 0, 26), Position = UDim2.new(1, -102, 0.5, -13), BackgroundColor3 = C.hover, Text = "Скопировать", Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = C.text, AutoButtonColor = false, BorderSizePixel = 0}, pidCard)
		corner(cp, 8)
		cp.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then pcall(setclipboard, PLACE_ID) end
			play("click"); notify("PlaceId скопирован", PLACE_ID, 2.5)
		end)
		section(pageAuto, "АВТОИНЖЕКТ ПО PLACE ID")
		hint(pageAuto, "Скрипт сам запустится при заходе в нужный плейс. Звёздочка * = любой плейс.")
		toggle(pageAuto, "Автоинжект включён", function() return cfg.AutoInjectEnabled end, function(v) cfg.AutoInjectEnabled = v end)
		local aiPlace = input(pageAuto, "Place ID (или *)")
		local fr = btnRow(pageAuto, 30)
		smallBtn(fr, "Подставить текущий", function() aiPlace.Text = PLACE_ID end)
		smallBtn(fr, "Любой плейс (*)", function() aiPlace.Text = "*" end)
		local aiUrl = input(pageAuto, "https://raw.../script.lua")
		local aiHolder = holder(pageAuto)
		local rebuildAuto
		rebuildAuto = function()
			clearHolder(aiHolder)
			if #cfg.AutoInject == 0 then emptyLabel(aiHolder, "Список пуст — добавь первый автоинжект кнопкой ниже.") return end
			for i, e in ipairs(cfg.AutoInject) do
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = C.surface, BorderSizePixel = 0}, aiHolder)
				corner(f, 10)
				local nm = new("TextLabel", {Size = UDim2.new(1, -118, 0, 18), Position = UDim2.new(0, 12, 0, 6), BackgroundTransparency = 1, Text = (tostring(e.PlaceId) == "*" and "ЛЮБОЙ ПЛЕЙС" or ("PlaceId " .. tostring(e.PlaceId))) .. (tostring(e.PlaceId) == PLACE_ID and "  • ты здесь" or ""), Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
				bindTheme(nm, "TextColor3")
				new("TextLabel", {Size = UDim2.new(1, -118, 0, 14), Position = UDim2.new(0, 12, 0, 25), BackgroundTransparency = 1, Text = tostring(e.Url), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f)
				local tgl = new("TextButton", {Size = UDim2.new(0, 34, 0, 26), Position = UDim2.new(1, -106, 0.5, -13), BackgroundColor3 = C.hover, Text = e.Enabled and "ON" or "OFF", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, BorderSizePixel = 0, TextColor3 = e.Enabled and theme or C.dim}, f)
				corner(tgl, 7)
				tgl.MouseButton1Click:Connect(function()
					e.Enabled = not e.Enabled
					tgl.Text = e.Enabled and "ON" or "OFF"
					tgl.TextColor3 = e.Enabled and theme or C.dim
					save(); play("switch")
				end)
				refreshers[#refreshers + 1] = {tgl, function() if e.Enabled then tgl.TextColor3 = theme end end}
				local run = new("TextButton", {Size = UDim2.new(0, 28, 0, 26), Position = UDim2.new(1, -68, 0.5, -13), BackgroundColor3 = C.hover, Text = "▶", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text, AutoButtonColor = false, BorderSizePixel = 0}, f)
				corner(run, 7)
				run.MouseButton1Click:Connect(function() play("click"); execUrl(e.Url, "Автоинжект") end)
				local del = new("TextButton", {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -36, 0.5, -13), BackgroundColor3 = Color3.fromRGB(52, 26, 32), Text = "×", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = C.bad, AutoButtonColor = false, BorderSizePixel = 0}, f)
				corner(del, 7)
				del.MouseButton1Click:Connect(function()
					local removed = table.remove(cfg.AutoInject, i)
					saveNow(); rebuildAuto(); play("switch")
					notify("Автоинжект удалён", tostring(removed and removed.PlaceId), 6, "Отменить", function()
						table.insert(cfg.AutoInject, math.min(i, #cfg.AutoInject + 1), removed); saveNow(); rebuildAuto()
					end)
				end)
			end
		end
		button(pageAuto, "ДОБАВИТЬ АВТОИНЖЕКТ", function()
			local pid, url = trim(aiPlace.Text), trim(aiUrl.Text)
			if pid == "" or url == "" then notify("Заполни оба поля", "Place ID и ссылка на скрипт", 4) return end
			if pid ~= "*" and not tonumber(pid) then notify("Неверный Place ID", "Только цифры или *", 4) return end
			if not url:match("^https?://") then notify("Нужна ссылка", "http:// или https://", 4) return end
			table.insert(cfg.AutoInject, {PlaceId = pid, Url = url, Enabled = true})
			aiPlace.Text = ""; aiUrl.Text = ""
			saveNow(); rebuildAuto(); play("ok")
			if rebuildMy then rebuildMy() end
			notify("Автоинжект добавлен", pid == "*" and "для всех плейсов" or ("PlaceId " .. pid), 3)
		end, true)
		rebuildAuto()

		section(pageAuto, "ЗАПУСКАТЬ ВСЕГДА")
		local arHolder = holder(pageAuto)
		local rebuildRun
		rebuildRun = function()
			clearHolder(arHolder)
			if #cfg.AutoRun == 0 then emptyLabel(arHolder, "Пусто. Эти ссылки запускаются в любом плейсе при старте хаба.") return end
			for i, u in ipairs(cfg.AutoRun) do
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.surface, BorderSizePixel = 0}, arHolder)
				corner(f, 10)
				local hit = new("TextButton", {Size = UDim2.new(1, -46, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = u, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false}, f)
				hit.MouseButton1Click:Connect(function() play("click"); execUrl(u, "Автозапуск") end)
				local del = new("TextButton", {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -34, 0.5, -13), BackgroundColor3 = Color3.fromRGB(52, 26, 32), Text = "×", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = C.bad, AutoButtonColor = false, BorderSizePixel = 0}, f)
				corner(del, 7)
				del.MouseButton1Click:Connect(function()
					local removed = table.remove(cfg.AutoRun, i)
					saveNow(); rebuildRun(); play("switch")
					notify("Удалено из автозапуска", "", 6, "Отменить", function()
						table.insert(cfg.AutoRun, math.min(i, #cfg.AutoRun + 1), removed); saveNow(); rebuildRun()
					end)
				end)
			end
		end
		local arUrl = input(pageAuto, "https://raw.../script.lua")
		button(pageAuto, "ДОБАВИТЬ В АВТОЗАПУСК", function()
			local u = trim(arUrl.Text)
			if not u:match("^https?://") then notify("Нужна ссылка", "http:// или https://", 4) return end
			table.insert(cfg.AutoRun, u); arUrl.Text = ""
			saveNow(); rebuildRun(); play("ok"); notify("Добавлено", "будет запускаться всегда", 3)
		end)
		rebuildRun()

		section(pageAuto, "ПЕРЕЗАХОД И ТЕЛЕПОРТ")
		hint(pageAuto, hubUrl() ~= "" and ("Ссылка хаба задана:\n" .. hubUrl()) or "Ссылка хаба не задана. Впиши её в самую верхнюю строку скрипта HUB_URL — тогда хаб вернётся сам после перезахода.")
		toggle(pageAuto, "Перезапуск при телепорте", function() return cfg.QueueOnTeleport end, function(v) cfg.QueueOnTeleport = v; setupQueue() end)
		button(pageAuto, "СКОПИРОВАТЬ ЛОАДЕР ДЛЯ AUTOEXEC", function()
			local code = loaderCode()
			if not code then notify("Сначала укажи HUB_URL", "Самая верхняя строка скрипта", 5) return end
			if typeof(setclipboard) == "function" then pcall(setclipboard, code) end
			notify("Лоадер скопирован", "Сохрани его как .lua в папку autoexec экзекутора", 6)
		end)
		button(pageAuto, "УСТАНОВИТЬ В AUTOEXEC", function()
			local code = loaderCode()
			if not code then notify("Сначала укажи HUB_URL", "Самая верхняя строка скрипта", 5) return end
			if not canSave then notify("Нет доступа к файлам", "Положи лоадер в autoexec вручную", 5) return end
			local ok = false
			for _, f in ipairs({"autoexec", "Autoexec", "AutoExec"}) do
				if pcall(function() writefile(f .. "/NormalniyHubV2.lua", code) end) then ok = true break end
			end
			if ok then play("ok") else play("bad") end
			notify(ok and "Установлено" or "Не получилось", ok and "Хаб запустится сам после перезахода" or "Скопируй лоадер и положи в autoexec вручную", 6)
		end, true)
	end)

	--===================== СЕРВЕР ======================================
	local lastJobId, lastPlaceId, rejoining = game.JobId, game.PlaceId, false
	local function setRejoinStatus(t) if statusLbl and statusLbl.Parent then statusLbl.Text = "Статус: " .. t end end
	local function rejoinSame(reason)
		if rejoining then return end
		rejoining = true
		local tries, pause = math.max(1, math.floor(cfg.RejoinTries)), math.max(1, cfg.RejoinDelay)
		if game.JobId ~= "" then lastJobId = game.JobId end
		notify("Перезаход", reason or "Возвращаюсь на тот же сервер", 4)
		play("swoosh"); setupQueue(); saveNow()
		task.spawn(function()
			for attempt = 1, tries do
				if not alive then break end
				setRejoinStatus("попытка " .. attempt .. " из " .. tries)
				local toAny = (attempt == tries) and cfg.RejoinAnyServer
				local ok, err
				if lastJobId ~= "" and not toAny then
					ok, err = pcall(function() TeleportService:TeleportToPlaceInstance(lastPlaceId, lastJobId, LocalPlayer) end)
				else
					ok, err = pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
				end
				if not ok then
					logError("перезаход", err)
					if cfg.RejoinAnyServer then pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end) end
				end
				task.wait(pause + attempt)
			end
			rejoining = false
			if alive then
				setRejoinStatus("не вышло — попробуй вручную")
				notify("Перезаход не удался", "Сервер закрыт или экзекутор блокирует телепорт", 6)
			end
		end)
	end
	task.spawn(function()
		while alive do
			if game.JobId ~= "" then lastJobId = game.JobId end
			task.wait(3)
			if cfg.AutoRejoin and not rejoining then
				local ok, msg = pcall(function() return GuiService:GetErrorMessage() end)
				if ok and type(msg) == "string" and msg ~= "" then rejoinSame("Дисконнект: " .. msg:sub(1, 70)) end
			end
		end
	end)
	conn(GuiService.ErrorMessageChanged, function(msg)
		if not cfg.AutoRejoin or rejoining then return end
		msg = tostring(msg or "")
		if msg == "" then return end
		task.delay(0.5, function() rejoinSame("Кик: " .. msg:sub(1, 70)) end)
	end)
	task.spawn(function()
		local overlay
		pcall(function()
			local pg = CoreGui:WaitForChild("RobloxPromptGui", 15)
			if pg then overlay = pg:WaitForChild("promptOverlay", 15) end
		end)
		if not overlay or not alive then return end
		conn(overlay.ChildAdded, function(child)
			if not cfg.AutoRejoin or rejoining or child.Name ~= "ErrorPrompt" then return end
			task.spawn(function()
				task.wait(0.7)
				local parts = {}
				pcall(function()
					for _, d in ipairs(child:GetDescendants()) do
						if d:IsA("TextLabel") and d.Text ~= "" then parts[#parts + 1] = d.Text end
					end
				end)
				local m = table.concat(parts, " ")
				rejoinSame(m ~= "" and ("Кик: " .. m:sub(1, 70)) or "Сервер разорвал соединение")
			end)
		end)
	end)
	conn(TeleportService.TeleportInitFailed, function(plr, result)
		if plr ~= LocalPlayer then return end
		setRejoinStatus("телепорт отклонён (" .. tostring(result) .. ")")
		if rejoining or not cfg.AutoRejoin or not cfg.RejoinRetryOnFail then return end
		task.delay(2, function()
			if not alive then return end
			if cfg.RejoinAnyServer then
				setupQueue(); pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
			else rejoinSame("Повтор телепорта") end
		end)
	end)

	buildPage(pageSrv, "СЕРВЕР", function()
		section(pageSrv, "СЕРВЕР И ПЕРЕЗАХОД")
		local jc = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.surface, BorderSizePixel = 0}, pageSrv)
		corner(jc, 10)
		new("TextLabel", {Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "JobId: " .. (game.JobId ~= "" and (game.JobId:sub(1, 14) .. "...") or "—"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, jc)
		local cj = new("TextButton", {Size = UDim2.new(0, 92, 0, 26), Position = UDim2.new(1, -102, 0.5, -13), BackgroundColor3 = C.hover, Text = "Скопировать", Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = C.text, AutoButtonColor = false, BorderSizePixel = 0}, jc)
		corner(cj, 8)
		cj.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then pcall(setclipboard, game.JobId) end
			play("click"); notify("JobId скопирован", game.JobId, 4)
		end)
		button(pageSrv, "ПЕРЕЗАЙТИ НА ТОТ ЖЕ СЕРВЕР", function() rejoinSame("Ручной перезаход") end, true)
		local sr = btnRow(pageSrv, 34)
		smallBtn(sr, "Другой сервер", function()
			setupQueue(); saveNow()
			local ok, err = pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
			if not ok then notify("Телепорт не запустился", tostring(err):sub(1, 90), 5) end
		end)
		smallBtn(sr, "Запомнить сервер", function()
			cfg.SavedJobId = game.JobId; saveNow(); play("ok")
			notify("Сервер запомнен", game.JobId:sub(1, 20) .. "...", 4)
		end)
		statusLbl = new("TextLabel", {Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = "Статус: ожидание", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = C.faint, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, pageSrv)
		toggle(pageSrv, "Автоперезаход при кике", function() return cfg.AutoRejoin end, function(v) cfg.AutoRejoin = v end)
		slider(pageSrv, "Пауза перед возвратом", 1, 15, function() return cfg.RejoinDelay end, function(v) cfg.RejoinDelay = math.floor(v) end, function(v) return math.floor(v) .. " с" end)
		slider(pageSrv, "Попыток возврата", 1, 10, function() return cfg.RejoinTries end, function(v) cfg.RejoinTries = math.floor(v) end, function(v) return math.floor(v) .. " раз" end)
		toggle(pageSrv, "Сервер закрыт — зайти в другой", function() return cfg.RejoinAnyServer end, function(v) cfg.RejoinAnyServer = v end)
		toggle(pageSrv, "Повтор при ошибке телепорта", function() return cfg.RejoinRetryOnFail end, function(v) cfg.RejoinRetryOnFail = v end)
		local jobBox = input(pageSrv, "JobId сервера, куда вернуться", cfg.SavedJobId)
		button(pageSrv, "ЗАЙТИ ПО JOB ID", function()
			local j = trim(jobBox.Text)
			if j == "" then notify("Пустой JobId", "Вставь id сервера или нажми «Запомнить сервер»", 4) return end
			cfg.SavedJobId = j; saveNow(); setupQueue()
			local ok, err = pcall(function() TeleportService:TeleportToPlaceInstance(lastPlaceId, j, LocalPlayer) end)
			if not ok then
				notify("Не удалось зайти", tostring(err):sub(1, 90), 5)
				if cfg.RejoinAnyServer then pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end) end
			end
		end)
		hint(pageSrv, "Кик ловится тремя способами: сообщение об ошибке, сигнал соединения и окно «Disconnected». Чтобы хаб вернулся вместе с тобой — задай HUB_URL вверху скрипта.")
	end)

	--===================== ОПЦИИ =======================================
	buildPage(pageCfg, "ОПЦИИ", function()
		section(pageCfg, "ЦВЕТ ИНТЕРФЕЙСА")
		local hue, sat, val = theme:ToHSV()
		local rainbowRefresh
		local pf = new("Frame", {Size = UDim2.new(1, 0, 0, 148), BackgroundTransparency = 1}, pageCfg)
		local sv = new("Frame", {Size = UDim2.new(1, -34, 1, 0), BackgroundColor3 = Color3.fromHSV(hue, 1, 1), BorderSizePixel = 0, Active = true}, pf)
		corner(sv, 8)
		local wo = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, sv)
		corner(wo, 8)
		new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, wo)
		local bo = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, sv)
		corner(bo, 8)
		new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})}, bo)
		local cur = new("Frame", {Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 5}, sv)
		corner(cur, 7); new("UIStroke", {Thickness = 2, Color = Color3.new(1, 1, 1)}, cur)
		local hb = new("Frame", {Size = UDim2.new(0, 22, 1, 0), Position = UDim2.new(1, -22, 0, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true}, pf)
		corner(hb, 8)
		new("UIGradient", {Rotation = 90, Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)), ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
			ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)), ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
			ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)), ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
			ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
		})}, hb)
		local hk = new("Frame", {Size = UDim2.new(1, 6, 0, 6), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5}, hb)
		corner(hk, 3); new("UIStroke", {Thickness = 1, Color = C.bg}, hk)
		local hexRow = new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1}, pageCfg)
		local preview = new("Frame", {Size = UDim2.new(0, 44, 1, 0), BackgroundColor3 = theme, BorderSizePixel = 0}, hexRow)
		corner(preview, 9)
		local hexBox = new("TextBox", {Size = UDim2.new(1, -52, 1, 0), Position = UDim2.new(0, 52, 0, 0), BackgroundColor3 = C.surface, Text = "#00FF88", TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0}, hexRow)
		corner(hexBox, 9)
		local rgbRow = btnRow(pageCfg, 34)
		local function numBox(ph)
			local b = new("TextBox", {Size = UDim2.new(0.333, -5, 1, 0), BackgroundColor3 = C.surface, Text = "", PlaceholderText = ph, PlaceholderColor3 = C.faint, TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0}, rgbRow)
			corner(b, 9); return b
		end
		local rB, gB, bB = numBox("R"), numBox("G"), numBox("B")
		local updating = false
		local function refreshPicker(apply)
			updating = true
			sv.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			cur.Position = UDim2.new(sat, 0, 1 - val, 0)
			hk.Position = UDim2.new(0.5, 0, hue, 0)
			local c = Color3.fromHSV(hue, sat, val)
			local R, G, B = math.floor(c.R * 255 + .5), math.floor(c.G * 255 + .5), math.floor(c.B * 255 + .5)
			preview.BackgroundColor3 = c
			rB.Text, gB.Text, bB.Text = tostring(R), tostring(G), tostring(B)
			hexBox.Text = string.format("#%02X%02X%02X", R, G, B)
			updating = false
			if apply then
				if cfg.Rainbow then cfg.Rainbow = false; if rainbowRefresh then rainbowRefresh() end end
				cfg.Theme = {R = R, G = G, B = B}; setTheme(c); save()
			end
		end
		local function pick(c) hue, sat, val = c:ToHSV(); refreshPicker(true) end
		local svD, huD = false, false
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
				svD = true; pageCfg.ScrollingEnabled = false; svU(i)
			end
		end)
		hb.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				huD = true; pageCfg.ScrollingEnabled = false; huU(i)
			end
		end)
		conn(UserInputService.InputChanged, function(i)
			if not (svD or huD) then return end
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				if svD then svU(i) else huU(i) end
			end
		end)
		conn(UserInputService.InputEnded, function(i)
			if (svD or huD) and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				svD, huD = false, false; pageCfg.ScrollingEnabled = true; save()
			end
		end)
		local function fromRGB()
			if updating then return end
			pick(Color3.fromRGB(math.clamp(tonumber(rB.Text) or 0, 0, 255), math.clamp(tonumber(gB.Text) or 0, 0, 255), math.clamp(tonumber(bB.Text) or 0, 0, 255)))
		end
		rB.FocusLost:Connect(fromRGB); gB.FocusLost:Connect(fromRGB); bB.FocusLost:Connect(fromRGB)
		hexBox.FocusLost:Connect(function()
			if updating then return end
			local h = trim(hexBox.Text):gsub("#", "")
			if #h == 6 and h:match("^%x%x%x%x%x%x$") then
				pick(Color3.fromRGB(tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)))
			else refreshPicker(false) end
		end)
		refreshPicker(false)
		local ph = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, pageCfg)
		new("UIGridLayout", {CellSize = UDim2.new(0, 30, 0, 28), CellPadding = UDim2.new(0, 6, 0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, ph)
		local BASE = {{0,255,136},{0,170,255},{255,196,0},{255,72,72},{176,86,255},{0,232,224},{255,255,255},{255,92,190}}
		local function rebuildPresets()
			clearHolder(ph)
			for _, c in ipairs(BASE) do
				local col = Color3.fromRGB(c[1], c[2], c[3])
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, ph)
				corner(b, 8); b.MouseButton1Click:Connect(function() play("click"); pick(col) end)
			end
			for i, c in ipairs(cfg.Presets) do
				local col = Color3.fromRGB(c.R, c.G, c.B)
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, ph)
				corner(b, 8); new("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.45}, b)
				b.MouseButton1Click:Connect(function() play("click"); pick(col) end)
				b.MouseButton2Click:Connect(function() table.remove(cfg.Presets, i); save(); rebuildPresets(); play("switch"); notify("Пресет удалён", "", 2) end)
			end
		end
		rebuildPresets()
		local cr = btnRow(pageCfg, 34)
		smallBtn(cr, "Сохранить пресет", function()
			local c = Color3.fromHSV(hue, sat, val)
			table.insert(cfg.Presets, {R = math.floor(c.R * 255 + .5), G = math.floor(c.G * 255 + .5), B = math.floor(c.B * 255 + .5)})
			if #cfg.Presets > 24 then table.remove(cfg.Presets, 1) end
			save(); rebuildPresets(); notify("Пресет сохранён", "Правый клик по цвету — удалить", 3)
		end)
		smallBtn(cr, "Случайный цвет", function() pick(Color3.fromHSV(math.random(), 0.75 + math.random() * 0.25, 1)) end)
		rainbowRefresh = toggle(pageCfg, "Радуга (плавный RGB)", function() return cfg.Rainbow end, function(v) cfg.Rainbow = v end)
		slider(pageCfg, "Скорость радуги", 1, 20, function() return cfg.RainbowSpeed end, function(v) cfg.RainbowSpeed = math.floor(v * 10 + .5) / 10 end, function(v) return string.format("%.1f с", v) end)

		section(pageCfg, "ДЕКАЛИ И АРТ МЕНЮ")
		local decalBox = input(pageCfg, "ID декали, например " .. DEFAULT_DECAL, cfg.Decal.Id)
		button(pageCfg, "ПРИМЕНИТЬ ДЕКАЛЬ", function()
			local id = trim(decalBox.Text):gsub("%D", "")
			if id == "" then notify("Пустой ID", "Вставь числовой id картинки", 4) return end
			cfg.Decal.Id = id; cfg.Decal.Show = true; decalOk = true
			saveNow(); loadDecal(false)
		end, true)
		decalStatus = hint(pageCfg, "")
		segmented(pageCfg, "Режим декали", {{"Эмблема", "emblem"}, {"Растянуть", "stretch"}, {"Плитка", "tile"}},
			function() return cfg.Decal.Mode end, function(v) cfg.Decal.Mode = v; applyDecal() end)
		slider(pageCfg, "Прозрачность декали", 0, 0.95, function() return cfg.Decal.Opacity end, function(v) cfg.Decal.Opacity = math.floor(v * 100) / 100; applyDecal() end, function(v) return math.floor(v * 100) .. "%" end)
		slider(pageCfg, "Размер эмблемы", 100, 460, function() return cfg.Decal.Size end, function(v) cfg.Decal.Size = math.floor(v); applyDecal() end, function(v) return math.floor(v) .. " px" end)
		slider(pageCfg, "Поворот эмблемы", -180, 180, function() return cfg.Decal.Rotation end, function(v) cfg.Decal.Rotation = math.floor(v); watermark.Rotation = cfg.Decal.Rotation end, function(v) return math.floor(v) .. "°" end)
		toggle(pageCfg, "Декаль в меню", function() return cfg.Decal.Show end, function(v) cfg.Decal.Show = v; if v then decalOk = true; loadDecal(true) else applyDecal() end end)
		toggle(pageCfg, "Тонировать в цвет темы", function() return cfg.Decal.Tint end, function(v) cfg.Decal.Tint = v; applyDecal() end)
		toggle(pageCfg, "Живой фон (аврора)", function() return cfg.Decal.Aurora end, function(v) cfg.Decal.Aurora = v; applyDecal() end)
		local ar = btnRow(pageCfg, 34)
		smallBtn(ar, "Сбросить арт", function()
			cfg.Decal = deepCopy(DEFAULTS.Decal); decalOk = true
			decalBox.Text = cfg.Decal.Id; watermark.Rotation = cfg.Decal.Rotation
			applyDecal(); loadDecal(true); save(); notify("Арт сброшен", "", 2.5)
		end)
		smallBtn(ar, "Случайный арт", function()
			cfg.Decal.Rotation = math.random(-40, 40); cfg.Decal.Size = math.random(150, 380)
			cfg.Decal.Opacity = math.random(55, 90) / 100; cfg.Decal.Show = true; decalOk = true
			watermark.Rotation = cfg.Decal.Rotation
			applyDecal(); loadDecal(true); save()
		end)

		section(pageCfg, "РАЗМЕР ОКНА")
		local wR = slider(pageCfg, "Ширина", 320, 720, function() return cfg.Window.W end, function(v) cfg.Window.W = math.floor(v); applyWindow(); updateIndicator(false) end, function(v) return math.floor(v) .. " px" end)
		local hR = slider(pageCfg, "Высота", 440, 920, function() return cfg.Window.H end, function(v) cfg.Window.H = math.floor(v); applyWindow() end, function(v) return math.floor(v) .. " px" end)
		local sR = slider(pageCfg, "Масштаб интерфейса", 0.7, 1.6, function() return cfg.Window.Scale end, function(v) cfg.Window.Scale = math.floor(v * 100 + .5) / 100; applyWindow(); updateIndicator(false) end, function(v) return string.format("x%.2f", v) end)
		windowRefreshers = {wR, hR, sR}
		hint(pageCfg, "Ещё проще: тяни за точки в правом нижнем углу окна — размер меняется мышью или пальцем.")
		local r1 = btnRow(pageCfg, 34)
		smallBtn(r1, "Компакт", function() setWindowSize(340, 520) end)
		smallBtn(r1, "Стандарт", function() setWindowSize(400, 620) end)
		local r2 = btnRow(pageCfg, 34)
		smallBtn(r2, "Большой", function() setWindowSize(480, 760) end)
		smallBtn(r2, "Вписать в экран", function()
			local V, s = viewport(), cfg.Window.Scale
			setWindowSize(math.floor((V.X - 28) / s), math.floor((V.Y - 28) / s))
			frame.Position = UDim2.new(0, 14, 0, 14)
			cfg.Position = {XS = 0, XO = 14, YS = 0, YO = 14}
			clampPosition(); save()
		end)
		slider(pageCfg, "Скругление углов", 0, 26, function() return cfg.Window.Corner end, function(v) cfg.Window.Corner = math.floor(v); applyWindow() end, function(v) return math.floor(v) .. " px" end)
		slider(pageCfg, "Прозрачность окна", 0, 0.45, function() return cfg.Window.Transparency end, function(v) cfg.Window.Transparency = math.floor(v * 100) / 100; applyWindow() end, function(v) return math.floor(v * 100) .. "%" end)
		segmented(pageCfg, "Плотность списков", {{"Свободно", false}, {"Плотно", true}}, function() return cfg.Dense end, function(v) cfg.Dense = v; applyDensity() end)
		toggle(pageCfg, "Размытие фона игры", function() return cfg.Window.Blur end, function(v)
			cfg.Window.Blur = v; blur.Enabled = v and frame.Visible and not minimized
			tw(blur, 0.25, {Size = blur.Enabled and 14 or 0})
		end)
		toggle(pageCfg, "Зафиксировать окно", function() return cfg.Window.Lock end, function(v)
			cfg.Window.Lock = v
			for _, d in ipairs(gripDots) do d.BackgroundTransparency = v and 0.75 or 0.25 end
		end)

		section(pageCfg, "ПОВЕДЕНИЕ")
		toggle(pageCfg, "Анимации", function() return cfg.Animations end, function(v) cfg.Animations = v end)
		slider(pageCfg, "Скорость анимаций", 0.5, 2.5, function() return cfg.AnimSpeed end, function(v) cfg.AnimSpeed = math.floor(v * 10 + .5) / 10 end, function(v) return string.format("x%.1f", v) end)
		toggle(pageCfg, "Пульсация неона", function() return cfg.NeonPulse end, function(v) cfg.NeonPulse = v end)
		toggle(pageCfg, "Звуки интерфейса", function() return cfg.Sounds end, function(v) cfg.Sounds = v; applySound() end)
		slider(pageCfg, "Громкость", 0, 1, function() return cfg.Volume end, function(v) cfg.Volume = math.floor(v * 100) / 100; applySound() end, function(v) return math.floor(v * 100) .. "%" end)
		toggle(pageCfg, "Уведомления", function() return cfg.Notifications end, function(v) cfg.Notifications = v end)
		slider(pageCfg, "Время уведомлений", 1.5, 8, function() return cfg.NotifyTime end, function(v) cfg.NotifyTime = math.floor(v * 10 + .5) / 10 end, function(v) return string.format("%.1f с", v) end)
		toggle(pageCfg, "Анти-AFK", function() return cfg.AntiAFK end, function(v) cfg.AntiAFK = v end)
		segmented(pageCfg, "При запуске", {{"Открыто", "open"}, {"Свёрнуто", "mini"}, {"Скрыто", "hidden"}}, function() return cfg.StartMode end, function(v) cfg.StartMode = v end)
		toggle(pageCfg, "Запоминать позицию", function() return cfg.SavePosition end, function(v) cfg.SavePosition = v end)
		keyBtn = button(pageCfg, "Клавиша скрытия: " .. cfg.ToggleKey, function() listening = true; keyBtn.Text = "Нажми любую клавишу..." end)
		button(pageCfg, "Сбросить позицию окна", function()
			cfg.Position = deepCopy(DEFAULTS.Position)
			frame.Position = UDim2.new(cfg.Position.XS, cfg.Position.XO, cfg.Position.YS, cfg.Position.YO)
			clampPosition(); save()
		end)

		section(pageCfg, "ДАННЫЕ")
		button(pageCfg, "СОХРАНИТЬ СЕЙЧАС", function()
			local ok = saveNow()
			notify(ok and "Сохранено" or "Не удалось сохранить", ok and FILE or "Экзекутор не даёт писать файлы", 4)
		end, true)
		button(pageCfg, "Скопировать конфиг (экспорт)", function()
			if typeof(setclipboard) == "function" then pcall(setclipboard, HttpService:JSONEncode(cfg)) end
			notify("Конфиг скопирован", "Сохрани текст — это все настройки и скрипты", 5)
		end)
		local importBox = input(pageCfg, "Вставь сюда JSON конфига")
		button(pageCfg, "Импортировать конфиг", function()
			local ok, d = pcall(function() return HttpService:JSONDecode(trim(importBox.Text)) end)
			if not ok or type(d) ~= "table" then notify("Не читается", "Скопируй весь JSON целиком", 5) return end
			applySaved(cfg, d); cfg.Version = VERSION; saveNow()
			notify("Импортировано", "Перезапускаю интерфейс...", 3)
			task.delay(0.5, function() if Hub.reload then Hub.reload() end end)
		end)
		button(pageCfg, "Сбросить оформление", function()
			confirm("Сбросить оформление?", "Цвета, арт, размеры и поведение станут стандартными. Скрипты, пресеты и автоинжекты останутся.", "Сбросить", function()
				local keep = {MyScripts = cfg.MyScripts, AutoInject = cfg.AutoInject, AutoRun = cfg.AutoRun, Presets = cfg.Presets, AutoInjectEnabled = cfg.AutoInjectEnabled, QueueOnTeleport = cfg.QueueOnTeleport, HubUrl = cfg.HubUrl, SavedJobId = cfg.SavedJobId}
				cfg = deepCopy(DEFAULTS)
				for k, v in pairs(keep) do cfg[k] = v end
				saveNow()
				task.delay(0.3, function() if Hub.reload then Hub.reload() end end)
			end)
		end)
		button(pageCfg, "Удалить все данные хаба", function()
			confirm("Стереть всё?", "Удалятся мои скрипты, автоинжекты, пресеты и настройки. Отменить будет нельзя.", "Стереть всё", function()
				cfg = deepCopy(DEFAULTS); saveNow()
				task.delay(0.3, function() if Hub.reload then Hub.reload() end end)
			end)
		end)
		button(pageCfg, "Журнал ошибок", function()
			openModal("Журнал", 280, function(b, close)
				hint(b, #errorLog == 0 and "Ошибок нет — всё собралось чисто." or ("Записей: " .. #errorLog))
				for i = #errorLog, 1, -1 do hint(b, errorLog[i]) end
				button(b, "Закрыть", close)
			end)
		end)
		hint(pageCfg, (canSave and ("Файл настроек: " .. FILE) or "Экзекутор без writefile/readfile — настройки не переживут перезаход.") .. "\n" .. BRAND .. " " .. VERSION .. "  •  PlaceId " .. PLACE_ID)
		applyDecal()
	end)

	--===================== ОКНО: ДРАГ / РЕСАЙЗ =========================
	local dragging, dragStart, startPos = false, nil, nil
	dragZone.InputBegan:Connect(function(i)
		if cfg.Window.Lock then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, i.Position, frame.Position
		end
	end)
	conn(UserInputService.InputChanged, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d, s = i.Position - dragStart, uiScale.Scale
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X / s, startPos.Y.Scale, startPos.Y.Offset + d.Y / s)
			clampPosition()
		end
	end)
	conn(UserInputService.InputEnded, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			if cfg.SavePosition then
				local p = frame.Position
				cfg.Position = {XS = p.X.Scale, XO = p.X.Offset, YS = p.Y.Scale, YO = p.Y.Offset}
				save()
			end
		end
	end)
	local resizing, resizeStart, startSize = false, nil, nil
	grip.InputBegan:Connect(function(i)
		if cfg.Window.Lock then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			resizing, resizeStart, startSize = true, i.Position, Vector2.new(cfg.Window.W, cfg.Window.H)
			for _, d in ipairs(gripDots) do d.BackgroundTransparency = 0 end
		end
	end)
	conn(UserInputService.InputChanged, function(i)
		if resizing and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = (i.Position - resizeStart) / uiScale.Scale
			cfg.Window.W, cfg.Window.H = startSize.X + d.X, startSize.Y + d.Y
			applyWindow(); updateIndicator(false)
		end
	end)
	conn(UserInputService.InputEnded, function(i)
		if resizing and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			resizing = false
			for _, d in ipairs(gripDots) do d.BackgroundTransparency = cfg.Window.Lock and 0.75 or 0.25 end
			save()
		end
	end)
	conn(frame:GetPropertyChangedSignal("AbsoluteSize"), function() updateIndicator(false) end)

	local function applyVisibility()
		blur.Enabled = cfg.Window.Blur and frame.Visible and not minimized
		tw(blur, 0.25, {Size = blur.Enabled and 14 or 0})
	end
	local function setMinimized(state)
		minimized = state
		local target = UDim2.new(0, cfg.Window.W, 0, minimized and 52 or cfg.Window.H)
		if cfg.Animations then
			pcall(function() TweenService:Create(frame, TweenInfo.new(0.3 / cfg.AnimSpeed, Enum.EasingStyle.Quad), {Size = target}):Play() end)
		else frame.Size = target end
		minBtn.Text = minimized and "+" or "–"
		applyVisibility(); play("swoosh")
	end
	minBtn.MouseButton1Click:Connect(function() setMinimized(not minimized) end)
	conn(UserInputService.InputBegan, function(i, processed)
		if listening then
			if i.UserInputType == Enum.UserInputType.Keyboard then
				if i.KeyCode ~= Enum.KeyCode.Unknown and i.KeyCode ~= Enum.KeyCode.Escape then cfg.ToggleKey = i.KeyCode.Name; save() end
				listening = false
				if keyBtn then keyBtn.Text = "Клавиша скрытия: " .. cfg.ToggleKey end
			end
			return
		end
		if processed then return end
		if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == cfg.ToggleKey then
			frame.Visible = not frame.Visible; applyVisibility(); play("swoosh")
		end
	end)

	--===================== ЦИКЛЫ =======================================
	local t, rAcc, rPhase = 0, 0, 0
	conn(RunService.RenderStepped, function(dt)
		t += dt
		if cfg.Rainbow then
			rAcc += dt
			if rAcc >= 1 / 30 then
				rPhase = (rPhase + rAcc / math.max(0.5, cfg.RainbowSpeed)) % 1
				rAcc = 0
				setTheme(Color3.fromHSV(rPhase, 0.85, 1))
			end
		else rAcc = 0 end
		if cfg.NeonPulse then
			mainStroke.Transparency = 0.3 + math.sin(t * 3.1) * 0.14
			topGlow.BackgroundTransparency = 0.88 + math.sin(t * 1.7) * 0.04
		else
			mainStroke.Transparency = 0.36; topGlow.BackgroundTransparency = 0.9
		end
		if cfg.Decal.Aurora then
			auroraA.Rotation = 12 + math.sin(t * 0.22) * 6
			auroraB.Rotation = -9 + math.cos(t * 0.18) * 5
		end
		if watermark.Visible then watermark.Rotation = cfg.Decal.Rotation + math.sin(t * 0.3) * 3 end
	end)
	conn(LocalPlayer.Idled, function()
		if not cfg.AntiAFK then return end
		pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end)
	end)
	conn(Players.PlayerRemoving, function(p) if p == LocalPlayer then saveNow() end end)
	pcall(function() game:BindToClose(function() saveNow() end) end)
	local cam = workspace.CurrentCamera
	if cam then
		conn(cam:GetPropertyChangedSignal("ViewportSize"), function()
			if not alive then return end
			applyWindow(); updateIndicator(false)
		end)
	end

	--===================== СТАРТ =======================================
	minimized = (cfg.StartMode == "mini")
	minBtn.Text = minimized and "+" or "–"
	frame.Visible = (cfg.StartMode ~= "hidden")
	watermark.Rotation = cfg.Decal.Rotation
	applyWindow(); applyDensity(); applyVisibility(); applyDecal()
	task.defer(function() if alive then updateIndicator(false) end end)
	if cfg.Animations and frame.Visible then
		local th = minimized and 52 or cfg.Window.H
		frame.Size = UDim2.new(0, cfg.Window.W, 0, 0)
		canvas.GroupTransparency = 1
		pcall(function()
			TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, cfg.Window.W, 0, th)}):Play()
		end)
		task.delay(0.3, function() if alive then tw(canvas, 0.3, {GroupTransparency = 0}) end end)
		play("swoosh")
	else canvas.GroupTransparency = 0 end

	local function destroy()
		alive = false
		saveNow()
		for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
		connections = {}
		pcall(function() blur:Destroy() end)
		for _, s in pairs(soundPool) do pcall(function() s:Destroy() end) end
		pcall(function() soundGroup:Destroy() end)
		if sg then sg:Destroy() end
		Hub.notify, Hub.play, Hub.onSave = nil, nil, nil
	end
	Hub.Destroy = destroy
	Hub.reload = function() destroy(); createHub() end
	genv.__NormalniyHub = Hub

	closeBtn.MouseButton1Click:Connect(function()
		play("swoosh"); saveNow()
		notify("Хаб закрыт", "Настройки сохранены", 3)
		task.delay(0.25, destroy)
	end)

	task.spawn(function()
		task.wait(0.8)
		if not alive then return end
		runAutoInject()
		if #errorLog > 0 then
			notify("Что-то не собралось", "ОПЦИИ → «Журнал ошибок» покажет детали", 8)
		else
			notify(BRAND .. " " .. VERSION, "Декаль и арт меняются на вкладке ХАБ. Размер окна тянется за угол.", 6)
		end
	end)
end

local ok, err = pcall(createHub)
if not ok then
	warn("[NORMALNIY HUB V2] " .. tostring(err))
	pcall(function()
		local pg = LocalPlayer:WaitForChild("PlayerGui")
		local g = Instance.new("ScreenGui")
		g.Name = "NormalniyHubError"; g.ResetOnSpawn = false; g.Parent = pg
		local f = Instance.new("Frame")
		f.Size = UDim2.new(0, 340, 0, 130); f.Position = UDim2.new(0.5, -170, 0.5, -65)
		f.BackgroundColor3 = Color3.fromRGB(28, 14, 18); f.BorderSizePixel = 0; f.Parent = g
		local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 12); c.Parent = f
		local t = Instance.new("TextLabel")
		t.Size = UDim2.new(1, -20, 1, -20); t.Position = UDim2.new(0, 10, 0, 10)
		t.BackgroundTransparency = 1; t.TextWrapped = true; t.Font = Enum.Font.Gotham
		t.TextSize = 12; t.TextColor3 = Color3.fromRGB(255, 170, 170)
		t.TextXAlignment = Enum.TextXAlignment.Left; t.TextYAlignment = Enum.TextYAlignment.Top
		t.Text = "NORMALNIY HUB V2 не запустился:\n" .. tostring(err)
		t.Parent = f
	end)
end
setupQueue()
