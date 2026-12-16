--=====================================================================
--  NORMALNIY HUB  v2.0   •   стабильная сборка
--
--  ⬇ ВСТАВЬ RAW-ССЫЛКУ НА ЭТОТ ФАЙЛ (нужно только для автозапуска) ⬇
local HUB_URL = "https://raw.githubusercontent.com/doloword-hash/botscriptts.3/refs/heads/main/NORMALNIYHUB.lua"
--  пример: "https://raw.githubusercontent.com/USER/REPO/main/NORMALNIYHUB.lua"
--=====================================================================
local CLOSE_IMAGE = "rbxassetid://5198838756"

if not game:IsLoaded() then game.Loaded:Wait() end

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local RunService       = game:GetService("RunService")
local HttpService      = game:GetService("HttpService")
local GuiService       = game:GetService("GuiService")
local SoundService     = game:GetService("SoundService")
local ContentProvider  = game:GetService("ContentProvider")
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

--=========================== ВСТРОЕННЫЕ СКРИПТЫ ======================
local SCRIPTS_DATA = {
	{Name = "Bot Script",           Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/bosa.lua"},
	{Name = "Infinity Yield",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"},
	{Name = "Rostickk Hub",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/SHEDEVR.lua"},
	{Name = "NormalniyMM2",         Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/V5.lua"},
	{Name = "Teleport (TAB)",       Tag = "Утилиты", Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Teleport.lua"},
	{Name = "Dex Explorer",         Tag = "Утилиты", Url = "https://raw.githubusercontent.com/peyton2465/Dex/master/out.lua"},
	{Name = "Калл Ростислава",      Tag = "Читы",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/RostickkBS_Menu.lua"},
	{Name = "Ultimate Fling GUI",            Tag = "Утилиты",    Url = "https://raw.githubusercontent.com/sypcerr/scripts/refs/heads/main/UFGUI"},
	{Name = "Полигон для скриптов", Tag = "Тест",    Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Poligonterstov.lua"},
	{Name = "Анимации",             Tag = "Визуал",  Url = "https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"},
	{Name = "Прицел",               Tag = "Визуал",  Url = "https://raw.githubusercontent.com/doloword-hash/botscr54iptts.lua/refs/heads/main/Pricel.lua"},
	{Name = "Legends of speed",               Tag = "Читы",  Url = "https://pastefy.app/IzSlcopX/raw"},
}
local CATEGORIES = {"Все", "Читы", "Утилиты", "Визуал", "Тест"}

--=========================== УТИЛИТЫ =================================
local function trim(s) return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")) end

local orderCounters = setmetatable({}, {__mode = "k"})
local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do
		pcall(function() o[k] = v end)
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
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 10)}, o) end

--=========================== КОНФИГ ==================================
local FOLDER = "NormalniyHub"
local FILE   = FOLDER .. "/config.json"
local canSave = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"

local DEFAULTS = {
	Version = 9,
	Theme = {R = 0, G = 255, B = 120},
	Rainbow = false, RainbowSpeed = 6,
	Window = {W = 384, H = 600, Scale = 1, Corner = 16, Transparency = 0.06, Blur = false, Lock = false},
	Dense = false,
	Position = {XS = 0.5, XO = -192, YS = 0.5, YO = -300},
	Animations = true, AnimSpeed = 1, NeonPulse = true,
	Sounds = true, Volume = 0.35,
	Notifications = true, NotifyTime = 3,
	AntiAFK = true, StartMode = "open", SavePosition = true,
	ToggleKey = "F1", SortMode = "manual",
	AutoInjectEnabled = true, AutoInject = {}, AutoRun = {},
	QueueOnTeleport = true, HubUrl = "",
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
		local data = HttpService:JSONDecode(readfile(FILE))
		if type(data) ~= "table" then return end
		if type(data.Window) ~= "table" then
			local w = deepCopy(DEFAULTS.Window)
			if type(data.UIScale) == "number" then w.Scale = data.UIScale end
			if type(data.BgTransparency) == "number" then w.Transparency = data.BgTransparency end
			data.Window = w
		end
		data.UIScale, data.BgTransparency = nil, nil
		if data.StartHidden == true then data.StartMode = "hidden" end
		data.StartHidden = nil
		applySaved(cfg, data)
		cfg.Version = 9
	end)
end
if type(cfg.Window) ~= "table" then cfg.Window = deepCopy(DEFAULTS.Window) end
for k, v in pairs(DEFAULTS.Window) do if cfg.Window[k] == nil then cfg.Window[k] = v end end
if type(cfg.MyScripts) ~= "table" then cfg.MyScripts = {} end
if type(cfg.AutoInject) ~= "table" then cfg.AutoInject = {} end
if type(cfg.AutoRun) ~= "table" then cfg.AutoRun = {} end
if type(cfg.Presets) ~= "table" then cfg.Presets = {} end
if type(cfg.Theme) ~= "table" then cfg.Theme = deepCopy(DEFAULTS.Theme) end
cfg.Window.Transparency = math.clamp(tonumber(cfg.Window.Transparency) or 0.06, 0, 0.45)
cfg.Window.Scale = math.clamp(tonumber(cfg.Window.Scale) or 1, 0.7, 1.6)
cfg.AnimSpeed = math.clamp(tonumber(cfg.AnimSpeed) or 1, 0.5, 2.5)
cfg.Volume = math.clamp(tonumber(cfg.Volume) or 0.35, 0, 1)

local Hub = {}

local function saveNow()
	if not canSave then
		if Hub.onSave then Hub.onSave(false) end
		return false
	end
	pcall(function()
		if typeof(makefolder) == "function" and (typeof(isfolder) ~= "function" or not isfolder(FOLDER)) then
			makefolder(FOLDER)
		end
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

local function tw(obj, t, props)
	if not obj or not obj.Parent then return end
	if not cfg.Animations then
		for k, v in pairs(props) do pcall(function() obj[k] = v end) end
		return
	end
	pcall(function()
		TweenService:Create(obj, TweenInfo.new(math.max(0.01, t / cfg.AnimSpeed), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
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
	return string.format('loadstring(game:HttpGet("%s"))() -- NORMALNIY HUB', u)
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
	local function fail(msg)
		notify("Не запустилось", msg, 5); play("error")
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
			notify("Запущено", label or "скрипт", math.max(2, cfg.NotifyTime)); play("success")
			if onState then onState("ok") end
		else
			fail(tostring(err2):sub(1, 110))
		end
	end)
end

local function runAutoInject()
	if not cfg.AutoInjectEnabled then return end
	for _, e in ipairs(cfg.AutoInject) do
		local pid = tostring(e.PlaceId)
		if e.Enabled and (pid == PLACE_ID or pid == "*") then
			execUrl(e.Url, "Автоинжект [" .. pid .. "]")
			task.wait(0.4)
		end
	end
	for _, u in ipairs(cfg.AutoRun) do
		execUrl(u, "Автозапуск")
		task.wait(0.4)
	end
end

--=========================== ИНТЕРФЕЙС ===============================
local function createHub()
	local connections, alive = {}, true
	local errorLog = {}
	local function conn(sig, fn)
		local ok, c = pcall(function() return sig:Connect(fn) end)
		if ok and c then connections[#connections + 1] = c end
		return ok and c or nil
	end
	local function logError(where, err)
		errorLog[#errorLog + 1] = os.date("%H:%M") .. " • " .. where .. ": " .. tostring(err)
		if #errorLog > 40 then table.remove(errorLog, 1) end
	end

	-- ---------- тема ----------
	local theme = Color3.fromRGB(cfg.Theme.R, cfg.Theme.G, cfg.Theme.B)
	local bindings, refreshers, accentTexts, gradients = {}, {}, {}, {}
	local densityRows, pageLayouts, windowRefreshers = {}, {}, {}

	local function contrast(c)
		return (0.299 * c.R + 0.587 * c.G + 0.114 * c.B) > 0.58 and Color3.fromRGB(8, 10, 9) or Color3.new(1, 1, 1)
	end
	local function accent2(c)
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + 0.13) % 1, math.clamp(s * 0.85 + 0.15, 0, 1), math.clamp(v * 0.92 + 0.08, 0, 1))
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

	-- ---------- окно ----------
	local guiParent = CoreGui
	pcall(function() if typeof(gethui) == "function" then guiParent = gethui() end end)
	local sg = new("ScreenGui", {
		Name = "NormalniyHub_V2", ResetOnSpawn = false, IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 9999,
	})
	if not pcall(function() sg.Parent = guiParent end) or not sg.Parent then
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
		return cam and cam.ViewportSize or Vector2.new(1280, 720)
	end

	local frame = new("Frame", {
		Name = "MainFrame", Size = UDim2.new(0, cfg.Window.W, 0, cfg.Window.H),
		Position = UDim2.new(cfg.Position.XS, cfg.Position.XO, cfg.Position.YS, cfg.Position.YO),
		BackgroundColor3 = Color3.fromRGB(13, 14, 17), BackgroundTransparency = cfg.Window.Transparency,
		ClipsDescendants = true, BorderSizePixel = 0, Active = true,
	}, sg)
	local frameCorner = corner(frame, cfg.Window.Corner)
	local mainStroke = new("UIStroke", {Thickness = 2, Transparency = 0.36}, frame)
	bindTheme(mainStroke, "Color")
	local uiScale = new("UIScale", {Scale = cfg.Window.Scale}, frame)

	local glow = new("Frame", {Size = UDim2.new(1, 0, 0, 150), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.87, BorderSizePixel = 0}, frame)
	local glowCorner = corner(glow, cfg.Window.Corner)
	local glowGrad = new("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1)}),
	}, glow)
	bindGradient(glowGrad)

	local blur = new("BlurEffect", {Name = "NormalniyHubBlur", Size = 0, Enabled = false}, Lighting)

	-- ---------- подсказки ----------
	local tip = new("TextLabel", {
		Visible = false, ZIndex = 90, AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.new(0, 0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(20, 21, 25), BackgroundTransparency = 0.04, Text = "",
		Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.fromRGB(234, 236, 241), BorderSizePixel = 0,
	}, sg)
	corner(tip, 7)
	new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, tip)
	bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.4}, tip), "Color")
	local function attachTip(obj, text)
		obj.MouseEnter:Connect(function()
			if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then return end
			tip.Text = text; tip.Visible = true
			task.defer(function()
				if not obj.Parent then tip.Visible = false return end
				tip.Position = UDim2.new(0, obj.AbsolutePosition.X + obj.AbsoluteSize.X / 2 - tip.AbsoluteSize.X / 2, 0, obj.AbsolutePosition.Y + obj.AbsoluteSize.Y + 6)
			end)
		end)
		obj.MouseLeave:Connect(function() tip.Visible = false end)
	end

	-- ---------- шапка ----------
	local header = new("Frame", {Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, ZIndex = 3}, frame)
	local dragZone = new("Frame", {Size = UDim2.new(1, -140, 1, 0), BackgroundTransparency = 1, Active = true}, header)
	local title = new("TextLabel", {
		Size = UDim2.new(1, -14, 0, 22), Position = UDim2.new(0, 14, 0, 5), BackgroundTransparency = 1,
		Text = "NORMALNIY HUB", Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
	}, dragZone)
	bindTheme(title, "TextColor3")
	new("TextLabel", {
		Size = UDim2.new(1, -14, 0, 14), Position = UDim2.new(0, 15, 0, 26), BackgroundTransparency = 1,
		Text = "v2  •  настройки сохраняются сами", Font = Enum.Font.Gotham, TextSize = 10,
		TextColor3 = Color3.fromRGB(132, 137, 146), TextXAlignment = Enum.TextXAlignment.Left,
	}, dragZone)

	local function iconBtn(txt, xOff, tipText)
		local b = new("TextButton", {
			Size = UDim2.new(0, 26, 0, 26), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, xOff, 0, 23),
			BackgroundTransparency = 1, Text = txt, Font = Enum.Font.GothamBold, TextSize = 17,
			TextColor3 = Color3.fromRGB(216, 220, 227), AutoButtonColor = false,
		}, header)
		b.MouseEnter:Connect(function() tw(b, 0.15, {Size = UDim2.new(0, 30, 0, 30), TextColor3 = theme}) end)
		b.MouseLeave:Connect(function() tw(b, 0.15, {Size = UDim2.new(0, 26, 0, 26), TextColor3 = Color3.fromRGB(216, 220, 227)}) end)
		if tipText then attachTip(b, tipText) end
		return b
	end
	local soundBtn = iconBtn("♪", -118, "Звук интерфейса")
	local soundSlash = new("Frame", {
		Size = UDim2.new(0, 2, 0, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 45, BackgroundColor3 = Color3.fromRGB(255, 96, 96), BorderSizePixel = 0, Visible = not cfg.Sounds,
	}, soundBtn)
	corner(soundSlash, 1)
	local minBtn  = iconBtn("–", -86, "Свернуть")
	local gearBtn = iconBtn("⚙", -54, "Настройки")
	local closeBtn = new("ImageButton", {
		Size = UDim2.new(0, 26, 0, 26), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -22, 0, 23),
		BackgroundTransparency = 1, Image = CLOSE_IMAGE, ScaleType = Enum.ScaleType.Fit, AutoButtonColor = false,
	}, header)
	local closeFallback = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "×", Font = Enum.Font.GothamBold,
		TextSize = 22, TextColor3 = Color3.fromRGB(255, 110, 110), Visible = false,
	}, closeBtn)
	attachTip(closeBtn, "Закрыть (всё сохранится)")
	closeBtn.MouseEnter:Connect(function() tw(closeBtn, 0.15, {Size = UDim2.new(0, 31, 0, 31)}) end)
	closeBtn.MouseLeave:Connect(function() tw(closeBtn, 0.15, {Size = UDim2.new(0, 26, 0, 26)}) end)
	task.spawn(function()
		local ok = pcall(function() ContentProvider:PreloadAsync({closeBtn}) end)
		local status
		pcall(function() status = ContentProvider:GetAssetFetchStatus(CLOSE_IMAGE) end)
		if not alive or not closeBtn.Parent then return end
		if (not ok) or (typeof(status) == "EnumItem" and status.Name == "Failure") then
			closeBtn.Image = ""; closeFallback.Visible = true
		end
	end)
	gearBtn.MouseEnter:Connect(function() tw(gearBtn, 0.35, {Rotation = 90}) end)
	gearBtn.MouseLeave:Connect(function() tw(gearBtn, 0.35, {Rotation = 0}) end)

	local headerLine = new("Frame", {
		Size = UDim2.new(1, -24, 0, 2), Position = UDim2.new(0, 12, 0, 45),
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 3,
	}, frame)
	corner(headerLine, 1)
	bindGradient(new("UIGradient", {}, headerLine))

	-- ---------- страницы и вкладки (создаются сразу) ----------
	local canvas = new("CanvasGroup", {Size = UDim2.new(1, 0, 1, -114), Position = UDim2.new(0, 0, 0, 84), BackgroundTransparency = 1}, frame)
	local function makePage()
		local p = new("ScrollingFrame", {
			Size = UDim2.new(1, -20, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1,
			BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageTransparency = 0.3,
			CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false,
		}, canvas)
		local lay = new("UIListLayout", {Padding = UDim.new(0, cfg.Dense and 5 or 8), SortOrder = Enum.SortOrder.LayoutOrder}, p)
		pageLayouts[#pageLayouts + 1] = lay
		new("UIPadding", {PaddingBottom = UDim.new(0, 14), PaddingRight = UDim.new(0, 6)}, p)
		bindTheme(p, "ScrollBarImageColor3")
		return p
	end
	local pageHub, pageMy, pageAuto, pageCfg = makePage(), makePage(), makePage(), makePage()
	pageMy.Size = UDim2.new(1, -20, 1, -92)

	local tabBar = new("Frame", {Size = UDim2.new(1, -24, 0, 30), Position = UDim2.new(0, 12, 0, 50), BackgroundTransparency = 1, ZIndex = 3}, frame)
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, tabBar)
	local indicator = new("Frame", {Size = UDim2.new(0, 40, 0, 3), Position = UDim2.new(0, 12, 0, 80), BackgroundColor3 = theme, BorderSizePixel = 0, ZIndex = 3}, frame)
	corner(indicator, 2)
	bindGradient(new("UIGradient", {}, indicator))

	local pages = {hub = pageHub, my = pageMy, auto = pageAuto, cfg = pageCfg}
	local tabs, currentTab, switching = {}, "hub", false
	local quickBox, quickBar, keyBtn = nil, nil, nil
	local listening = false

	local function paintTabs()
		for k, b in pairs(tabs) do
			local on = (k == currentTab)
			b.BackgroundColor3 = on and Color3.fromRGB(34, 36, 43) or Color3.fromRGB(22, 23, 28)
			b.TextColor3 = on and theme or Color3.fromRGB(163, 168, 178)
		end
	end
	local function updateIndicator(animated)
		local b = tabs[currentTab]
		if not b or not b.Parent then return end
		local x = b.AbsolutePosition.X - frame.AbsolutePosition.X
		local w = b.AbsoluteSize.X
		local size = UDim2.new(0, math.max(12, w * 0.62), 0, 3)
		local pos = UDim2.new(0, x + w * 0.19, 0, 80)
		if animated then tw(indicator, 0.22, {Size = size, Position = pos})
		else indicator.Size = size; indicator.Position = pos end
	end
	local function switchTab(name)
		if switching or name == currentTab or not pages[name] then return end
		switching = true
		play("click")
		local function apply()
			for k, p in pairs(pages) do p.Visible = (k == name) end
			if quickBox then quickBox.Visible = (name == "my") end
			if quickBar then quickBar.Visible = (name == "my") end
			currentTab = name
			paintTabs()
			updateIndicator(true)
		end
		if cfg.Animations then
			tw(canvas, 0.13, {GroupTransparency = 1})
			task.delay(0.14, function()
				if not alive then return end
				apply()
				tw(canvas, 0.18, {GroupTransparency = 0})
				task.delay(0.2, function() switching = false end)
			end)
		else apply(); switching = false end
	end
	Hub.switchTab = switchTab
	for _, def in ipairs({{"hub", "ХАБ"}, {"my", "МОИ"}, {"auto", "АВТО"}, {"cfg", "ОПЦИИ"}}) do
		local b = new("TextButton", {
			Size = UDim2.new(0.25, -5, 1, 0), BackgroundColor3 = Color3.fromRGB(22, 23, 28), Text = def[2],
			Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(163, 168, 178),
			AutoButtonColor = false, BorderSizePixel = 0,
		}, tabBar)
		corner(b, 9)
		tabs[def[1]] = b
		b.MouseButton1Click:Connect(function() switchTab(def[1]) end)
	end
	refreshers[#refreshers + 1] = {frame, paintTabs}
	gearBtn.MouseButton1Click:Connect(function() switchTab(currentTab == "cfg" and "hub" or "cfg") end)
	pageHub.Visible = true
	paintTabs()

	-- ---------- низ окна ----------
	local footer = new("TextLabel", {
		Size = UDim2.new(1, -52, 0, 20), Position = UDim2.new(0, 14, 1, -24), BackgroundTransparency = 1,
		Text = "PlaceId " .. PLACE_ID, Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(124, 129, 138),
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
	}, frame)
	local saveState = canSave and "автосохранение" or "запись файлов недоступна"
	local function refreshFooter() footer.Text = "PlaceId " .. PLACE_ID .. "   •   " .. saveState end
	Hub.onSave = function(ok)
		if not alive then return end
		saveState = ok and ("сохранено " .. os.date("%H:%M")) or "ошибка записи"
		refreshFooter()
	end
	refreshFooter()

	local grip = new("Frame", {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -26, 1, -26), BackgroundTransparency = 1, Active = true, ZIndex = 4}, frame)
	local gripDots = {}
	for _, p in ipairs({{1,-4,1,-4},{1,-9,1,-4},{1,-4,1,-9},{1,-14,1,-4},{1,-9,1,-9},{1,-4,1,-14}}) do
		local d = new("Frame", {
			Size = UDim2.new(0, 2, 0, 2), Position = UDim2.new(p[1], p[2], p[3], p[4]),
			BackgroundColor3 = theme, BackgroundTransparency = 0.25, BorderSizePixel = 0,
		}, grip)
		corner(d, 1)
		bindTheme(d, "BackgroundColor3")
		gripDots[#gripDots + 1] = d
	end
	attachTip(grip, "Тяни — меняется размер окна")

	-- ---------- размер окна ----------
	local function clampPosition()
		local V, s = viewport(), uiScale.Scale
		local w, h = cfg.Window.W * s, cfg.Window.H * s
		local p = frame.Position
		local px = math.clamp(p.X.Scale * V.X + p.X.Offset, 6, math.max(6, V.X - w - 6))
		local py = math.clamp(p.Y.Scale * V.Y + p.Y.Offset, 6, math.max(6, V.Y - h - 6))
		frame.Position = UDim2.new(p.X.Scale, px - p.X.Scale * V.X, p.Y.Scale, py - p.Y.Scale * V.Y)
	end
	local minimized = false
	local function applyWindow()
		local V, s = viewport(), cfg.Window.Scale
		local hiW = math.max(280, math.min(760, (V.X - 20) / s))
		local hiH = math.max(360, math.min(960, (V.Y - 20) / s))
		cfg.Window.W = math.clamp(cfg.Window.W, math.min(300, hiW), hiW)
		cfg.Window.H = math.clamp(cfg.Window.H, math.min(420, hiH), hiH)
		frame.Size = UDim2.new(0, cfg.Window.W, 0, minimized and 46 or cfg.Window.H)
		uiScale.Scale = s
		frameCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		glowCorner.CornerRadius = UDim.new(0, cfg.Window.Corner)
		frame.BackgroundTransparency = cfg.Window.Transparency
		for _, f in ipairs(windowRefreshers) do pcall(f) end
		clampPosition()
	end
	local function setWindowSize(w, h)
		cfg.Window.W, cfg.Window.H = w, h
		applyWindow(); updateIndicator(false); save()
	end

	-- ---------- звук ----------
	local soundGroup = new("SoundGroup", {Name = "NormalniyHubSFX", Volume = cfg.Sounds and cfg.Volume or 0}, SoundService)
	local soundPool = {}
	for name, id in pairs({
		click = "rbxasset://sounds/clickfast.wav", switch = "rbxasset://sounds/switch.wav",
		success = "rbxasset://sounds/electronicpingshort.wav", error = "rbxasset://sounds/bass.wav",
		swoosh = "rbxasset://sounds/swoosh.wav",
	}) do
		soundPool[name] = new("Sound", {Name = "NH_" .. name, SoundId = id, Volume = 0.6, SoundGroup = soundGroup}, SoundService)
	end
	Hub.play = function(name)
		if not cfg.Sounds or not alive then return end
		local s = soundPool[name]
		if s then pcall(function() s.TimePosition = 0; s:Play() end) end
	end
	local function applySound()
		soundGroup.Volume = cfg.Sounds and cfg.Volume or 0
		soundSlash.Visible = not cfg.Sounds
		soundBtn.TextColor3 = cfg.Sounds and theme or Color3.fromRGB(124, 129, 138)
	end
	refreshers[#refreshers + 1] = {soundBtn, applySound}
	applySound()
	soundBtn.MouseButton1Click:Connect(function()
		cfg.Sounds = not cfg.Sounds; applySound(); save()
		if cfg.Sounds then play("switch") end
	end)

	-- ---------- конструкторы ----------
	local function section(parent, text)
		local l = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold,
			TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
		}, parent)
		bindTheme(l, "TextColor3")
		return l
	end
	local function hint(parent, text)
		return new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
			Text = text, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(132, 137, 146),
			TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		}, parent)
	end
	local function button(parent, text, cb, accent)
		local b = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = accent and theme or Color3.fromRGB(25, 26, 31),
			Text = text, TextColor3 = accent and contrast(theme) or Color3.fromRGB(233, 236, 242),
			Font = Enum.Font.GothamMedium, TextSize = 13, AutoButtonColor = false, BorderSizePixel = 0,
		}, parent)
		corner(b, 10)
		if accent then
			bindTheme(b, "BackgroundColor3")
			accentTexts[#accentTexts + 1] = b
			bindGradient(new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.14), NumberSequenceKeypoint.new(1, 0)})}, b))
		else
			local s = new("UIStroke", {Thickness = 1, Transparency = 0.55, Color = Color3.fromRGB(64, 67, 76)}, b)
			b.MouseEnter:Connect(function()
				tw(b, 0.15, {BackgroundColor3 = Color3.fromRGB(35, 37, 44)})
				s.Color = theme; s.Transparency = 0.25
			end)
			b.MouseLeave:Connect(function()
				tw(b, 0.15, {BackgroundColor3 = Color3.fromRGB(25, 26, 31)})
				s.Color = Color3.fromRGB(64, 67, 76); s.Transparency = 0.55
			end)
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
			Size = UDim2.new(width or 0.5, -4, 1, 0), BackgroundColor3 = Color3.fromRGB(31, 33, 40), Text = text,
			Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.fromRGB(228, 231, 238),
			AutoButtonColor = false, BorderSizePixel = 0,
		}, parent)
		corner(b, 9)
		local s = new("UIStroke", {Thickness = 1, Transparency = 0.5, Color = Color3.fromRGB(64, 67, 76)}, b)
		b.MouseEnter:Connect(function() s.Color = theme; s.Transparency = 0.2 end)
		b.MouseLeave:Connect(function() s.Color = Color3.fromRGB(64, 67, 76); s.Transparency = 0.5 end)
		b.MouseButton1Click:Connect(function()
			play("click")
			local ok, err = pcall(cb)
			if not ok then logError("кнопка", err); notify("Ошибка", tostring(err):sub(1, 110), 5) end
		end)
		return b
	end
	local function btnRow(parent, height)
		local r = new("Frame", {Size = UDim2.new(1, 0, 0, height or 34), BackgroundTransparency = 1}, parent)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, r)
		return r
	end
	local function toggle(parent, text, get, set)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = Color3.fromRGB(23, 24, 29), BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -76, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1,
			Text = text, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(228, 231, 238),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local track = new("TextButton", {
			Size = UDim2.new(0, 44, 0, 22), Position = UDim2.new(1, -56, 0.5, -11),
			BackgroundColor3 = Color3.fromRGB(58, 60, 69), Text = "", AutoButtonColor = false, BorderSizePixel = 0,
		}, f)
		corner(track, 11)
		local knob = new("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 3, 0.5, -8), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		corner(knob, 8)
		local function render(animated)
			local on = get() and true or false
			local bg = on and theme or Color3.fromRGB(58, 60, 69)
			local pos = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
			if animated then tw(track, 0.16, {BackgroundColor3 = bg}); tw(knob, 0.16, {Position = pos})
			else track.BackgroundColor3 = bg; knob.Position = pos end
		end
		track.MouseButton1Click:Connect(function()
			local ok, err = pcall(function() set(not get()) end)
			if not ok then logError("переключатель", err) end
			render(true); save(); play("switch")
		end)
		refreshers[#refreshers + 1] = {track, function() render(false) end}
		render(false)
		return function() render(false) end
	end
	local function slider(parent, text, min, max, get, set, fmt)
		local f = new("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = Color3.fromRGB(23, 24, 29), BorderSizePixel = 0}, parent)
		corner(f, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -104, 0, 22), Position = UDim2.new(0, 12, 0, 4), BackgroundTransparency = 1,
			Text = text, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(228, 231, 238),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
		local valLbl = new("TextLabel", {
			Size = UDim2.new(0, 92, 0, 22), Position = UDim2.new(1, -104, 0, 4), BackgroundTransparency = 1,
			Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right,
		}, f)
		bindTheme(valLbl, "TextColor3")
		local track = new("Frame", {Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 34), BackgroundColor3 = Color3.fromRGB(50, 52, 61), BorderSizePixel = 0}, f)
		corner(track, 3)
		local fill = new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
		corner(fill, 3)
		bindGradient(new("UIGradient", {}, fill))
		local knob = new("Frame", {
			Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 3,
		}, track)
		corner(knob, 7)
		local hit = new("TextButton", {Size = UDim2.new(1, 0, 0, 30), Position = UDim2.new(0, 0, 0, -12), BackgroundTransparency = 1, Text = ""}, track)
		local function render()
			local a = math.clamp((get() - min) / (max - min), 0, 1)
			fill.Size = UDim2.new(a, 0, 1, 0)
			knob.Position = UDim2.new(a, 0, 0.5, 0)
			valLbl.Text = fmt and fmt(get()) or tostring(math.floor(get() * 100) / 100)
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
	local function input(parent, placeholder, default)
		local box = new("TextBox", {
			Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = Color3.fromRGB(20, 21, 26), Text = default or "",
			PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(108, 113, 124),
			TextColor3 = Color3.fromRGB(238, 240, 245), Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		corner(box, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, box)
		local s = new("UIStroke", {Thickness = 1, Color = Color3.fromRGB(58, 61, 70), Transparency = 0.4}, box)
		box.Focused:Connect(function() s.Color = theme; s.Transparency = 0.05 end)
		box.FocusLost:Connect(function() s.Color = Color3.fromRGB(58, 61, 70); s.Transparency = 0.4 end)
		return box
	end
	local function segmented(parent, label, options, get, set)
		local wrap = new("Frame", {Size = UDim2.new(1, 0, 0, 58), BackgroundColor3 = Color3.fromRGB(23, 24, 29), BorderSizePixel = 0}, parent)
		corner(wrap, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -24, 0, 20), Position = UDim2.new(0, 12, 0, 4), BackgroundTransparency = 1,
			Text = label, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(228, 231, 238),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, wrap)
		local bar = new("Frame", {Size = UDim2.new(1, -20, 0, 26), Position = UDim2.new(0, 10, 0, 26), BackgroundTransparency = 1}, wrap)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, bar)
		local btns = {}
		local function render()
			for _, e in ipairs(btns) do
				local on = (e.value == get())
				e.b.BackgroundColor3 = on and theme or Color3.fromRGB(37, 39, 46)
				e.b.TextColor3 = on and contrast(theme) or Color3.fromRGB(180, 185, 195)
			end
		end
		for _, opt in ipairs(options) do
			local b = new("TextButton", {
				Size = UDim2.new(1 / #options, -4, 1, 0), BackgroundColor3 = Color3.fromRGB(37, 39, 46), Text = opt[1],
				Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(180, 185, 195),
				AutoButtonColor = false, BorderSizePixel = 0,
			}, bar)
			corner(b, 8)
			btns[#btns + 1] = {b = b, value = opt[2]}
			b.MouseButton1Click:Connect(function()
				local ok, err = pcall(function() set(opt[2]) end)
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
	local function clearHolder(h)
		for _, c in ipairs(h:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
	end
	local function emptyLabel(h, txt)
		new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = txt,
			Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(124, 129, 138),
			TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		}, h)
	end
	local function applyDensity()
		for i = #densityRows, 1, -1 do
			local d = densityRows[i]
			if d[1] and d[1].Parent then
				d[1].Size = UDim2.new(1, 0, 0, cfg.Dense and math.floor(d[2] * 0.82) or d[2])
			else table.remove(densityRows, i) end
		end
		for _, lay in ipairs(pageLayouts) do
			if lay.Parent then lay.Padding = UDim.new(0, cfg.Dense and 5 or 8) end
		end
	end

	-- ---------- уведомления ----------
	local toastHolder = new("Frame", {
		Size = UDim2.new(0, 256, 0, 0), Position = UDim2.new(1, -268, 0, 12),
		AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 80,
	}, sg)
	new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, toastHolder)
	Hub.notify = function(t, body, dur, actionText, actionFn)
		if not cfg.Notifications or not alive then return end
		dur = dur or cfg.NotifyTime
		local count = 0
		for _, c in ipairs(toastHolder:GetChildren()) do
			if c:IsA("Frame") then count += 1; if count > 4 then c:Destroy() end end
		end
		local card = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(17, 18, 22), BackgroundTransparency = 0.04, BorderSizePixel = 0, ZIndex = 80,
		}, toastHolder)
		corner(card, 11)
		bindTheme(new("UIStroke", {Thickness = 1.4, Transparency = 0.3}, card), "Color")
		new("UIPadding", {PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, card)
		new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, card)
		local tl = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = tostring(t), Font = Enum.Font.GothamBold,
			TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 81,
		}, card)
		bindTheme(tl, "TextColor3")
		if body and tostring(body) ~= "" then
			new("TextLabel", {
				Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
				Text = tostring(body), Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
				TextColor3 = Color3.fromRGB(200, 205, 214), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 81,
			}, card)
		end
		local closed = false
		local function close()
			if closed or not card.Parent then return end
			closed = true
			tw(card, 0.22, {BackgroundTransparency = 1})
			task.delay(0.24, function() if card.Parent then card:Destroy() end end)
		end
		if actionText then
			local ab = new("TextButton", {
				Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(34, 36, 43), Text = actionText,
				Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = theme, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 81,
			}, card)
			corner(ab, 8)
			bindTheme(ab, "TextColor3")
			ab.MouseButton1Click:Connect(function() play("click"); if actionFn then pcall(actionFn) end; close() end)
		end
		card.BackgroundTransparency = 1
		tw(card, 0.2, {BackgroundTransparency = 0.04})
		task.delay(dur, close)
	end

	-- ---------- модальные окна ----------
	local scrim = new("Frame", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(4, 5, 7), BackgroundTransparency = 0.45,
		Visible = false, Active = true, ZIndex = 60, BorderSizePixel = 0,
	}, frame)
	local modalOpen = false
	local function openModal(titleText, height, build)
		if modalOpen then return end
		modalOpen = true
		scrim.Visible = true
		scrim.BackgroundTransparency = 1
		tw(scrim, 0.18, {BackgroundTransparency = 0.5})
		local card = new("Frame", {
			Size = UDim2.new(1, -36, 0, height), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
			BackgroundColor3 = Color3.fromRGB(19, 20, 25), BorderSizePixel = 0, ZIndex = 61,
		}, scrim)
		corner(card, 14)
		bindTheme(new("UIStroke", {Thickness = 1.6, Transparency = 0.25}, card), "Color")
		local tl = new("TextLabel", {
			Size = UDim2.new(1, -24, 0, 24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1,
			Text = titleText, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 62,
		}, card)
		bindTheme(tl, "TextColor3")
		local body = new("ScrollingFrame", {
			Size = UDim2.new(1, -24, 1, -54), Position = UDim2.new(0, 12, 0, 42), BackgroundTransparency = 1,
			BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 62,
		}, card)
		new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, body)
		new("UIPadding", {PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 6)}, body)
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
	local function confirm(titleText, body, okText, onOk)
		openModal(titleText, 190, function(b, close)
			hint(b, body)
			button(b, okText, function() close(); play("switch"); onOk() end, true)
			button(b, "Отмена", close)
		end)
	end

	-- ---------- безопасная сборка страниц ----------
	local function buildPage(page, name, fn)
		local ok, err = pcall(fn)
		if ok then return end
		logError(name, err)
		clearHolder(page)
		local card = new("Frame", {Size = UDim2.new(1, 0, 0, 96), BackgroundColor3 = Color3.fromRGB(52, 22, 27), BorderSizePixel = 0}, page)
		corner(card, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -20, 1, -16), Position = UDim2.new(0, 10, 0, 8), BackgroundTransparency = 1,
			Text = "Раздел «" .. name .. "» не собрался:\n" .. tostring(err):sub(1, 150),
			Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(255, 176, 176),
			TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		}, card)
	end

	--===================== ВКЛАДКА: ХАБ ================================
	buildPage(pageHub, "ХАБ", function()
		section(pageHub, "ВСТРОЕННЫЕ СКРИПТЫ")
		hint(pageHub, "Готовые скрипты хаба. Свои ссылки — на вкладке «МОИ», они хранятся отдельно.")
		local hubSearch = input(pageHub, "Поиск по названию...")

		local chipBar = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1}, pageHub)
		new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, chipBar)
		local hubCount = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham,
			TextSize = 10, TextColor3 = Color3.fromRGB(124, 129, 138), TextXAlignment = Enum.TextXAlignment.Left,
		}, pageHub)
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
				c.b.BackgroundColor3 = on and theme or Color3.fromRGB(29, 31, 37)
				c.b.TextColor3 = on and contrast(theme) or Color3.fromRGB(174, 179, 189)
			end
			local e = hubList:FindFirstChild("EmptyState")
			if shown == 0 and not e then
				new("TextLabel", {
					Name = "EmptyState", Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = 999,
					Text = "Ничего не найдено. Очисти поиск или выбери категорию «Все».",
					Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(132, 137, 146),
					TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
				}, hubList)
			elseif shown > 0 and e then e:Destroy() end
		end

		for _, name in ipairs(CATEGORIES) do
			local b = new("TextButton", {
				Size = UDim2.new(0.2, -4, 1, 0), BackgroundColor3 = Color3.fromRGB(29, 31, 37), Text = name,
				Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(174, 179, 189),
				AutoButtonColor = false, BorderSizePixel = 0,
			}, chipBar)
			corner(b, 13)
			chips[#chips + 1] = {b = b, name = name}
			b.MouseButton1Click:Connect(function() hubCategory = name; filterHub(); play("click") end)
		end
		refreshers[#refreshers + 1] = {chipBar, filterHub}

		for i, data in ipairs(SCRIPTS_DATA) do
			local f = new("Frame", {Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = Color3.fromRGB(24, 25, 31), BorderSizePixel = 0}, hubList)
			corner(f, 10)
			local st = new("UIStroke", {Thickness = 1, Transparency = 0.65, Color = Color3.fromRGB(60, 63, 72)}, f)
			local badge = new("TextLabel", {
				Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(0, 8, 0.5, -13), BackgroundColor3 = Color3.fromRGB(34, 36, 43),
				Text = tostring(i), Font = Enum.Font.GothamBold, TextSize = 11, BorderSizePixel = 0,
			}, f)
			corner(badge, 8)
			bindTheme(badge, "TextColor3")
			new("TextLabel", {
				Size = UDim2.new(1, -96, 0, 17), Position = UDim2.new(0, 42, 0, 6), BackgroundTransparency = 1,
				Text = data.Name, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = Color3.fromRGB(236, 239, 244),
				TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			}, f)
			local tagLbl = new("TextLabel", {
				Size = UDim2.new(1, -96, 0, 14), Position = UDim2.new(0, 42, 0, 24), BackgroundTransparency = 1,
				Text = data.Tag, Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(126, 131, 141),
				TextXAlignment = Enum.TextXAlignment.Left,
			}, f)
			local run = new("TextButton", {
				Size = UDim2.new(0, 30, 0, 28), Position = UDim2.new(1, -38, 0.5, -14), BackgroundColor3 = theme,
				Text = "▶", Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
			}, f)
			corner(run, 8)
			bindTheme(run, "BackgroundColor3")
			accentTexts[#accentTexts + 1] = run
			local hit = new("TextButton", {Size = UDim2.new(1, -46, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, f)
			local busy = false
			local function doRun()
				if busy then return end
				play("click")
				execUrl(data.Url, data.Name, function(state)
					if not f.Parent then return end
					if state == "loading" then
						busy = true; run.Text = "•"; tagLbl.Text = "загрузка..."; tagLbl.TextColor3 = theme
					elseif state == "ok" then
						run.Text = "✓"; tagLbl.Text = "запущено"; tagLbl.TextColor3 = Color3.fromRGB(92, 232, 142)
						tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(28, 45, 35)})
						task.delay(2.2, function()
							if not f.Parent then return end
							busy = false; run.Text = "▶"; tagLbl.Text = data.Tag
							tagLbl.TextColor3 = Color3.fromRGB(126, 131, 141)
							tw(f, 0.2, {BackgroundColor3 = Color3.fromRGB(24, 25, 31)})
						end)
					else
						busy = false; run.Text = "▶"; tagLbl.Text = "ошибка — смотри уведомление"
						tagLbl.TextColor3 = Color3.fromRGB(255, 124, 124)
						task.delay(2.4, function()
							if not f.Parent then return end
							tagLbl.Text = data.Tag; tagLbl.TextColor3 = Color3.fromRGB(126, 131, 141)
						end)
					end
				end)
			end
			hit.MouseButton1Click:Connect(doRun)
			run.MouseButton1Click:Connect(doRun)
			hit.MouseEnter:Connect(function()
				tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(32, 34, 41)})
				st.Color = theme; st.Transparency = 0.35
			end)
			hit.MouseLeave:Connect(function()
				tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(24, 25, 31)})
				st.Color = Color3.fromRGB(60, 63, 72); st.Transparency = 0.65
			end)
			densityRows[#densityRows + 1] = {f, 44}
			hubRows[#hubRows + 1] = {frame = f, name = data.Name, tag = data.Tag}
		end
		hubSearch:GetPropertyChangedSignal("Text"):Connect(filterHub)
		filterHub()
		applyDensity()
	end)

	--===================== ВКЛАДКА: МОИ ================================
	local rebuildMy
	buildPage(pageMy, "МОИ", function()
		section(pageMy, "МОИ СКРИПТЫ")
		hint(pageMy, "Вставь ссылку внизу и нажми «Сохранить». Список живёт в конфиге и остаётся после перезахода.")
		segmented(pageMy, "Сортировка", {{"Порядок", "manual"}, {"Имя", "name"}, {"Недавние", "recent"}},
			function() return cfg.SortMode end, function(v) cfg.SortMode = v; if rebuildMy then rebuildMy() end end)
		local mySearch = input(pageMy, "Поиск в моих скриптах...")
		local myCount = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 10,
			TextColor3 = Color3.fromRGB(124, 129, 138), TextXAlignment = Enum.TextXAlignment.Left,
		}, pageMy)
		local myList = holder(pageMy)

		local function autoName(url)
			local last = url:match("([^/]+)$") or "Скрипт"
			last = trim((last:gsub("%.lua$", ""):gsub("%%20", " "):gsub("[_%-]", " ")))
			if last == "" then last = "Скрипт" end
			return last:sub(1, 30)
		end
		local function updateMyTab()
			if tabs.my then tabs.my.Text = "МОИ (" .. #cfg.MyScripts .. ")" end
		end

		local function editScript(index)
			local s = cfg.MyScripts[index]
			if not s then return end
			openModal("Изменить скрипт", 300, function(b, close)
				local nameBox = input(b, "Название", s.Name)
				local urlBox = input(b, "https://...", s.Url)
				button(b, "Сохранить изменения", function()
					local n, u = trim(nameBox.Text), trim(urlBox.Text)
					if u == "" then notify("Пустая ссылка", "Поле URL не может быть пустым", 4) return end
					s.Name = (n ~= "" and n or autoName(u)); s.Url = u
					saveNow(); close(); rebuildMy()
					notify("Сохранено", s.Name, 2.5)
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
					confirm("Удалить «" .. s.Name .. "»?", "Скрипт исчезнет из списка. Вернуть можно кнопкой «Отменить» в уведомлении.", "Удалить", function()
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
			local q = trim(mySearch.Text):lower()
			local shown = 0
			for _, e in ipairs(order) do
				local s, idx = e.s, e.i
				if q == "" or tostring(s.Name):lower():find(q, 1, true) or tostring(s.Url):lower():find(q, 1, true) then
					shown += 1
					local f = new("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = Color3.fromRGB(24, 25, 31), BorderSizePixel = 0}, myList)
					corner(f, 10)
					local st = new("UIStroke", {Thickness = 1, Transparency = 0.65, Color = Color3.fromRGB(60, 63, 72)}, f)
					local hit = new("TextButton", {Size = UDim2.new(1, -76, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, f)
					local nameLbl = new("TextLabel", {
						Size = UDim2.new(1, -96, 0, 18), Position = UDim2.new(0, 12, 0, 8), BackgroundTransparency = 1,
						Text = tostring(s.Name) .. ((s.Runs or 0) > 0 and ("   ×" .. s.Runs) or ""),
						Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(238, 241, 246),
						TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
					}, f)
					local urlLbl = new("TextLabel", {
						Size = UDim2.new(1, -96, 0, 14), Position = UDim2.new(0, 12, 0, 28), BackgroundTransparency = 1,
						Text = tostring(s.Url), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(126, 131, 141),
						TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
					}, f)
					local fav = new("TextButton", {
						Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -70, 0.5, -14), BackgroundColor3 = Color3.fromRGB(34, 36, 43),
						Text = s.Fav and "★" or "☆", Font = Enum.Font.GothamBold, TextSize = 13,
						TextColor3 = s.Fav and theme or Color3.fromRGB(152, 157, 167), AutoButtonColor = false, BorderSizePixel = 0,
					}, f)
					corner(fav, 8)
					refreshers[#refreshers + 1] = {fav, function() if s.Fav then fav.TextColor3 = theme end end}
					fav.MouseButton1Click:Connect(function() s.Fav = not s.Fav; save(); rebuildMy(); play("switch") end)
					local edit = new("TextButton", {
						Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -36, 0.5, -14), BackgroundColor3 = Color3.fromRGB(34, 36, 43),
						Text = "…", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.fromRGB(208, 213, 223),
						AutoButtonColor = false, BorderSizePixel = 0,
					}, f)
					corner(edit, 8)
					edit.MouseButton1Click:Connect(function() play("click"); editScript(idx) end)
					local function doRun()
						s.Runs = (s.Runs or 0) + 1; s.Last = os.time(); save()
						nameLbl.Text = tostring(s.Name) .. "   ×" .. s.Runs
						play("click")
						execUrl(s.Url, s.Name, function(state)
							if not f.Parent then return end
							if state == "loading" then
								urlLbl.Text = "загрузка..."; urlLbl.TextColor3 = theme
							elseif state == "ok" then
								urlLbl.Text = "запущено"; urlLbl.TextColor3 = Color3.fromRGB(92, 232, 142)
								tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(28, 45, 35)})
								task.delay(2.2, function()
									if not f.Parent then return end
									urlLbl.Text = tostring(s.Url); urlLbl.TextColor3 = Color3.fromRGB(126, 131, 141)
									tw(f, 0.2, {BackgroundColor3 = Color3.fromRGB(24, 25, 31)})
								end)
							else
								urlLbl.Text = "ошибка — смотри уведомление"; urlLbl.TextColor3 = Color3.fromRGB(255, 124, 124)
								task.delay(2.4, function()
									if not f.Parent then return end
									urlLbl.Text = tostring(s.Url); urlLbl.TextColor3 = Color3.fromRGB(126, 131, 141)
								end)
							end
						end)
					end
					hit.MouseButton1Click:Connect(doRun)
					hit.MouseEnter:Connect(function()
						tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(32, 34, 41)})
						st.Color = theme; st.Transparency = 0.35
					end)
					hit.MouseLeave:Connect(function()
						tw(f, 0.15, {BackgroundColor3 = Color3.fromRGB(24, 25, 31)})
						st.Color = Color3.fromRGB(60, 63, 72); st.Transparency = 0.65
					end)
				end
			end
			myCount.Text = shown .. " из " .. #cfg.MyScripts .. "   •   избранное сверху"
			if shown == 0 then
				emptyLabel(myList, #cfg.MyScripts == 0
					and "Пока пусто. Вставь ссылку внизу → «Сохранить». Название придумаю сам, переименовать можно через «…»."
					or "По этому запросу ничего нет — очисти поиск.")
			end
			updateMyTab()
		end
		mySearch:GetPropertyChangedSignal("Text"):Connect(function() rebuildMy() end)

		quickBox = new("TextBox", {
			Size = UDim2.new(1, -20, 0, 36), Position = UDim2.new(0, 10, 1, -86), BackgroundColor3 = Color3.fromRGB(20, 21, 26),
			Text = "", PlaceholderText = "Ссылка на скрипт: https://...", PlaceholderColor3 = Color3.fromRGB(108, 113, 124),
			TextColor3 = Color3.fromRGB(238, 240, 245), Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, Visible = false, TextTruncate = Enum.TextTruncate.AtEnd,
		}, canvas)
		corner(quickBox, 9)
		new("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, quickBox)
		local qs = new("UIStroke", {Thickness = 1, Transparency = 0.4, Color = Color3.fromRGB(58, 61, 70)}, quickBox)
		quickBox.Focused:Connect(function() qs.Color = theme; qs.Transparency = 0.05 end)
		quickBox.FocusLost:Connect(function() qs.Color = Color3.fromRGB(58, 61, 70); qs.Transparency = 0.4 end)

		quickBar = btnRow(canvas, 38)
		quickBar.Size = UDim2.new(1, -20, 0, 38)
		quickBar.Position = UDim2.new(0, 10, 1, -44)
		quickBar.Visible = false
		local runBtn = new("TextButton", {
			Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = theme, Text = "ЗАПУСТИТЬ", Font = Enum.Font.GothamBold,
			TextSize = 12, TextColor3 = contrast(theme), AutoButtonColor = false, BorderSizePixel = 0,
		}, quickBar)
		corner(runBtn, 10)
		bindTheme(runBtn, "BackgroundColor3")
		accentTexts[#accentTexts + 1] = runBtn
		bindGradient(new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.14), NumberSequenceKeypoint.new(1, 0)})}, runBtn))
		local saveBtn = new("TextButton", {
			Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = Color3.fromRGB(31, 33, 40), Text = "СОХРАНИТЬ",
			Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.fromRGB(232, 235, 242), AutoButtonColor = false, BorderSizePixel = 0,
		}, quickBar)
		corner(saveBtn, 10)
		bindTheme(new("UIStroke", {Thickness = 1, Transparency = 0.4}, saveBtn), "Color")
		runBtn.MouseButton1Click:Connect(function() play("click"); execUrl(quickBox.Text, "Своя ссылка") end)
		saveBtn.MouseButton1Click:Connect(function()
			local u = trim(quickBox.Text)
			if not u:match("^https?://") then notify("Нужна ссылка", "Адрес должен начинаться с http:// или https://", 4); play("error") return end
			for _, s in ipairs(cfg.MyScripts) do
				if s.Url == u then notify("Уже сохранено", s.Name, 3); play("error") return end
			end
			local nm = autoName(u)
			table.insert(cfg.MyScripts, {Name = nm, Url = u, Fav = false, Runs = 0, Last = 0})
			quickBox.Text = ""
			saveNow(); rebuildMy(); play("success")
			notify("Добавлено в «МОИ»", nm, 3)
		end)
		rebuildMy()
	end)

	--===================== ВКЛАДКА: АВТО ===============================
	buildPage(pageAuto, "АВТО", function()
		section(pageAuto, "ТЕКУЩИЙ ПЛЕЙС")
		local pidCard = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = Color3.fromRGB(23, 24, 29), BorderSizePixel = 0}, pageAuto)
		corner(pidCard, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1,
			Text = "PlaceId: " .. PLACE_ID, Font = Enum.Font.GothamBold, TextSize = 12,
			TextColor3 = Color3.fromRGB(234, 237, 243), TextXAlignment = Enum.TextXAlignment.Left,
		}, pidCard)
		local copyPid = new("TextButton", {
			Size = UDim2.new(0, 92, 0, 26), Position = UDim2.new(1, -102, 0.5, -13), BackgroundColor3 = Color3.fromRGB(35, 37, 44),
			Text = "Скопировать", Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = Color3.fromRGB(228, 231, 238),
			AutoButtonColor = false, BorderSizePixel = 0,
		}, pidCard)
		corner(copyPid, 8)
		copyPid.MouseButton1Click:Connect(function()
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
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = Color3.fromRGB(24, 25, 31), BorderSizePixel = 0}, aiHolder)
				corner(f, 10)
				local nm = new("TextLabel", {
					Size = UDim2.new(1, -118, 0, 18), Position = UDim2.new(0, 12, 0, 6), BackgroundTransparency = 1,
					Text = (tostring(e.PlaceId) == "*" and "ЛЮБОЙ ПЛЕЙС" or ("PlaceId " .. tostring(e.PlaceId))) .. (tostring(e.PlaceId) == PLACE_ID and "  • ты здесь" or ""),
					Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
				}, f)
				bindTheme(nm, "TextColor3")
				new("TextLabel", {
					Size = UDim2.new(1, -118, 0, 14), Position = UDim2.new(0, 12, 0, 25), BackgroundTransparency = 1,
					Text = tostring(e.Url), Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(126, 131, 141),
					TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
				}, f)
				local tgl = new("TextButton", {
					Size = UDim2.new(0, 34, 0, 26), Position = UDim2.new(1, -106, 0.5, -13), BackgroundColor3 = Color3.fromRGB(37, 39, 46),
					Text = e.Enabled and "ON" or "OFF", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, BorderSizePixel = 0,
					TextColor3 = e.Enabled and theme or Color3.fromRGB(150, 155, 165),
				}, f)
				corner(tgl, 7)
				tgl.MouseButton1Click:Connect(function()
					e.Enabled = not e.Enabled
					tgl.Text = e.Enabled and "ON" or "OFF"
					tgl.TextColor3 = e.Enabled and theme or Color3.fromRGB(150, 155, 165)
					save(); play("switch")
				end)
				refreshers[#refreshers + 1] = {tgl, function() if e.Enabled then tgl.TextColor3 = theme end end}
				local run = new("TextButton", {
					Size = UDim2.new(0, 28, 0, 26), Position = UDim2.new(1, -68, 0.5, -13), BackgroundColor3 = Color3.fromRGB(37, 39, 46),
					Text = "▶", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(222, 226, 234), AutoButtonColor = false, BorderSizePixel = 0,
				}, f)
				corner(run, 7)
				run.MouseButton1Click:Connect(function() play("click"); execUrl(e.Url, "Автоинжект") end)
				local del = new("TextButton", {
					Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -36, 0.5, -13), BackgroundColor3 = Color3.fromRGB(50, 28, 34),
					Text = "×", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.fromRGB(255, 124, 124), AutoButtonColor = false, BorderSizePixel = 0,
				}, f)
				corner(del, 7)
				del.MouseButton1Click:Connect(function()
					local removed = table.remove(cfg.AutoInject, i)
					saveNow(); rebuildAuto(); play("switch")
					notify("Автоинжект удалён", tostring(removed and removed.PlaceId), 6, "Отменить", function()
						table.insert(cfg.AutoInject, math.min(i, #cfg.AutoInject + 1), removed)
						saveNow(); rebuildAuto()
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
			saveNow(); rebuildAuto(); play("success")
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
				local f = new("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = Color3.fromRGB(24, 25, 31), BorderSizePixel = 0}, arHolder)
				corner(f, 10)
				local hit = new("TextButton", {
					Size = UDim2.new(1, -46, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = u,
					Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(228, 231, 238),
					TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false,
				}, f)
				hit.MouseButton1Click:Connect(function() play("click"); execUrl(u, "Автозапуск") end)
				local del = new("TextButton", {
					Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -34, 0.5, -13), BackgroundColor3 = Color3.fromRGB(50, 28, 34),
					Text = "×", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.fromRGB(255, 124, 124), AutoButtonColor = false, BorderSizePixel = 0,
				}, f)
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
			saveNow(); rebuildRun(); play("success"); notify("Добавлено", "будет запускаться всегда", 3)
		end)
		rebuildRun()

		section(pageAuto, "ПЕРЕЗАХОД И ТЕЛЕПОРТ")
		hint(pageAuto, hubUrl() ~= "" and ("Ссылка хаба задана:\n" .. hubUrl())
			or "Ссылка хаба не задана. Впиши её в самую верхнюю строку скрипта HUB_URL — тогда хаб сможет запускаться сам после перезахода.")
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
			for _, folderName in ipairs({"autoexec", "Autoexec", "AutoExec"}) do
				if pcall(function() writefile(folderName .. "/NormalniyHub.lua", code) end) then ok = true break end
			end
			if ok then play("success") else play("error") end
			notify(ok and "Установлено" or "Не получилось", ok and "Хаб запустится сам после перезахода" or "Скопируй лоадер и положи в autoexec вручную", 6)
		end, true)
	end)

	--===================== ПЕРЕЗАХОД / СЕРВЕР ==========================
	local TeleportService = game:GetService("TeleportService")

	if cfg.AutoRejoin == nil then cfg.AutoRejoin = true end
	if cfg.RejoinDelay == nil then cfg.RejoinDelay = 3 end
	if cfg.RejoinTries == nil then cfg.RejoinTries = 5 end
	if cfg.RejoinAnyServer == nil then cfg.RejoinAnyServer = true end
	if cfg.RejoinRetryOnFail == nil then cfg.RejoinRetryOnFail = true end
	if cfg.SavedJobId == nil then cfg.SavedJobId = "" end

	local lastJobId, lastPlaceId = game.JobId, game.PlaceId
	local rejoining = false
	local statusLbl

	local function setRejoinStatus(txt)
		if statusLbl and statusLbl.Parent then statusLbl.Text = "Статус: " .. txt end
	end

	local function rejoinSame(reason)
		if rejoining then return end
		rejoining = true
		local tries = math.max(1, math.floor(cfg.RejoinTries or 5))
		local pause = math.max(1, cfg.RejoinDelay or 3)
		if game.JobId ~= "" then lastJobId = game.JobId end
		notify("Перезаход", reason or "Возвращаюсь на тот же сервер", 4)
		play("swoosh")
		setupQueue()
		saveNow()
		task.spawn(function()
			for attempt = 1, tries do
				if not alive then break end
				setRejoinStatus("попытка " .. attempt .. " из " .. tries)
				local toAny = (attempt == tries) and cfg.RejoinAnyServer
				local ok, err
				if lastJobId ~= "" and not toAny then
					ok, err = pcall(function()
						TeleportService:TeleportToPlaceInstance(lastPlaceId, lastJobId, LocalPlayer)
					end)
				else
					ok, err = pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
				end
				if not ok then
					logError("перезаход", err)
					if cfg.RejoinAnyServer then
						pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
					end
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

	-- детектор 1: опрос сообщения об ошибке (работает почти везде)
	task.spawn(function()
		while alive do
			if game.JobId ~= "" then lastJobId = game.JobId end
			task.wait(3)
			if cfg.AutoRejoin and not rejoining then
				local ok, msg = pcall(function() return GuiService:GetErrorMessage() end)
				if ok and type(msg) == "string" and msg ~= "" then
					rejoinSame("Дисконнект: " .. msg:sub(1, 70))
				end
			end
		end
	end)

	-- детектор 2: сигнал об ошибке соединения
	conn(GuiService.ErrorMessageChanged, function(msg)
		if not cfg.AutoRejoin or rejoining then return end
		msg = tostring(msg or "")
		if msg == "" then return end
		task.delay(0.5, function() rejoinSame("Кик: " .. msg:sub(1, 70)) end)
	end)

	-- детектор 3: окно «Disconnected» в CoreGui
	task.spawn(function()
		local overlay
		pcall(function()
			local pg = CoreGui:WaitForChild("RobloxPromptGui", 15)
			if pg then overlay = pg:WaitForChild("promptOverlay", 15) end
		end)
		if not overlay or not alive then return end
		conn(overlay.ChildAdded, function(child)
			if not cfg.AutoRejoin or rejoining then return end
			if child.Name ~= "ErrorPrompt" then return end
			task.spawn(function()
				task.wait(0.7)
				local parts = {}
				pcall(function()
					for _, d in ipairs(child:GetDescendants()) do
						if d:IsA("TextLabel") and d.Text ~= "" then parts[#parts + 1] = d.Text end
					end
				end)
				local msg = table.concat(parts, " ")
				rejoinSame(msg ~= "" and ("Кик: " .. msg:sub(1, 70)) or "Сервер разорвал соединение")
			end)
		end)
	end)

	-- повтор, если сам телепорт отклонён
	conn(TeleportService.TeleportInitFailed, function(plr, result, message)
		if plr ~= LocalPlayer then return end
		setRejoinStatus("телепорт отклонён (" .. tostring(result) .. ")")
		if rejoining or not cfg.AutoRejoin or not cfg.RejoinRetryOnFail then return end
		task.delay(2, function()
			if not alive then return end
			if cfg.RejoinAnyServer then
				setupQueue()
				pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
			else
				rejoinSame("Повтор телепорта")
			end
		end)
	end)

	buildPage(pageAuto, "СЕРВЕР", function()
		section(pageAuto, "СЕРВЕР И ПЕРЕЗАХОД")

		local jobCard = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = Color3.fromRGB(23, 24, 29), BorderSizePixel = 0}, pageAuto)
		corner(jobCard, 10)
		new("TextLabel", {
			Size = UDim2.new(1, -112, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1,
			Text = "JobId: " .. (game.JobId ~= "" and (game.JobId:sub(1, 14) .. "...") or "—"),
			Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(234, 237, 243),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		}, jobCard)
		local copyJob = new("TextButton", {
			Size = UDim2.new(0, 92, 0, 26), Position = UDim2.new(1, -102, 0.5, -13), BackgroundColor3 = Color3.fromRGB(35, 37, 44),
			Text = "Скопировать", Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = Color3.fromRGB(228, 231, 238),
			AutoButtonColor = false, BorderSizePixel = 0,
		}, jobCard)
		corner(copyJob, 8)
		copyJob.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then pcall(setclipboard, game.JobId) end
			play("click"); notify("JobId скопирован", game.JobId, 4)
		end)

		button(pageAuto, "ПЕРЕЗАЙТИ НА ТОТ ЖЕ СЕРВЕР", function()
			rejoinSame("Ручной перезаход")
		end, true)

		local srvRow = btnRow(pageAuto, 34)
		smallBtn(srvRow, "Другой сервер", function()
			setupQueue(); saveNow()
			local ok, err = pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end)
			if not ok then notify("Телепорт не запустился", tostring(err):sub(1, 90), 5) end
		end)
		smallBtn(srvRow, "Запомнить сервер", function()
			cfg.SavedJobId = game.JobId; saveNow()
			notify("Сервер запомнен", game.JobId:sub(1, 20) .. "...", 4)
		end)

		statusLbl = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = "Статус: ожидание",
			Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Color3.fromRGB(126, 131, 141),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		}, pageAuto)

		toggle(pageAuto, "Автоперезаход при кике", function() return cfg.AutoRejoin end, function(v) cfg.AutoRejoin = v end)
		slider(pageAuto, "Пауза перед возвратом", 1, 15, function() return cfg.RejoinDelay end,
			function(v) cfg.RejoinDelay = math.floor(v) end, function(v) return math.floor(v) .. " с" end)
		slider(pageAuto, "Попыток возврата", 1, 10, function() return cfg.RejoinTries end,
			function(v) cfg.RejoinTries = math.floor(v) end, function(v) return math.floor(v) .. " раз" end)
		toggle(pageAuto, "Сервер закрыт — зайти в другой", function() return cfg.RejoinAnyServer end, function(v) cfg.RejoinAnyServer = v end)
		toggle(pageAuto, "Повтор при ошибке телепорта", function() return cfg.RejoinRetryOnFail end, function(v) cfg.RejoinRetryOnFail = v end)

		local jobBox = input(pageAuto, "JobId сервера, куда вернуться", cfg.SavedJobId)
		button(pageAuto, "ЗАЙТИ ПО JOB ID", function()
			local j = trim(jobBox.Text)
			if j == "" then notify("Пустой JobId", "Вставь id сервера или нажми «Запомнить сервер»", 4) return end
			cfg.SavedJobId = j; saveNow(); setupQueue()
			local ok, err = pcall(function()
				TeleportService:TeleportToPlaceInstance(lastPlaceId, j, LocalPlayer)
			end)
			if not ok then
				notify("Не удалось зайти", tostring(err):sub(1, 90), 5)
				if cfg.RejoinAnyServer then pcall(function() TeleportService:Teleport(lastPlaceId, LocalPlayer) end) end
			end
		end)

		hint(pageAuto, "Кик ловится тремя способами: сообщение об ошибке, сигнал соединения и окно «Disconnected». "
			.. "Чтобы хаб вернулся вместе с тобой, задай HUB_URL вверху скрипта и включи «Перезапуск при телепорте».")
	end)

	--===================== ВКЛАДКА: ОПЦИИ ==============================
	buildPage(pageCfg, "ОПЦИИ", function()
		section(pageCfg, "ЦВЕТ ИНТЕРФЕЙСА")
		local hue, sat, val = theme:ToHSV()
		local rainbowRefresh

		local pickerFrame = new("Frame", {Size = UDim2.new(1, 0, 0, 148), BackgroundTransparency = 1}, pageCfg)
		local sv = new("Frame", {Size = UDim2.new(1, -34, 1, 0), BackgroundColor3 = Color3.fromHSV(hue, 1, 1), BorderSizePixel = 0, Active = true}, pickerFrame)
		corner(sv, 8)
		local whiteOv = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, sv)
		corner(whiteOv, 8)
		new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})}, whiteOv)
		local blackOv = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, sv)
		corner(blackOv, 8)
		new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})}, blackOv)
		local cursor = new("Frame", {Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 5}, sv)
		corner(cursor, 7)
		new("UIStroke", {Thickness = 2, Color = Color3.new(1, 1, 1)}, cursor)
		local hueBar = new("Frame", {Size = UDim2.new(0, 22, 1, 0), Position = UDim2.new(1, -22, 0, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true}, pickerFrame)
		corner(hueBar, 8)
		new("UIGradient", {Rotation = 90, Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)),
			ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
			ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
			ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
			ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
			ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
			ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
		})}, hueBar)
		local hueKnob = new("Frame", {Size = UDim2.new(1, 6, 0, 6), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5}, hueBar)
		corner(hueKnob, 3)
		new("UIStroke", {Thickness = 1, Color = Color3.fromRGB(18, 18, 18)}, hueKnob)

		local hexRow = new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1}, pageCfg)
		local preview = new("Frame", {Size = UDim2.new(0, 44, 1, 0), BackgroundColor3 = theme, BorderSizePixel = 0}, hexRow)
		corner(preview, 9)
		local hexBox = new("TextBox", {
			Size = UDim2.new(1, -52, 1, 0), Position = UDim2.new(0, 52, 0, 0), BackgroundColor3 = Color3.fromRGB(20, 21, 26),
			Text = "#00FF78", TextColor3 = Color3.fromRGB(238, 240, 245), Font = Enum.Font.GothamBold, TextSize = 13,
			ClearTextOnFocus = false, BorderSizePixel = 0,
		}, hexRow)
		corner(hexBox, 9)
		local rgbRow = btnRow(pageCfg, 34)
		local function numBox(ph)
			local b = new("TextBox", {
				Size = UDim2.new(0.333, -5, 1, 0), BackgroundColor3 = Color3.fromRGB(20, 21, 26), Text = "", PlaceholderText = ph,
				PlaceholderColor3 = Color3.fromRGB(108, 113, 124), TextColor3 = Color3.fromRGB(238, 240, 245),
				Font = Enum.Font.GothamBold, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0,
			}, rgbRow)
			corner(b, 9)
			return b
		end
		local rBox, gBox, bBox = numBox("R"), numBox("G"), numBox("B")

		local updatingPicker = false
		local function refreshPicker(apply)
			updatingPicker = true
			sv.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			cursor.Position = UDim2.new(sat, 0, 1 - val, 0)
			hueKnob.Position = UDim2.new(0.5, 0, hue, 0)
			local c = Color3.fromHSV(hue, sat, val)
			local R, G, B = math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5)
			preview.BackgroundColor3 = c
			rBox.Text, gBox.Text, bBox.Text = tostring(R), tostring(G), tostring(B)
			hexBox.Text = string.format("#%02X%02X%02X", R, G, B)
			updatingPicker = false
			if apply then
				if cfg.Rainbow then cfg.Rainbow = false; if rainbowRefresh then rainbowRefresh() end end
				cfg.Theme = {R = R, G = G, B = B}
				setTheme(c); save()
			end
		end
		local function pickColor(c) hue, sat, val = c:ToHSV(); refreshPicker(true) end
		local svDrag, hueDrag = false, false
		local function svUpdate(i)
			local p = inputXY(i)
			local ap, as = sv.AbsolutePosition, sv.AbsoluteSize
			sat = math.clamp((p.X - ap.X) / math.max(1, as.X), 0, 1)
			val = 1 - math.clamp((p.Y - ap.Y) / math.max(1, as.Y), 0, 1)
			refreshPicker(true)
		end
		local function hueUpdate(i)
			local p = inputXY(i)
			hue = math.clamp((p.Y - hueBar.AbsolutePosition.Y) / math.max(1, hueBar.AbsoluteSize.Y), 0, 1)
			refreshPicker(true)
		end
		sv.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				svDrag = true; pageCfg.ScrollingEnabled = false; svUpdate(i)
			end
		end)
		hueBar.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				hueDrag = true; pageCfg.ScrollingEnabled = false; hueUpdate(i)
			end
		end)
		conn(UserInputService.InputChanged, function(i)
			if not (svDrag or hueDrag) then return end
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				if svDrag then svUpdate(i) else hueUpdate(i) end
			end
		end)
		conn(UserInputService.InputEnded, function(i)
			if (svDrag or hueDrag) and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				svDrag, hueDrag = false, false
				pageCfg.ScrollingEnabled = true
				save()
			end
		end)
		local function fromRGB()
			if updatingPicker then return end
			pickColor(Color3.fromRGB(
				math.clamp(tonumber(rBox.Text) or 0, 0, 255),
				math.clamp(tonumber(gBox.Text) or 0, 0, 255),
				math.clamp(tonumber(bBox.Text) or 0, 0, 255)))
		end
		rBox.FocusLost:Connect(fromRGB); gBox.FocusLost:Connect(fromRGB); bBox.FocusLost:Connect(fromRGB)
		hexBox.FocusLost:Connect(function()
			if updatingPicker then return end
			local h = trim(hexBox.Text):gsub("#", "")
			if #h == 6 and h:match("^%x%x%x%x%x%x$") then
				pickColor(Color3.fromRGB(tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)))
			else refreshPicker(false) end
		end)
		refreshPicker(false)

		local presetsHolder = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, pageCfg)
		new("UIGridLayout", {CellSize = UDim2.new(0, 30, 0, 28), CellPadding = UDim2.new(0, 6, 0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, presetsHolder)
		local BASE_PRESETS = {{0,255,120},{0,160,255},{255,200,0},{255,60,60},{170,80,255},{0,230,230},{255,255,255},{255,110,190}}
		local function rebuildPresets()
			clearHolder(presetsHolder)
			for _, c in ipairs(BASE_PRESETS) do
				local col = Color3.fromRGB(c[1], c[2], c[3])
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, presetsHolder)
				corner(b, 8)
				b.MouseButton1Click:Connect(function() play("click"); pickColor(col) end)
			end
			for i, c in ipairs(cfg.Presets) do
				local col = Color3.fromRGB(c.R, c.G, c.B)
				local b = new("TextButton", {BackgroundColor3 = col, Text = "", AutoButtonColor = false, BorderSizePixel = 0}, presetsHolder)
				corner(b, 8)
				new("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.45}, b)
				b.MouseButton1Click:Connect(function() play("click"); pickColor(col) end)
				b.MouseButton2Click:Connect(function()
					table.remove(cfg.Presets, i); save(); rebuildPresets(); play("switch"); notify("Пресет удалён", "", 2)
				end)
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
		smallBtn(cr, "Случайный цвет", function() pickColor(Color3.fromHSV(math.random(), 0.75 + math.random() * 0.25, 1)) end)
		rainbowRefresh = toggle(pageCfg, "Радуга (плавный RGB)", function() return cfg.Rainbow end, function(v) cfg.Rainbow = v end)
		slider(pageCfg, "Скорость радуги", 1, 20, function() return cfg.RainbowSpeed end,
			function(v) cfg.RainbowSpeed = math.floor(v * 10 + 0.5) / 10 end, function(v) return string.format("%.1f с", v) end)

		section(pageCfg, "РАЗМЕР ОКНА")
		local wRender = slider(pageCfg, "Ширина", 300, 700, function() return cfg.Window.W end,
			function(v) cfg.Window.W = math.floor(v); applyWindow(); updateIndicator(false) end, function(v) return math.floor(v) .. " px" end)
		local hRender = slider(pageCfg, "Высота", 420, 900, function() return cfg.Window.H end,
			function(v) cfg.Window.H = math.floor(v); applyWindow() end, function(v) return math.floor(v) .. " px" end)
		local sRender = slider(pageCfg, "Масштаб интерфейса", 0.7, 1.6, function() return cfg.Window.Scale end,
			function(v) cfg.Window.Scale = math.floor(v * 100 + 0.5) / 100; applyWindow(); updateIndicator(false) end,
			function(v) return string.format("x%.2f", v) end)
		windowRefreshers = {wRender, hRender, sRender}
		hint(pageCfg, "Ещё проще: тяни за точки в правом нижнем углу окна — размер меняется мышью или пальцем.")
		local r1 = btnRow(pageCfg, 34)
		smallBtn(r1, "Компакт", function() setWindowSize(320, 500) end)
		smallBtn(r1, "Стандарт", function() setWindowSize(384, 600) end)
		local r2 = btnRow(pageCfg, 34)
		smallBtn(r2, "Большой", function() setWindowSize(470, 740) end)
		smallBtn(r2, "Вписать в экран", function()
			local V, s = viewport(), cfg.Window.Scale
			setWindowSize(math.floor((V.X - 28) / s), math.floor((V.Y - 28) / s))
			frame.Position = UDim2.new(0, 14, 0, 14)
			cfg.Position = {XS = 0, XO = 14, YS = 0, YO = 14}
			clampPosition(); save()
		end)
		slider(pageCfg, "Скругление углов", 0, 26, function() return cfg.Window.Corner end,
			function(v) cfg.Window.Corner = math.floor(v); applyWindow() end, function(v) return math.floor(v) .. " px" end)
		slider(pageCfg, "Прозрачность окна", 0, 0.45, function() return cfg.Window.Transparency end,
			function(v) cfg.Window.Transparency = math.floor(v * 100) / 100; applyWindow() end, function(v) return math.floor(v * 100) .. "%" end)
		segmented(pageCfg, "Плотность списков", {{"Свободно", false}, {"Плотно", true}},
			function() return cfg.Dense end, function(v) cfg.Dense = v; applyDensity() end)
		toggle(pageCfg, "Размытие фона игры", function() return cfg.Window.Blur end, function(v)
			cfg.Window.Blur = v
			blur.Enabled = v and frame.Visible and not minimized
			tw(blur, 0.25, {Size = blur.Enabled and 14 or 0})
		end)
		toggle(pageCfg, "Зафиксировать окно", function() return cfg.Window.Lock end, function(v)
			cfg.Window.Lock = v
			for _, d in ipairs(gripDots) do d.BackgroundTransparency = v and 0.75 or 0.25 end
		end)

		section(pageCfg, "ПОВЕДЕНИЕ")
		toggle(pageCfg, "Анимации", function() return cfg.Animations end, function(v) cfg.Animations = v end)
		slider(pageCfg, "Скорость анимаций", 0.5, 2.5, function() return cfg.AnimSpeed end,
			function(v) cfg.AnimSpeed = math.floor(v * 10 + 0.5) / 10 end, function(v) return string.format("x%.1f", v) end)
		toggle(pageCfg, "Пульсация неона", function() return cfg.NeonPulse end, function(v) cfg.NeonPulse = v end)
		toggle(pageCfg, "Звуки интерфейса", function() return cfg.Sounds end, function(v) cfg.Sounds = v; applySound() end)
		slider(pageCfg, "Громкость", 0, 1, function() return cfg.Volume end,
			function(v) cfg.Volume = math.floor(v * 100) / 100; applySound() end, function(v) return math.floor(v * 100) .. "%" end)
		toggle(pageCfg, "Уведомления", function() return cfg.Notifications end, function(v) cfg.Notifications = v end)
		slider(pageCfg, "Время уведомлений", 1.5, 8, function() return cfg.NotifyTime end,
			function(v) cfg.NotifyTime = math.floor(v * 10 + 0.5) / 10 end, function(v) return string.format("%.1f с", v) end)
		toggle(pageCfg, "Анти-AFK", function() return cfg.AntiAFK end, function(v) cfg.AntiAFK = v end)
		segmented(pageCfg, "При запуске", {{"Открыто", "open"}, {"Свёрнуто", "mini"}, {"Скрыто", "hidden"}},
			function() return cfg.StartMode end, function(v) cfg.StartMode = v end)
		toggle(pageCfg, "Запоминать позицию", function() return cfg.SavePosition end, function(v) cfg.SavePosition = v end)
		keyBtn = button(pageCfg, "Клавиша скрытия: " .. cfg.ToggleKey, function()
			listening = true; keyBtn.Text = "Нажми любую клавишу..."
		end)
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
			local ok, data = pcall(function() return HttpService:JSONDecode(trim(importBox.Text)) end)
			if not ok or type(data) ~= "table" then notify("Не читается", "Скопируй весь JSON целиком", 5) return end
			applySaved(cfg, data); cfg.Version = 9; saveNow()
			notify("Импортировано", "Перезапускаю интерфейс...", 3)
			task.delay(0.5, function() if Hub.reload then Hub.reload() end end)
		end)
		button(pageCfg, "Сбросить оформление", function()
			confirm("Сбросить оформление?", "Цвета, размеры и поведение станут стандартными. Скрипты, пресеты и автоинжекты останутся.", "Сбросить", function()
				local keep = {
					MyScripts = cfg.MyScripts, AutoInject = cfg.AutoInject, AutoRun = cfg.AutoRun, Presets = cfg.Presets,
					AutoInjectEnabled = cfg.AutoInjectEnabled, QueueOnTeleport = cfg.QueueOnTeleport, HubUrl = cfg.HubUrl,
				}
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
			openModal("Журнал", 260, function(b, close)
				hint(b, #errorLog == 0 and "Ошибок нет — всё собралось чисто." or ("Записей: " .. #errorLog))
				for i = #errorLog, 1, -1 do hint(b, errorLog[i]) end
				button(b, "Закрыть", close)
			end)
		end)
		hint(pageCfg, (canSave and ("Файл настроек: " .. FILE) or "Экзекутор без writefile/readfile — настройки не переживут перезаход.")
			.. "\nNORMALNIY HUB v2  •  PlaceId " .. PLACE_ID)
	end)

	-- ---------- перетаскивание / ресайз ----------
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

	-- ---------- сворачивание / видимость ----------
	local function applyVisibility()
		blur.Enabled = cfg.Window.Blur and frame.Visible and not minimized
		tw(blur, 0.25, {Size = blur.Enabled and 14 or 0})
	end
	local function setMinimized(state)
		minimized = state
		local target = UDim2.new(0, cfg.Window.W, 0, minimized and 46 or cfg.Window.H)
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
				if i.KeyCode ~= Enum.KeyCode.Unknown and i.KeyCode ~= Enum.KeyCode.Escape then
					cfg.ToggleKey = i.KeyCode.Name; save()
				end
				listening = false
				if keyBtn then keyBtn.Text = "Клавиша скрытия: " .. cfg.ToggleKey end
			end
			return
		end
		if processed then return end
		if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == cfg.ToggleKey then
			frame.Visible = not frame.Visible
			applyVisibility(); play("swoosh")
		end
	end)

	-- ---------- циклы ----------
	local t, rainbowAcc, rainbowPhase = 0, 0, 0
	conn(RunService.RenderStepped, function(dt)
		t += dt
		if cfg.Rainbow then
			rainbowAcc += dt
			if rainbowAcc >= 1 / 30 then
				rainbowPhase = (rainbowPhase + rainbowAcc / math.max(0.5, cfg.RainbowSpeed)) % 1
				rainbowAcc = 0
				setTheme(Color3.fromHSV(rainbowPhase, 0.85, 1))
			end
		else rainbowAcc = 0 end
		if cfg.NeonPulse then
			mainStroke.Transparency = 0.32 + math.sin(t * 3.1) * 0.14
			glow.BackgroundTransparency = 0.87 + math.sin(t * 1.7) * 0.05
		else
			mainStroke.Transparency = 0.38
			glow.BackgroundTransparency = 0.89
		end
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

	-- ---------- старт ----------
	minimized = (cfg.StartMode == "mini")
	minBtn.Text = minimized and "+" or "–"
	frame.Visible = (cfg.StartMode ~= "hidden")
	applyWindow()
	applyDensity()
	applyVisibility()
	task.defer(function() if alive then updateIndicator(false) end end)
	if cfg.Animations and frame.Visible then
		local targetH = minimized and 46 or cfg.Window.H
		frame.Size = UDim2.new(0, cfg.Window.W, 0, 0)
		canvas.GroupTransparency = 1
		pcall(function()
			TweenService:Create(frame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, cfg.Window.W, 0, targetH)}):Play()
		end)
		task.delay(0.3, function() if alive then tw(canvas, 0.3, {GroupTransparency = 0}) end end)
		play("swoosh")
	else
		canvas.GroupTransparency = 0
	end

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
		elseif #cfg.MyScripts == 0 and #cfg.AutoInject == 0 then
			notify("Подсказка", "Свои ссылки — вкладка «МОИ». Автозапуск по плейсу — «АВТО». Размер окна тянется за угол.", 7)
		end
	end)
end

local ok, err = pcall(createHub)
if not ok then
	warn("[NORMALNIY HUB] " .. tostring(err))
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
		t.Text = "NORMALNIY HUB не запустился:\n" .. tostring(err)
		t.Parent = f
	end)
end
setupQueue()
