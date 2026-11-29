--!nonstrict

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

local OTASE_VERSION = "19.8.4"

local Library
do
	local LIB_EMBED = [=====[
local find = 0
local findstop = false

export type cloneref = (target: Instance) -> Instance

export type Window = {
	Name: string,
	Keybind: string | Enum.KeyCode,
	Logo: any,
	Scale: UDim2,
	TextSize: number,
	default_Toggle: string?,
}

export type ConfigManager = {
	RootDirectory: string?,
	Directory: string?,
	Config: string?,
	AutoLoad: boolean?,
}

export type WriteConfig = {
	Name: string,
	Author: string,
}

export type WindowUpdate = {
	Username: string,
	ExpireDate: string,
	Logo: string,
	WindowName: string,
	UserProfile: string,
}

export type ConfigFunctions = {
	RootDirectory: string,
	ConfigDirectory: string,
	Directory: string,
	AutoLoad: boolean,
	SetRootDirectory: (self: ConfigFunctions, RootDirectory: string, ConfigDirectory: string?) -> (boolean, string?),
	GetRootDirectory: (self: ConfigFunctions) -> string,
	SetConfigDirectory: (self: ConfigFunctions, ConfigDirectory: string) -> (boolean, string?),
	GetConfigDirectory: (self: ConfigFunctions) -> string,
	WriteConfig: (self: ConfigFunctions, Config: WriteConfig) -> any?,
	LoadConfigFromString: (self: ConfigFunctions, ConfigJson: string) -> (boolean, string?),
	GetCurrentConfig: (self: ConfigFunctions) -> any,
	ReadInfo: (self: ConfigFunctions, ConfigName: string) -> any?,
	DeleteConfig: (self: ConfigFunctions, ConfigName: string) -> any?,
	LoadConfig: (self: ConfigFunctions, ConfigName: string) -> any?,
	RenameConfig: (self: ConfigFunctions, OldName: string, NewName: string) -> (boolean, string?),
	SetLastConfig: (self: ConfigFunctions, ConfigName: string) -> boolean,
	GetLastConfig: (self: ConfigFunctions) -> string?,
	ClearLastConfig: (self: ConfigFunctions) -> any?,
	LoadLastConfig: (self: ConfigFunctions) -> boolean,
	AutoLoadLastConfig: (self: ConfigFunctions) -> boolean,
	GetConfigs: (self: ConfigFunctions) -> { string },
	GetConfigCount: (self: ConfigFunctions) -> number,
	GetFullConfigs: (
		self: ConfigFunctions
	) -> {
		{
			Name: string,
			Info: {
				Type: string,
				Author: string,
				Name: string,
				CreatedDate: string,
			},
		}
	},
}

export type KeybindSettings = {
	Key: string,
	On: boolean | number,
	Off: boolean | number,
	Mode: number,
	Name: string,
}

export type SecurityConfig = {
	BlurEnabled: boolean,
	ImageScale: number,
}

export type Notify = {
	Icon: string,
	Title: string,
	Content: string,
	Duration: number,
}

export type NotifyPayback = {
	SetProgress: (self: Notify, time: number) -> any?,
	Content: (self: Notify, str: string) -> any?,
	Title: (self: Notify, str: string) -> any?,
	Close: () -> any?,
}

export type Watermark = {
	Icon: string,
	Text: string,
}

export type TabConfig = {
	Name: string,
	Icon: string,
	Type: string,
	EnableScrolling: boolean,
}

export type TabConfigManager = {
	Name: string,
	Icon: string,
	Config: ConfigFunctions,
}

export type ContainerTab = {
	Name: string,
	Icon: string,
	EnableScrolling: boolean,
}

export type Category = {
	Name: string,
}

export type Section = {
	Name: string,
	Position: string,
	DefaultOpen: boolean?,
	Canclose: boolean?,
}

export type Toggle = {
	Name: string,
	Default: boolean,
	Flag: string | nil,
	Risky: boolean,
	ToggleColor: Color3 | nil,
	ToggleColor_open: Color3 | nil,
	ToggleColor_close: Color3 | nil,
	TextSize: number | nil,
	Callback: (Value: boolean) -> any?,
}

export type MiniToggle = {
	Default: boolean,
	Flag: string | nil,
	ToggleColor: Color3 | nil,
	ToggleColor_open: Color3 | nil,
	ToggleColor_close: Color3 | nil,
	TextSize: number | nil,
	Callback: (Value: boolean) -> any?,
}

export type TextBoxConfig = {
	Name: string,
	Default: string,
	Placeholder: string,
	Flag: string | nil,
	Numeric: boolean,
	Callback: (Text: string) -> any?,
}

export type InputTextConfig = {
	Name: string,
	Default: string,
	Placeholder: string,
	Flag: string | nil,
	MaxLength: number | nil,
	Callback: (Text: string) -> any?,
}

export type InputNumConfig = {
	Name: string,
	Default: number,
	Placeholder: string,
	Flag: string | nil,
	Min: number | nil,
	Max: number | nil,
	Step: number | nil,
	Round: number | nil,
	Callback: (Value: number) -> any?,
}

export type ColorPicker = {
	Name: string,
	Default: Color3,
	Flag: string | nil,
	Transparency: number,
	Callback: (Value: Color3, Trans: number) -> any?,
}

export type MiniColorPicker = {
	Default: Color3,
	Transparency: number,
	Flag: string | nil,
	Callback: (Value: Color3, Trans: number) -> any?,
}

export type Slider = {
	Name: string,
	Min: number,
	Max: number,
	Default: number,
	Type: string,
	Round: number,
	Flag: string?,
	Callback: (Value: number) -> any?,
}

export type Dropdown = {
	Name: string,
	Default: string | { string },
	Values: { string },
	Multi: boolean,
	Flag: string?,
	Callback: (Value: any) -> any?,
}

export type Button = {
	Name: string,
	TextSize: number | nil,
	BackgroundColor3: Color3 | nil,
	TextColor3: Color3 | nil,
	Callback: () -> any?,
}

export type ButtonRow = {
	Buttons: {
		{
			Name: string,
			TextColor3: Color3 | nil,
			BackgroundColor3: Color3 | nil,
			TextSize: number | nil,
			Callback: () -> any?,
		}
	},
}

export type Keybind = {
	Name: string,
	Default: string | Enum.KeyCode,
	Flag: string?,
	Callback: (Value: string) -> any,
	Blacklist: { string | Enum.KeyCode },
}

export type MiniKeybind = {
	Default: string | Enum.KeyCode,
	Flag: string?,
	Callback: (Value: string) -> any,
	Blacklist: { string | Enum.KeyCode },
}

export type Helper = {
	Text: string,
	Default: string?,
	TextSize: number?,
}

export type Paragraph = {
	Title: string,
	Content: string | { string },
	TitleSize: number | nil,
	ContentSize: number | nil,
	Spacing: number | nil,
}

export type Label = {
	Text: string,
	TextColor3: Color3 | nil,
	TextSize: number | nil,
	RichText: boolean | nil,
}

pcall(function()
	local Constant = table.concat({ "LP", "H_NO" }) .. "_VI" .. "RTU" .. "AL" .. "IZE"
	getfenv()[Constant] = getfenv()[Constant] or function(f) return f end
end)

pcall(function()
	local Constant = "IB" .. "_NO_VI" .. "RTU" .. "AL" .. "IZE"
	getfenv()[Constant] = getfenv()[Constant] or function(f) return f end
end)

if getgenv == nil then getfenv().getgenv = getfenv end

if game:GetService("RunService"):IsStudio() then
	local BaseWorkspace = Instance.new("Folder", game:GetService("ReplicatedFirst"))

	BaseWorkspace.Name = tostring(string.char(math.random(50, 120)))
		.. tostring(string.char(math.random(50, 120)))
		.. tostring(string.char(math.random(50, 120)))
		.. tostring(string.char(math.random(50, 120)))
		.. tostring(string.char(math.random(50, 120)))
		.. tostring(string.char(math.random(50, 120)))

	local __get_path_c = function(path)
		return (string.find(path, "/", 1, true) and string.split(path, "/"))
			or (string.find(path, "\\", 1, true) and string.split(path, "\\"))
			or { path }
	end

	local __get_path = function(path)
		local main = __get_path_c(path)

		local block = BaseWorkspace

		for i, v in next, main do
			block = block[v]
		end

		return block
	end

	getgenv().readfile = function(path)
		local pathValue: StringValue = __get_path(path)

		return pathValue.Value
	end

	getgenv().isfile = function(path)
		local success, message = pcall(function() return __get_path(path) end)

		if success and not message:IsA("Folder") then return true end

		return false
	end

	getgenv().isfolder = function(path)
		local success, message = pcall(function() return __get_path(path) end)

		if success and message:IsA("Folder") then return true end

		return false
	end

	getgenv().writefile = function(path, content)
		local main = __get_path_c(path)

		local block = BaseWorkspace

		for i, v in next, main do
			local item = block:FindFirstChild(v)
			if not item then
				local c = Instance.new("StringValue", block)

				c.Name = tostring(v)
				c.Value = content
			else
				if item:IsA("StringValue") and tostring(item) == v then
					item.Name = tostring(v)
					item.Value = content
				end

				block = item
			end
		end
	end

	getgenv().listfiles = function(path)
		local fold = __get_path(path)
		local pa = {}

		for i, v in next, fold:GetChildren() do
			if v:IsA("StringValue") then table.insert(pa, path .. "/" .. tostring(v)) end
		end

		return pa
	end

	getgenv().makefolder = function(path)
		local main = __get_path_c(path)

		local block = BaseWorkspace

		for i, v in next, main do
			local item = block:FindFirstChild(v)
			if not item then
				local c = Instance.new("Folder", block)

				c.Name = tostring(v)
			else
				block = item
			end
		end
	end

	getgenv().delfile = function(path)
		local main = __get_path_c(path)

		local block = BaseWorkspace

		for i, v in next, main do
			local item = block:FindFirstChild(v)
			if item and item:IsA("StringValue") then
				item:Destroy()
			else
				block = item
			end
		end
	end
end

local cloneref: cloneref = cloneref or function(f) return f end
local TweenService: TweenService = cloneref(game:GetService("TweenService")) :: TweenService
local UserInputService: UserInputService = cloneref(game:GetService("UserInputService")) :: UserInputService
local TextService: TextService = cloneref(game:GetService("TextService")) :: TextService
local RunService: RunService = cloneref(game:GetService("RunService")) :: RunService
local Players: Players = cloneref(game:GetService("Players")) :: Players
local HttpService: HttpService = cloneref(game:GetService("HttpService")) :: HttpService
local LocalPlayer: Player = Players.LocalPlayer
local CoreGui: PlayerGui = (
	(gethui and gethui())
	or (get_hidden_gui and get_hidden_gui())
	or cloneref(game:FindFirstChild("CoreGui") :: Instance)
	or cloneref((LocalPlayer :: any).PlayerGui)
) :: PlayerGui
local Mouse: Mouse = LocalPlayer:GetMouse()
local CurrentCamera: Camera = cloneref(workspace.CurrentCamera :: Instance) :: Camera

local __execEnv: any = (getgenv and getgenv()) or _G
local __syn: any = __execEnv and __execEnv.syn
local getthreadidentity: any = getthreadidentity
	or get_thread_identity
	or getidentity
	or getthreadcontext
	or (__syn and __syn.get_thread_identity)
local setthreadidentity: any = setthreadidentity
	or set_thread_identity
	or setidentity
	or setthreadcontext
	or (__syn and __syn.set_thread_identity)

local _SharedEnvironment = (getgenv and getgenv()) or _G
local _SharedRuntime: any = _SharedEnvironment.__COMPKILLER_RUNTIME
if type(_SharedRuntime) ~= "table" then
	_SharedRuntime = {}
	_SharedEnvironment.__COMPKILLER_RUNTIME = _SharedRuntime
end

local _ProbeFrame = _SharedRuntime.ProbeFrame
if not _ProbeFrame or not _ProbeFrame.Parent then
	pcall(function()
		_ProbeFrame = Instance.new("Frame")
		_ProbeFrame.Name = string.sub(tostring({}), 7)
		_ProbeFrame.Visible = false
		_ProbeFrame.Parent = CoreGui
		_SharedRuntime.ProbeFrame = _ProbeFrame
	end)
end

local _UI_IDENTITY = _SharedRuntime.UIIdentity
local _CALIB_LOGGED = false
local _CANDIDATES = { 8, 7, 6, 5, 4, 3, 2, 1, 0 }
local _CALIBRATION_STATE = type(_UI_IDENTITY) == "number" and "ready" or "idle"
local _CALIBRATION_RETRY_AT = 0
local _CALIBRATION_RETRY_DELAY = 10

if _SharedRuntime.CalibrationState == "calibrating" then _SharedRuntime.CalibrationState = "idle" end

local function _CacheIdentity(id: number)
	_UI_IDENTITY = id
	_CALIBRATION_STATE = "ready"
	_SharedRuntime.UIIdentity = id
	_SharedRuntime.CalibrationState = "ready"
end

local function _ProbeOK(): boolean
	_SharedRuntime.IdentityProbeCount = (_SharedRuntime.IdentityProbeCount or 0) + 1
	local tw
	local Success = pcall(function()
		local _ = _ProbeFrame.AbsolutePosition
		_ProbeFrame.BackgroundTransparency = _ProbeFrame.BackgroundTransparency
		tw = TweenService:Create(_ProbeFrame, TweenInfo.new(0), { BackgroundTransparency = 1 })
		tw:Play()
		tw:Cancel()
	end)
	if tw then pcall(function()
		tw:Cancel()
		tw:Destroy()
	end) end
	return Success
end

local function _CurrentIdentity(): number?
	if not getthreadidentity then return nil end
	local ok, id = pcall(getthreadidentity)
	if ok and type(id) == "number" then return id end
	return nil
end

local function _LowerIdentity(): number?
	if not (setthreadidentity and _ProbeFrame) then
		if not _CALIB_LOGGED then
			_CALIB_LOGGED = true
			warn(
				"[Compkiller] 無法調整 identity：setthreadidentity present="
					.. tostring(setthreadidentity ~= nil)
					.. " / probeFrame present="
					.. tostring(_ProbeFrame ~= nil)
			)
		end
		return nil
	end

	if type(_UI_IDENTITY) == "number" then
		local prev = _CurrentIdentity()
		pcall(setthreadidentity, _UI_IDENTITY)
		return prev
	end

	if _CALIBRATION_STATE == "calibrating" or (_CALIBRATION_STATE == "failed" and tick() < _CALIBRATION_RETRY_AT) then
		return nil
	end

	_CALIBRATION_STATE = "calibrating"
	_SharedRuntime.CalibrationState = "calibrating"
	_SharedRuntime.IdentityCalibrationAttempts = (_SharedRuntime.IdentityCalibrationAttempts or 0) + 1

	local prev = _CurrentIdentity()

	if type(prev) == "number" and _ProbeOK() then
		_CacheIdentity(prev)
		return prev
	end

	for _, id in ipairs(_CANDIDATES) do
		pcall(setthreadidentity, id)
		if _ProbeOK() then
			_CacheIdentity(id)
			if not _CALIB_LOGGED then
				_CALIB_LOGGED = true
				warn("[Compkiller] CoreGui 存取 identity 已校準 = " .. tostring(id))
			end
			return prev
		end
	end

	if prev ~= nil then pcall(setthreadidentity, prev) end
	_CALIBRATION_STATE = "failed"
	_CALIBRATION_RETRY_AT = tick() + _CALIBRATION_RETRY_DELAY
	_SharedRuntime.CalibrationState = "failed"
	_SharedRuntime.CalibrationRetryAt = _CALIBRATION_RETRY_AT
	if not _CALIB_LOGGED then
		_CALIB_LOGGED = true
		warn(
			"[Compkiller] 找不到可完整存取 CoreGui 的 identity（讀/寫/tween 都試過 8→0）。setthreadidentity present="
				.. tostring(setthreadidentity ~= nil)
		)
	end
	return nil
end

local function _RestoreIdentity(prev: number?)
	if setthreadidentity and prev ~= nil then pcall(setthreadidentity, prev) end
end

local _WrappedCallbacks = _SharedRuntime.WrappedCallbacks
if type(_WrappedCallbacks) ~= "table" then
	_WrappedCallbacks = setmetatable({}, { __mode = "k" })
	_SharedRuntime.WrappedCallbacks = _WrappedCallbacks
end

local function _WrapCallback(Callback)
	if _WrappedCallbacks[Callback] then return Callback end

	local Wrapped = function(...)
		local prev = _LowerIdentity()
		local Success, Result1, Result2, Result3, Result4, Result5, Result6 = pcall(Callback, ...)
		_RestoreIdentity(prev)
		if not Success then
			task.spawn(error, Result1)
			return
		end
		return Result1, Result2, Result3, Result4, Result5, Result6
	end

	_WrappedCallbacks[Wrapped] = true
	_SharedRuntime.WrappedCallbacksCreated = (_SharedRuntime.WrappedCallbacksCreated or 0) + 1
	return Wrapped
end

local function _SafeConnect(Signal: RBXScriptSignal, Callback) return Signal:Connect(_WrapCallback(Callback)) end

local function _PropChanged(Target: Instance, Property: string, Callback)
	return _SafeConnect(Target:GetPropertyChangedSignal(Property), Callback)
end

_SharedRuntime.WrapCallback = nil
_SharedRuntime.SignalHookEnabled = false

local _platform = (UserInputService :: any):GetPlatform()
local _screenSize = CurrentCamera.ViewportSize
local _isMobilePlatform = (_platform == Enum.Platform.Android or _platform == Enum.Platform.IOS)

local useSmallUI = _isMobilePlatform and _screenSize.X < 900

if useSmallUI then
	print("Big brother is always watching.")
else
	print("Big brother is always watching.")
end

local Compkiller = {
	Version = "2.6",
	Logo = "rbxassetid://120245531583106",
	Windows = {},
	Scale = {
		Window = UDim2.new(0, 485, 0, 565),
		Mobile = UDim2.new(0, 320, 0, 280),
		TabOpen = 185,
		TabClose = 85,
	},
	PerformanceMode = false,
	WindowsNil = {},
	AssetOverride = nil :: any,
	SecureMode = nil :: any,
	SecurityConfig = nil :: any,
	CacheDirectory = nil :: any,
	IS_DRAG_MOVE = nil :: any,
	IsDrage = nil :: any,
	NOTIFY_CACHE = nil :: any,
	default_Toggle = nil :: any,
	WindowArgsByRoot = setmetatable({}, { __mode = "kv" }),
	FlagOwners = {},
	RuntimeStats = {
		DropdownNoops = 0,
		DropdownRebuilds = 0,
		DropdownItemsCreated = 0,
		DropdownItemsCleared = 0,
	},
	NilFolder = Instance.new("Folder"),
	ArcylicParent = CurrentCamera,
	ProtectGui = __execEnv.protect_gui
		or __execEnv.protectgui
		or (__syn and __syn.protect_gui)
		or function(s) return s end,
}

Compkiller.Colors = {
	Highlight = Color3.fromRGB(203, 127, 55),
	Toggle = Color3.fromRGB(14, 203, 213),
	Risky = Color3.fromRGB(251, 255, 39),
	BGDBColor = Color3.fromRGB(22, 24, 29),
	BlockColor = Color3.fromRGB(28, 29, 34),
	StrokeColor = Color3.fromRGB(37, 38, 43),
	SwitchColor = Color3.fromRGB(255, 255, 255),
	DropColor = Color3.fromRGB(33, 35, 39),
	MouseEnter = Color3.fromRGB(55, 58, 65),
	BlockBackground = Color3.fromRGB(39, 40, 47),
	LineColor = Color3.fromRGB(65, 65, 65),
	HighStrokeColor = Color3.fromRGB(55, 56, 63),
}

Compkiller.Elements = {
	Highlight = {},
	DropHighlight = {},
	Risky = {},
	BGDBColor = {},
	BlockColor = {},
	StrokeColor = {},
	SwitchColor = {},
	DropColor = {},
	BlockBackground = {},
	LineColor = {},
	HighStrokeColor = {},
}

Compkiller.DragBlacklist = {}
Compkiller.IaDrag = false
Compkiller.LastDrag = tick()
Compkiller.DragLocked = false
Compkiller.Flags = {}
local _DragReleaseConnection = nil

local function _DisconnectDragRelease()
	if _DragReleaseConnection then
		_DragReleaseConnection:Disconnect()
		_DragReleaseConnection = nil
	end
end

function Compkiller:_RemoveThemeTree(Root: Instance)
	if not Root then return end

	for _, Registry in next, Compkiller.Elements do
		for Index = #Registry, 1, -1 do
			local Entry = Registry[Index]
			local Element = Entry and Entry.Element
			local ShouldRemove = Element == Root

			if Element and not ShouldRemove then
				local Success, IsDescendant = pcall(function() return Element:IsDescendantOf(Root) end)
				ShouldRemove = Success and IsDescendant
			end

			if ShouldRemove then table.remove(Registry, Index) end
		end
	end

	for Index = #Compkiller.DragBlacklist, 1, -1 do
		local Element = Compkiller.DragBlacklist[Index]
		local Success, IsOwned = pcall(function() return Element == Root or Element:IsDescendantOf(Root) end)
		if Success and IsOwned then table.remove(Compkiller.DragBlacklist, Index) end
	end
end

Compkiller.Lucide = {
	["lucide-mouse-2"] = "rbxassetid://10088146939",
	["lucide-internet"] = "rbxassetid://12785195438",
	["lucide-earth"] = "rbxassetid://115986292591138",
	["lucide-settings-3"] = "rbxassetid://14007344336",
	["lucide-accessibility"] = "rbxassetid://10709751939",
	["lucide-activity"] = "rbxassetid://10709752035",
	["lucide-air-vent"] = "rbxassetid://10709752131",
	["lucide-airplay"] = "rbxassetid://10709752254",
	["lucide-alarm-check"] = "rbxassetid://10709752405",
	["lucide-alarm-clock"] = "rbxassetid://10709752630",
	["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
	["lucide-alarm-minus"] = "rbxassetid://10709752732",
	["lucide-alarm-plus"] = "rbxassetid://10709752825",
	["lucide-album"] = "rbxassetid://10709752906",
	["lucide-alert-circle"] = "rbxassetid://10709752996",
	["lucide-alert-octagon"] = "rbxassetid://10709753064",
	["lucide-alert-triangle"] = "rbxassetid://10709753149",
	["lucide-align-center"] = "rbxassetid://10709753570",
	["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
	["lucide-align-center-vertical"] = "rbxassetid://10709753421",
	["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
	["lucide-align-end-vertical"] = "rbxassetid://10709753808",
	["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
	["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
	["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
	["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
	["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
	["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
	["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
	["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
	["lucide-align-justify"] = "rbxassetid://10709759610",
	["lucide-align-left"] = "rbxassetid://10709759764",
	["lucide-align-right"] = "rbxassetid://10709759895",
	["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
	["lucide-align-start-vertical"] = "rbxassetid://10709760244",
	["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
	["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
	["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
	["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
	["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
	["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
	["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
	["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
	["lucide-anchor"] = "rbxassetid://10709761530",
	["lucide-angry"] = "rbxassetid://10709761629",
	["lucide-annoyed"] = "rbxassetid://10709761722",
	["lucide-aperture"] = "rbxassetid://10709761813",
	["lucide-apple"] = "rbxassetid://10709761889",
	["lucide-archive"] = "rbxassetid://10709762233",
	["lucide-archive-restore"] = "rbxassetid://10709762058",
	["lucide-armchair"] = "rbxassetid://10709762327",
	["lucide-arrow-big-down"] = "rbxassetid://10747796644",
	["lucide-arrow-big-left"] = "rbxassetid://10709762574",
	["lucide-arrow-big-right"] = "rbxassetid://10709762727",
	["lucide-arrow-big-up"] = "rbxassetid://10709762879",
	["lucide-arrow-down"] = "rbxassetid://10709767827",
	["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
	["lucide-arrow-down-left"] = "rbxassetid://10709767656",
	["lucide-arrow-down-right"] = "rbxassetid://10709767750",
	["lucide-arrow-left"] = "rbxassetid://10709768114",
	["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
	["lucide-arrow-left-right"] = "rbxassetid://10709768019",
	["lucide-arrow-right"] = "rbxassetid://10709768347",
	["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
	["lucide-arrow-up"] = "rbxassetid://10709768939",
	["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
	["lucide-arrow-up-down"] = "rbxassetid://10709768538",
	["lucide-arrow-up-left"] = "rbxassetid://10709768661",
	["lucide-arrow-up-right"] = "rbxassetid://10709768787",
	["lucide-asterisk"] = "rbxassetid://10709769095",
	["lucide-at-sign"] = "rbxassetid://10709769286",
	["lucide-award"] = "rbxassetid://10709769406",
	["lucide-axe"] = "rbxassetid://10709769508",
	["lucide-axis-3d"] = "rbxassetid://10709769598",
	["lucide-baby"] = "rbxassetid://10709769732",
	["lucide-backpack"] = "rbxassetid://10709769841",
	["lucide-baggage-claim"] = "rbxassetid://10709769935",
	["lucide-banana"] = "rbxassetid://10709770005",
	["lucide-banknote"] = "rbxassetid://10709770178",
	["lucide-bar-chart"] = "rbxassetid://10709773755",
	["lucide-bar-chart-2"] = "rbxassetid://10709770317",
	["lucide-bar-chart-3"] = "rbxassetid://10709770431",
	["lucide-bar-chart-4"] = "rbxassetid://10709770560",
	["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
	["lucide-barcode"] = "rbxassetid://10747360675",
	["lucide-baseline"] = "rbxassetid://10709773863",
	["lucide-bath"] = "rbxassetid://10709773963",
	["lucide-battery"] = "rbxassetid://10709774640",
	["lucide-battery-charging"] = "rbxassetid://10709774068",
	["lucide-battery-full"] = "rbxassetid://10709774206",
	["lucide-battery-low"] = "rbxassetid://10709774370",
	["lucide-battery-medium"] = "rbxassetid://10709774513",
	["lucide-beaker"] = "rbxassetid://10709774756",
	["lucide-bed"] = "rbxassetid://10709775036",
	["lucide-bed-double"] = "rbxassetid://10709774864",
	["lucide-bed-single"] = "rbxassetid://10709774968",
	["lucide-beer"] = "rbxassetid://10709775167",
	["lucide-bell"] = "rbxassetid://10709775704",
	["lucide-bell-minus"] = "rbxassetid://10709775241",
	["lucide-bell-off"] = "rbxassetid://10709775320",
	["lucide-bell-plus"] = "rbxassetid://10709775448",
	["lucide-bell-ring"] = "rbxassetid://10709775560",
	["lucide-bike"] = "rbxassetid://10709775894",
	["lucide-binary"] = "rbxassetid://10709776050",
	["lucide-bitcoin"] = "rbxassetid://10709776126",
	["lucide-bluetooth"] = "rbxassetid://10709776655",
	["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
	["lucide-bluetooth-off"] = "rbxassetid://10709776344",
	["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
	["lucide-bold"] = "rbxassetid://10747813908",
	["lucide-bomb"] = "rbxassetid://10709781460",
	["lucide-bone"] = "rbxassetid://10709781605",
	["lucide-book"] = "rbxassetid://10709781824",
	["lucide-book-open"] = "rbxassetid://10709781717",
	["lucide-bookmark"] = "rbxassetid://10709782154",
	["lucide-bookmark-minus"] = "rbxassetid://10709781919",
	["lucide-bookmark-plus"] = "rbxassetid://10709782044",
	["lucide-bot"] = "rbxassetid://10709782230",
	["lucide-box"] = "rbxassetid://10709782497",
	["lucide-box-select"] = "rbxassetid://10709782342",
	["lucide-boxes"] = "rbxassetid://10709782582",
	["lucide-briefcase"] = "rbxassetid://10709782662",
	["lucide-brush"] = "rbxassetid://10709782758",
	["lucide-bug"] = "rbxassetid://10709782845",
	["lucide-building"] = "rbxassetid://10709783051",
	["lucide-building-2"] = "rbxassetid://10709782939",
	["lucide-bus"] = "rbxassetid://10709783137",
	["lucide-cake"] = "rbxassetid://10709783217",
	["lucide-calculator"] = "rbxassetid://10709783311",
	["lucide-calendar"] = "rbxassetid://10709789505",
	["lucide-calendar-check"] = "rbxassetid://10709783474",
	["lucide-calendar-check-2"] = "rbxassetid://10709783392",
	["lucide-calendar-clock"] = "rbxassetid://10709783577",
	["lucide-calendar-days"] = "rbxassetid://10709783673",
	["lucide-calendar-heart"] = "rbxassetid://10709783835",
	["lucide-calendar-minus"] = "rbxassetid://10709783959",
	["lucide-calendar-off"] = "rbxassetid://10709788784",
	["lucide-calendar-plus"] = "rbxassetid://10709788937",
	["lucide-calendar-range"] = "rbxassetid://10709789053",
	["lucide-calendar-search"] = "rbxassetid://10709789200",
	["lucide-calendar-x"] = "rbxassetid://10709789407",
	["lucide-calendar-x-2"] = "rbxassetid://10709789329",
	["lucide-camera"] = "rbxassetid://10709789686",
	["lucide-camera-off"] = "rbxassetid://10747822677",
	["lucide-car"] = "rbxassetid://10709789810",
	["lucide-carrot"] = "rbxassetid://10709789960",
	["lucide-cast"] = "rbxassetid://10709790097",
	["lucide-charge"] = "rbxassetid://10709790202",
	["lucide-check"] = "rbxassetid://10709790644",
	["lucide-check-circle"] = "rbxassetid://10709790387",
	["lucide-check-circle-2"] = "rbxassetid://10709790298",
	["lucide-check-square"] = "rbxassetid://10709790537",
	["lucide-chef-hat"] = "rbxassetid://10709790757",
	["lucide-cherry"] = "rbxassetid://10709790875",
	["lucide-chevron-down"] = "rbxassetid://10709790948",
	["lucide-chevron-first"] = "rbxassetid://10709791015",
	["lucide-chevron-last"] = "rbxassetid://10709791130",
	["lucide-chevron-left"] = "rbxassetid://10709791281",
	["lucide-chevron-right"] = "rbxassetid://10709791437",
	["lucide-chevron-up"] = "rbxassetid://10709791523",
	["lucide-chevrons-down"] = "rbxassetid://10709796864",
	["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
	["lucide-chevrons-left"] = "rbxassetid://10709797151",
	["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
	["lucide-chevrons-right"] = "rbxassetid://10709797382",
	["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
	["lucide-chevrons-up"] = "rbxassetid://10709797622",
	["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
	["lucide-chrome"] = "rbxassetid://10709797725",
	["lucide-circle"] = "rbxassetid://10709798174",
	["lucide-circle-dot"] = "rbxassetid://10709797837",
	["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
	["lucide-circle-slashed"] = "rbxassetid://10709798100",
	["lucide-citrus"] = "rbxassetid://10709798276",
	["lucide-clapperboard"] = "rbxassetid://10709798350",
	["lucide-clipboard"] = "rbxassetid://10709799288",
	["lucide-clipboard-check"] = "rbxassetid://10709798443",
	["lucide-clipboard-copy"] = "rbxassetid://10709798574",
	["lucide-clipboard-edit"] = "rbxassetid://10709798682",
	["lucide-clipboard-list"] = "rbxassetid://10709798792",
	["lucide-clipboard-signature"] = "rbxassetid://10709798890",
	["lucide-clipboard-type"] = "rbxassetid://10709798999",
	["lucide-clipboard-x"] = "rbxassetid://10709799124",
	["lucide-clock"] = "rbxassetid://10709805144",
	["lucide-clock-1"] = "rbxassetid://10709799535",
	["lucide-clock-10"] = "rbxassetid://10709799718",
	["lucide-clock-11"] = "rbxassetid://10709799818",
	["lucide-clock-12"] = "rbxassetid://10709799962",
	["lucide-clock-2"] = "rbxassetid://10709803876",
	["lucide-clock-3"] = "rbxassetid://10709803989",
	["lucide-clock-4"] = "rbxassetid://10709804164",
	["lucide-clock-5"] = "rbxassetid://10709804291",
	["lucide-clock-6"] = "rbxassetid://10709804435",
	["lucide-clock-7"] = "rbxassetid://10709804599",
	["lucide-clock-8"] = "rbxassetid://10709804784",
	["lucide-clock-9"] = "rbxassetid://10709804996",
	["lucide-cloud"] = "rbxassetid://10709806740",
	["lucide-cloud-cog"] = "rbxassetid://10709805262",
	["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
	["lucide-cloud-fog"] = "rbxassetid://10709805477",
	["lucide-cloud-hail"] = "rbxassetid://10709805596",
	["lucide-cloud-lightning"] = "rbxassetid://10709805727",
	["lucide-cloud-moon"] = "rbxassetid://10709805942",
	["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
	["lucide-cloud-off"] = "rbxassetid://10709806060",
	["lucide-cloud-rain"] = "rbxassetid://10709806277",
	["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
	["lucide-cloud-snow"] = "rbxassetid://10709806374",
	["lucide-cloud-sun"] = "rbxassetid://10709806631",
	["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
	["lucide-cloudy"] = "rbxassetid://10709806859",
	["lucide-clover"] = "rbxassetid://10709806995",
	["lucide-code"] = "rbxassetid://10709810463",
	["lucide-code-2"] = "rbxassetid://10709807111",
	["lucide-codepen"] = "rbxassetid://10709810534",
	["lucide-codesandbox"] = "rbxassetid://10709810676",
	["lucide-coffee"] = "rbxassetid://10709810814",
	["lucide-cog"] = "rbxassetid://10709810948",
	["lucide-coins"] = "rbxassetid://10709811110",
	["lucide-columns"] = "rbxassetid://10709811261",
	["lucide-command"] = "rbxassetid://10709811365",
	["lucide-compass"] = "rbxassetid://10709811445",
	["lucide-component"] = "rbxassetid://10709811595",
	["lucide-concierge-bell"] = "rbxassetid://10709811706",
	["lucide-connection"] = "rbxassetid://10747361219",
	["lucide-contact"] = "rbxassetid://10709811834",
	["lucide-contrast"] = "rbxassetid://10709811939",
	["lucide-cookie"] = "rbxassetid://10709812067",
	["lucide-copy"] = "rbxassetid://10709812159",
	["lucide-copyleft"] = "rbxassetid://10709812251",
	["lucide-copyright"] = "rbxassetid://10709812311",
	["lucide-corner-down-left"] = "rbxassetid://10709812396",
	["lucide-corner-down-right"] = "rbxassetid://10709812485",
	["lucide-corner-left-down"] = "rbxassetid://10709812632",
	["lucide-corner-left-up"] = "rbxassetid://10709812784",
	["lucide-corner-right-down"] = "rbxassetid://10709812939",
	["lucide-corner-right-up"] = "rbxassetid://10709813094",
	["lucide-corner-up-left"] = "rbxassetid://10709813185",
	["lucide-corner-up-right"] = "rbxassetid://10709813281",
	["lucide-cpu"] = "rbxassetid://10709813383",
	["lucide-croissant"] = "rbxassetid://10709818125",
	["lucide-crop"] = "rbxassetid://10709818245",
	["lucide-cross"] = "rbxassetid://10709818399",
	["lucide-crosshair"] = "rbxassetid://10709818534",
	["lucide-crown"] = "rbxassetid://10709818626",
	["lucide-cup-soda"] = "rbxassetid://10709818763",
	["lucide-curly-braces"] = "rbxassetid://10709818847",
	["lucide-currency"] = "rbxassetid://10709818931",
	["lucide-database"] = "rbxassetid://10709818996",
	["lucide-delete"] = "rbxassetid://10709819059",
	["lucide-diamond"] = "rbxassetid://10709819149",
	["lucide-dice-1"] = "rbxassetid://10709819266",
	["lucide-dice-2"] = "rbxassetid://10709819361",
	["lucide-dice-3"] = "rbxassetid://10709819508",
	["lucide-dice-4"] = "rbxassetid://10709819670",
	["lucide-dice-5"] = "rbxassetid://10709819801",
	["lucide-dice-6"] = "rbxassetid://10709819896",
	["lucide-dices"] = "rbxassetid://10723343321",
	["lucide-diff"] = "rbxassetid://10723343416",
	["lucide-disc"] = "rbxassetid://10723343537",
	["lucide-divide"] = "rbxassetid://10723343805",
	["lucide-divide-circle"] = "rbxassetid://10723343636",
	["lucide-divide-square"] = "rbxassetid://10723343737",
	["lucide-dollar-sign"] = "rbxassetid://10723343958",
	["lucide-download"] = "rbxassetid://10723344270",
	["lucide-download-cloud"] = "rbxassetid://10723344088",
	["lucide-droplet"] = "rbxassetid://10723344432",
	["lucide-droplets"] = "rbxassetid://10734883356",
	["lucide-drumstick"] = "rbxassetid://10723344737",
	["lucide-edit"] = "rbxassetid://10734883598",
	["lucide-edit-2"] = "rbxassetid://10723344885",
	["lucide-edit-3"] = "rbxassetid://10723345088",
	["lucide-egg"] = "rbxassetid://10723345518",
	["lucide-egg-fried"] = "rbxassetid://10723345347",
	["lucide-electricity"] = "rbxassetid://10723345749",
	["lucide-electricity-off"] = "rbxassetid://10723345643",
	["lucide-equal"] = "rbxassetid://10723345990",
	["lucide-equal-not"] = "rbxassetid://10723345866",
	["lucide-eraser"] = "rbxassetid://10723346158",
	["lucide-euro"] = "rbxassetid://10723346372",
	["lucide-expand"] = "rbxassetid://10723346553",
	["lucide-external-link"] = "rbxassetid://10723346684",
	["lucide-eye"] = "rbxassetid://10723346959",
	["lucide-eye-off"] = "rbxassetid://10723346871",
	["lucide-factory"] = "rbxassetid://10723347051",
	["lucide-fan"] = "rbxassetid://10723354359",
	["lucide-fast-forward"] = "rbxassetid://10723354521",
	["lucide-feather"] = "rbxassetid://10723354671",
	["lucide-figma"] = "rbxassetid://10723354801",
	["lucide-file"] = "rbxassetid://10723374641",
	["lucide-file-archive"] = "rbxassetid://10723354921",
	["lucide-file-audio"] = "rbxassetid://10723355148",
	["lucide-file-audio-2"] = "rbxassetid://10723355026",
	["lucide-file-axis-3d"] = "rbxassetid://10723355272",
	["lucide-file-badge"] = "rbxassetid://10723355622",
	["lucide-file-badge-2"] = "rbxassetid://10723355451",
	["lucide-file-bar-chart"] = "rbxassetid://10723355887",
	["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
	["lucide-file-box"] = "rbxassetid://10723355989",
	["lucide-file-check"] = "rbxassetid://10723356210",
	["lucide-file-check-2"] = "rbxassetid://10723356100",
	["lucide-file-clock"] = "rbxassetid://10723356329",
	["lucide-file-code"] = "rbxassetid://10723356507",
	["lucide-file-cog"] = "rbxassetid://10723356830",
	["lucide-file-cog-2"] = "rbxassetid://10723356676",
	["lucide-file-diff"] = "rbxassetid://10723357039",
	["lucide-file-digit"] = "rbxassetid://10723357151",
	["lucide-file-down"] = "rbxassetid://10723357322",
	["lucide-file-edit"] = "rbxassetid://10723357495",
	["lucide-file-heart"] = "rbxassetid://10723357637",
	["lucide-file-image"] = "rbxassetid://10723357790",
	["lucide-file-input"] = "rbxassetid://10723357933",
	["lucide-file-json"] = "rbxassetid://10723364435",
	["lucide-file-json-2"] = "rbxassetid://10723364361",
	["lucide-file-key"] = "rbxassetid://10723364605",
	["lucide-file-key-2"] = "rbxassetid://10723364515",
	["lucide-file-line-chart"] = "rbxassetid://10723364725",
	["lucide-file-lock"] = "rbxassetid://10723364957",
	["lucide-file-lock-2"] = "rbxassetid://10723364861",
	["lucide-file-minus"] = "rbxassetid://10723365254",
	["lucide-file-minus-2"] = "rbxassetid://10723365086",
	["lucide-file-output"] = "rbxassetid://10723365457",
	["lucide-file-pie-chart"] = "rbxassetid://10723365598",
	["lucide-file-plus"] = "rbxassetid://10723365877",
	["lucide-file-plus-2"] = "rbxassetid://10723365766",
	["lucide-file-question"] = "rbxassetid://10723365987",
	["lucide-file-scan"] = "rbxassetid://10723366167",
	["lucide-file-search"] = "rbxassetid://10723366550",
	["lucide-file-search-2"] = "rbxassetid://10723366340",
	["lucide-file-signature"] = "rbxassetid://10723366741",
	["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
	["lucide-file-symlink"] = "rbxassetid://10723367098",
	["lucide-file-terminal"] = "rbxassetid://10723367244",
	["lucide-file-text"] = "rbxassetid://10723367380",
	["lucide-file-type"] = "rbxassetid://10723367606",
	["lucide-file-type-2"] = "rbxassetid://10723367509",
	["lucide-file-up"] = "rbxassetid://10723367734",
	["lucide-file-video"] = "rbxassetid://10723373884",
	["lucide-file-video-2"] = "rbxassetid://10723367834",
	["lucide-file-volume"] = "rbxassetid://10723374172",
	["lucide-file-volume-2"] = "rbxassetid://10723374030",
	["lucide-file-warning"] = "rbxassetid://10723374276",
	["lucide-file-x"] = "rbxassetid://10723374544",
	["lucide-file-x-2"] = "rbxassetid://10723374378",
	["lucide-files"] = "rbxassetid://10723374759",
	["lucide-film"] = "rbxassetid://10723374981",
	["lucide-filter"] = "rbxassetid://10723375128",
	["lucide-fingerprint"] = "rbxassetid://10723375250",
	["lucide-flag"] = "rbxassetid://10723375890",
	["lucide-flag-off"] = "rbxassetid://10723375443",
	["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
	["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
	["lucide-flame"] = "rbxassetid://10723376114",
	["lucide-flashlight"] = "rbxassetid://10723376471",
	["lucide-flashlight-off"] = "rbxassetid://10723376365",
	["lucide-flask-conical"] = "rbxassetid://10734883986",
	["lucide-flask-round"] = "rbxassetid://10723376614",
	["lucide-flip-horizontal"] = "rbxassetid://10723376884",
	["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
	["lucide-flip-vertical"] = "rbxassetid://10723377138",
	["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
	["lucide-flower"] = "rbxassetid://10747830374",
	["lucide-flower-2"] = "rbxassetid://10723377305",
	["lucide-focus"] = "rbxassetid://10723377537",
	["lucide-folder"] = "rbxassetid://10723387563",
	["lucide-folder-archive"] = "rbxassetid://10723384478",
	["lucide-folder-check"] = "rbxassetid://10723384605",
	["lucide-folder-clock"] = "rbxassetid://10723384731",
	["lucide-folder-closed"] = "rbxassetid://10723384893",
	["lucide-folder-cog"] = "rbxassetid://10723385213",
	["lucide-folder-cog-2"] = "rbxassetid://10723385036",
	["lucide-folder-down"] = "rbxassetid://10723385338",
	["lucide-folder-edit"] = "rbxassetid://10723385445",
	["lucide-folder-heart"] = "rbxassetid://10723385545",
	["lucide-folder-input"] = "rbxassetid://10723385721",
	["lucide-folder-key"] = "rbxassetid://10723385848",
	["lucide-folder-lock"] = "rbxassetid://10723386005",
	["lucide-folder-minus"] = "rbxassetid://10723386127",
	["lucide-folder-open"] = "rbxassetid://10723386277",
	["lucide-folder-output"] = "rbxassetid://10723386386",
	["lucide-folder-plus"] = "rbxassetid://10723386531",
	["lucide-folder-search"] = "rbxassetid://10723386787",
	["lucide-folder-search-2"] = "rbxassetid://10723386674",
	["lucide-folder-symlink"] = "rbxassetid://10723386930",
	["lucide-folder-tree"] = "rbxassetid://10723387085",
	["lucide-folder-up"] = "rbxassetid://10723387265",
	["lucide-folder-x"] = "rbxassetid://10723387448",
	["lucide-folders"] = "rbxassetid://10723387721",
	["lucide-form-input"] = "rbxassetid://10723387841",
	["lucide-forward"] = "rbxassetid://10723388016",
	["lucide-frame"] = "rbxassetid://10723394389",
	["lucide-framer"] = "rbxassetid://10723394565",
	["lucide-frown"] = "rbxassetid://10723394681",
	["lucide-fuel"] = "rbxassetid://10723394846",
	["lucide-function-square"] = "rbxassetid://10723395041",
	["lucide-gamepad"] = "rbxassetid://10723395457",
	["lucide-gamepad-2"] = "rbxassetid://10723395215",
	["lucide-gauge"] = "rbxassetid://10723395708",
	["lucide-gavel"] = "rbxassetid://10723395896",
	["lucide-gem"] = "rbxassetid://10723396000",
	["lucide-ghost"] = "rbxassetid://10723396107",
	["lucide-gift"] = "rbxassetid://10723396402",
	["lucide-gift-card"] = "rbxassetid://10723396225",
	["lucide-git-branch"] = "rbxassetid://10723396676",
	["lucide-git-branch-plus"] = "rbxassetid://10723396542",
	["lucide-git-commit"] = "rbxassetid://10723396812",
	["lucide-git-compare"] = "rbxassetid://10723396954",
	["lucide-git-fork"] = "rbxassetid://10723397049",
	["lucide-git-merge"] = "rbxassetid://10723397165",
	["lucide-git-pull-request"] = "rbxassetid://10723397431",
	["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
	["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
	["lucide-glass"] = "rbxassetid://10723397788",
	["lucide-glass-2"] = "rbxassetid://10723397529",
	["lucide-glass-water"] = "rbxassetid://10723397678",
	["lucide-glasses"] = "rbxassetid://10723397895",
	["lucide-globe"] = "rbxassetid://10723404337",
	["lucide-globe-2"] = "rbxassetid://10723398002",
	["lucide-grab"] = "rbxassetid://10723404472",
	["lucide-graduation-cap"] = "rbxassetid://10723404691",
	["lucide-grape"] = "rbxassetid://10723404822",
	["lucide-grid"] = "rbxassetid://10723404936",
	["lucide-grip-horizontal"] = "rbxassetid://10723405089",
	["lucide-grip-vertical"] = "rbxassetid://10723405236",
	["lucide-hammer"] = "rbxassetid://10723405360",
	["lucide-hand"] = "rbxassetid://10723405649",
	["lucide-hand-metal"] = "rbxassetid://10723405508",
	["lucide-hard-drive"] = "rbxassetid://10723405749",
	["lucide-hard-hat"] = "rbxassetid://10723405859",
	["lucide-hash"] = "rbxassetid://10723405975",
	["lucide-haze"] = "rbxassetid://10723406078",
	["lucide-headphones"] = "rbxassetid://10723406165",
	["lucide-heart"] = "rbxassetid://10723406885",
	["lucide-heart-crack"] = "rbxassetid://10723406299",
	["lucide-heart-handshake"] = "rbxassetid://10723406480",
	["lucide-heart-off"] = "rbxassetid://10723406662",
	["lucide-heart-pulse"] = "rbxassetid://10723406795",
	["lucide-help-circle"] = "rbxassetid://10723406988",
	["lucide-hexagon"] = "rbxassetid://10723407092",
	["lucide-highlighter"] = "rbxassetid://10723407192",
	["lucide-history"] = "rbxassetid://10723407335",
	["lucide-home"] = "rbxassetid://10723407389",
	["lucide-hourglass"] = "rbxassetid://10723407498",
	["lucide-ice-cream"] = "rbxassetid://10723414308",
	["lucide-image"] = "rbxassetid://10723415040",
	["lucide-image-minus"] = "rbxassetid://10723414487",
	["lucide-image-off"] = "rbxassetid://10723414677",
	["lucide-image-plus"] = "rbxassetid://10723414827",
	["lucide-import"] = "rbxassetid://10723415205",
	["lucide-inbox"] = "rbxassetid://10723415335",
	["lucide-indent"] = "rbxassetid://10723415494",
	["lucide-indian-rupee"] = "rbxassetid://10723415642",
	["lucide-infinity"] = "rbxassetid://10723415766",
	["lucide-info"] = "rbxassetid://10723415903",
	["lucide-inspect"] = "rbxassetid://10723416057",
	["lucide-italic"] = "rbxassetid://10723416195",
	["lucide-japanese-yen"] = "rbxassetid://10723416363",
	["lucide-joystick"] = "rbxassetid://10723416527",
	["lucide-key"] = "rbxassetid://10723416652",
	["lucide-keyboard"] = "rbxassetid://10723416765",
	["lucide-lamp"] = "rbxassetid://10723417513",
	["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
	["lucide-lamp-desk"] = "rbxassetid://10723417016",
	["lucide-lamp-floor"] = "rbxassetid://10723417131",
	["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
	["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
	["lucide-landmark"] = "rbxassetid://10723417608",
	["lucide-languages"] = "rbxassetid://10723417703",
	["lucide-laptop"] = "rbxassetid://10723423881",
	["lucide-laptop-2"] = "rbxassetid://10723417797",
	["lucide-lasso"] = "rbxassetid://10723424235",
	["lucide-lasso-select"] = "rbxassetid://10723424058",
	["lucide-laugh"] = "rbxassetid://10723424372",
	["lucide-layers"] = "rbxassetid://10723424505",
	["lucide-layout"] = "rbxassetid://10723425376",
	["lucide-layout-dashboard"] = "rbxassetid://10723424646",
	["lucide-layout-grid"] = "rbxassetid://10723424838",
	["lucide-layout-list"] = "rbxassetid://10723424963",
	["lucide-layout-template"] = "rbxassetid://10723425187",
	["lucide-leaf"] = "rbxassetid://10723425539",
	["lucide-library"] = "rbxassetid://10723425615",
	["lucide-life-buoy"] = "rbxassetid://10723425685",
	["lucide-lightbulb"] = "rbxassetid://10723425852",
	["lucide-lightbulb-off"] = "rbxassetid://10723425762",
	["lucide-line-chart"] = "rbxassetid://10723426393",
	["lucide-link"] = "rbxassetid://10723426722",
	["lucide-link-2"] = "rbxassetid://10723426595",
	["lucide-link-2-off"] = "rbxassetid://10723426513",
	["lucide-list"] = "rbxassetid://10723433811",
	["lucide-list-checks"] = "rbxassetid://10734884548",
	["lucide-list-end"] = "rbxassetid://10723426886",
	["lucide-list-minus"] = "rbxassetid://10723426986",
	["lucide-list-music"] = "rbxassetid://10723427081",
	["lucide-list-ordered"] = "rbxassetid://10723427199",
	["lucide-list-plus"] = "rbxassetid://10723427334",
	["lucide-list-start"] = "rbxassetid://10723427494",
	["lucide-list-video"] = "rbxassetid://10723427619",
	["lucide-list-x"] = "rbxassetid://10723433655",
	["lucide-loader"] = "rbxassetid://10723434070",
	["lucide-loader-2"] = "rbxassetid://10723433935",
	["lucide-locate"] = "rbxassetid://10723434557",
	["lucide-locate-fixed"] = "rbxassetid://10723434236",
	["lucide-locate-off"] = "rbxassetid://10723434379",
	["lucide-lock"] = "rbxassetid://10723434711",
	["lucide-log-in"] = "rbxassetid://10723434830",
	["lucide-log-out"] = "rbxassetid://10723434906",
	["lucide-luggage"] = "rbxassetid://10723434993",
	["lucide-magnet"] = "rbxassetid://10723435069",
	["lucide-mail"] = "rbxassetid://10734885430",
	["lucide-mail-check"] = "rbxassetid://10723435182",
	["lucide-mail-minus"] = "rbxassetid://10723435261",
	["lucide-mail-open"] = "rbxassetid://10723435342",
	["lucide-mail-plus"] = "rbxassetid://10723435443",
	["lucide-mail-question"] = "rbxassetid://10723435515",
	["lucide-mail-search"] = "rbxassetid://10734884739",
	["lucide-mail-warning"] = "rbxassetid://10734885015",
	["lucide-mail-x"] = "rbxassetid://10734885247",
	["lucide-mails"] = "rbxassetid://10734885614",
	["lucide-map"] = "rbxassetid://10734886202",
	["lucide-map-pin"] = "rbxassetid://10734886004",
	["lucide-map-pin-off"] = "rbxassetid://10734885803",
	["lucide-maximize"] = "rbxassetid://10734886735",
	["lucide-maximize-2"] = "rbxassetid://10734886496",
	["lucide-medal"] = "rbxassetid://10734887072",
	["lucide-megaphone"] = "rbxassetid://10734887454",
	["lucide-megaphone-off"] = "rbxassetid://10734887311",
	["lucide-meh"] = "rbxassetid://10734887603",
	["lucide-menu"] = "rbxassetid://10734887784",
	["lucide-message-circle"] = "rbxassetid://10734888000",
	["lucide-message-square"] = "rbxassetid://10734888228",
	["lucide-mic"] = "rbxassetid://10734888864",
	["lucide-mic-2"] = "rbxassetid://10734888430",
	["lucide-mic-off"] = "rbxassetid://10734888646",
	["lucide-microscope"] = "rbxassetid://10734889106",
	["lucide-microwave"] = "rbxassetid://10734895076",
	["lucide-milestone"] = "rbxassetid://10734895310",
	["lucide-minimize"] = "rbxassetid://10734895698",
	["lucide-minimize-2"] = "rbxassetid://10734895530",
	["lucide-minus"] = "rbxassetid://10734896206",
	["lucide-minus-circle"] = "rbxassetid://10734895856",
	["lucide-minus-square"] = "rbxassetid://10734896029",
	["lucide-monitor"] = "rbxassetid://10734896881",
	["lucide-monitor-off"] = "rbxassetid://10734896360",
	["lucide-monitor-speaker"] = "rbxassetid://10734896512",
	["lucide-moon"] = "rbxassetid://10734897102",
	["lucide-more-horizontal"] = "rbxassetid://10734897250",
	["lucide-more-vertical"] = "rbxassetid://10734897387",
	["lucide-mountain"] = "rbxassetid://10734897956",
	["lucide-mountain-snow"] = "rbxassetid://10734897665",
	["lucide-mouse"] = "rbxassetid://10734898592",
	["lucide-mouse-pointer"] = "rbxassetid://10734898476",
	["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
	["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
	["lucide-move"] = "rbxassetid://10734900011",
	["lucide-move-3d"] = "rbxassetid://10734898756",
	["lucide-move-diagonal"] = "rbxassetid://10734899164",
	["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
	["lucide-move-horizontal"] = "rbxassetid://10734899414",
	["lucide-move-vertical"] = "rbxassetid://10734899821",
	["lucide-music"] = "rbxassetid://10734905958",
	["lucide-music-2"] = "rbxassetid://10734900215",
	["lucide-music-3"] = "rbxassetid://10734905665",
	["lucide-music-4"] = "rbxassetid://10734905823",
	["lucide-navigation"] = "rbxassetid://10734906744",
	["lucide-navigation-2"] = "rbxassetid://10734906332",
	["lucide-navigation-2-off"] = "rbxassetid://10734906144",
	["lucide-navigation-off"] = "rbxassetid://10734906580",
	["lucide-network"] = "rbxassetid://10734906975",
	["lucide-newspaper"] = "rbxassetid://10734907168",
	["lucide-octagon"] = "rbxassetid://10734907361",
	["lucide-option"] = "rbxassetid://10734907649",
	["lucide-outdent"] = "rbxassetid://10734907933",
	["lucide-package"] = "rbxassetid://10734909540",
	["lucide-package-2"] = "rbxassetid://10734908151",
	["lucide-package-check"] = "rbxassetid://10734908384",
	["lucide-package-minus"] = "rbxassetid://10734908626",
	["lucide-package-open"] = "rbxassetid://10734908793",
	["lucide-package-plus"] = "rbxassetid://10734909016",
	["lucide-package-search"] = "rbxassetid://10734909196",
	["lucide-package-x"] = "rbxassetid://10734909375",
	["lucide-paint-bucket"] = "rbxassetid://10734909847",
	["lucide-paintbrush"] = "rbxassetid://10734910187",
	["lucide-paintbrush-2"] = "rbxassetid://10734910030",
	["lucide-palette"] = "rbxassetid://10734910430",
	["lucide-palmtree"] = "rbxassetid://10734910680",
	["lucide-paperclip"] = "rbxassetid://10734910927",
	["lucide-party-popper"] = "rbxassetid://10734918735",
	["lucide-pause"] = "rbxassetid://10734919336",
	["lucide-pause-circle"] = "rbxassetid://10735024209",
	["lucide-pause-octagon"] = "rbxassetid://10734919143",
	["lucide-pen-tool"] = "rbxassetid://10734919503",
	["lucide-pencil"] = "rbxassetid://10734919691",
	["lucide-percent"] = "rbxassetid://10734919919",
	["lucide-person-standing"] = "rbxassetid://10734920149",
	["lucide-phone"] = "rbxassetid://10734921524",
	["lucide-phone-call"] = "rbxassetid://10734920305",
	["lucide-phone-forwarded"] = "rbxassetid://10734920508",
	["lucide-phone-incoming"] = "rbxassetid://10734920694",
	["lucide-phone-missed"] = "rbxassetid://10734920845",
	["lucide-phone-off"] = "rbxassetid://10734921077",
	["lucide-phone-outgoing"] = "rbxassetid://10734921288",
	["lucide-pie-chart"] = "rbxassetid://10734921727",
	["lucide-piggy-bank"] = "rbxassetid://10734921935",
	["lucide-pin"] = "rbxassetid://10734922324",
	["lucide-pin-off"] = "rbxassetid://10734922180",
	["lucide-pipette"] = "rbxassetid://10734922497",
	["lucide-pizza"] = "rbxassetid://10734922774",
	["lucide-plane"] = "rbxassetid://10734922971",
	["lucide-play"] = "rbxassetid://10734923549",
	["lucide-play-circle"] = "rbxassetid://10734923214",
	["lucide-plus"] = "rbxassetid://10734924532",
	["lucide-plus-circle"] = "rbxassetid://10734923868",
	["lucide-plus-square"] = "rbxassetid://10734924219",
	["lucide-podcast"] = "rbxassetid://10734929553",
	["lucide-pointer"] = "rbxassetid://10734929723",
	["lucide-pound-sterling"] = "rbxassetid://10734929981",
	["lucide-power"] = "rbxassetid://10734930466",
	["lucide-power-off"] = "rbxassetid://10734930257",
	["lucide-printer"] = "rbxassetid://10734930632",
	["lucide-puzzle"] = "rbxassetid://10734930886",
	["lucide-quote"] = "rbxassetid://10734931234",
	["lucide-radio"] = "rbxassetid://10734931596",
	["lucide-radio-receiver"] = "rbxassetid://10734931402",
	["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
	["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
	["lucide-recycle"] = "rbxassetid://10734932295",
	["lucide-redo"] = "rbxassetid://10734932822",
	["lucide-redo-2"] = "rbxassetid://10734932586",
	["lucide-refresh-ccw"] = "rbxassetid://10734933056",
	["lucide-refresh-cw"] = "rbxassetid://10734933222",
	["lucide-refrigerator"] = "rbxassetid://10734933465",
	["lucide-regex"] = "rbxassetid://10734933655",
	["lucide-repeat"] = "rbxassetid://10734933966",
	["lucide-repeat-1"] = "rbxassetid://10734933826",
	["lucide-reply"] = "rbxassetid://10734934252",
	["lucide-reply-all"] = "rbxassetid://10734934132",
	["lucide-rewind"] = "rbxassetid://10734934347",
	["lucide-rocket"] = "rbxassetid://10734934585",
	["lucide-rocking-chair"] = "rbxassetid://10734939942",
	["lucide-rotate-3d"] = "rbxassetid://10734940107",
	["lucide-rotate-ccw"] = "rbxassetid://10734940376",
	["lucide-rotate-cw"] = "rbxassetid://10734940654",
	["lucide-rss"] = "rbxassetid://10734940825",
	["lucide-ruler"] = "rbxassetid://10734941018",
	["lucide-russian-ruble"] = "rbxassetid://10734941199",
	["lucide-sailboat"] = "rbxassetid://10734941354",
	["lucide-save"] = "rbxassetid://10734941499",
	["lucide-scale"] = "rbxassetid://10734941912",
	["lucide-scale-3d"] = "rbxassetid://10734941739",
	["lucide-scaling"] = "rbxassetid://10734942072",
	["lucide-scan"] = "rbxassetid://10734942565",
	["lucide-scan-face"] = "rbxassetid://10734942198",
	["lucide-scan-line"] = "rbxassetid://10734942351",
	["lucide-scissors"] = "rbxassetid://10734942778",
	["lucide-screen-share"] = "rbxassetid://10734943193",
	["lucide-screen-share-off"] = "rbxassetid://10734942967",
	["lucide-scroll"] = "rbxassetid://10734943448",
	["lucide-search"] = "rbxassetid://10734943674",
	["lucide-send"] = "rbxassetid://10734943902",
	["lucide-separator-horizontal"] = "rbxassetid://10734944115",
	["lucide-separator-vertical"] = "rbxassetid://10734944326",
	["lucide-server"] = "rbxassetid://10734949856",
	["lucide-server-cog"] = "rbxassetid://10734944444",
	["lucide-server-crash"] = "rbxassetid://10734944554",
	["lucide-server-off"] = "rbxassetid://10734944668",
	["lucide-settings"] = "rbxassetid://10734950309",
	["lucide-settings-2"] = "rbxassetid://10734950020",
	["lucide-share"] = "rbxassetid://10734950813",
	["lucide-share-2"] = "rbxassetid://10734950553",
	["lucide-sheet"] = "rbxassetid://10734951038",
	["lucide-shield"] = "rbxassetid://10734951847",
	["lucide-shield-alert"] = "rbxassetid://10734951173",
	["lucide-shield-check"] = "rbxassetid://10734951367",
	["lucide-shield-close"] = "rbxassetid://10734951535",
	["lucide-shield-off"] = "rbxassetid://10734951684",
	["lucide-shirt"] = "rbxassetid://10734952036",
	["lucide-shopping-bag"] = "rbxassetid://10734952273",
	["lucide-shopping-cart"] = "rbxassetid://10734952479",
	["lucide-shovel"] = "rbxassetid://10734952773",
	["lucide-shower-head"] = "rbxassetid://10734952942",
	["lucide-shrink"] = "rbxassetid://10734953073",
	["lucide-shrub"] = "rbxassetid://10734953241",
	["lucide-shuffle"] = "rbxassetid://10734953451",
	["lucide-sidebar"] = "rbxassetid://10734954301",
	["lucide-sidebar-close"] = "rbxassetid://10734953715",
	["lucide-sidebar-open"] = "rbxassetid://10734954000",
	["lucide-sigma"] = "rbxassetid://10734954538",
	["lucide-signal"] = "rbxassetid://10734961133",
	["lucide-signal-high"] = "rbxassetid://10734954807",
	["lucide-signal-low"] = "rbxassetid://10734955080",
	["lucide-signal-medium"] = "rbxassetid://10734955336",
	["lucide-signal-zero"] = "rbxassetid://10734960878",
	["lucide-siren"] = "rbxassetid://10734961284",
	["lucide-skip-back"] = "rbxassetid://10734961526",
	["lucide-skip-forward"] = "rbxassetid://10734961809",
	["lucide-skull"] = "rbxassetid://10734962068",
	["lucide-slack"] = "rbxassetid://10734962339",
	["lucide-slash"] = "rbxassetid://10734962600",
	["lucide-slice"] = "rbxassetid://10734963024",
	["lucide-sliders"] = "rbxassetid://10734963400",
	["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
	["lucide-smartphone"] = "rbxassetid://10734963940",
	["lucide-smartphone-charging"] = "rbxassetid://10734963671",
	["lucide-smile"] = "rbxassetid://10734964441",
	["lucide-smile-plus"] = "rbxassetid://10734964188",
	["lucide-snowflake"] = "rbxassetid://10734964600",
	["lucide-sofa"] = "rbxassetid://10734964852",
	["lucide-sort-asc"] = "rbxassetid://10734965115",
	["lucide-sort-desc"] = "rbxassetid://10734965287",
	["lucide-speaker"] = "rbxassetid://10734965419",
	["lucide-sprout"] = "rbxassetid://10734965572",
	["lucide-square"] = "rbxassetid://10734965702",
	["lucide-star"] = "rbxassetid://10734966248",
	["lucide-star-half"] = "rbxassetid://10734965897",
	["lucide-star-off"] = "rbxassetid://10734966097",
	["lucide-stethoscope"] = "rbxassetid://10734966384",
	["lucide-sticker"] = "rbxassetid://10734972234",
	["lucide-sticky-note"] = "rbxassetid://10734972463",
	["lucide-stop-circle"] = "rbxassetid://10734972621",
	["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
	["lucide-stretch-vertical"] = "rbxassetid://10734973130",
	["lucide-strikethrough"] = "rbxassetid://10734973290",
	["lucide-subscript"] = "rbxassetid://10734973457",
	["lucide-sun"] = "rbxassetid://10734974297",
	["lucide-sun-dim"] = "rbxassetid://10734973645",
	["lucide-sun-medium"] = "rbxassetid://10734973778",
	["lucide-sun-moon"] = "rbxassetid://10734973999",
	["lucide-sun-snow"] = "rbxassetid://10734974130",
	["lucide-sunrise"] = "rbxassetid://10734974522",
	["lucide-sunset"] = "rbxassetid://10734974689",
	["lucide-superscript"] = "rbxassetid://10734974850",
	["lucide-swiss-franc"] = "rbxassetid://10734975024",
	["lucide-switch-camera"] = "rbxassetid://10734975214",
	["lucide-sword"] = "rbxassetid://10734975486",
	["lucide-swords"] = "rbxassetid://10734975692",
	["lucide-syringe"] = "rbxassetid://10734975932",
	["lucide-table"] = "rbxassetid://10734976230",
	["lucide-table-2"] = "rbxassetid://10734976097",
	["lucide-tablet"] = "rbxassetid://10734976394",
	["lucide-tag"] = "rbxassetid://10734976528",
	["lucide-tags"] = "rbxassetid://10734976739",
	["lucide-target"] = "rbxassetid://10734977012",
	["lucide-tent"] = "rbxassetid://10734981750",
	["lucide-terminal"] = "rbxassetid://10734982144",
	["lucide-terminal-square"] = "rbxassetid://10734981995",
	["lucide-text-cursor"] = "rbxassetid://10734982395",
	["lucide-text-cursor-input"] = "rbxassetid://10734982297",
	["lucide-thermometer"] = "rbxassetid://10734983134",
	["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
	["lucide-thermometer-sun"] = "rbxassetid://10734982771",
	["lucide-thumbs-down"] = "rbxassetid://10734983359",
	["lucide-thumbs-up"] = "rbxassetid://10734983629",
	["lucide-ticket"] = "rbxassetid://10734983868",
	["lucide-timer"] = "rbxassetid://10734984606",
	["lucide-timer-off"] = "rbxassetid://10734984138",
	["lucide-timer-reset"] = "rbxassetid://10734984355",
	["lucide-toggle-left"] = "rbxassetid://10734984834",
	["lucide-toggle-right"] = "rbxassetid://10734985040",
	["lucide-tornado"] = "rbxassetid://10734985247",
	["lucide-toy-brick"] = "rbxassetid://10747361919",
	["lucide-train"] = "rbxassetid://10747362105",
	["lucide-trash"] = "rbxassetid://10747362393",
	["lucide-trash-2"] = "rbxassetid://10747362241",
	["lucide-tree-deciduous"] = "rbxassetid://10747362534",
	["lucide-tree-pine"] = "rbxassetid://10747362748",
	["lucide-trees"] = "rbxassetid://10747363016",
	["lucide-trending-down"] = "rbxassetid://10747363205",
	["lucide-trending-up"] = "rbxassetid://10747363465",
	["lucide-triangle"] = "rbxassetid://10747363621",
	["lucide-trophy"] = "rbxassetid://10747363809",
	["lucide-truck"] = "rbxassetid://10747364031",
	["lucide-tv"] = "rbxassetid://10747364593",
	["lucide-tv-2"] = "rbxassetid://10747364302",
	["lucide-type"] = "rbxassetid://10747364761",
	["lucide-umbrella"] = "rbxassetid://10747364971",
	["lucide-underline"] = "rbxassetid://10747365191",
	["lucide-undo"] = "rbxassetid://10747365484",
	["lucide-undo-2"] = "rbxassetid://10747365359",
	["lucide-unlink"] = "rbxassetid://10747365771",
	["lucide-unlink-2"] = "rbxassetid://10747397871",
	["lucide-unlock"] = "rbxassetid://10747366027",
	["lucide-upload"] = "rbxassetid://10747366434",
	["lucide-upload-cloud"] = "rbxassetid://10747366266",
	["lucide-usb"] = "rbxassetid://10747366606",
	["lucide-user"] = "rbxassetid://10747373176",
	["lucide-user-check"] = "rbxassetid://10747371901",
	["lucide-user-cog"] = "rbxassetid://10747372167",
	["lucide-user-minus"] = "rbxassetid://10747372346",
	["lucide-user-plus"] = "rbxassetid://10747372702",
	["lucide-user-x"] = "rbxassetid://10747372992",
	["lucide-users"] = "rbxassetid://10747373426",
	["lucide-utensils"] = "rbxassetid://10747373821",
	["lucide-utensils-crossed"] = "rbxassetid://10747373629",
	["lucide-venetian-mask"] = "rbxassetid://10747374003",
	["lucide-verified"] = "rbxassetid://10747374131",
	["lucide-vibrate"] = "rbxassetid://10747374489",
	["lucide-vibrate-off"] = "rbxassetid://10747374269",
	["lucide-video"] = "rbxassetid://10747374938",
	["lucide-video-off"] = "rbxassetid://10747374721",
	["lucide-view"] = "rbxassetid://10747375132",
	["lucide-voicemail"] = "rbxassetid://10747375281",
	["lucide-volume"] = "rbxassetid://10747376008",
	["lucide-volume-1"] = "rbxassetid://10747375450",
	["lucide-volume-2"] = "rbxassetid://10747375679",
	["lucide-volume-x"] = "rbxassetid://10747375880",
	["lucide-wallet"] = "rbxassetid://10747376205",
	["lucide-wand"] = "rbxassetid://10747376565",
	["lucide-wand-2"] = "rbxassetid://10747376349",
	["lucide-watch"] = "rbxassetid://10747376722",
	["lucide-waves"] = "rbxassetid://10747376931",
	["lucide-webcam"] = "rbxassetid://10747381992",
	["lucide-wifi"] = "rbxassetid://10747382504",
	["lucide-wifi-off"] = "rbxassetid://10747382268",
	["lucide-wind"] = "rbxassetid://10747382750",
	["lucide-wrap-text"] = "rbxassetid://10747383065",
	["lucide-wrench"] = "rbxassetid://10747383470",
	["lucide-x"] = "rbxassetid://10747384394",
	["lucide-x-circle"] = "rbxassetid://10747383819",
	["lucide-x-octagon"] = "rbxassetid://10747384037",
	["lucide-x-square"] = "rbxassetid://10747384217",
	["lucide-zoom-in"] = "rbxassetid://10747384552",
	["lucide-zoom-out"] = "rbxassetid://10747384679",
}

Compkiller.FontAwesome = {
	a = "rbxassetid://74244459944328",
	["accessible-icon"] = "rbxassetid://135242143909610",
	accusoft = "rbxassetid://94057545767519",
	["address-book"] = "rbxassetid://129578640498728",
	["address-card"] = "rbxassetid://102106715141928",
	["align-center"] = "rbxassetid://84408132800466",
	["align-justify"] = "rbxassetid://125569339749500",
	["align-left"] = "rbxassetid://110008004178539",
	["align-right"] = "rbxassetid://79774893981710",
	alipay = "rbxassetid://134274199490629",
	anchor = "rbxassetid://94979524088900",
	["anchor-circle-check"] = "rbxassetid://91871463373335",
	["anchor-circle-exclamation"] = "rbxassetid://72303311082053",
	["anchor-circle-xmark"] = "rbxassetid://106917001300524",
	["anchor-lock"] = "rbxassetid://109198662645391",
	android = "rbxassetid://93605821179752",
	["angle-down"] = "rbxassetid://122395101934469",
	["angle-left"] = "rbxassetid://132632410309959",
	["angle-right"] = "rbxassetid://105971664068240",
	["angles-down"] = "rbxassetid://96703500127872",
	["angles-left"] = "rbxassetid://70595546989447",
	["angles-right"] = "rbxassetid://131176182882747",
	["angles-up"] = "rbxassetid://96847020381396",
	["angle-up"] = "rbxassetid://136517226470297",
	["arrow-down"] = "rbxassetid://100174052036797",
	["arrow-left"] = "rbxassetid://133922718486450",
	["arrow-pointer"] = "rbxassetid://128639550333559",
	["arrow-right"] = "rbxassetid://105166519175969",
	["arrow-right-arrow-left"] = "rbxassetid://87405428139040",
	["arrow-right-from-bracket"] = "rbxassetid://111722018253482",
	["arrow-right-to-bracket"] = "rbxassetid://79400903745367",
	["arrow-rotate-left"] = "rbxassetid://127876635051023",
	["arrow-rotate-right"] = "rbxassetid://82773599534347",
	["arrows-left-right"] = "rbxassetid://85625938291926",
	["arrows-rotate"] = "rbxassetid://109882153776270",
	["arrows-up-down"] = "rbxassetid://88240470530518",
	["arrows-up-down-left-right"] = "rbxassetid://136830364721572",
	["arrow-trend-down"] = "rbxassetid://138593805214121",
	["arrow-trend-up"] = "rbxassetid://121301107868410",
	["arrow-up"] = "rbxassetid://116473498857626",
	["arrow-up-from-bracket"] = "rbxassetid://77716847027695",
	["arrow-up-right-from-square"] = "rbxassetid://101883941536459",
	at = "rbxassetid://116468402170315",
	atom = "rbxassetid://136905279132440",
	["audio-description"] = "rbxassetid://137490376195308",
	award = "rbxassetid://134322732056464",
	backward = "rbxassetid://115437448962693",
	["backward-fast"] = "rbxassetid://133478473989228",
	["backward-step"] = "rbxassetid://118301206125870",
	ban = "rbxassetid://89004310664420",
	bandage = "rbxassetid://109104902535966",
	bars = "rbxassetid://127661324755454",
	["bars-progress"] = "rbxassetid://77774174241071",
	["bars-staggered"] = "rbxassetid://97337529919486",
	baseball = "rbxassetid://87677782809968",
	basketball = "rbxassetid://71403045563776",
	["basket-shopping"] = "rbxassetid://129578273645224",
	["battery-empty"] = "rbxassetid://99777750808099",
	["battery-full"] = "rbxassetid://93999278270214",
	["battery-half"] = "rbxassetid://87762099115036",
	["battery-quarter"] = "rbxassetid://96680551535938",
	["battery-three-quarters"] = "rbxassetid://130840615974067",
	bell = "rbxassetid://109971903438934",
	["bell-slash"] = "rbxassetid://101758939103378",
	bilibili = "rbxassetid://85834752961243",
	biohazard = "rbxassetid://102610067899783",
	bitcoin = "rbxassetid://131632152157382",
	["bitcoin-sign"] = "rbxassetid://127809070259506",
	["bluetooth-b"] = "rbxassetid://96522278309021",
	bluetooth = "rbxassetid://113081372628241",
	bolt = "rbxassetid://89858717966393",
	bomb = "rbxassetid://113184250292244",
	book = "rbxassetid://134006112957521",
	["book-open"] = "rbxassetid://109774137257967",
	bug = "rbxassetid://105314179657552",
	["bug-slash"] = "rbxassetid://133973969610093",
	broom = "rbxassetid://95267009545395",
	bullhorn = "rbxassetid://87251830910561",
	["bullseye"] = "rbxassetid://83080500555400",
	bus = "rbxassetid://126579638968493",
	calculator = "rbxassetid://119527046782470",
	camera = "rbxassetid://133029797251962",
	["cc-amazon-pay"] = "rbxassetid://108859760370504",
	["cc-amex"] = "rbxassetid://138233598058785",
	["cc-apple-pay"] = "rbxassetid://133747941882534",
	["cc-diners-club"] = "rbxassetid://99626539664553",
	["cc-mastercard"] = "rbxassetid://118541621561504",
	["cc-visa"] = "rbxassetid://120055576031063",
	["cc-paypal"] = "rbxassetid://87250418163030",
	check = "rbxassetid://129443092324752",
	["chevron-down"] = "rbxassetid://109535175596957",
	["chevron-left"] = "rbxassetid://129113930144228",
	["chevron-right"] = "rbxassetid://105723602996553",
	["chevron-up"] = "rbxassetid://117264500851637",
	chromecast = "rbxassetid://71543589030583",
	circle = "rbxassetid://131274957777266",
	["circle-check"] = "rbxassetid://98678528147000",
	["circle-info"] = "rbxassetid://97519285421665",
	clipboard = "rbxassetid://111512950362265",
	["clipboard-check"] = "rbxassetid://118535733506457",
	clock = "rbxassetid://98767608471295",
	code = "rbxassetid://91882036126433",
	["computer-mouse"] = "rbxassetid://114752565381440",
	cookie = "rbxassetid://101854685117513",
	copy = "rbxassetid://76996819137437",
	copyright = "rbxassetid://131736117717053",
	["credit-card"] = "rbxassetid://85213342061383",
	["crosshairs"] = "rbxassetid://133441774847498",
	database = "rbxassetid://109882554524389",
	discord = "rbxassetid://75871011309830",
	display = "rbxassetid://101851152220134",
	download = "rbxassetid://122321311031549",
	["earth-africa"] = "rbxassetid://107029199584204",
	["earth-americas"] = "rbxassetid://105574352653407",
	["earth-asia"] = "rbxassetid://138155660327900",
	["earth-europe"] = "rbxassetid://134638370907021",
	["earth-oceania"] = "rbxassetid://121780690380624",
	envelope = "rbxassetid://136184483524922",
	["envelope-open"] = "rbxassetid://132492127839357",
	envira = "rbxassetid://75781570526788",
	equals = "rbxassetid://134271902308970",
	eraser = "rbxassetid://128970640154301",
	ethereum = "rbxassetid://103421769879532",
	exclamation = "rbxassetid://125718656366676",
	eye = "rbxassetid://95235861336970",
	feather = "rbxassetid://135995843954302",
	fingerprint = "rbxassetid://125379360015007",
	fire = "rbxassetid://122498238725085",
	["floppy-disk"] = "rbxassetid://101374426361499",
	folder = "rbxassetid://131374292202389",
	["folder-open"] = "rbxassetid://78238714442180",
	forward = "rbxassetid://107937467448020",
	["forward-fast"] = "rbxassetid://83735840669276",
	["forward-step"] = "rbxassetid://104040171143566",
	gear = "rbxassetid://137945854328407",
	gift = "rbxassetid://129718366414314",
	git = "rbxassetid://117711060446092",
	github = "rbxassetid://123783733365919",
	globe = "rbxassetid://102861769355196",
	["hand-holding-hand"] = "rbxassetid://120797412134954",
	headphones = "rbxassetid://86076153665072",
	headset = "rbxassetid://108070801288944",
	["headphones-simple"] = "rbxassetid://97516570978183",
	house = "rbxassetid://86540166012974",
	["house-chimney"] = "rbxassetid://90066192203346",
	image = "rbxassetid://107205506080751",
	infinity = "rbxassetid://129024756905166",
	info = "rbxassetid://113157514619684",
	keyboard = "rbxassetid://97417417526948",
	list = "rbxassetid://87155993544457",
	["location-arrow"] = "rbxassetid://72621673664457",
	["location-crosshairs"] = "rbxassetid://93887450723164",
	lock = "rbxassetid://80031239225283",
	palette = "rbxassetid://81372281623830",
	paste = "rbxassetid://88846256867074",
	paw = "rbxassetid://80005916079930",
	pen = "rbxassetid://97404859124912",
	pencil = "rbxassetid://76590960968733",
	["pen-nib"] = "rbxassetid://91232219924341",
	["pen-ruler"] = "rbxassetid://138407458813207",
	phone = "rbxassetid://72814141651992",
	plane = "rbxassetid://136248807279679",
	plus = "rbxassetid://133137619535544",
	["right-left"] = "rbxassetid://91273051324368",
	["right-to-bracket"] = "rbxassetid://137132451900886",
	rotate = "rbxassetid://95883878890200",
	["rotate-right"] = "rbxassetid://93357988077552",
	["rotate-left"] = "rbxassetid://96753646113822",
	shield = "rbxassetid://73441026473893",
	["shield-halved"] = "rbxassetid://114554606211174",
	user = "rbxassetid://98376828270066",
	unlock = "rbxassetid://99060354229117",
	trash = "rbxassetid://82859108629080",
	["trash-can"] = "rbxassetid://81463703129214",
	skull = "rbxassetid://99276754296574",
	robot = "rbxassetid://134497060038109",
	tag = "rbxassetid://129024358125754",
	thumbtack = "rbxassetid://119847869089109",
	["thumbs-up"] = "rbxassetid://74340984021785",
	["thumbs-down"] = "rbxassetid://86090492737223",
	["user-gear"] = "rbxassetid://137604201056497",
	video = "rbxassetid://112274059143251",
	virus = "rbxassetid://91843339206686",
	volleyball = "rbxassetid://73870192536894",
	["magnifying-glass"] = "rbxassetid://74387839235930",
}

function Compkiller:OptimizeMode(v) Compkiller.PerformanceMode = v end

function Compkiller:GetRuntimeStats()
	local Result: any = table.clone(Compkiller.RuntimeStats)
	Result.Windows = #Compkiller.Windows
	Result.Flags = 0
	Result.WindowsNil = 0
	Result.ThemeReferences = 0
	Result.TrackedConnections = 0
	Result.TrackedSignals = 0
	Result.TrackedTasks = 0
	Result.IdentityProbeCount = _SharedRuntime.IdentityProbeCount or 0
	Result.IdentityCalibrationAttempts = _SharedRuntime.IdentityCalibrationAttempts or 0
	Result.IdentityCalibrationState = _SharedRuntime.CalibrationState or "idle"
	Result.CachedUIIdentity = _SharedRuntime.UIIdentity
	Result.GlobalSignalHookEnabled = _SharedRuntime.SignalHookEnabled == true
	Result.WrappedCallbacksCreated = _SharedRuntime.WrappedCallbacksCreated or 0
	Result.ActiveWrappedCallbacks = 0

	for _ in next, _WrappedCallbacks do
		Result.ActiveWrappedCallbacks += 1
	end

	for _ in next, Compkiller.Flags do
		Result.Flags += 1
	end
	for _ in next, Compkiller.WindowsNil do
		Result.WindowsNil += 1
	end
	for _, Registry in next, Compkiller.Elements do
		Result.ThemeReferences += #Registry
	end
	for _, WindowArgs in next, Compkiller.WindowArgsByRoot do
		Result.TrackedConnections += WindowArgs.Connections and #WindowArgs.Connections or 0
		Result.TrackedSignals += WindowArgs.Signals and #WindowArgs.Signals or 0
		if WindowArgs.THREADS then
			for _, Item in next, WindowArgs.THREADS do
				if type(Item) == "thread" then
					Result.TrackedTasks += 1
				end
			end
		end
		if WindowArgs.LOOP_THREAD then
			Result.TrackedTasks += 1
		end
	end

	return Result
end

function Compkiller:Unload()
	local PendingWindows = {}
	local AddedWindows = {}

	for _, WindowRoot in next, Compkiller.Windows do
		if WindowRoot and not AddedWindows[WindowRoot] then
			AddedWindows[WindowRoot] = true
			table.insert(PendingWindows, WindowRoot)
		end
	end
	for WindowRoot in next, Compkiller.WindowArgsByRoot do
		if WindowRoot and not AddedWindows[WindowRoot] then
			AddedWindows[WindowRoot] = true
			table.insert(PendingWindows, WindowRoot)
		end
	end

	for _, WindowRoot in next, PendingWindows do
		local WindowArgs = Compkiller.WindowArgsByRoot[WindowRoot]
		if WindowArgs and WindowArgs.Destroy then
			WindowArgs:Destroy()
		else
			Compkiller:_RemoveThemeTree(WindowRoot)
			WindowRoot:Destroy()
		end
	end

	for Element in next, Compkiller.WindowsNil do
		Compkiller:_RemoveThemeTree(Element)
		Element:Destroy()
		Compkiller.WindowsNil[Element] = nil
	end

	for _, Registry in next, Compkiller.Elements do
		table.clear(Registry)
	end
	table.clear(Compkiller.DragBlacklist)
	table.clear(Compkiller.Flags)
	table.clear(Compkiller.FlagOwners)
	table.clear(Compkiller.Windows)
	for WindowRoot in next, Compkiller.WindowArgsByRoot do
		Compkiller.WindowArgsByRoot[WindowRoot] = nil
	end

	local KeybindCache = (Compkiller :: any).__KEYBINDS_CACHE
	if type(KeybindCache) == "table" then table.clear(KeybindCache) end
	if _SharedRuntime.WrapCallback == _WrapCallback then _SharedRuntime.WrapCallback = nil end
	_DisconnectDragRelease()

	return true
end

function Compkiller:IsStudio() return RunService:IsStudio() end

function Compkiller:CustomIconHighlight() Compkiller.CustomHighlightMode = true end

function Compkiller:_SetNilP(Ins: Instance, Parent: Instance?)
	Compkiller.WindowsNil = Compkiller.WindowsNil or {}
	Compkiller.NilFolder = Compkiller.NilFolder or Instance.new("Folder")

	if not Compkiller.WindowsNil[Ins] then
		local win = Compkiller:_GetWindowFromElement(Ins)

		Compkiller.WindowsNil[Ins] = win
	end

	Ins.Parent = Parent or Compkiller.NilFolder
end

function Compkiller:SetAllText(flags: { [string]: string })
	if not flags then
		for i, v in next, Compkiller.Flags do
			if v.SetText then v:SetText(nil) end
		end

		return
	end

	flags = flags or {}

	for i, v in next, flags do
		if Compkiller.Flags[i] and Compkiller.Flags[i].SetText then Compkiller.Flags[i]:SetText(v) end
	end
end

function Compkiller:_GetIcon(name: string, font_aws): string
	do
		local Override = Compkiller.AssetOverride

		if type(Override) == "table" then
			local Hit = Override[tostring(name)] or Override["lucide-" .. tostring(name)]

			if Hit then return Hit end
		end
	end

	if Compkiller.SecureMode then
		local AssetId

		if font_aws then
			AssetId = Compkiller.FontAwesome[name] or name
		else
			AssetId = Compkiller.Lucide["lucide-" .. tostring(name)]
				or Compkiller.Lucide[name]
				or Compkiller.Lucide[tostring(name)]
				or Compkiller.FontAwesome[name]
				or name
		end

		if AssetId and AssetId ~= nil then
			local asset = Compkiller:CacheImage(AssetId)

			return asset
		end

		return ""
	end

	if font_aws then return Compkiller.FontAwesome[name] or name end

	return Compkiller.Lucide["lucide-" .. tostring(name)]
		or Compkiller.Lucide[name]
		or Compkiller.Lucide[tostring(name)]
		or Compkiller.FontAwesome[name]
		or name
end
local cca = 0
function Compkiller:_RandomString(): string
	cca = cca + 1
	if cca == find then
		warn("計數器到 34")
		if findstop then warn(debug.traceback()) end
	end
	return "CK=" .. cca
end

function Compkiller:_IsMouseOverFrame(Frame: GuiObject?): boolean
	if not Frame then return false end

	local _prevId = _LowerIdentity()
	local AbsPos: Vector2, AbsSize: Vector2 = Frame.AbsolutePosition, Frame.AbsoluteSize
	_RestoreIdentity(_prevId)

	if
		Mouse.X >= AbsPos.X
		and Mouse.X <= AbsPos.X + AbsSize.X
		and Mouse.Y >= AbsPos.Y
		and Mouse.Y <= AbsPos.Y + AbsSize.Y
	then
		return true
	end
	return false
end

function Compkiller:_Rounding(num: number, numDecimalPlaces: number): number
	local mult: number = 10 ^ (numDecimalPlaces or 0)
	return math.floor(num * mult + 0.5) / mult
end

function Compkiller:_Animation(Self: Instance, Info: TweenInfo, Property: { [string]: any })
	local _prevId = _LowerIdentity()
	local Tween = TweenService:Create(Self, Info or TweenInfo.new(0.25), Property)

	Tween:Play()
	_RestoreIdentity(_prevId)

	return Tween
end

function Compkiller:_Input(Frame: Frame, Callback: (() -> ())?): TextButton
	local Button = Instance.new("TextButton", Frame)

	Button.ZIndex = Frame.ZIndex + 10
	Button.Size = UDim2.fromScale(1, 1)
	Button.BackgroundTransparency = 1
	Button.TextTransparency = 1

	if Callback then _SafeConnect(Button.MouseButton1Click, Callback) end

	return Button
end

function Compkiller:GetCalculatePosition(
	planePos: number,
	planeNormal: number,
	rayOrigin: number,
	rayDirection: number
): number
	local n = planeNormal
	local d = rayDirection
	local v = rayOrigin - planePos

	local num = (n.x * v.x) + (n.y * v.y) + (n.z * v.z)
	local den = (n.x * d.x) + (n.y * d.y) + (n.z * d.z)
	local a = -num / den

	return rayOrigin + (a * rayDirection)
end

function Compkiller:_Blur(element: Frame, WindowRemote): RBXScriptSignal
	return _SafeConnect(game.Changed, function() end)
end

function Compkiller:_AddDragBlacklist(Frame: Frame, Condition)
	local SET_BLACKLIST = function(value)
		local index = table.find(Compkiller.DragBlacklist, Frame)

		if value and not Compkiller.IS_DRAG_MOVE then
			if not index then table.insert(Compkiller.DragBlacklist, Frame) end
		else
			if index then table.remove(Compkiller.DragBlacklist, index) end
		end
	end

	_SafeConnect(Frame.InputBegan, function(input)
		local pos = input.Position
		local _prevId = _LowerIdentity()
		local AbsPos = Frame.AbsolutePosition
		local AbsSize = Frame.AbsoluteSize
		_RestoreIdentity(_prevId)
		if
			pos.X >= AbsPos.X
			and pos.X <= AbsPos.X + AbsSize.X
			and pos.Y >= AbsPos.Y
			and pos.Y <= AbsPos.Y + AbsSize.Y
		then
			if not Condition or Condition() then SET_BLACKLIST(true) end
		end
	end)

	_SafeConnect(Frame.InputEnded, function(input) SET_BLACKLIST(false) end)

	if not _DragReleaseConnection then
		_DragReleaseConnection = _SafeConnect(UserInputService.InputEnded, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.MouseButton2
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				table.clear(Compkiller.DragBlacklist)
			end
		end)
	end
end

function Compkiller:_GetWindowFromElement(Element)
	if Compkiller.WindowsNil[Element] then return Compkiller.WindowsNil[Element] end

	for i, v: ScreenGui in next, Compkiller.Windows do
		if v and Element:IsDescendantOf(v) then return v end
	end

	for Frame, Window in next, Compkiller.WindowsNil do
		if Element:IsDescendantOf(Frame) or Frame == Element then return Window end
	end
	return nil
end

function Compkiller.__SIGNAL(default)
	local Bindable = Instance.new("BindableEvent")

	Bindable.Name = string.sub(tostring({}), 7)

	Bindable:SetAttribute("Value", default)

	local Binds: any = {
		__signals = {},
	}

	function Binds:Connect(event)
		local wrapped = _WrapCallback(event)

		wrapped(Bindable:GetAttribute("Value"))

		local signal = Bindable.Event:Connect(wrapped)

		table.insert(Binds.__signals, signal)

		return signal
	end

	function Binds:Disconnect(signal)
		local index = table.find(Binds.__signals, signal)
		if index then table.remove(Binds.__signals, index) end

		if signal then signal:Disconnect() end
	end

	function Binds:Destroy()
		if Binds.Destroyed then return end
		Binds.Destroyed = true
		for _, signal in next, Binds.__signals do
			signal:Disconnect()
		end
		table.clear(Binds.__signals)
		Bindable:Destroy()
	end

	function Binds:Fire(value)
		local IsSame = Bindable:GetAttribute("Value") == value

		Bindable:SetAttribute("Value", value)

		if not IsSame then Bindable:Fire(value) end
	end

	function Binds:GetValue() return Bindable:GetAttribute("Value") end

	return Binds
end

function Compkiller:_Hover(Frame: GuiObject, OnHover: () -> any?, Release: () -> any?)
	_SafeConnect(Frame.MouseEnter, OnHover)

	_SafeConnect(Frame.MouseLeave, Release)
end

function Compkiller.__CONFIG(config, default)
	config = config or {}

	for i, v in next, default do
		if config[i] == nil then config[i] = v end
	end

	return config
end

function Compkiller:Drag(InputFrame: Frame, MoveFrame: Frame, Speed: number)
	local dragToggle: boolean = false
	local dragStart: Vector3 = nil
	local startPos: UDim2 = nil

	local updateInput = function(input)
		local delta = input.Position - dragStart
		local position =
			UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)

		MoveFrame.Position = position
	end

	_SafeConnect(InputFrame.InputBegan, function(input)
		if
			(input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch)
			and #Compkiller.DragBlacklist <= 0
			and not Compkiller.DragLocked
		then
			dragToggle = true
			dragStart = input.Position
			startPos = MoveFrame.Position
			_SafeConnect(input.Changed, function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false
					Compkiller.IS_DRAG_MOVE = false
				end
			end)
		end

		if not Compkiller.IsDrage and dragToggle then Compkiller.LastDrag = tick() end

		Compkiller.IaDrag = dragToggle
	end)

	local InputChangedConnection = _SafeConnect(UserInputService.InputChanged, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch and #Compkiller.DragBlacklist <= 0
		then
			if dragToggle and not Compkiller.DragLocked then
				Compkiller.IS_DRAG_MOVE = true
				updateInput(input)
			elseif dragToggle and Compkiller.DragLocked then
				dragToggle = false
				Compkiller.IS_DRAG_MOVE = false
			else
				Compkiller.IS_DRAG_MOVE = false
			end
		else
			if #Compkiller.DragBlacklist > 0 then
				dragToggle = false
				Compkiller.IS_DRAG_MOVE = false
			end
		end

		Compkiller.IaDrag = dragToggle
	end)

	return Compkiller:_TrackConnection(InputFrame, InputChangedConnection)
end

function Compkiller:_TrackConnection(Element: Instance, Connection)
	local WindowRoot = Compkiller:_GetWindowFromElement(Element)
	local WindowArgs = WindowRoot and Compkiller.WindowArgsByRoot[WindowRoot]
	if WindowArgs and WindowArgs.Connections then table.insert(WindowArgs.Connections, Connection) end
	return Connection
end

function Compkiller:_TrackSignal(Element: Instance, Signal)
	local WindowRoot = Compkiller:_GetWindowFromElement(Element)
	local WindowArgs = WindowRoot and Compkiller.WindowArgsByRoot[WindowRoot]
	if WindowArgs and WindowArgs.Signals then table.insert(WindowArgs.Signals, Signal) end
	return Signal
end

function Compkiller:_RegisterFlag(Flag: string, Args, Element: Instance)
	Compkiller.Flags[Flag] = Args
	Compkiller.FlagOwners[Flag] = Compkiller:_GetWindowFromElement(Element)
	return Args
end

function Compkiller:_IsMobile()
	return useSmallUI
end

function Compkiller:_UseSmallUI() return useSmallUI end

function Compkiller:_RefreshUISize()
	local camera = workspace.CurrentCamera
	local screenSize = camera.ViewportSize
	local platform = UserInputService:GetPlatform()

	local isMobilePlatform = (platform == Enum.Platform.Android or platform == Enum.Platform.IOS)
	useSmallUI = isMobilePlatform and screenSize.X < 900

	return useSmallUI
end

function Compkiller:_AddLinkValue(Name, Default, GlobalBlock, LinkValues, rep, Signal, ToggleColor, ToggleColor_close)
	if Name == "Toggle" then
		local Toggle = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local ToggleValue = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")

		Toggle.Name = Compkiller:_RandomString()
		Toggle.Parent = LinkValues
		Toggle.BackgroundColor3 = Compkiller.Colors.DropColor
		Toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Toggle.BorderSizePixel = 0
		Toggle.Size = UDim2.new(0, 34, 0, 18)
		Toggle.ZIndex = GlobalBlock.ZIndex + 1
		Toggle.LayoutOrder = -#LinkValues:GetChildren()

		table.insert(Compkiller.Elements.DropColor, {
			Element = Toggle,
			Property = "BackgroundColor3",
		})

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = Toggle

		UIStroke.Color = Compkiller.Colors.HighStrokeColor
		UIStroke.Parent = Toggle

		table.insert(Compkiller.Elements.HighStrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		ToggleValue.Name = Compkiller:_RandomString()
		ToggleValue.Parent = Toggle
		ToggleValue.AnchorPoint = Vector2.new(0.5, 0.5)
		ToggleValue.BackgroundColor3 = Compkiller.Colors.SwitchColor
		ToggleValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ToggleValue.BorderSizePixel = 0
		ToggleValue.Position = UDim2.new(0.25, 0, 0.5, 0)
		ToggleValue.Size = UDim2.new(0.550000012, 0, 0.550000012, 0)
		ToggleValue.SizeConstraint = Enum.SizeConstraint.RelativeYY
		ToggleValue.ZIndex = GlobalBlock.ZIndex + 2

		UICorner_2.CornerRadius = UDim.new(1, 0)
		UICorner_2.Parent = ToggleValue

		local ToggleElement = function(bool, noChange)
			if not noChange then Default = bool end

			if bool then
				Toggle:SetAttribute("Enabled", true)

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					Position = UDim2.new(0.75, 0, 0.5, 0),
				})

				local pill = ToggleColor or Compkiller.Colors.Toggle

				Compkiller:_Animation(Toggle, rep.Tween, {
					BackgroundColor3 = pill,
				})

				local luma = pill.R * 0.2126 + pill.G * 0.7152 + pill.B * 0.0722

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					BackgroundColor3 = (luma > 0.5 and Compkiller.Colors.BGDBColor) or Compkiller.Colors.SwitchColor,
				})
			else
				Toggle:SetAttribute("Enabled", false)

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					Position = UDim2.new(0.25, 0, 0.5, 0),
				})

				Compkiller:_Animation(Toggle, rep.Tween, {
					BackgroundColor3 = ToggleColor_close or Compkiller.Colors.DropColor,
				})

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					BackgroundColor3 = Compkiller.Colors.SwitchColor,
				})
			end
		end

		local Input = Compkiller:_Input(Toggle)

		Compkiller:_Hover(
			Input,
			function()
				if not Default then
					Compkiller:_Animation(ToggleValue, rep.Tween, {
						Size = UDim2.new(0.6, 0, 0.6, 0),
					})
				end
			end,
			function()
				Compkiller:_Animation(ToggleValue, rep.Tween, {
					Size = UDim2.new(0.550000012, 0, 0.550000012, 0),
				})
			end
		)

		local ToggleUI = function(bool)
			if bool then
				ToggleElement(Default, true)

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(Toggle, rep.Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(UIStroke, rep.Tween, {
					Transparency = 0,
				})
			else
				ToggleElement(false, true)

				Compkiller:_Animation(ToggleValue, rep.Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(Toggle, rep.Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, rep.Tween, {
					Transparency = 1,
				})
			end
		end

		ToggleElement(Default)

		Signal:Connect(ToggleUI)

		return {
			Root = Toggle,
			ChangeValue = ToggleElement,
			Input = Input,
			ToggleUI = ToggleUI,
		}
	elseif Name == "ColorPicker" then
		local ColorPicker = Instance.new("Frame")
		local ColorFrame = Instance.new("Frame")
		local UIScale = Instance.new("UIScale")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")

		ColorPicker.Name = Compkiller:_RandomString()
		ColorPicker.Parent = LinkValues
		ColorPicker.BackgroundTransparency = 1.000
		ColorPicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ColorPicker.BorderSizePixel = 0
		ColorPicker.Size = UDim2.new(0, 16, 0, 16)
		ColorPicker.ZIndex = GlobalBlock.ZIndex + 1
		ColorPicker.LayoutOrder = -#LinkValues:GetChildren()

		ColorFrame.Name = Compkiller:_RandomString()
		ColorFrame.Parent = ColorPicker
		ColorFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		ColorFrame.BackgroundColor3 = Color3.fromRGB(15, 255, 207)
		ColorFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ColorFrame.BorderSizePixel = 0
		ColorFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		ColorFrame.Size = UDim2.new(1, -1, 1, -1)
		ColorFrame.ZIndex = GlobalBlock.ZIndex + 1

		UIScale.Parent = ColorFrame

		UIStroke.Color = Compkiller.Colors.HighStrokeColor
		UIStroke.Parent = ColorFrame

		table.insert(Compkiller.Elements.HighStrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = ColorFrame

		Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(ColorFrame, TweenInfo.new(0.15), {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.15), {
					Transparency = 0,
				})
			else
				Compkiller:_Animation(ColorFrame, TweenInfo.new(0.15), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.15), {
					Transparency = 1,
				})
			end
		end)

		Compkiller:_Hover(ColorPicker, function()
			if Signal:GetValue() then Compkiller:_Animation(UIScale, TweenInfo.new(0.35), {
				Scale = 1.2,
			}) end
		end, function()
			if Signal:GetValue() then Compkiller:_Animation(UIScale, TweenInfo.new(0.35), {
				Scale = 1,
			}) end
		end)

		return ColorPicker, ColorFrame
	elseif Name == "Keybind" then
		local Keys = {
			One = "1",
			Two = "2",
			Three = "3",
			Four = "4",
			Five = "5",
			Six = "6",
			Seven = "7",
			Eight = "8",
			Nine = "9",
			Zero = "0",
			["Minus"] = "-",
			["Plus"] = "+",
			BackSlash = "\\",
			Slash = "/",
			Period = ".",
			Semicolon = ";",
			Colon = ":",
			LeftControl = "LCtrl",
			RightControl = "RCtrl",
			LeftShift = "LShift",
			RightShift = "RShift",
			Return = "Enter",
			LeftBracket = "[",
			RightBracket = "]",
			Quote = "'",
			Comma = ",",
			Equals = "=",
			LeftSuper = "Super",
			RightSuper = "Super",
			LeftAlt = "LAlt",
			RightAlt = "RAlt",
			Escape = "Esc",
		}

		local GetItem = function(item)
			if item then
				if typeof(item) == "EnumItem" then
					return Keys[item.Name] or item.Name
				else
					return Keys[tostring(item)] or tostring(item)
				end
			else
				return "None"
			end
		end

		local Keybind = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local TextLabel = Instance.new("TextLabel")

		Keybind.Name = Compkiller:_RandomString()
		Keybind.Parent = LinkValues
		Keybind.BackgroundColor3 = Compkiller.Colors.DropColor
		Keybind.BackgroundTransparency = 0.8
		Keybind.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Keybind.BorderSizePixel = 0
		Keybind.Size = UDim2.new(0, 45, 0, 16)
		Keybind.ZIndex = GlobalBlock.ZIndex + 2
		Keybind.ClipsDescendants = true
		Keybind.LayoutOrder = -#LinkValues:GetChildren()

		table.insert(Compkiller.Elements.DropColor, {
			Element = Keybind,
			Property = "BackgroundColor3",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = Keybind

		UIStroke.Color = Compkiller.Colors.HighStrokeColor
		UIStroke.Parent = Keybind

		table.insert(Compkiller.Elements.HighStrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		TextLabel.Parent = Keybind
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.BackgroundTransparency = 1.000
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextLabel.Size = UDim2.new(1, -5, 1, -5)
		TextLabel.ZIndex = GlobalBlock.ZIndex + 3
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.Text = GetItem(Default or "None")
		TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
		TextLabel.TextSize = 12.000
		TextLabel.TextTransparency = 0.200

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TextLabel,
			Property = "TextColor3",
		})

		local Update = function()
			local size = TextService:GetTextSize(
				TextLabel.Text,
				TextLabel.TextSize,
				TextLabel.Font,
				Vector2.new(math.huge, math.huge)
			)

			Compkiller:_Animation(Keybind, TweenInfo.new(0.1), {
				Size = UDim2.new(0, size.X + 5, 0, 16),
			})
		end

		Update()

		local ToggleUI = function(bool)
			if bool then
				Compkiller:_Animation(Keybind, rep.Tween, {
					BackgroundTransparency = 0.8,
				})

				Compkiller:_Animation(UIStroke, rep.Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(TextLabel, rep.Tween, {
					TextTransparency = 0.200,
				})
			else
				Compkiller:_Animation(Keybind, rep.Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, rep.Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(TextLabel, rep.Tween, {
					TextTransparency = 1,
				})
			end
		end

		Signal:Connect(ToggleUI)

		return {
			SetValue = function(text)
				TextLabel.Text = GetItem(text or "None")

				Update()
			end,
			Root = Keybind,
		}
	elseif Name == "Helper" then
		local InfoButton = Instance.new("ImageButton")
		local UICorner = Instance.new("UICorner")
		local BlockText = Instance.new("TextLabel")
		local UIStroke = Instance.new("UIStroke")
		local UICorner_2 = Instance.new("UICorner")

		InfoButton.Name = Compkiller:_RandomString()
		InfoButton.Parent = LinkValues
		InfoButton.BackgroundTransparency = 1.000
		InfoButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InfoButton.BorderSizePixel = 0
		InfoButton.LayoutOrder = -#LinkValues:GetChildren()
		InfoButton.Size = UDim2.new(0, 15, 0, 15)
		InfoButton.ZIndex = GlobalBlock.ZIndex + 25
		InfoButton.Image = Compkiller:CacheImage("rbxassetid://10723415903")
		InfoButton.ImageTransparency = 0.500

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = InfoButton

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = InfoButton
		BlockText.AnchorPoint = Vector2.new(0, 0)
		BlockText.BackgroundColor3 = Compkiller.Colors.BlockColor

		table.insert(Compkiller.Elements.BlockColor, {
			Element = BlockText,
			Property = "BackgroundColor3",
		})

		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 5, 0, 0)
		BlockText.Size = UDim2.new(0, 250, 0, 15)
		BlockText.ZIndex = GlobalBlock.ZIndex + 26
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = " "
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 13.000
		BlockText.TextTransparency = 0.300
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = BlockText

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner_2.CornerRadius = UDim.new(0, 3)
		UICorner_2.Parent = BlockText

		Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(InfoButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.500,
				})
			else
				Compkiller:_Animation(InfoButton, TweenInfo.new(0.15), {
					ImageTransparency = 1,
				})
			end
		end)

		Compkiller:_Hover(InfoButton, function()
			if Signal:GetValue() then
				Compkiller:_Animation(InfoButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.1,
				})
			end
		end, function()
			if Signal:GetValue() then
				Compkiller:_Animation(InfoButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.500,
				})
			end
		end)

		return {
			Text = BlockText,
			UIStroke = UIStroke,
			InfoButton = InfoButton,
		}
	elseif Name == "Option" then
		local OptionButton = Instance.new("ImageButton")
		local UICorner = Instance.new("UICorner")

		OptionButton.Name = Compkiller:_RandomString()
		OptionButton.Parent = LinkValues
		OptionButton.BackgroundTransparency = 1.000
		OptionButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		OptionButton.BorderSizePixel = 0
		OptionButton.Size = UDim2.new(0, 15, 0, 15)
		OptionButton.ZIndex = GlobalBlock.ZIndex + 2
		OptionButton.Image = Compkiller:CacheImage("rbxassetid://14007344336")
		OptionButton.ImageTransparency = 0.500
		OptionButton.LayoutOrder = -#LinkValues:GetChildren()

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = OptionButton

		Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(OptionButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.500,
				})
			else
				Compkiller:_Animation(OptionButton, TweenInfo.new(0.15), {
					ImageTransparency = 1,
				})
			end
		end)

		Compkiller:_Hover(OptionButton, function()
			if Signal:GetValue() then
				Compkiller:_Animation(OptionButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.1,
				})
			end
		end, function()
			if Signal:GetValue() then
				Compkiller:_Animation(OptionButton, TweenInfo.new(0.15), {
					ImageTransparency = 0.500,
				})
			end
		end)

		return OptionButton
	end
	return nil
end

function Compkiller:_CreateBlock(Signal)
	local GlobalBlock = Instance.new("Frame")
	local BlockText = Instance.new("TextLabel")
	local LinkValues = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")
	local BlockLine = Instance.new("Frame")

	if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(GlobalBlock) end

	GlobalBlock.Name = Compkiller:_RandomString()
	GlobalBlock.BackgroundTransparency = 1.000
	GlobalBlock.BorderColor3 = Color3.fromRGB(0, 0, 0)
	GlobalBlock.BorderSizePixel = 0
	GlobalBlock.Size = UDim2.new(1, -1, 0, 30)
	GlobalBlock.ZIndex = 10

	BlockText.Name = Compkiller:_RandomString()
	BlockText.Parent = GlobalBlock
	BlockText.AnchorPoint = Vector2.new(0, 0.5)
	BlockText.BackgroundTransparency = 1.000
	BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BlockText.BorderSizePixel = 0
	BlockText.Position = UDim2.new(0, 12, 0.5, 0)
	BlockText.Size = UDim2.new(1, -20, 0, 25)
	BlockText.ZIndex = 10
	BlockText.Font = Enum.Font.GothamMedium
	BlockText.Text = "Block"
	BlockText.TextColor3 = Compkiller.Colors.SwitchColor
	BlockText.TextSize = 14.000
	BlockText.TextTransparency = 0.100
	BlockText.TextXAlignment = Enum.TextXAlignment.Left

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = BlockText,
		Property = "TextColor3",
	})

	LinkValues.Name = Compkiller:_RandomString()
	LinkValues.Parent = GlobalBlock
	LinkValues.AnchorPoint = Vector2.new(1, 0.540000021)
	LinkValues.BackgroundTransparency = 1.000
	LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LinkValues.BorderSizePixel = 0
	LinkValues.Position = UDim2.new(1, -12, 0.5, 0)
	LinkValues.Size = UDim2.new(1, 0, 0, 18)
	LinkValues.ZIndex = 11

	UIListLayout.Parent = LinkValues
	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.Padding = UDim.new(0, 8)

	BlockLine.Name = Compkiller:_RandomString()
	BlockLine.Parent = GlobalBlock
	BlockLine.AnchorPoint = Vector2.new(0.5, 1)
	BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
	BlockLine.BackgroundTransparency = 0.500
	BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BlockLine.BorderSizePixel = 0
	BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
	BlockLine.Size = UDim2.new(1, -26, 0, 1)
	BlockLine.ZIndex = 12

	table.insert(Compkiller.Elements.LineColor, {
		Element = BlockLine,
		Property = "BackgroundColor3",
	})

	local rep = {
		TextTransparency = 0.100,
		Root = GlobalBlock,
		Tween = TweenInfo.new(0.25),
	}

	function rep:SetText(Text) BlockText.Text = Text end

	function rep:GetText() return BlockText.Text end

	function rep:SetTextSize(size) BlockText.TextSize = size end

	function rep:SetTextColor(Color)
		local oldIndex = table.find(Compkiller.Elements.SwitchColor, BlockText)

		table.remove(Compkiller.Elements.SwitchColor, oldIndex)

		BlockText.TextColor3 = Color

		table.insert(Compkiller.Elements.Risky, {
			Element = BlockText,
			Property = "TextColor3",
		})
	end

	function rep:SetLine(visible)
		BlockLine.Visible = visible

		if not visible then
			BlockLine.Parent = nil
		else
			BlockLine.Parent = rep.Root
		end
	end

	function rep:SetTransparency(num)
		rep.TextTransparency = num

		Compkiller:_Animation(BlockText, TweenInfo.new(0.3), {
			TextTransparency = rep.TextTransparency,
		})
	end

	function rep:SetParent(parent: Frame)
		GlobalBlock.Parent = parent

		local ZINDEX = parent.ZIndex

		GlobalBlock.ZIndex = ZINDEX + 1
		BlockText.ZIndex = ZINDEX + 2
		LinkValues.ZIndex = ZINDEX + 2
		BlockLine.ZIndex = ZINDEX + 2
	end

	function rep:SetVisible(bool)
		if bool then
			Compkiller:_Animation(BlockText, rep.Tween, {
				TextTransparency = rep.TextTransparency,
			})

			Compkiller:_Animation(BlockLine, rep.Tween, {
				BackgroundTransparency = 0.500,
			})
		else
			Compkiller:_Animation(BlockText, rep.Tween, {
				TextTransparency = 1,
			})

			Compkiller:_Animation(BlockLine, rep.Tween, {
				BackgroundTransparency = 1,
			})
		end
	end

	function rep:AddLink(Name, Default, ToggleColor, ToggleColor_close)
		return Compkiller:_AddLinkValue(
			Name,
			Default,
			GlobalBlock,
			LinkValues,
			rep,
			Signal,
			ToggleColor,
			ToggleColor_close
		)
	end

	return rep
end

Compkiller.Hash = function(str: string)
	if typeof(str) ~= "string" then return "ck-unknow" end

	local hex = #str

	string.gsub(str, ".", function(byte)
		hex += byte:byte() + #str
	end)

	local dh = string.match(str, "%d+")

	return "ck-" .. tostring(math.round(hex + 15)) .. tostring(dh)
end

function Compkiller:CacheImage(id: string): string
	local Override = Compkiller.AssetOverride

	if type(Override) == "table" and Override[id] then return Override[id] end

	if not Compkiller.SecureMode or not id or not id:byte() then return id or "" end

	assert(Compkiller.SecureMode, "please use Compkiller:Security(< string >) before cache image")
	assert(Compkiller.CacheDirectory, "please use Compkiller:Security(< string >) before cache image")

	local ids = string.match(id, "%d+")

	if ids == nil then return id end

	local Hash = Compkiller.Hash(id)

	local cache_path = string.format("%s/cache-%s.png", Compkiller.CacheDirectory, Hash)

	if isfile(cache_path) then
		return ((getcustomasset or getsynasset or function() return "" end) :: (string) -> string)(cache_path)
	end

	local imgSize = Compkiller.SecurityConfig.ImageScale

	local imagesize = (imgSize and string.format("%sx%s", tostring(math.round(imgSize)), tostring(math.round(imgSize))))
		or "150x150"

	if imagesize == nil then return "" end

	local endpoint = string.format(
		"https://thumbnails.roblox.com/v1/assets?assetIds=%s&size=%s&format=Png&isCircular=false",
		ids,
		imagesize
	)

	local json_ok, json = pcall(function() return (game :: any):HttpGet(endpoint) end)

	if not json_ok then return id end

	local JSON_Decode = select(2, pcall(function() return HttpService:JSONDecode(json) end))

	if
		typeof(JSON_Decode) == "table"
		and JSON_Decode
		and JSON_Decode.data
		and JSON_Decode.data[1]
		and JSON_Decode.data[1].imageUrl
		and JSON_Decode.data[1].state == "Completed"
	then
		task.wait()
		local en = JSON_Decode.data[1].imageUrl

		local write_ok = pcall(function() writefile(cache_path, (game :: any):HttpGet(en)) end)

		task.wait()

		if write_ok then
			local custom = (getcustomasset or getsynasset) :: any

			if type(custom) == "function" then
				local asset_ok, asset = pcall(custom, cache_path)

				if asset_ok and type(asset) == "string" and #asset > 0 then return asset end
			end
		end
	end

	return id
end

function Compkiller:PreloadIcons()
	local RequiredAssets = {
		"http://www.roblox.com/asset/?id=112554223509763",
		"rbxassetid://4805639000",
		"rbxassetid://6198493000",
		"rbxassetid://10709790948",
		"rbxassetid://18518299306",
		"rbxassetid://10747362393",
		"rbxassetid://18720640102",
		"rbxassetid://10723344270",
		"rbxassetid://109535175596957",
		"rbxassetid://10747384394",
		"rbxassetid://10734941499",
		Compkiller.Logo,
	}

	if Compkiller.SecureMode then
		for i, v in next, RequiredAssets do
			pcall(function() Compkiller:CacheImage(v) end)
		end
	else
		local ContentProvider: ContentProvider = cloneref(game:GetService("ContentProvider")) :: ContentProvider

		for i, v in next, RequiredAssets do
			ContentProvider:PreloadAsync({ v })
		end
	end
end

function Compkiller:Security(directory: string, Config: SecurityConfig)
	directory = directory or "Compkiller-Cache"

	if not isfolder(directory) then makefolder(directory) end

	Compkiller.SecureMode = true

	Compkiller.SecurityConfig = Config or {}

	Compkiller.CacheDirectory = directory
end

function Compkiller:_AddColorPickerPanel(Button: ImageButton, Callback: (Color: Color3, Trans: number?) -> any?)
	local Window = Compkiller:_GetWindowFromElement(Button)
	local BaseZ_Index = math.random(1, 15) * 100

	local ColorPickerWindow = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local ColorPickBox = Instance.new("ImageLabel")
	local MouseMovement = Instance.new("ImageLabel")
	local UICorner_2 = Instance.new("UICorner")
	local UIStroke_2 = Instance.new("UIStroke")
	local ColorRedGreenBlue = Instance.new("Frame")
	local UIGradient = Instance.new("UIGradient")
	local UICorner_3 = Instance.new("UICorner")
	local ColorRGBSlide = Instance.new("Frame")
	local Left = Instance.new("Frame")
	local UIStroke_3 = Instance.new("UIStroke")
	local Right = Instance.new("Frame")
	local UIStroke_4 = Instance.new("UIStroke")
	local ColorOpc = Instance.new("Frame")
	local UICorner_4 = Instance.new("UICorner")
	local ColorOptSlide = Instance.new("Frame")
	local Left_2 = Instance.new("Frame")
	local UIStroke_5 = Instance.new("UIStroke")
	local Right_2 = Instance.new("Frame")
	local UIStroke_6 = Instance.new("UIStroke")
	local UIGradient_2 = Instance.new("UIGradient")
	local UIStroke_7 = Instance.new("UIStroke")
	local TransparentImage = Instance.new("ImageLabel")
	local UICorner_5 = Instance.new("UICorner")
	local HexFrame = Instance.new("Frame")
	local UICorner_6 = Instance.new("UICorner")
	local UIStroke_8 = Instance.new("UIStroke")
	local TextLabel = Instance.new("TextLabel")

	ColorPickerWindow.Name = Compkiller:_RandomString()
	ColorPickerWindow.Parent = Window
	ColorPickerWindow.BackgroundColor3 = Compkiller.Colors.BlockBackground
	ColorPickerWindow.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorPickerWindow.BorderSizePixel = 0
	ColorPickerWindow.Position = UDim2.new(123, 0, 123, 0)
	ColorPickerWindow.Size = UDim2.new(0, 175, 0, 200)
	ColorPickerWindow.ZIndex = BaseZ_Index
	ColorPickerWindow.AnchorPoint = Vector2.new(0.5, 0)
	ColorPickerWindow.Active = true

	table.insert(Compkiller.Elements.BlockBackground, {
		Element = ColorPickerWindow,
		Property = "BackgroundColor3",
	})

	Compkiller:_AddDragBlacklist(ColorPickerWindow)

	UIStroke.Color = Compkiller.Colors.HighStrokeColor
	UIStroke.Parent = ColorPickerWindow

	table.insert(Compkiller.Elements.HighStrokeColor, {
		Element = UIStroke,
		Property = "Color",
	})

	UICorner.CornerRadius = UDim.new(0, 6)
	UICorner.Parent = ColorPickerWindow

	ColorPickBox.Name = Compkiller:_RandomString()
	ColorPickBox.Parent = ColorPickerWindow
	ColorPickBox.BackgroundColor3 = Color3.fromRGB(39, 255, 35)
	ColorPickBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorPickBox.BorderSizePixel = 0
	ColorPickBox.Position = UDim2.new(0, 7, 0, 7)
	ColorPickBox.Size = UDim2.new(0, 145, 0, 145)
	ColorPickBox.ZIndex = BaseZ_Index + 1
	ColorPickBox.Image = Compkiller:CacheImage("http://www.roblox.com/asset/?id=112554223509763")

	MouseMovement.Name = Compkiller:_RandomString()
	MouseMovement.Parent = ColorPickBox
	MouseMovement.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	MouseMovement.BackgroundTransparency = 1.000
	MouseMovement.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MouseMovement.BorderSizePixel = 0
	MouseMovement.Position = UDim2.new(0.822222233, 0, 0.0592592582, 0)
	MouseMovement.Size = UDim2.new(0, 12, 0, 12)
	MouseMovement.ZIndex = BaseZ_Index + 5
	MouseMovement.AnchorPoint = Vector2.new(0.5, 0.5)
	MouseMovement.Image = Compkiller:CacheImage("rbxassetid://4805639000")

	UICorner_2.CornerRadius = UDim.new(0, 2)
	UICorner_2.Parent = ColorPickBox

	UIStroke_2.Color = Color3.fromRGB(29, 29, 29)
	UIStroke_2.Parent = ColorPickBox

	ColorRedGreenBlue.Name = Compkiller:_RandomString()
	ColorRedGreenBlue.Parent = ColorPickerWindow
	ColorRedGreenBlue.AnchorPoint = Vector2.new(1, 0)
	ColorRedGreenBlue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorRedGreenBlue.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorRedGreenBlue.BorderSizePixel = 0
	ColorRedGreenBlue.ClipsDescendants = true
	ColorRedGreenBlue.Position = UDim2.new(1, -7, 0, 7)
	ColorRedGreenBlue.Size = UDim2.new(0, 10, 0, 145)
	ColorRedGreenBlue.ZIndex = BaseZ_Index + 6

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.10, Color3.fromRGB(255, 153, 0)),
		ColorSequenceKeypoint.new(0.20, Color3.fromRGB(203, 255, 0)),
		ColorSequenceKeypoint.new(0.30, Color3.fromRGB(50, 255, 0)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 102)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 101, 255)),
		ColorSequenceKeypoint.new(0.70, Color3.fromRGB(50, 0, 255)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(204, 0, 255)),
		ColorSequenceKeypoint.new(0.90, Color3.fromRGB(255, 0, 153)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
	})
	UIGradient.Rotation = 90
	UIGradient.Parent = ColorRedGreenBlue

	UICorner_3.CornerRadius = UDim.new(1, 0)
	UICorner_3.Parent = ColorRedGreenBlue

	ColorRGBSlide.Name = Compkiller:_RandomString()
	ColorRGBSlide.Parent = ColorRedGreenBlue
	ColorRGBSlide.AnchorPoint = Vector2.new(0.5, 0)
	ColorRGBSlide.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorRGBSlide.BackgroundTransparency = 1.000
	ColorRGBSlide.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorRGBSlide.BorderSizePixel = 0
	ColorRGBSlide.Position = UDim2.new(0.5, 0, 0.5, 0)
	ColorRGBSlide.Size = UDim2.new(1, 0, 0, 2)
	ColorRGBSlide.ZIndex = BaseZ_Index + 7

	Left.Name = Compkiller:_RandomString()
	Left.Parent = ColorRGBSlide
	Left.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Left.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Left.BorderSizePixel = 0
	Left.Size = UDim2.new(0, 2, 1, 0)
	Left.ZIndex = BaseZ_Index + 100

	UIStroke_3.Color = Color3.fromRGB(255, 255, 255)
	UIStroke_3.Transparency = 1
	UIStroke_3.Parent = Left

	Right.Name = Compkiller:_RandomString()
	Right.Parent = ColorRGBSlide
	Right.AnchorPoint = Vector2.new(1, 0)
	Right.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Right.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Right.BorderSizePixel = 0
	Right.Position = UDim2.new(1, 0, 0, 0)
	Right.Size = UDim2.new(0, 2, 1, 0)
	Right.ZIndex = BaseZ_Index + 100

	UIStroke_4.Color = Color3.fromRGB(255, 255, 255)
	UIStroke_4.Transparency = 1
	UIStroke_4.Parent = Right

	ColorOpc.Name = Compkiller:_RandomString()
	ColorOpc.Parent = ColorPickerWindow
	ColorOpc.BackgroundColor3 = Color3.fromRGB(102, 255, 0)
	ColorOpc.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorOpc.BorderSizePixel = 0
	ColorOpc.Position = UDim2.new(0, 7, 0, 160)
	ColorOpc.Size = UDim2.new(1, -30, 0, 9)
	ColorOpc.ZIndex = BaseZ_Index + 6

	UICorner_4.CornerRadius = UDim.new(1, 0)
	UICorner_4.Parent = ColorOpc

	ColorOptSlide.Name = Compkiller:_RandomString()
	ColorOptSlide.Parent = ColorOpc
	ColorOptSlide.AnchorPoint = Vector2.new(0, 0.5)
	ColorOptSlide.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorOptSlide.BackgroundTransparency = 1.000
	ColorOptSlide.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorOptSlide.BorderSizePixel = 0
	ColorOptSlide.Position = UDim2.new(0.5, 0, 0.5, 0)
	ColorOptSlide.Size = UDim2.new(0, 2, 1, 0)
	ColorOptSlide.ZIndex = BaseZ_Index + 7

	Left_2.Name = Compkiller:_RandomString()
	Left_2.Parent = ColorOptSlide
	Left_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Left_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Left_2.BorderSizePixel = 0
	Left_2.Size = UDim2.new(1, 0, 0, 2)
	Left_2.ZIndex = BaseZ_Index + 100

	UIStroke_5.Color = Color3.fromRGB(255, 255, 255)
	UIStroke_5.Transparency = 1
	UIStroke_5.Parent = Left_2

	Right_2.Name = Compkiller:_RandomString()
	Right_2.Parent = ColorOptSlide
	Right_2.AnchorPoint = Vector2.new(0, 1)
	Right_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Right_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Right_2.BorderSizePixel = 0
	Right_2.Position = UDim2.new(0, 0, 1, 0)
	Right_2.Size = UDim2.new(1, 0, 0, 2)
	Right_2.ZIndex = BaseZ_Index + 100

	UIStroke_6.Color = Color3.fromRGB(255, 255, 255)
	UIStroke_6.Transparency = 1
	UIStroke_6.Parent = Right_2

	UIGradient_2.Transparency =
		NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.00), NumberSequenceKeypoint.new(1.00, 1.00) })
	UIGradient_2.Parent = ColorOpc

	UIStroke_7.Transparency = 0.800
	UIStroke_7.Color = Color3.fromRGB(29, 29, 29)
	UIStroke_7.Parent = ColorOpc

	TransparentImage.Name = Compkiller:_RandomString()
	TransparentImage.Parent = ColorOpc
	TransparentImage.BackgroundTransparency = 1.000
	TransparentImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TransparentImage.BorderSizePixel = 0
	TransparentImage.Size = UDim2.new(1, 0, 1, 0)
	TransparentImage.ZIndex = BaseZ_Index + 5
	TransparentImage.Image = Compkiller:CacheImage("rbxassetid://6198493000")
	TransparentImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
	TransparentImage.ScaleType = Enum.ScaleType.Crop

	UICorner_5.CornerRadius = UDim.new(1, 0)
	UICorner_5.Parent = TransparentImage

	HexFrame.Name = Compkiller:_RandomString()
	HexFrame.Parent = ColorPickerWindow
	HexFrame.AnchorPoint = Vector2.new(0.5, 1)
	HexFrame.BackgroundColor3 = Compkiller.Colors.BlockColor
	HexFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HexFrame.BorderSizePixel = 0
	HexFrame.Position = UDim2.new(0.5, 0, 1, -5)
	HexFrame.Size = UDim2.new(1, -16, 0, 20)
	HexFrame.ZIndex = BaseZ_Index + 205

	table.insert(Compkiller.Elements.BlockColor, {
		Element = HexFrame,
		Property = "BackgroundColor3",
	})

	UICorner_6.CornerRadius = UDim.new(0, 4)
	UICorner_6.Parent = HexFrame

	UIStroke_8.Color = Compkiller.Colors.HighStrokeColor
	UIStroke_8.Parent = HexFrame

	table.insert(Compkiller.Elements.HighStrokeColor, {
		Element = UIStroke_8,
		Property = "Color",
	})

	TextLabel.Parent = HexFrame
	TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	TextLabel.BackgroundTransparency = 1.000
	TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.BorderSizePixel = 0
	TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	TextLabel.Size = UDim2.new(1, -10, 1, -5)
	TextLabel.ZIndex = BaseZ_Index + 206
	TextLabel.Font = Enum.Font.Gotham
	TextLabel.Text = "#FFFFFFF"
	TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
	TextLabel.TextSize = 13.000
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = TextLabel,
		Property = "TextColor3",
	})

	local Args = {
		IsHold = false,
		IsVisible = false,
	}

	local Tween = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
	local Tween2 = TweenInfo.new(0.275, Enum.EasingStyle.Quad)

	Compkiller:_AddPropertyEvent(ColorPickerWindow, function(v)
		ColorPickerWindow.Visible = v

		if Compkiller.PerformanceMode then
			if ColorPickerWindow.Visible then
				Compkiller:_SetNilP(ColorPickerWindow, Window)
			else
				Compkiller:_SetNilP(ColorPickerWindow, nil)
			end
		else
			Compkiller:_SetNilP(ColorPickerWindow, Window)
		end
	end)

	local ToggleUI = function(bool)
		local IsSame = Args.IsVisible == bool

		Args.IsVisible = bool

		local MainPosition = UDim2.new(0, Button.AbsolutePosition.X + 95, 0, Button.AbsolutePosition.Y + 65)
		local DropPosition = UDim2.new(0, MainPosition.X.Offset, 0, MainPosition.Y.Offset + 15)

		local MUL = Window.AbsoluteSize.Y / 2

		if MainPosition.Y.Offset > MUL then
			MainPosition = UDim2.fromOffset(Button.AbsolutePosition.X, Button.AbsolutePosition.Y + 45)
			DropPosition = UDim2.fromOffset(MainPosition.X.Offset, MainPosition.Y.Offset - 25)

			ColorPickerWindow.AnchorPoint = Vector2.new(0.5, 1)
		else
			ColorPickerWindow.AnchorPoint = Vector2.new(0.5, 0)
		end

		if bool then
			if not IsSame then ColorPickerWindow.Position = DropPosition end

			Compkiller:_Animation(ColorPickerWindow, Tween2, {
				BackgroundTransparency = 0,
				Size = UDim2.new(0, 175, 0, 200),
			})

			Compkiller:_Animation(ColorPickerWindow, Tween, {
				Position = MainPosition,
			})

			Compkiller:_Animation(UIStroke_8, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke_7, Tween, {
				Transparency = 0.5,
			})

			Compkiller:_Animation(UIStroke_6, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke_5, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke_4, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke_3, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke_2, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(UIStroke, Tween, {
				Transparency = 0,
			})

			Compkiller:_Animation(ColorPickBox, Tween, {
				BackgroundTransparency = 0,
				ImageTransparency = 0,
			})

			Compkiller:_Animation(MouseMovement, Tween, {
				ImageTransparency = 0,
			})

			Compkiller:_Animation(ColorOpc, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(TransparentImage, Tween, {
				ImageTransparency = 0,
			})

			Compkiller:_Animation(Left, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(Left_2, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(Right, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(Right_2, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(ColorRedGreenBlue, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(HexFrame, Tween, {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(TextLabel, Tween, {
				TextTransparency = 0,
			})
		else
			Compkiller:_Animation(UIStroke_8, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_7, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_6, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_5, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_4, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_3, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke_2, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(UIStroke, Tween, {
				Transparency = 1,
			})

			Compkiller:_Animation(ColorPickerWindow, Tween2, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(ColorPickerWindow, Tween, {
				Position = DropPosition,
			})

			Compkiller:_Animation(ColorPickBox, Tween, {
				BackgroundTransparency = 1,
				ImageTransparency = 1,
			})

			Compkiller:_Animation(MouseMovement, Tween, {
				ImageTransparency = 1,
			})

			Compkiller:_Animation(ColorOpc, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(TransparentImage, Tween, {
				ImageTransparency = 1,
			})

			Compkiller:_Animation(Left, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(Left_2, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(Right, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(Right_2, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(ColorRedGreenBlue, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(HexFrame, Tween, {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(TextLabel, Tween, {
				TextTransparency = 1,
			})
		end
	end

	_SafeConnect(Button.MouseButton1Click, function() ToggleUI(true) end)

	local H, S, V = 0, 0, 0
	local Transparency = 0

	function Args:SetColor(Color: Color3, TransparencyValue: number)
		H, S, V = Color:ToHSV()
		Transparency = TransparencyValue
	end

	function Args:Update()
		local _MainColor = Color3.fromHSV(H, S, 1)
		local RealColor = Color3.fromHSV(H, S, V)

		Compkiller:_Animation(ColorPickBox, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromHSV(H, 1, 1),
		})

		Compkiller:_Animation(ColorOpc, TweenInfo.new(0.2), {
			BackgroundColor3 = RealColor,
		})

		Compkiller:_Animation(MouseMovement, TweenInfo.new(0.2), {
			Position = UDim2.fromScale(S, 1 - V),
		})

		Compkiller:_Animation(ColorOptSlide, TweenInfo.new(0.2), {
			Position = UDim2.new(Transparency, 0, 0.5, 0),
		})

		Compkiller:_Animation(ColorRGBSlide, TweenInfo.new(0.2), {
			Position = UDim2.new(0.5, 0, H, 0),
		})

		TextLabel.Text = "#" .. tostring(RealColor:ToHex())

		Callback(RealColor, Transparency)
	end

	local SPAWN_THREAD

	_SafeConnect(ColorPickerWindow.InputBegan, function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			Args.IsHold = true

			if SPAWN_THREAD then
				task.cancel(SPAWN_THREAD)
				SPAWN_THREAD = nil
			end

			SPAWN_THREAD = task.spawn(function()
				while true do
					task.wait(0.016)
					if not Args.IsHold then break end

					Callback(Color3.fromHSV(H, S, V), Transparency)
				end
			end)
		end
	end)

	_SafeConnect(ColorPickerWindow.InputEnded, function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			Args.IsHold = false

			if SPAWN_THREAD then
				task.cancel(SPAWN_THREAD)
				SPAWN_THREAD = nil
			end
		end
	end)

	_SafeConnect(ColorPickerWindow.Destroying, function()
		Args.IsHold = false
		if SPAWN_THREAD then
			task.cancel(SPAWN_THREAD)
			SPAWN_THREAD = nil
		end
	end)

	Compkiller:_TrackConnection(
		ColorPickerWindow,
		_SafeConnect(UserInputService.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				if not Compkiller:_IsMouseOverFrame(ColorPickerWindow) then ToggleUI(false) end
			end
		end)
	)

	_SafeConnect(ColorRedGreenBlue.InputBegan, function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			Args.IsHold = true

			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or Args.IsHold do
				task.wait(0.016)
				local ColorY = ColorRedGreenBlue.AbsolutePosition.Y
				local ColorYM = ColorY + ColorRedGreenBlue.AbsoluteSize.Y
				local Value = math.clamp(Mouse.Y, ColorY, ColorYM)
				local Code = ((Value - ColorY) / (ColorYM - ColorY))

				H = Code

				Args:Update()
			end
		end
	end)

	_SafeConnect(ColorOpc.InputBegan, function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			Args.IsHold = true

			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or Args.IsHold do
				task.wait(0.016)
				local transparency =
					math.clamp(((Mouse.X - ColorOpc.AbsolutePosition.X) / ColorOpc.AbsoluteSize.X), 0, 1)
				local RealColor = Color3.fromHSV(H, S, V)

				TextLabel.Text = "#" .. tostring(RealColor:ToHex())

				Transparency = transparency

				Args:Update()
			end
		end
	end)

	_SafeConnect(ColorPickBox.InputBegan, function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			Args.IsHold = true

			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or Args.IsHold do
				task.wait(0.016)
				local PosX = ColorPickBox.AbsolutePosition.X
				local ScaleX = PosX + ColorPickBox.AbsoluteSize.X
				local Value, PosY = math.clamp(Mouse.X, PosX, ScaleX), ColorPickBox.AbsolutePosition.Y
				local ScaleY = PosY + ColorPickBox.AbsoluteSize.Y
				local Vals = math.clamp(Mouse.Y, PosY, ScaleY)
				local RealColor = Color3.fromHSV(H, S, V)

				S = (Value - PosX) / (ScaleX - PosX)
				V = (1 - ((Vals - PosY) / (ScaleY - PosY)))

				TextLabel.Text = "#" .. tostring(RealColor:ToHex())

				Args:Update()
			end
		end
	end)

	return Args
end

function Compkiller:_DrawKeybinds(Window: ScreenGui)
	Compkiller.__KEYBINDS_CACHE = Compkiller.__KEYBINDS_CACHE or setmetatable({}, { __mode = "kv" })
	if Compkiller.__KEYBINDS_CACHE[Window] then return Compkiller.__KEYBINDS_CACHE[Window] end

	local Keybinds = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local IconFrame = Instance.new("Frame")
	local UICorner_2 = Instance.new("UICorner")
	local Frame = Instance.new("Frame")
	local Icon = Instance.new("ImageLabel")
	local HeaderFrame = Instance.new("Frame")
	local HeadLabel = Instance.new("TextLabel")
	local MainFrame = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")
	local MovingFrame = Instance.new("Frame")

	Keybinds.Name = Compkiller:_RandomString()
	Keybinds.Parent = Window
	Keybinds.BackgroundColor3 = Compkiller.Colors.BGDBColor
	Keybinds.BackgroundTransparency = 0.025
	Keybinds.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Keybinds.BorderSizePixel = 0
	Keybinds.Position = UDim2.new(0, 100, 0, 100)
	Keybinds.Size = UDim2.new(0, 125, 0, 25)
	Keybinds.ZIndex = 150

	table.insert(Compkiller.Elements.BGDBColor, {
		Element = Keybinds,
		Property = "BackgroundColor3",
	})

	UICorner.CornerRadius = UDim.new(0, 3)
	UICorner.Parent = Keybinds

	IconFrame.Name = Compkiller:_RandomString()
	IconFrame.Parent = Keybinds
	IconFrame.AnchorPoint = Vector2.new(1, 0.5)
	IconFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor
	IconFrame.BackgroundTransparency = 0.300
	IconFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	IconFrame.BorderSizePixel = 0
	IconFrame.Position = UDim2.new(0, 5, 0.5, 0)
	IconFrame.Size = UDim2.new(1, 10, 1, 0)
	IconFrame.SizeConstraint = Enum.SizeConstraint.RelativeYY
	IconFrame.ZIndex = 149

	table.insert(Compkiller.Elements.BGDBColor, {
		Element = IconFrame,
		Property = "BackgroundColor3",
	})

	UICorner_2.CornerRadius = UDim.new(0, 3)
	UICorner_2.Parent = IconFrame

	Frame.Parent = IconFrame
	Frame.AnchorPoint = Vector2.new(0, 0.5)
	Frame.BackgroundColor3 = Compkiller.Colors.Highlight
	Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BorderSizePixel = 0
	Frame.Position = UDim2.new(1, -5, 0.5, 0)
	Frame.Size = UDim2.new(0, 2, 1, 0)
	Frame.ZIndex = 151

	table.insert(Compkiller.Elements.Highlight, {
		Element = Frame,
		Property = "BackgroundColor3",
	})

	Icon.Name = Compkiller:_RandomString()
	Icon.Parent = IconFrame
	Icon.AnchorPoint = Vector2.new(0.5, 0.5)
	Icon.BackgroundTransparency = 1.000
	Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Icon.BorderSizePixel = 0
	Icon.Position = UDim2.new(0.5, -2, 0.5, 0)
	Icon.Size = UDim2.new(0, 20, 0, 20)
	Icon.SizeConstraint = Enum.SizeConstraint.RelativeYY
	Icon.ZIndex = 159
	Icon.Image = Compkiller:CacheImage("rbxassetid://10723416765")

	HeaderFrame.Name = Compkiller:_RandomString()
	HeaderFrame.Parent = Keybinds
	HeaderFrame.AnchorPoint = Vector2.new(0.5, 0)
	HeaderFrame.BackgroundTransparency = 1.000
	HeaderFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HeaderFrame.BorderSizePixel = 0
	HeaderFrame.ClipsDescendants = true
	HeaderFrame.Position = UDim2.new(0.5, 0, 0, 0)
	HeaderFrame.Size = UDim2.new(1, -10, 1, 0)
	HeaderFrame.ZIndex = 155

	HeadLabel.Name = Compkiller:_RandomString()
	HeadLabel.Parent = HeaderFrame
	HeadLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	HeadLabel.BackgroundTransparency = 1.000
	HeadLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HeadLabel.BorderSizePixel = 0
	HeadLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	HeadLabel.Size = UDim2.new(1, -10, 1, 0)
	HeadLabel.ZIndex = 156
	HeadLabel.Font = Enum.Font.GothamMedium
	HeadLabel.Text = "Keybinds"
	HeadLabel.TextColor3 = Compkiller.Colors.SwitchColor
	HeadLabel.TextSize = 12.000

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = HeadLabel,
		Property = "TextColor3",
	})

	MainFrame.Name = Compkiller:_RandomString()
	MainFrame.Parent = Keybinds
	MainFrame.AnchorPoint = Vector2.new(1, 0)
	MainFrame.BackgroundTransparency = 1.000
	MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MainFrame.BorderSizePixel = 0
	MainFrame.Position = UDim2.new(1, 0, 1, 5)
	MainFrame.Size = UDim2.new(1, 30, 1, 3)
	MainFrame.ZIndex = 156
	MainFrame.ClipsDescendants = true

	UIListLayout.Parent = MainFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)

	MovingFrame.Name = Compkiller:_RandomString()
	MovingFrame.Parent = Keybinds
	MovingFrame.AnchorPoint = Vector2.new(1, 0.5)
	MovingFrame.BackgroundTransparency = 1.000
	MovingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MovingFrame.BorderSizePixel = 0
	MovingFrame.Position = UDim2.new(1, 0, 0.5, 0)
	MovingFrame.Size = UDim2.new(1, 30, 1, 0)

	local DragConnection = Compkiller:Drag(MovingFrame, Keybinds, 0.1)

	local Ref: any = {
		Root = Keybinds,
		DragConnection = DragConnection,
		Updaters = setmetatable({}, { __mode = "k" }),
		InputBeganHandlers = setmetatable({}, { __mode = "k" }),
		InputEndedHandlers = setmetatable({}, { __mode = "k" }),
		Destroyed = false,
	}

	function Ref:AddUpdater(Owner: Instance, Callback) Ref.Updaters[Owner] = Callback end

	function Ref:RemoveUpdater(Owner: Instance) Ref.Updaters[Owner] = nil end

	function Ref:AddInputHandlers(Owner: Instance, Began, Ended)
		Ref.InputBeganHandlers[Owner] = Began
		Ref.InputEndedHandlers[Owner] = Ended
	end

	function Ref:RemoveInputHandlers(Owner: Instance)
		Ref.InputBeganHandlers[Owner] = nil
		Ref.InputEndedHandlers[Owner] = nil
	end

	Ref.InputBeganConnection = _SafeConnect(UserInputService.InputBegan, function(Input, Typing)
		for Owner, Handler in next, Ref.InputBeganHandlers do
			if Owner.Parent then
				pcall(Handler, Input, Typing)
			else
				Ref.InputBeganHandlers[Owner] = nil
			end
		end
	end)

	Ref.InputEndedConnection = _SafeConnect(UserInputService.InputEnded, function(Input, Typing)
		for Owner, Handler in next, Ref.InputEndedHandlers do
			if Owner.Parent then
				pcall(Handler, Input, Typing)
			else
				Ref.InputEndedHandlers[Owner] = nil
			end
		end
	end)

	function Ref:Destroy()
		if Ref.Destroyed then return end
		Ref.Destroyed = true

		if Ref.THREAD then
			task.cancel(Ref.THREAD)
			Ref.THREAD = nil
		end
		if Ref.DragConnection then
			Ref.DragConnection:Disconnect()
			Ref.DragConnection = nil
		end
		if Ref.InputBeganConnection then
			Ref.InputBeganConnection:Disconnect()
			Ref.InputBeganConnection = nil
		end
		if Ref.InputEndedConnection then
			Ref.InputEndedConnection:Disconnect()
			Ref.InputEndedConnection = nil
		end
		if Ref.WindowDestroyingConnection then
			Ref.WindowDestroyingConnection:Disconnect()
			Ref.WindowDestroyingConnection = nil
		end

		table.clear(Ref.Updaters)
		table.clear(Ref.InputBeganHandlers)
		table.clear(Ref.InputEndedHandlers)
		Compkiller.__KEYBINDS_CACHE[Window] = nil
	end

	Ref.WindowDestroyingConnection = _SafeConnect(Window.Destroying, function() Ref:Destroy() end)

	Ref.THREAD = task.spawn(function()
		while true do
			task.wait(0.1)
			for Owner, Updater in next, Ref.Updaters do
				if Owner.Parent then
					Updater()
				else
					Ref.Updaters[Owner] = nil
				end
			end

			local ContentHeight = UIListLayout.AbsoluteContentSize.Y
			local HasItems = ContentHeight > 1
			local LargF = 100
			for i, v in next, MainFrame:GetChildren() do
				if v:GetAttribute("AvgScale") and v:GetAttribute("AvgScale") > LargF then
					LargF = v:GetAttribute("AvgScale")
				end
			end

			if
				Ref.LastContentHeight == ContentHeight
				and Ref.LastHasItems == HasItems
				and Ref.LastWidth == LargF
				and Ref.LastPerformanceMode == Compkiller.PerformanceMode
			then
				continue
			end
			Ref.LastContentHeight = ContentHeight
			Ref.LastHasItems = HasItems
			Ref.LastWidth = LargF
			Ref.LastPerformanceMode = Compkiller.PerformanceMode

			Compkiller:_Animation(MainFrame, TweenInfo.new(0.4), {
				Size = UDim2.new(1, 30, 1, ContentHeight + 1),
			})

			if HasItems then
				Compkiller:_Animation(IconFrame, TweenInfo.new(0.25), {
					BackgroundTransparency = 0.3,
				})

				Compkiller:_Animation(Frame, TweenInfo.new(0.25), {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(HeadLabel, TweenInfo.new(0.25), {
					TextTransparency = 0,
				})

				Compkiller:_Animation(Icon, TweenInfo.new(0.25), {
					ImageTransparency = 0,
				})

				Compkiller:_Animation(Keybinds, TweenInfo.new(0.25), {
					BackgroundTransparency = 0.025,
					Size = UDim2.new(0, LargF, 0, 25),
				})
			else
				Compkiller:_Animation(HeadLabel, TweenInfo.new(0.25), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(Keybinds, TweenInfo.new(0.25), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(IconFrame, TweenInfo.new(0.25), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(Frame, TweenInfo.new(0.25), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(Icon, TweenInfo.new(0.25), {
					ImageTransparency = 1,
				})
			end

			Keybinds.Visible = (Keybinds.BackgroundTransparency < 0.9 and true) or false

			if Compkiller.PerformanceMode then
				if Keybinds.Visible then
					Compkiller:_SetNilP(Keybinds, Window)
				else
					Compkiller:_SetNilP(Keybinds, nil)
				end
			else
				Compkiller:_SetNilP(Keybinds, Window)
			end
		end
	end)

	function Ref:AddFrame()
		local Keyholder = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local Label = Instance.new("TextLabel")
		local Line = Instance.new("Frame")
		local TypeLabel = Instance.new("TextLabel")
		local UICorner_2 = Instance.new("UICorner")

		Keyholder.Name = Compkiller:_RandomString()
		Keyholder.BackgroundColor3 = Compkiller.Colors.BGDBColor
		Keyholder.BackgroundTransparency = 1
		Keyholder.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Keyholder.BorderSizePixel = 0
		Keyholder.Size = UDim2.new(1, 0, 0, 28)
		Keyholder.ZIndex = MainFrame.ZIndex + 3
		Keyholder.ClipsDescendants = true

		table.insert(Compkiller.Elements.BGDBColor, {
			Element = Keyholder,
			Property = "BackgroundColor3",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = Keyholder

		Label.Name = Compkiller:_RandomString()
		Label.Parent = Keyholder
		Label.AnchorPoint = Vector2.new(0.5, 0.5)
		Label.BackgroundTransparency = 1.000
		Label.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Label.BorderSizePixel = 0
		Label.Position = UDim2.new(0.5, 0, 0.5, 0)
		Label.Size = UDim2.new(1, -10, 1, 0)
		Label.ZIndex = MainFrame.ZIndex + 5
		Label.Font = Enum.Font.GothamMedium
		Label.TextColor3 = Compkiller.Colors.SwitchColor
		Label.TextSize = 11.000
		Label.TextTransparency = 1
		Label.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = Label,
			Property = "TextColor3",
		})

		Line.Name = Compkiller:_RandomString()
		Line.Parent = Keyholder
		Line.AnchorPoint = Vector2.new(1, 0.5)
		Line.BackgroundColor3 = Compkiller.Colors.BGDBColor
		Line.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Line.BorderSizePixel = 0
		Line.Position = UDim2.new(1, 0, 0.5, 0)
		Line.Size = UDim2.new(0, 30, 1, 0)
		Line.ZIndex = MainFrame.ZIndex + 4

		table.insert(Compkiller.Elements.BGDBColor, {
			Element = Line,
			Property = "BackgroundColor3",
		})

		TypeLabel.Name = Compkiller:_RandomString()
		TypeLabel.Parent = Line
		TypeLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TypeLabel.BackgroundTransparency = 1.000
		TypeLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TypeLabel.BorderSizePixel = 0
		TypeLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		TypeLabel.Size = UDim2.new(1, 0, 1, 0)
		TypeLabel.ZIndex = MainFrame.ZIndex + 6
		TypeLabel.Font = Enum.Font.GothamMedium
		TypeLabel.TextColor3 = Compkiller.Colors.SwitchColor
		TypeLabel.TextSize = 11.000

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TypeLabel,
			Property = "TextColor3",
		})

		UICorner_2.CornerRadius = UDim.new(0, 3)
		UICorner_2.Parent = Line

		local UpdateScale = function()
			local t = TextService:GetTextSize(
				TypeLabel.Text,
				TypeLabel.TextSize,
				TypeLabel.Font,
				Vector2.new(math.huge, math.huge)
			)
			local z = TextService:GetTextSize(Label.Text, Label.TextSize, Label.Font, Vector2.new(math.huge, math.huge))

			Line.Size = UDim2.new(0, t.X + 5, 1, 0)

			Keyholder:SetAttribute("AvgScale", (t.X + z.X) + 55)
		end

		UpdateScale()

		local frame_ref = {
			Root = Keyholder,
			Visible = false,
		}

		function frame_ref:SetName(str: string)
			local NewText = str or Label.Text
			if Label.Text == NewText then return end
			Label.Text = NewText

			UpdateScale()
		end

		function frame_ref:SetType(str: string)
			local NewText = str or TypeLabel.Text
			if TypeLabel.Text == NewText then return end
			TypeLabel.Text = NewText

			UpdateScale()
		end

		function frame_ref:SetVisible(v)
			if frame_ref.Visible == v then return end
			frame_ref.Visible = v
			if v then
				Compkiller:_Animation(Keyholder, TweenInfo.new(0.1), {
					BackgroundTransparency = 0.600,
					Size = UDim2.new(1, 0, 0, 28),
				})

				Compkiller:_Animation(Label, TweenInfo.new(0.15), {
					TextTransparency = 0.100,
				})

				Compkiller:_Animation(Line, TweenInfo.new(0.15), {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(TypeLabel, TweenInfo.new(0.15), {
					TextTransparency = 0,
				})
			else
				Compkiller:_Animation(Keyholder, TweenInfo.new(0.1), {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
				})

				Compkiller:_Animation(Label, TweenInfo.new(0.15), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(Line, TweenInfo.new(0.15), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(TypeLabel, TweenInfo.new(0.15), {
					TextTransparency = 1,
				})
			end

			if Keyholder.BackgroundTransparency <= 0.95 then
				Keyholder.Parent = MainFrame
			else
				Keyholder.Parent = nil
			end

			UpdateScale()
		end

		function frame_ref:Destroy()
			Compkiller:_RemoveThemeTree(Keyholder)
			Keyholder:Destroy()
		end

		return frame_ref
	end

	Compkiller.__KEYBINDS_CACHE[Window] = Ref

	return Ref
end

function Compkiller:_KeybindHandler(
	Parent: Frame,
	ObjectType: string,
	ElementAPI: any,
	Signal,
	Zindex: number,
	ElementCFG: any
)
	local Window = Compkiller:_GetWindowFromElement(Parent)
	local KB_Signal = Compkiller.__SIGNAL(false)
	local SubIndex = math.random(40, 100)
	local KeybindInd = Compkiller:_DrawKeybinds(Window)
	local KeybindFrame = KeybindInd:AddFrame()

	local KeybindHandler = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local ElementObjs = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")

	KeybindHandler.Name = Compkiller:_RandomString()
	KeybindHandler.Parent = Window
	KeybindHandler.BackgroundColor3 = Compkiller.Colors.BlockBackground
	KeybindHandler.BorderColor3 = Color3.fromRGB(0, 0, 0)
	KeybindHandler.BorderSizePixel = 0
	KeybindHandler.ClipsDescendants = true
	KeybindHandler.Position = UDim2.new(1, 999, 1, 999)
	KeybindHandler.Size = UDim2.new(0, 225, 0, 0)
	KeybindHandler.ZIndex = Zindex + SubIndex
	KeybindHandler.AnchorPoint = Vector2.new(0.5, 0)

	table.insert(Compkiller.Elements.BlockBackground, {
		Element = KeybindHandler,
		Property = "BackgroundColor3",
	})

	UIStroke.Color = Compkiller.Colors.HighStrokeColor
	UIStroke.Parent = KeybindHandler

	table.insert(Compkiller.Elements.HighStrokeColor, {
		Element = UIStroke,
		Property = "Color",
	})

	UICorner.CornerRadius = UDim.new(0, 6)
	UICorner.Parent = KeybindHandler

	ElementObjs.Name = Compkiller:_RandomString()
	ElementObjs.Parent = KeybindHandler
	ElementObjs.AnchorPoint = Vector2.new(0.5, 0.5)
	ElementObjs.BackgroundTransparency = 1.000
	ElementObjs.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ElementObjs.BorderSizePixel = 0
	ElementObjs.Position = UDim2.new(0.5, 0, 0.5, 0)
	ElementObjs.Size = UDim2.new(1, -5, 1, -5)
	ElementObjs.ZIndex = Zindex + SubIndex + 10

	UIListLayout.Parent = ElementObjs
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local refreshPF = function()
		if Compkiller.PerformanceMode then
			if KeybindHandler.Size.Y.Offset > 1 then
				Compkiller:_SetNilP(KeybindHandler, Window)
			else
				Compkiller:_SetNilP(KeybindHandler, nil)
			end
		else
			Compkiller:_SetNilP(KeybindHandler, Window)
		end
	end

	_PropChanged(KeybindHandler, "Size", refreshPF)

	task.delay(0.1, refreshPF)

	local ToggleUI = function(bool)
		if bool then
			KeybindHandler.Position = UDim2.new(0, Parent.AbsolutePosition.X + 225, 0, Parent.AbsolutePosition.Y)

			Compkiller:_Animation(KeybindHandler, TweenInfo.new(0.25), {
				BackgroundTransparency = 0,
				Size = UDim2.new(0, 225, 0, UIListLayout.AbsoluteContentSize.Y + 5),
			})

			Compkiller:_Animation(UIStroke, TweenInfo.new(0.3), {
				Transparency = 0,
			})
		else
			Compkiller:_Animation(KeybindHandler, TweenInfo.new(0.3), {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 225, 0, 0),
			})

			Compkiller:_Animation(UIStroke, TweenInfo.new(0.3), {
				Transparency = 1,
			})
		end
	end

	ToggleUI(false)

	KB_Signal:Connect(ToggleUI)

	local APIRef = {
		Name = ElementAPI:GetText(),
	}

	local ModeEnum = {
		[1] = "Off",
		[2] = "Hold",
		[3] = "Toggle",
		[4] = "On",
	}

	local e_m = {
		["Off"] = 1,
		["Hold"] = 2,
		["Toggle"] = 3,
		["On"] = 4,
	}

	if ObjectType == "Toggle" then
		APIRef.Off = false
		APIRef.On = true
		APIRef.Keybind = nil
		APIRef.Mode = e_m.Off
	elseif ObjectType == "Number" then
		APIRef.Off = 1
		APIRef.On = 0
		APIRef.Keybind = nil
		APIRef.Mode = e_m.Off
	end

	local Flag = {}

	APIRef.Update = function()
		KeybindFrame:SetName(APIRef.Name)
		KeybindFrame:SetType(ModeEnum[APIRef.Mode])
	end

	local ElementAPIs = Compkiller:_LoadElement(ElementObjs, true, KB_Signal, true)

	Flag.Key = ElementAPIs:AddKeybind({
		Name = "Key",
		Default = APIRef.Keybind,
		Callback = function(v) APIRef.Keybind = v end,
	})

	Flag.Mode = ElementAPIs:AddDropdown({
		Name = "Mode",
		Default = ModeEnum[APIRef.Mode],
		Values = ModeEnum,
		Callback = function(v)
			APIRef.Mode = e_m[v]

			if APIRef.Mode == 4 then ElementAPI:SetValue(APIRef.On) end
		end,
	})

	if ObjectType == "Toggle" then
		Flag.On = ElementAPIs:AddToggle({
			Name = "ON Value",
			Default = APIRef.On,
			Callback = function(v) APIRef.On = v end,
		})

		Flag.Off = ElementAPIs:AddToggle({
			Name = "OFF Value",
			Default = APIRef.Off,
			Callback = function(v) APIRef.Off = v end,
		})
	elseif ObjectType == "Number" then
		Flag.On = ElementAPIs:AddSlider({
			Name = "ON Value",
			Default = APIRef.On,
			Min = ElementCFG.Min,
			Round = ElementCFG.Round,
			Max = ElementCFG.Max,
			Type = ElementCFG.Type,
			Callback = function(v) APIRef.On = v end,
		})

		Flag.Off = ElementAPIs:AddSlider({
			Name = "OFF Value",
			Default = APIRef.Off,
			Min = ElementCFG.Min,
			Round = ElementCFG.Round,
			Max = ElementCFG.Max,
			Type = ElementCFG.Type,
			Callback = function(v) APIRef.Off = v end,
		})
	end

	Flag.ShowInKeybindList = ElementAPIs:AddTextBox({
		Name = "Name",
		Default = APIRef.Name,
		Placeholder = "Keybind Name",
		Callback = function(v) APIRef.Name = v end,
	})

	function APIRef:GetSettings()
		APIRef.Update()

		return {
			Key = APIRef.Keybind,
			On = APIRef.On,
			Off = APIRef.Off,
			Mode = APIRef.Mode,
			Name = APIRef.Name,
		}
	end

	function APIRef:LoadSettings(cfg: KeybindSettings)
		Flag.ShowInKeybindList:SetValue(cfg.Name)
		Flag.Off:SetValue(cfg.Off)
		Flag.On:SetValue(cfg.On)
		Flag.Mode:SetValue(ModeEnum[cfg.Mode])
		Flag.Key:SetValue(cfg.Key)

		APIRef.Update()
	end

	KeybindInd:AddUpdater(Parent, function()
		if APIRef.Mode ~= 1 then
			KeybindFrame:SetVisible(ElementAPI:GetValue() == APIRef.On)
			APIRef.Update()
		else
			KeybindFrame:SetVisible(false)
		end
	end)

	_SafeConnect(Parent.InputEnded, function(Input, Typing)
		if Input.UserInputType == Enum.UserInputType.MouseButton2 and not Typing then KB_Signal:Fire(true) end
	end)

	KeybindInd:AddInputHandlers(Parent, function(Input, Typing)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.MouseButton2
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			if not Compkiller:_IsMouseOverFrame(Parent) and not Compkiller:_IsMouseOverFrame(KeybindHandler) then
				KB_Signal:Fire(false)
			end
		end

		if
			Input.KeyCode.Name == APIRef.Keybind
			or Input.KeyCode == APIRef.Keybind
			or (Input.UserInputType == Enum.UserInputType.MouseButton1 and APIRef.Keybind == "MouseLeft")
			or (Input.UserInputType == Enum.UserInputType.MouseButton2 and APIRef.Keybind == "MouseRight")
		then
			if APIRef.Mode == 2 or APIRef.Mode == 4 then
				ElementAPI:SetValue(APIRef.On)
			elseif APIRef.Mode == 3 then
				if ElementAPI:GetValue() == APIRef.On then
					ElementAPI:SetValue(APIRef.Off)
				else
					ElementAPI:SetValue(APIRef.On)
				end
			end
		end
	end, function(Input, Typing)
		if
			Input.KeyCode.Name == APIRef.Keybind
			or Input.KeyCode == APIRef.Keybind
			or (Input.UserInputType == Enum.UserInputType.MouseButton1 and APIRef.Keybind == "MouseLeft")
			or (Input.UserInputType == Enum.UserInputType.MouseButton2 and APIRef.Keybind == "MouseRight")
		then
			if APIRef.Mode == 2 then
				ElementAPI:SetValue(APIRef.Off)
			elseif APIRef.Mode == 4 then
				ElementAPI:SetValue(APIRef.On)
			end
		end
	end)

	_SafeConnect(Parent.Destroying, function()
		KeybindInd:RemoveUpdater(Parent)
		KeybindInd:RemoveInputHandlers(Parent)
		KeybindFrame:Destroy()
		Compkiller:_RemoveThemeTree(KeybindHandler)
		KeybindHandler:Destroy()
		KB_Signal:Destroy()
	end)

	return APIRef
end

function Compkiller:_AddPropertyEvent(Target: Frame, Callback: (boolean) -> any)
	_PropChanged(Target, "BackgroundTransparency", function() Callback(Target.BackgroundTransparency <= 0.9) end)
end

function Compkiller:_LoadOption(Value, TabSignal)
	local Args = {}
	local Window = Compkiller:_GetWindowFromElement(Value.Root)
	local Tween = TweenInfo.new(0.3, Enum.EasingStyle.Quint)

	function Args:AddKeybind(Config: MiniKeybind)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Keybind",
			Default = nil,
			Flag = nil,
			Callback = function() end,
			Blacklist = {},
		})

		local Keybind = Value:AddLink("Keybind", Config.Default)

		local IsBinding = false

		local IsBlacklist = function(v)
			return Config.Blacklist and (Config.Blacklist[v] or table.find(Config.Blacklist, v))
		end

		Compkiller:_Input(Keybind.Root, function()
			if IsBinding then return end

			Keybind.SetValue("...")

			local Selected = nil

			while not Selected do
				local Key = UserInputService.InputBegan:Wait()

				if
					Key.KeyCode ~= (Enum.KeyCode :: any).Unknown
					and not IsBlacklist(Key.KeyCode)
					and not IsBlacklist(Key.KeyCode.Name)
				then
					Selected = Key.KeyCode
				else
					if
						Key.UserInputType == Enum.UserInputType.MouseButton1
						and not IsBlacklist(Enum.UserInputType.MouseButton1)
						and not IsBlacklist("MouseLeft")
					then
						Selected = "MouseLeft"
					elseif
						Key.UserInputType == Enum.UserInputType.MouseButton2
						and not IsBlacklist(Enum.UserInputType.MouseButton2)
						and not IsBlacklist("MouseRight")
					then
						Selected = "MouseRight"
					end
				end
			end

			local KeyName = (typeof(Selected) == "string" and Selected) or Selected.Name

			Config.Default = KeyName

			Keybind.SetValue(Selected)

			IsBinding = false

			Config.Callback(KeyName)
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(value)
			Config.Default = value

			Keybind.SetValue(Config.Default)

			Config.Callback(Config.Default :: string)
		end

		function Args:GetValue()
			return (typeof(Config.Default) == "string" and Config.Default) or (Config.Default :: Enum.KeyCode).Name
		end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Value.Root) end

		return Args
	end

	function Args:AddHelper(Config: Helper)
		Config = Compkiller.__CONFIG(Config, {
			Text = "Information.",
			TextSize = nil,
		})

		local Helper = Value:AddLink("Helper", Config.Default)
		local Button: ImageButton = Helper.InfoButton

		Helper.Text.Parent = Window

		if Config.TextSize then Helper.Text.TextSize = Config.TextSize end

		_PropChanged(Helper.UIStroke, "Transparency", function()
			if Helper.UIStroke.Transparency > 0.9 then
				Helper.Text.Visible = false
			else
				Helper.Text.Visible = true
			end

			if Compkiller.PerformanceMode then
				if Helper.Text.Visible then
					Compkiller:_SetNilP(Helper.Text, Window)
				else
					Compkiller:_SetNilP(Helper.Text, nil)
				end
			else
				Compkiller:_SetNilP(Helper.Text, Window)
			end
		end)

		local Update = function()
			local mainText = " " .. Config.Text

			mainText = string.gsub(mainText, "\n", "\n ")

			Helper.Text.Text = mainText

			local scale = TextService:GetTextSize(
				Helper.Text.Text,
				Helper.Text.TextSize,
				Helper.Text.Font,
				Vector2.new(math.huge, math.huge)
			)

			Compkiller:_Animation(Helper.Text, TweenInfo.new(0.15), {
				Size = UDim2.fromOffset(scale.X + 50, scale.Y + 5),
			})

			return scale
		end

		local Release = function()
			local _scale = Update()

			Compkiller:_Animation(Helper.Text, TweenInfo.new(0.15), {
				TextTransparency = 1,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(Button.AbsolutePosition.X, Button.AbsolutePosition.Y + 45),
			})

			Compkiller:_Animation(Helper.UIStroke, TweenInfo.new(0.15), {
				Transparency = 1,
			})
		end

		local Hold = function()
			local scale = Update()

			if not Helper.Text.Visible then
				Helper.Text.Position = UDim2.fromOffset(Button.AbsolutePosition.X, Button.AbsolutePosition.Y + 45)
			end

			Compkiller:_Animation(Helper.Text, TweenInfo.new(0.15), {
				TextTransparency = 0.35,
				BackgroundTransparency = 0,
				Position = UDim2.fromOffset(
					Button.AbsolutePosition.X,
					Button.AbsolutePosition.Y + (40 - (scale.Y / 2))
				),
			})

			Compkiller:_Animation(Helper.UIStroke, TweenInfo.new(0.15), {
				Transparency = 0,
			})
		end

		Compkiller:_Hover(Button, Hold, Release)

		Release()

		local Args = {}

		function Args:SetValue(value) Config.Text = value end

		return Args
	end

	function Args:AddColorPicker(Config: MiniColorPicker)
		Config = Compkiller.__CONFIG(Config, {
			Default = Color3.fromRGB(255, 255, 255),
			Transparency = 0,
			Callback = function() end,
		})

		local ColorPicker: Frame, ColorFrame: Frame = Value:AddLink("ColorPicker", Config.Default)

		local Button = Compkiller:_Input(ColorPicker)

		local PickerPanel = Compkiller:_AddColorPickerPanel(Button, function(color, opc)
			Config.Default = color
			Config.Transparency = opc

			ColorFrame.BackgroundColor3 = color
			ColorFrame.BackgroundTransparency = opc

			Config.Callback(Config.Default, Config.Transparency)
		end)

		PickerPanel:SetColor(Config.Default, Config.Transparency)
		PickerPanel:Update()

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(value, opc)
			Config.Default = value
			Config.Transparency = opc

			PickerPanel:SetColor(value, opc)

			PickerPanel:Update()

			Config.Callback(value, opc)
		end

		function Args:GetValue()
			return {
				ColorPicker = {
					Color = Config.Default,
					Transparency = Config.Transparency,
				},
			}
		end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Value.Root) end

		return Args
	end

	function Args:AddToggle(Config: MiniToggle)
		Config = Compkiller.__CONFIG(Config, {
			Flag = nil,
			Default = false,
			TextSize = nil,
			ToggleColor = nil,
			ToggleColor_open = nil,
			ToggleColor_close = nil,
			Callback = function() end,
		})

		if Config.TextSize then
			Value.BlockText.TextSize = Config.TextSize

			local heightAdjustment = math.max(0, Config.TextSize - 14)
			Value.Root.Size = UDim2.new(1, -1, 0, 30 + heightAdjustment)
		end

		local OpenColor = Config.ToggleColor_open or Config.ToggleColor
		local CloseColor = Config.ToggleColor_close

		local Toggle = Value:AddLink("Toggle", Config.Default, OpenColor, CloseColor)

		if Compkiller.default_Toggle == "on" then task.defer(function() Config.Callback(Config.Default) end) end

		_SafeConnect(Toggle.Input.MouseButton1Click, function()
			Config.Default = not Config.Default

			Toggle.ChangeValue(Config.Default)

			Config.Callback(Config.Default)
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(value)
			Config.Default = value

			Toggle.ChangeValue(Config.Default)

			Config.Callback(Config.Default)
		end

		function Args:GetValue() return Config.Default end

		function Args:SetVisible(bool) Value.Root.Visible = bool end

		function Args:GetVisible() return Value.Root.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Value.Root) end

		return Args
	end

	function Args:AddOption()
		local Element: ImageButton = Value:AddLink("Option")
		local BaseZ_Index = math.random(1, 15) * 100

		local Signal = Compkiller.__SIGNAL(false)
		Compkiller:_TrackSignal(Element, Signal)

		local ExtractElement = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local Elements = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")
		local Toggl = false

		local ToggleUI = function(bool)
			local IsSameValue = bool == Toggl

			Toggl = bool

			local MainPosition = UDim2.fromOffset(Element.AbsolutePosition.X, Element.AbsolutePosition.Y + 80)
			local DropPosition = UDim2.fromOffset(MainPosition.X.Offset, MainPosition.Y.Offset + 15)
			local MUL = Window.AbsoluteSize.Y / 2

			if MainPosition.Y.Offset > MUL then
				MainPosition = UDim2.fromOffset(Element.AbsolutePosition.X, Element.AbsolutePosition.Y + 45)
				DropPosition = UDim2.fromOffset(MainPosition.X.Offset, MainPosition.Y.Offset - 25)
				ExtractElement.AnchorPoint = Vector2.new(0, 1)
			else
				ExtractElement.AnchorPoint = Vector2.new(0, 0)
			end

			if bool then
				Signal:Fire(true)

				if not IsSameValue then ExtractElement.Position = DropPosition end

				Compkiller:_Animation(ExtractElement, Tween, {
					Position = MainPosition,
					BackgroundTransparency = 0,
					Size = UDim2.new(0, 225, 0, UIListLayout.AbsoluteContentSize.Y),
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 0,
				})
			else
				Signal:Fire(false)

				Compkiller:_Animation(ExtractElement, Tween, {
					Position = DropPosition,
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 225, 0, UIListLayout.AbsoluteContentSize.Y - 10),
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 1,
				})
			end
		end

		Compkiller:_AddPropertyEvent(ExtractElement, function(bool)
			ExtractElement.Visible = bool

			if Compkiller.PerformanceMode then
				if ExtractElement.Visible then
					Compkiller:_SetNilP(ExtractElement, Window)
				else
					Compkiller:_SetNilP(ExtractElement, nil)
				end
			else
				Compkiller:_SetNilP(ExtractElement, Window)
			end
		end)

		Compkiller:_AddDragBlacklist(ExtractElement)

		ExtractElement.Name = Compkiller:_RandomString()
		ExtractElement.Parent = Window
		ExtractElement.BackgroundColor3 = Compkiller.Colors.BlockBackground
		ExtractElement.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ExtractElement.BorderSizePixel = 0
		ExtractElement.ClipsDescendants = true
		ExtractElement.Position = UDim2.new(123, 0, 123, 0)
		ExtractElement.Size = UDim2.new(0, 225, 0, 35)
		ExtractElement.ZIndex = BaseZ_Index
		ExtractElement.Visible = false
		ExtractElement.ClipsDescendants = true

		table.insert(Compkiller.Elements.BlockBackground, {
			Element = ExtractElement,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.HighStrokeColor
		UIStroke.Parent = ExtractElement

		table.insert(Compkiller.Elements.HighStrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 6)
		UICorner.Parent = ExtractElement

		Elements.Name = Compkiller:_RandomString()
		Elements.Parent = ExtractElement
		Elements.AnchorPoint = Vector2.new(0.5, 0.5)
		Elements.BackgroundTransparency = 1.000
		Elements.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Elements.BorderSizePixel = 0
		Elements.Position = UDim2.new(0.5, 0, 0.5, 0)
		Elements.Size = UDim2.new(1, -5, 1, -1)
		Elements.ZIndex = BaseZ_Index + 20

		UIListLayout.Parent = Elements
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 0)

		ToggleUI(false)

		_SafeConnect(Element.MouseButton1Click, function() ToggleUI(true) end)

		Compkiller:_TrackConnection(
			ExtractElement,
			_SafeConnect(UserInputService.InputBegan, function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					if
						Toggl
						and not Compkiller:_IsMouseOverFrame(ExtractElement)
						and not Compkiller:_IsMouseOverFrame(Element)
					then
						ToggleUI(false)
					end
				end
			end)
		)

		return Compkiller:_LoadElement(Elements, true, Signal)
	end

	return Args
end

function Compkiller:_LoadDropdown(BaseParent: TextButton, Callback: (any) -> any)
	local Window = Compkiller:_GetWindowFromElement(BaseParent)

	local BaseZ_Index = BaseParent.ZIndex + (math.random(1, 15) * 100)

	local DropdownWindow = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local ScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout = Instance.new("UIListLayout")
	local ToggleDb = Compkiller.__SIGNAL(false)
	local EventOut = Compkiller.__SIGNAL(0)
	Compkiller:_TrackSignal(BaseParent, ToggleDb)
	Compkiller:_TrackSignal(BaseParent, EventOut)

	DropdownWindow.Name = Compkiller:_RandomString()
	DropdownWindow.Parent = Window
	DropdownWindow.BackgroundColor3 = Compkiller.Colors.BlockBackground
	DropdownWindow.BorderColor3 = Color3.fromRGB(0, 0, 0)
	DropdownWindow.BorderSizePixel = 0
	DropdownWindow.Position = UDim2.new(123, 0, 123, 0)
	DropdownWindow.Size = UDim2.new(0, 190, 0, 200)
	DropdownWindow.ZIndex = BaseZ_Index

	table.insert(Compkiller.Elements.BlockBackground, {
		Element = DropdownWindow,
		Property = "BackgroundColor3",
	})

	Compkiller:_AddDragBlacklist(DropdownWindow)
	Compkiller:_AddPropertyEvent(DropdownWindow, function(v)
		DropdownWindow.Visible = v

		if Compkiller.PerformanceMode then
			if DropdownWindow.Visible then
				Compkiller:_SetNilP(DropdownWindow, Window)
			else
				Compkiller:_SetNilP(DropdownWindow, nil)
			end
		else
			Compkiller:_SetNilP(DropdownWindow, Window)
		end
	end)

	UIStroke.Color = Compkiller.Colors.HighStrokeColor
	UIStroke.Parent = DropdownWindow

	table.insert(Compkiller.Elements.HighStrokeColor, {
		Element = UIStroke,
		Property = "Color",
	})

	UICorner.CornerRadius = UDim.new(0, 6)
	UICorner.Parent = DropdownWindow

	ScrollingFrame.Parent = DropdownWindow
	ScrollingFrame.Active = true
	ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ScrollingFrame.BackgroundTransparency = 1.000
	ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ScrollingFrame.Size = UDim2.new(1, -5, 1, -5)
	ScrollingFrame.ZIndex = BaseZ_Index + 5
	ScrollingFrame.BottomImage = ""
	ScrollingFrame.ScrollBarThickness = 0
	ScrollingFrame.TopImage = ""

	UIListLayout.Parent = ScrollingFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 10)

	_PropChanged(
		UIListLayout,
		"AbsoluteContentSize",
		function()
			ScrollingFrame.CanvasSize =
				UDim2.fromOffset(UIListLayout.AbsoluteContentSize.X, UIListLayout.AbsoluteContentSize.Y)
		end
	)

	local ToggleUI = function(bool)
		local IsSame = ToggleDb:GetValue() == bool

		EventOut:Fire(bool)
		ToggleDb:Fire(bool)

		local MUL = Window.AbsoluteSize.Y / 2

		local MainPosition = UDim2.fromOffset(BaseParent.AbsolutePosition.X + 1, BaseParent.AbsolutePosition.Y + 80)
		local DropPosition = UDim2.fromOffset(MainPosition.X.Offset, MainPosition.Y.Offset + 25)

		if MainPosition.Y.Offset > MUL then
			MainPosition = UDim2.fromOffset(BaseParent.AbsolutePosition.X + 1, BaseParent.AbsolutePosition.Y + 55)
			DropPosition = UDim2.fromOffset(MainPosition.X.Offset, MainPosition.Y.Offset - 25)

			DropdownWindow.AnchorPoint = Vector2.new(0, 1)
		else
			DropdownWindow.AnchorPoint = Vector2.zero
		end

		if bool then
			if not IsSame then DropdownWindow.Position = DropPosition end

			Compkiller:_Animation(DropdownWindow, TweenInfo.new(0.2), {
				BackgroundTransparency = 0,
				Position = MainPosition,
				Size = UDim2.new(
					0,
					BaseParent.AbsoluteSize.X - 1,
					0,
					math.clamp(UIListLayout.AbsoluteContentSize.Y + 10, 10, 200)
				),
			})

			Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
				Transparency = 0,
			})
		else
			Compkiller:_Animation(DropdownWindow, TweenInfo.new(0.2), {
				BackgroundTransparency = 1,
				Position = DropPosition,
				Size = UDim2.new(
					0,
					BaseParent.AbsoluteSize.X - 1,
					0,
					math.clamp(UIListLayout.AbsoluteContentSize.Y / 1.5, 10, 200)
				),
			})

			Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
				Transparency = 1,
			})
		end
	end

	ToggleUI(false)

	local SpamUpdate, _Delay = false, tick()
	local __signals = {}
	local Buttons = {}
	local Default = nil
	local Values = nil
	local IsMulti = false
	local DataFrame = nil

	local DrawButton = function()
		local DropdownItem = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local BlockLine = Instance.new("Frame")

		DropdownItem.Name = Compkiller:_RandomString()
		DropdownItem.BackgroundTransparency = 1.000
		DropdownItem.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DropdownItem.BorderSizePixel = 0
		DropdownItem.Size = UDim2.new(1, -1, 0, 20)
		DropdownItem.ZIndex = BaseZ_Index + 6

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = DropdownItem
		BlockText.AnchorPoint = Vector2.new(0, 0.5)
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 5, 0.5, 0)
		BlockText.Size = UDim2.new(1, -10, 0, 25)
		BlockText.ZIndex = BaseZ_Index + 6
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = ""
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 13.000
		BlockText.TextTransparency = 0.500
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = DropdownItem
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -6, 0, 1)
		BlockLine.ZIndex = BaseZ_Index + 7

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		return {
			BlockText = BlockText,
			DropdownItem = DropdownItem,
			BlockLine = BlockLine,
		}
	end

	local ClearDropdown = function()
		for i, v in next, ScrollingFrame:GetChildren() do
			if v:IsA("Frame") then
				Compkiller.RuntimeStats.DropdownItemsCleared += 1
				Compkiller:_RemoveThemeTree(v)
				v:Destroy()
			end
		end

		for i, v in next, __signals do
			ToggleDb:Disconnect(v)
		end
		table.clear(__signals)
		table.clear(Buttons)
		DataFrame = nil
	end

	local IsDefault = function(v)
		return (typeof(Default) == "table" and (Default[v] or table.find(Default, v))) or Default == v
	end

	local MatchDefault = function(v, DataFrame)
		return (typeof(DataFrame) == "table" and (DataFrame[v] or table.find(DataFrame, v))) or DataFrame == v
	end

	local UpdateDropdown = function()
		Compkiller.RuntimeStats.DropdownRebuilds += 1
		if IsMulti then DataFrame = {} end

		for i, v in next, Values do
			local bth = DrawButton()
			Compkiller.RuntimeStats.DropdownItemsCreated += 1

			bth.BlockText.Text = tostring(v)

			bth.DropdownItem.Parent = ScrollingFrame

			bth.Value = v
			table.insert(Buttons, bth)

			table.insert(
				__signals,
				ToggleDb:Connect(function(bool)
					if bool then
						Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
							TextTransparency = ((IsDefault(v) or MatchDefault(v, DataFrame)) and 0) or 0.5,
						})

						Compkiller:_Animation(bth.BlockLine, TweenInfo.new(0.2), {
							BackgroundTransparency = 0,
						})
					else
						Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
							TextTransparency = 1,
						})

						Compkiller:_Animation(bth.BlockLine, TweenInfo.new(0.2), {
							BackgroundTransparency = 1,
						})
					end
				end)
			)

			if ToggleDb:GetValue() then
				Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
					TextTransparency = ((IsDefault(v) or MatchDefault(v, DataFrame)) and 0) or 0.5,
				})
			end

			if IsDefault(v) and not IsMulti then DataFrame = bth end

			if IsMulti then
				if IsDefault(v) or MatchDefault(v, DataFrame) then
					DataFrame[v] = true
				else
					DataFrame[v] = false
				end

				Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
					TextTransparency = ((MatchDefault(v, DataFrame)) and 0) or 0.5,
				})

				Compkiller:_Input(bth.DropdownItem, function()
					DataFrame[v] = not DataFrame[v]

					Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
						TextTransparency = ((MatchDefault(v, DataFrame)) and 0) or 0.5,
					})

					Callback(DataFrame)
				end)
			else
				Compkiller:_Input(bth.DropdownItem, function()
					if DataFrame then
						Compkiller:_Animation(DataFrame.BlockText, TweenInfo.new(0.2), {
							TextTransparency = ((IsDefault(v) or MatchDefault(v, DataFrame)) and 0) or 0.5,
						})
					end

					Default = v

					DataFrame = bth

					Compkiller:_Animation(bth.BlockText, TweenInfo.new(0.2), {
						TextTransparency = ((IsDefault(v) or MatchDefault(v, DataFrame)) and 0) or 0.5,
					})

					Callback(DataFrame.Value)

					ToggleUI(false)
				end)
			end
		end
	end

	_SafeConnect(BaseParent.MouseButton1Click, function()
		if SpamUpdate then
			ClearDropdown()
			UpdateDropdown()
		end

		local isCurrentlyOpen = ToggleDb:GetValue()
		ToggleUI(not isCurrentlyOpen)
	end)

	Compkiller:_TrackConnection(
		BaseParent,
		_SafeConnect(UserInputService.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				if
					not Compkiller:_IsMouseOverFrame(DropdownWindow) and not Compkiller:_IsMouseOverFrame(BaseParent)
				then
					ToggleUI(false)
				end
			end
		end)
	)

	local Args = {}

	function Args:SetDefault(v)
		Default = v
		for _, ButtonData in next, Buttons do
			Compkiller:_Animation(ButtonData.BlockText, TweenInfo.new(0.2), {
				TextTransparency = (IsDefault(ButtonData.Value) and 0) or 0.5,
			})
		end
	end

	function Args:SetData(Def, Val, Multi, Vis)
		if Vis and ((tick() - _Delay) <= 0.5 or #Val > 10) then
			_Delay = tick()
			SpamUpdate = true
		else
			SpamUpdate = false
		end

		IsMulti = Multi
		Default = Def
		Values = Val

		if Vis and not SpamUpdate then
			ClearDropdown()
			UpdateDropdown()
		end
	end

	function Args:Refersh()
		ClearDropdown()
		UpdateDropdown()
	end

	Args.EventOut = EventOut

	return Args
end

function Compkiller:_LoadElement(Parent: Frame, EnabledLine: boolean, Signal, DisableStackKeybind)
	local Zindex = Parent.ZIndex + 1
	local Tween = TweenInfo.new(0.25, Enum.EasingStyle.Quint)

	local Args = {}

	function Args:AddToggle(Config: Toggle)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Toggle",
			Default = false,
			Flag = nil,
			Risky = false,
			TextSize = nil,
			ToggleColor = nil,
			ToggleColor_open = nil,
			ToggleColor_close = nil,
			Callback = function() end,
		})

		local Block = Compkiller:_CreateBlock(Signal)

		Block:SetParent(Parent)

		Block:SetText(Config.Name)

		if Config.TextSize then
			Block:SetTextSize(Config.TextSize)

			local heightAdjustment = math.max(0, Config.TextSize - 14)
			Block.Root.Size = UDim2.new(1, -1, 0, 30 + heightAdjustment)
		end

		if Config.Risky then Block:SetTextColor(Compkiller.Colors.Risky) end

		Block:SetLine(EnabledLine)

		Block:SetVisible(Signal:GetValue())

		local OpenColor = Config.ToggleColor_open or Config.ToggleColor
		local CloseColor = Config.ToggleColor_close

		local Toggle = Block:AddLink("Toggle", Config.Default, OpenColor, CloseColor)

		if Compkiller.default_Toggle == "on" then task.defer(function() Config.Callback(Config.Default) end) end

		_SafeConnect(Toggle.Input.MouseButton1Click, function()
			Config.Default = not Config.Default

			Toggle.ChangeValue(Config.Default)

			Block:SetTransparency((Config.Default and 0) or 0.25)

			Config.Callback(Config.Default)
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(value)
			Config.Default = value

			Toggle.ChangeValue(Config.Default)

			Block:SetTransparency((Config.Default and 0) or 0.25)

			Config.Callback(Config.Default)
		end

		Args.Signal = Signal:Connect(function(bool) Block:SetVisible(bool) end)

		Args.Link = Compkiller:_LoadOption(Block)

		function Args:GetValue() return Config.Default end

		function Args:SetText(str: string) Block:SetText(str or Config.Name) end

		function Args:GetText() return Block:GetText() end

		function Args:SetVisible(bool) Block.Root.Visible = bool end

		function Args:GetVisible() return Block.Root.Visible end

		if not DisableStackKeybind then
			local AutoKeybind = Compkiller:_KeybindHandler(Block.Root, "Toggle", Args, Signal, Zindex, Config)

			Args.AutoKeybind = AutoKeybind
		end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Block.Root) end

		return Args
	end

	function Args:AddKeybind(Config: Keybind)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Keybind",
			Default = nil,
			Flag = nil,
			Callback = function() end,
			Blacklist = {},
		})

		local Block = Compkiller:_CreateBlock(Signal)

		Block:SetParent(Parent)

		Block:SetText(Config.Name)

		Block:SetLine(EnabledLine)

		Block:SetVisible(Signal:GetValue())

		local Keybind = Block:AddLink("Keybind", Config.Default)

		local IsBinding = false

		local IsBlacklist = function(v)
			return Config.Blacklist and (Config.Blacklist[v] or table.find(Config.Blacklist, v))
		end

		Compkiller:_Input(Keybind.Root, function()
			if IsBinding then return end

			Keybind.SetValue("...")

			local Selected = nil

			while not Selected do
				local Key = UserInputService.InputBegan:Wait()

				if
					Key.KeyCode ~= (Enum.KeyCode :: any).Unknown
					and not IsBlacklist(Key.KeyCode)
					and not IsBlacklist(Key.KeyCode.Name)
				then
					Selected = Key.KeyCode
				else
					if
						Key.UserInputType == Enum.UserInputType.MouseButton1
						and not IsBlacklist(Enum.UserInputType.MouseButton1)
						and not IsBlacklist("MouseLeft")
					then
						Selected = "MouseLeft"
					elseif
						Key.UserInputType == Enum.UserInputType.MouseButton2
						and not IsBlacklist(Enum.UserInputType.MouseButton2)
						and not IsBlacklist("MouseRight")
					then
						Selected = "MouseRight"
					end
				end
			end

			local KeyName = typeof(Selected) == "string" and Selected or Selected.Name

			Config.Default = KeyName

			Keybind.SetValue(Selected)

			IsBinding = false

			Config.Callback(KeyName)
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetText(str: string) Block:SetText(str or Config.Name) end

		function Args:GetText() return Block:GetText() end

		function Args:SetValue(value)
			Config.Default = value

			Keybind.SetValue(Config.Default)

			Config.Callback(Config.Default :: string)
		end

		Args.Signal = Signal:Connect(function(bool) Block:SetVisible(bool) end)

		Args.Link = Compkiller:_LoadOption(Block)

		function Args:GetValue()
			return (typeof(Config.Default) == "string" and Config.Default) or (Config.Default :: Enum.KeyCode).Name
		end

		function Args:SetVisible(bool) Block.Root.Visible = bool end

		function Args:GetVisible() return Block.Root.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	function Args:AddColorPicker(Config: ColorPicker)
		Config = Compkiller.__CONFIG(Config, {
			Name = "ColorPicker",
			Default = Color3.fromRGB(255, 255, 255),
			Flag = nil,
			Transparency = 0,
			Callback = function() end,
		})

		local Block = Compkiller:_CreateBlock(Signal)

		Block:SetParent(Parent)

		Block:SetText(Config.Name)

		Block:SetLine(EnabledLine)

		Block:SetVisible(Signal:GetValue())

		local ColorPicker: Frame, ColorFrame: Frame = Block:AddLink("ColorPicker", Config.Default)

		local Button = Compkiller:_Input(ColorPicker)

		local PickerPanel = Compkiller:_AddColorPickerPanel(Button, function(color, opc)
			Config.Default = color
			Config.Transparency = opc

			ColorFrame.BackgroundColor3 = color
			ColorFrame.BackgroundTransparency = opc

			Config.Callback(Config.Default, Config.Transparency)
		end)

		PickerPanel:SetColor(Config.Default, Config.Transparency)
		PickerPanel:Update()

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(value, opc)
			Config.Default = value
			Config.Transparency = opc

			PickerPanel:SetColor(value, opc)
			PickerPanel:Update()

			Config.Callback(value, opc)
		end

		function Args:SetText(str: string) Block:SetText(str or Config.Name) end

		function Args:GetText() return Block:GetText() end

		Args.Signal = Signal:Connect(function(bool) Block:SetVisible(bool) end)

		Args.Link = Compkiller:_LoadOption(Block)

		function Args:GetValue()
			return {
				ColorPicker = {
					Color = Config.Default,
					Transparency = Config.Transparency,
				},
			}
		end

		function Args:SetVisible(bool) Block.Root.Visible = bool end

		function Args:GetVisible() return Block.Root.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	function Args:AddButtonRow(Config: ButtonRow)
		Config = Compkiller.__CONFIG(Config, {
			Buttons = {},
		})

		if #Config.Buttons == 0 then return end

		local ButtonRowFrame = Instance.new("Frame")
		local BlockLine = Instance.new("Frame")
		local ButtonContainer = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(ButtonRowFrame) end

		ButtonRowFrame.Name = Compkiller:_RandomString()
		ButtonRowFrame.Parent = Parent
		ButtonRowFrame.BackgroundTransparency = 1.000
		ButtonRowFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ButtonRowFrame.BorderSizePixel = 0
		ButtonRowFrame.Size = UDim2.new(1, -1, 0, 30)
		ButtonRowFrame.ZIndex = Zindex + 5

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = ButtonRowFrame
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 6

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		ButtonContainer.Name = Compkiller:_RandomString()
		ButtonContainer.Parent = ButtonRowFrame
		ButtonContainer.AnchorPoint = Vector2.new(0.5, 0.5)
		ButtonContainer.BackgroundTransparency = 1.000
		ButtonContainer.BorderSizePixel = 0
		ButtonContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
		ButtonContainer.Size = UDim2.new(1, -15, 1, -5)
		ButtonContainer.ZIndex = Zindex + 7

		UIListLayout.Parent = ButtonContainer
		UIListLayout.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 5)

		local buttonCount = #Config.Buttons
		local buttonWidth = 1 / buttonCount

		for i, buttonConfig in ipairs(Config.Buttons) do
			local Frame = Instance.new("Frame")
			local UIStroke = Instance.new("UIStroke")
			local UICorner = Instance.new("UICorner")
			local TextLabel = Instance.new("TextLabel")

			Frame.Parent = ButtonContainer
			Frame.BackgroundColor3 = buttonConfig.BackgroundColor3 or Compkiller.Colors.Highlight
			Frame.BackgroundTransparency = 0.100
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.Size = UDim2.new(buttonWidth, -5 * (buttonCount - 1) / buttonCount, 1, 0)
			Frame.ZIndex = Zindex + 8
			Frame.LayoutOrder = i

			if not buttonConfig.BackgroundColor3 then
				table.insert(Compkiller.Elements.Highlight, {
					Element = Frame,
					Property = "BackgroundColor3",
				})
			end

			UIStroke.Color = Compkiller.Colors.StrokeColor
			UIStroke.Parent = Frame

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke,
				Property = "Color",
			})

			UICorner.CornerRadius = UDim.new(0, 3)
			UICorner.Parent = Frame

			TextLabel.Parent = Frame
			TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			TextLabel.BackgroundTransparency = 1.000
			TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.BorderSizePixel = 0
			TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
			TextLabel.Size = UDim2.new(1, 0, 1, 0)
			TextLabel.ZIndex = Zindex + 9
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.Text = buttonConfig.Name
			TextLabel.TextColor3 = buttonConfig.TextColor3 or Compkiller.Colors.SwitchColor
			TextLabel.TextSize = buttonConfig.TextSize or 12
			TextLabel.TextStrokeTransparency = 0.900

			if not buttonConfig.TextColor3 then
				table.insert(Compkiller.Elements.SwitchColor, {
					Element = TextLabel,
					Property = "TextColor3",
				})
			end

			Compkiller:_Hover(Frame, function()
				if Signal:GetValue() then
					Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
						BackgroundTransparency = 0,
					})
				end
			end, function()
				if Signal:GetValue() then
					Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
						BackgroundTransparency = 0.1,
					})
				end
			end)

			Compkiller:_Input(Frame, function()
				if buttonConfig.Callback then buttonConfig.Callback() end
			end)
		end

		local ReturnArgs = {}

		ReturnArgs.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.500,
				})
			else
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
			end
		end)

		function ReturnArgs:SetVisible(bool) ButtonRowFrame.Visible = bool end

		function ReturnArgs:GetVisible() return ButtonRowFrame.Visible end

		return ReturnArgs
	end

	function Args:AddButton(Config: Button)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Button",
			TextColor3 = nil,
			BackgroundColor3 = nil,
			TextSize = 12,
			Callback = function() end,
		})

		local Button = Instance.new("Frame")
		local BlockLine = Instance.new("Frame")
		local Frame = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local TextLabel = Instance.new("TextLabel")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(Button) end

		Button.Name = Compkiller:_RandomString()
		Button.Parent = Parent
		Button.BackgroundTransparency = 1.000
		Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Button.BorderSizePixel = 0
		Button.Size = UDim2.new(1, -1, 0, 30)
		Button.ZIndex = Zindex + 5

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = Button
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 6

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		Frame.Parent = Button
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)

		Frame.BackgroundColor3 = Config.BackgroundColor3 or Compkiller.Colors.Highlight
		Frame.BackgroundTransparency = 0.100
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.Size = UDim2.new(1, -15, 1, -5)
		Frame.ZIndex = Zindex + 7

		if not Config.BackgroundColor3 then
			table.insert(Compkiller.Elements.Highlight, {
				Element = Frame,
				Property = "BackgroundColor3",
			})
		end

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = Frame

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = Frame

		TextLabel.Parent = Frame
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.BackgroundTransparency = 1.000
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.ZIndex = Zindex + 8
		TextLabel.Font = Enum.Font.GothamMedium
		TextLabel.Text = Config.Name

		TextLabel.TextColor3 = Config.TextColor3 or Compkiller.Colors.SwitchColor
		TextLabel.TextSize = Config.TextSize
		TextLabel.TextStrokeTransparency = 0.900

		if not Config.TextColor3 then
			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TextLabel,
				Property = "TextColor3",
			})
		end

		Compkiller:_Hover(Frame, function()
			if Signal:GetValue() then
				Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
					BackgroundTransparency = 0,
				})
			end
		end, function()
			if Signal:GetValue() then
				Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.1,
				})
			end
		end)

		Compkiller:_Input(Frame, function() Config.Callback() end)

		local Args = {}

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.35), {
					BackgroundTransparency = 0.500,
				})

				Compkiller:_Animation(Frame, TweenInfo.new(0.35), {
					BackgroundTransparency = 0.1,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.35), {
					Transparency = 0,
				})

				Compkiller:_Animation(TextLabel, TweenInfo.new(0.35), {
					TextStrokeTransparency = 0.900,
					TextTransparency = 0,
				})
			else
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.35), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(Frame, TweenInfo.new(0.35), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.35), {
					Transparency = 1,
				})

				Compkiller:_Animation(TextLabel, TweenInfo.new(0.35), {
					TextStrokeTransparency = 1,
					TextTransparency = 1,
				})
			end
		end)

		function Args:SetText(t)
			Config.Name = t
			TextLabel.Text = Config.Name
		end

		function Args:GetText() return TextLabel.Text end

		function Args:SetVisible(bool) Button.Visible = bool end

		function Args:GetVisible() return Button.Visible end

		return Args
	end

	function Args:AddSlider(Config: Slider)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Slider",
			Default = 50,
			Min = 0,
			Max = 100,
			Type = "",
			Round = 0,
			Callback = function() end,
		})

		local SliderRange = Config.Max - Config.Min
		local SliderLower = math.min(Config.Min, Config.Max)
		local SliderUpper = math.max(Config.Min, Config.Max)
		local ThumbDiameter = 13

		local NormalizeValue = function(Value)
			local NumericValue = tonumber(Value) or Config.Min
			NumericValue = math.clamp(NumericValue, SliderLower, SliderUpper)
			if NumericValue == Config.Min or NumericValue == Config.Max then return NumericValue end
			return math.clamp(Compkiller:_Rounding(NumericValue, Config.Round), SliderLower, SliderUpper)
		end

		local ValueToScale = function(Value)
			if SliderRange == 0 then return 0 end
			return math.clamp((NormalizeValue(Value) - Config.Min) / SliderRange, 0, 1)
		end

		local ThumbPosition = function(Scale)
			return UDim2.new(Scale, (0.5 - Scale) * ThumbDiameter, 0.5, 0)
		end

		Config.Default = NormalizeValue(Config.Default)

		local Slider = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local BlockLine = Instance.new("Frame")
		local SliderBar = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local SliderInput = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local Frame = Instance.new("Frame")
		local UICorner_3 = Instance.new("UICorner")
		local UIScale = Instance.new("UIScale")
		local ValueText = Instance.new("TextLabel")

		Compkiller:_AddDragBlacklist(Slider)

		Slider.Name = Compkiller:_RandomString()
		Slider.Parent = Parent
		Slider.BackgroundTransparency = 1.000
		Slider.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Slider.BorderSizePixel = 0
		Slider.Size = UDim2.new(1, -1, 0, 45)
		Slider.ZIndex = Zindex + 1

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = Slider
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0, 1)
		BlockText.Size = UDim2.new(1, -20, 0, 25)
		BlockText.ZIndex = Zindex + 2
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Name
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 14.000
		BlockText.TextTransparency = 0.100
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = Slider
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 2
		BlockLine.Visible = EnabledLine or false

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		SliderBar.Name = Compkiller:_RandomString()
		SliderBar.Parent = Slider
		SliderBar.AnchorPoint = Vector2.new(0.5, 1)
		SliderBar.BackgroundColor3 = Compkiller.Colors.DropColor
		SliderBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SliderBar.BorderSizePixel = 0
		SliderBar.ClipsDescendants = false
		SliderBar.Position = UDim2.new(0.5, 0, 1, -9)
		SliderBar.Size = UDim2.new(1, -25, 0, 10)
		SliderBar.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.DropColor, {
			Element = SliderBar,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = SliderBar

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 6)
		UICorner.Parent = SliderBar

		SliderInput.Name = Compkiller:_RandomString()
		SliderInput.Parent = SliderBar
		SliderInput.AnchorPoint = Vector2.new(0, 0.5)
		SliderInput.BackgroundColor3 = Compkiller.Colors.Highlight
		SliderInput.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SliderInput.BorderSizePixel = 0
		SliderInput.Position = UDim2.new(0, 0, 0.5, 0)
		SliderInput.Size = UDim2.new(ValueToScale(Config.Default), 0, 1, 0)
		SliderInput.ZIndex = Zindex + 4

		table.insert(Compkiller.Elements.Highlight, {
			Element = SliderInput,
			Property = "BackgroundColor3",
		})

		UICorner_2.CornerRadius = UDim.new(0, 6)
		UICorner_2.Parent = SliderInput

		Frame.Parent = SliderBar
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.BackgroundColor3 = Compkiller.Colors.SwitchColor
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Position = ThumbPosition(ValueToScale(Config.Default))
		Frame.Rotation = 45.000
		Frame.Size = UDim2.new(1, 0, 1, 0)
		Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
		Frame.ZIndex = Zindex + 6

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = Frame,
			Property = "BackgroundColor3",
		})

		UICorner_3.CornerRadius = UDim.new(3, 0)
		UICorner_3.Parent = Frame

		UIScale.Parent = Frame
		UIScale.Scale = 1.300

		ValueText.Name = Compkiller:_RandomString()
		ValueText.Parent = Slider
		ValueText.BackgroundTransparency = 1.000
		ValueText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueText.BorderSizePixel = 0
		ValueText.Position = UDim2.new(0, 12, 0, 1)
		ValueText.Size = UDim2.new(1, -20, 0, 25)
		ValueText.ZIndex = Zindex + 4
		ValueText.Font = Enum.Font.GothamBold
		ValueText.Text = tostring(Config.Default) .. tostring(Config.Type)
		ValueText.TextColor3 = Compkiller.Colors.SwitchColor
		ValueText.TextSize = 13.000
		ValueText.TextTransparency = 0.050
		ValueText.TextXAlignment = Enum.TextXAlignment.Right

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = ValueText,
			Property = "TextColor3",
		})

		Compkiller:_Hover(SliderBar, function()
			if Signal:GetValue() then
				Compkiller:_Animation(ValueText, TweenInfo.new(0.2), {
					TextTransparency = 0,
				})
			end
		end, function()
			if Signal:GetValue() then
				Compkiller:_Animation(ValueText, TweenInfo.new(0.2), {
					TextTransparency = 0.050,
				})
			end
		end)

		local IsHold = false
		local DragChangedConnection = nil
		local DragEndedConnection = nil
		local SliderTween = nil
		local ThumbTween = nil

		local StopDragging = function()
			IsHold = false
			if DragChangedConnection then
				DragChangedConnection:Disconnect()
				DragChangedConnection = nil
			end
			if DragEndedConnection then
				DragEndedConnection:Disconnect()
				DragEndedConnection = nil
			end
		end

		local Update = function(Input)
			local HalfThumb = math.min(ThumbDiameter * 0.5, SliderBar.AbsoluteSize.X * 0.5)
			local TrackStart = SliderBar.AbsolutePosition.X + HalfThumb
			local TrackWidth = math.max(SliderBar.AbsoluteSize.X - (HalfThumb * 2), 1)
			local SizeScale = math.clamp((Input.Position.X - TrackStart) / TrackWidth, 0, 1)

			local Main = ((Config.Max - Config.Min) * SizeScale) + Config.Min
			local Value
			if SizeScale <= 0 then
				Value = Config.Min
			elseif SizeScale >= 1 then
				Value = Config.Max
			else
				Value = NormalizeValue(Main)
			end
			local VisualScale = ValueToScale(Value)

			if SliderTween then SliderTween:Cancel() end
			if ThumbTween then ThumbTween:Cancel() end
			SliderTween = Compkiller:_Animation(SliderInput, TweenInfo.new(0.2), {
				Size = UDim2.new(VisualScale, 0, 1, 0),
			})
			ThumbTween = Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
				Position = ThumbPosition(VisualScale),
			})

			Config.Default = Value

			ValueText.Text = tostring(Config.Default) .. tostring(Config.Type)

			Config.Callback(Value)
		end

		do
			_SafeConnect(SliderBar.InputBegan, function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					StopDragging()
					IsHold = true
					Update(Input)

					DragChangedConnection = _SafeConnect(UserInputService.InputChanged, function(ChangedInput)
						if
							IsHold
							and (
								ChangedInput.UserInputType == Enum.UserInputType.MouseMovement
								or ChangedInput.UserInputType == Enum.UserInputType.Touch
							)
						then
							Update(ChangedInput)
						end
					end)
					DragEndedConnection = _SafeConnect(UserInputService.InputEnded, function(EndedInput)
						if
							EndedInput.UserInputType == Enum.UserInputType.MouseButton1
							or EndedInput.UserInputType == Enum.UserInputType.Touch
						then
							StopDragging()
						end
					end)
				end
			end)

			_SafeConnect(Slider.Destroying, function()
				StopDragging()
				if SliderTween then
					SliderTween:Cancel()
					SliderTween = nil
				end
				if ThumbTween then
					ThumbTween:Cancel()
					ThumbTween = nil
				end
			end)
		end

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(Value)
			Config.Default = NormalizeValue(Value)
			local VisualScale = ValueToScale(Config.Default)

			ValueText.Text = tostring(Config.Default) .. tostring(Config.Type)

			if SliderTween then SliderTween:Cancel() end
			if ThumbTween then ThumbTween:Cancel() end
			SliderTween = Compkiller:_Animation(SliderInput, TweenInfo.new(0.35), {
				Size = UDim2.new(VisualScale, 0, 1, 0),
			})
			ThumbTween = Compkiller:_Animation(Frame, TweenInfo.new(0.35), {
				Position = ThumbPosition(VisualScale),
			})

			Config.Callback(Config.Default)
		end

		function Args:SetText(str: string) BlockText.Text = str or Config.Name end

		function Args:GetText() return BlockText.Text end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				local VisualScale = ValueToScale(Config.Default)
				if SliderTween then SliderTween:Cancel() end
				if ThumbTween then ThumbTween:Cancel() end
				SliderTween = Compkiller:_Animation(SliderInput, TweenInfo.new(0.35), {
					Size = UDim2.new(VisualScale, 0, 1, 0),
				})
				ThumbTween = Compkiller:_Animation(Frame, TweenInfo.new(0.35), {
					Position = ThumbPosition(VisualScale),
				})

				Compkiller:_Animation(ValueText, Tween, {
					TextTransparency = 0.750,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(SliderInput, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(SliderBar, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(BlockLine, Tween, {
					BackgroundTransparency = 0.5,
				})

				Compkiller:_Animation(BlockText, Tween, {
					TextTransparency = 0.1,
				})
			else
				if SliderTween then SliderTween:Cancel() end
				SliderTween = Compkiller:_Animation(SliderInput, TweenInfo.new(0.35), {
					Size = UDim2.new(0, 0, 1, 0),
				})

				Compkiller:_Animation(ValueText, Tween, {
					TextTransparency = 1,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(SliderInput, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(SliderBar, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(BlockText, Tween, {
					TextTransparency = 1,
				})
			end
		end)

		function Args:GetValue() return Config.Default end

		function Args:SetVisible(bool) Slider.Visible = bool end

		function Args:GetVisible() return Slider.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		if not DisableStackKeybind then
			local AutoKeybind = Compkiller:_KeybindHandler(Slider, "Number", Args, Signal, Zindex, Config)

			Args.AutoKeybind = AutoKeybind
		end

		return Args
	end

	function Args:AddLabel(Config: Label)
		Config = Compkiller.__CONFIG(Config, {
			Text = "Label",
			TextColor3 = nil,
			TextSize = 14,
			RichText = true,
		})

		local LabelFrame = Instance.new("Frame")
		local LabelText = Instance.new("TextLabel")
		local BlockLine = Instance.new("Frame")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(LabelFrame) end

		LabelFrame.Name = Compkiller:_RandomString()
		LabelFrame.Parent = Parent
		LabelFrame.BackgroundTransparency = 1.000
		LabelFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelFrame.BorderSizePixel = 0
		LabelFrame.Size = UDim2.new(1, -1, 0, 30)
		LabelFrame.ZIndex = Zindex + 2
		LabelFrame.ClipsDescendants = true

		LabelText.Name = Compkiller:_RandomString()
		LabelText.Parent = LabelFrame
		LabelText.AnchorPoint = Vector2.new(0, 0.5)
		LabelText.BackgroundTransparency = 1.000
		LabelText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelText.BorderSizePixel = 0
		LabelText.Position = UDim2.new(0, 12, 0.5, 0)
		LabelText.Size = UDim2.new(1, -20, 1, -10)
		LabelText.ZIndex = Zindex + 3
		LabelText.Font = Enum.Font.GothamMedium
		LabelText.Text = Config.Text
		LabelText.TextColor3 = Config.TextColor3 or Compkiller.Colors.SwitchColor
		LabelText.TextSize = Config.TextSize
		LabelText.TextTransparency = 0.300
		LabelText.TextXAlignment = Enum.TextXAlignment.Left
		LabelText.TextYAlignment = Enum.TextYAlignment.Center
		LabelText.RichText = Config.RichText
		LabelText.TextWrapped = true

		if not Config.TextColor3 then
			table.insert(Compkiller.Elements.SwitchColor, {
				Element = LabelText,
				Property = "TextColor3",
			})
		end

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = LabelFrame
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 4

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		local UpdateScale = function()
			local TextScale = TextService:GetTextSize(
				LabelText.Text,
				LabelText.TextSize,
				LabelText.Font,
				Vector2.new(LabelFrame.AbsoluteSize.X - 24, math.huge)
			)

			local newHeight = math.max(30, TextScale.Y + 15)
			Compkiller:_Animation(LabelFrame, TweenInfo.new(0.15), {
				Size = UDim2.new(1, -1, 0, newHeight),
			})
		end

		UpdateScale()

		local ReturnArgs = {}

		function ReturnArgs:SetText(text)
			LabelText.Text = text
			UpdateScale()
		end

		function ReturnArgs:SetColor(color: Color3) LabelText.TextColor3 = color end

		function ReturnArgs:SetTextSize(size: number)
			LabelText.TextSize = size
			UpdateScale()
		end

		ReturnArgs.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(LabelText, TweenInfo.new(0.2), {
					TextTransparency = 0.300,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.500,
				})
			else
				Compkiller:_Animation(LabelText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
			end
		end)

		function ReturnArgs:SetVisible(bool) LabelFrame.Visible = bool end

		function ReturnArgs:GetVisible() return LabelFrame.Visible end

		return ReturnArgs
	end

	function Args:AddParagraph(Config: Paragraph)
		Config = Compkiller.__CONFIG(Config, {
			Title = "Paragraph",
			Content = "",
			TitleSize = 16,
			ContentSize = 14,
			Spacing = 1.0,
		})

		local contentText = ""
		if type(Config.Content) == "table" then
			contentText = table.concat(Config.Content, "\n")
		elseif type(Config.Content) == "string" then
			contentText = Config.Content
		end

		local Paragraph = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local BlockLine = Instance.new("Frame")
		local DescriptionText = Instance.new("TextLabel")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(Paragraph) end

		Paragraph.Name = Compkiller:_RandomString()
		Paragraph.Parent = Parent
		Paragraph.BackgroundTransparency = 1.000
		Paragraph.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Paragraph.BorderSizePixel = 0
		Paragraph.Size = UDim2.new(1, -1, 0, 40)
		Paragraph.ZIndex = Zindex + 2
		Paragraph.ClipsDescendants = true

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = Paragraph
		BlockText.AnchorPoint = Vector2.new(0, 0.5)
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0, 12)
		BlockText.Size = UDim2.new(1, -20, 0, 25)
		BlockText.ZIndex = Zindex + 3
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Title
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = Config.TitleSize
		BlockText.TextTransparency = 0.300
		BlockText.TextXAlignment = Enum.TextXAlignment.Left
		BlockText.RichText = true

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = Paragraph
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 4

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		DescriptionText.RichText = true
		DescriptionText.Name = Compkiller:_RandomString()
		DescriptionText.Parent = Paragraph
		DescriptionText.BackgroundTransparency = 1.000
		DescriptionText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DescriptionText.BorderSizePixel = 0
		DescriptionText.Position = UDim2.new(0, 12, 0, 22)
		DescriptionText.Size = UDim2.new(1, -20, 1, -25)
		DescriptionText.ZIndex = Zindex + 5
		DescriptionText.Font = Enum.Font.GothamMedium
		DescriptionText.Text = contentText
		DescriptionText.TextColor3 = Compkiller.Colors.SwitchColor
		DescriptionText.TextSize = Config.ContentSize
		DescriptionText.TextTransparency = 0.500
		DescriptionText.TextXAlignment = Enum.TextXAlignment.Left
		DescriptionText.TextYAlignment = Enum.TextYAlignment.Top
		DescriptionText.LineHeight = Config.Spacing

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = DescriptionText,
			Property = "TextColor3",
		})

		local Base = 15

		local UpdateScale = function()
			local availableWidth = Paragraph.AbsoluteSize.X - 20

			if availableWidth <= 0 then availableWidth = 445 end

			if not DescriptionText.Text:byte() then
				local TitleScale = TextService:GetTextSize(
					BlockText.Text,
					BlockText.TextSize,
					BlockText.Font,
					Vector2.new(availableWidth, math.huge)
				)

				Compkiller:_Animation(Paragraph, TweenInfo.new(0.15), {
					Size = UDim2.new(1, -1, 0, TitleScale.Y + Base),
				})
			else
				local TitleScale = TextService:GetTextSize(
					BlockText.Text,
					BlockText.TextSize,
					BlockText.Font,
					Vector2.new(availableWidth, math.huge)
				)

				local ContentScale = TextService:GetTextSize(
					DescriptionText.Text,
					DescriptionText.TextSize,
					DescriptionText.Font,
					Vector2.new(availableWidth, math.huge)
				)
				local adjustedContentHeight = ContentScale.Y * Config.Spacing

				Compkiller:_Animation(Paragraph, TweenInfo.new(0.15), {
					Size = UDim2.new(1, -1, 0, (TitleScale.Y + adjustedContentHeight) + Base),
				})
			end
		end

		UpdateScale()

		_PropChanged(Paragraph, "AbsoluteSize", function() UpdateScale() end)

		local Args = {}

		function Args:SetTitle(title)
			BlockText.Text = title
			UpdateScale()
		end

		function Args:SetContent(content)
			DescriptionText.Text = content
			UpdateScale()
		end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 0.300,
				})

				Compkiller:_Animation(DescriptionText, TweenInfo.new(0.2), {
					TextTransparency = 0.500,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.500,
				})
			else
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(DescriptionText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
			end
		end)

		function Args:SetVisible(bool) Paragraph.Visible = bool end

		function Args:GetVisible() return Paragraph.Visible end

		return Args
	end

	function Args:AddTextBox(Config: TextBoxConfig)
		Config = Compkiller.__CONFIG(Config, {
			Name = "TextBox",
			Default = "",
			Placeholder = "Placeholder",
			Numberic = false,
			Callback = function() end,
		})

		local TextBox = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local LinkValues = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local TextBox_2 = Instance.new("TextBox")
		local BlockLine = Instance.new("Frame")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(TextBox) end

		TextBox.Name = Compkiller:_RandomString()
		TextBox.Parent = Parent
		TextBox.BackgroundTransparency = 1.000
		TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox.BorderSizePixel = 0
		TextBox.Size = UDim2.new(1, -1, 0, 30)
		TextBox.ZIndex = Zindex + 1

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = TextBox
		BlockText.AnchorPoint = Vector2.new(0, 0.5)
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0.5, 0)
		BlockText.Size = UDim2.new(1, -20, 0, 25)
		BlockText.ZIndex = Zindex + 2
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Name
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 14.000
		BlockText.TextTransparency = 0.300
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		LinkValues.Name = Compkiller:_RandomString()
		LinkValues.Parent = TextBox
		LinkValues.AnchorPoint = Vector2.new(1, 0.540000021)
		LinkValues.BackgroundColor3 = Compkiller.Colors.DropColor
		LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LinkValues.BorderSizePixel = 0
		LinkValues.Position = UDim2.new(1, -12, 0.5, 0)
		LinkValues.Size = UDim2.new(0, 95, 0, 16)
		LinkValues.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.DropColor, {
			Element = LinkValues,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = LinkValues

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = LinkValues

		TextBox_2.Parent = LinkValues
		TextBox_2.AnchorPoint = Vector2.new(0.5, 0.5)
		TextBox_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextBox_2.BackgroundTransparency = 1.000
		TextBox_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox_2.BorderSizePixel = 0
		TextBox_2.ClipsDescendants = true
		TextBox_2.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextBox_2.Size = UDim2.new(1, -5, 1, 0)
		TextBox_2.ZIndex = Zindex + 5
		TextBox_2.ClearTextOnFocus = false
		TextBox_2.Font = Enum.Font.GothamMedium
		TextBox_2.PlaceholderText = Config.Placeholder
		TextBox_2.Text = Config.Default
		TextBox_2.TextColor3 = Compkiller.Colors.SwitchColor
		TextBox_2.TextSize = 11.000

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TextBox_2,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = TextBox
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		local Update = function()
			local scale = TextService:GetTextSize(
				TextBox_2.Text,
				TextBox_2.TextSize,
				TextBox_2.Font,
				Vector2.new(math.huge, math.huge)
			)
			local Base = TextService:GetTextSize(
				TextBox_2.PlaceholderText,
				TextBox_2.TextSize,
				TextBox_2.Font,
				Vector2.new(math.huge, math.huge)
			)

			local MainScale = ((scale.X > Base.X) and scale.X) or Base.X

			local xp = pcall(
				function()
					Compkiller:_Animation(LinkValues, TweenInfo.new(0.25), {
						Size = UDim2.fromOffset(math.clamp(MainScale + 7, Base.X, TextBox.AbsoluteSize.X / 2), 16),
					})
				end
			)

			if not xp then
				Compkiller:_Animation(LinkValues, TweenInfo.new(0.25), {
					Size = UDim2.fromOffset(MainScale + 7, 16),
				})
			end
		end

		local parse = function(text)
			if not text then return "" end

			if Config.Numeric then
				local out = string.gsub(tostring(text), "[^0-9.]", "")

				if tonumber(out) then return tonumber(out) end

				return nil
			end

			return text
		end

		Update()

		_PropChanged(TextBox_2, "Text", Update)

		_PropChanged(TextBox_2, "Text", function()
			local value = parse(TextBox_2.Text)

			if value then
				TextBox_2.Text = tostring(value)

				task.spawn(Config.Callback, value)

				Config.Default = value
			else
				TextBox_2.Text = string.gsub(TextBox_2.Text, "[^0-9.]", "")

				Config.Default = TextBox_2.Text
			end
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetText(str: string) BlockText.Text = str or Config.Name end

		function Args:GetText() return BlockText.Text end

		function Args:SetValue(Value)
			Config.Default = Value

			TextBox_2.Text = tostring(Config.Default)

			Config.Callback(Value)
		end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 0.3,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.5,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 0,
				})

				Compkiller:_Animation(LinkValues, TweenInfo.new(0.2), {
					BackgroundTransparency = 0,
				})
			else
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 1,
				})

				Compkiller:_Animation(LinkValues, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
			end
		end)

		function Args:GetValue() return Config.Default end

		function Args:SetVisible(bool) TextBox.Visible = bool end

		function Args:GetVisible() return TextBox.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	function Args:AddInputText(Config: InputTextConfig)
		Config = Compkiller.__CONFIG(Config, {
			Name = "InputText",
			Default = "",
			Placeholder = "請輸入文字...",
			MaxLength = nil,
			Callback = function() end,
		})

		local InputFrame = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local InputContainer = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local InputBox = Instance.new("TextBox")
		local ClearButton = Instance.new("ImageButton")
		local BlockLine = Instance.new("Frame")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(InputFrame) end

		InputFrame.Name = Compkiller:_RandomString()
		InputFrame.Parent = Parent
		InputFrame.BackgroundTransparency = 1.000
		InputFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputFrame.BorderSizePixel = 0
		InputFrame.Size = UDim2.new(1, -1, 0, 55)
		InputFrame.ZIndex = Zindex + 1

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = InputFrame
		BlockText.AnchorPoint = Vector2.new(0, 0)
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0, 2)
		BlockText.Size = UDim2.new(1, -20, 0, 20)
		BlockText.ZIndex = Zindex + 2
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Name
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 14.000
		BlockText.TextTransparency = 0.300
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		InputContainer.Name = Compkiller:_RandomString()
		InputContainer.Parent = InputFrame
		InputContainer.AnchorPoint = Vector2.new(0.5, 0)
		InputContainer.BackgroundColor3 = Compkiller.Colors.DropColor
		InputContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputContainer.BorderSizePixel = 0
		InputContainer.Position = UDim2.new(0.5, 0, 0, 24)
		InputContainer.Size = UDim2.new(1, -24, 0, 24)
		InputContainer.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.DropColor, {
			Element = InputContainer,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = InputContainer

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = InputContainer

		InputBox.Name = Compkiller:_RandomString()
		InputBox.Parent = InputContainer
		InputBox.AnchorPoint = Vector2.new(0, 0.5)
		InputBox.BackgroundTransparency = 1.000
		InputBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputBox.BorderSizePixel = 0
		InputBox.ClipsDescendants = true
		InputBox.Position = UDim2.new(0, 6, 0.5, 0)
		InputBox.Size = UDim2.new(1, -26, 1, 0)
		InputBox.ZIndex = Zindex + 5
		InputBox.ClearTextOnFocus = false
		InputBox.Font = Enum.Font.GothamMedium
		InputBox.PlaceholderText = Config.Placeholder
		InputBox.Text = Config.Default
		InputBox.TextColor3 = Compkiller.Colors.SwitchColor
		InputBox.TextSize = 12.000
		InputBox.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = InputBox,
			Property = "TextColor3",
		})

		ClearButton.Name = Compkiller:_RandomString()
		ClearButton.Parent = InputContainer
		ClearButton.AnchorPoint = Vector2.new(1, 0.5)
		ClearButton.BackgroundTransparency = 1.000
		ClearButton.BorderSizePixel = 0
		ClearButton.Position = UDim2.new(1, -4, 0.5, 0)
		ClearButton.Size = UDim2.new(0, 14, 0, 14)
		ClearButton.ZIndex = Zindex + 6
		ClearButton.Image = Compkiller:CacheImage("rbxassetid://10747362393")
		ClearButton.ImageColor3 = Compkiller.Colors.SwitchColor
		ClearButton.ImageTransparency = 0.500
		ClearButton.ScaleType = Enum.ScaleType.Fit
		ClearButton.Visible = (Config.Default ~= "")

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = InputFrame
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		local LinkValues = Instance.new("Frame")
		local LinkListLayout = Instance.new("UIListLayout")

		LinkValues.Name = Compkiller:_RandomString()
		LinkValues.Parent = InputFrame
		LinkValues.AnchorPoint = Vector2.new(1, 0)
		LinkValues.BackgroundTransparency = 1.000
		LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LinkValues.BorderSizePixel = 0
		LinkValues.Position = UDim2.new(1, -12, 0, 3)
		LinkValues.Size = UDim2.new(1, 0, 0, 18)
		LinkValues.ZIndex = Zindex + 2

		LinkListLayout.Parent = LinkValues
		LinkListLayout.FillDirection = Enum.FillDirection.Horizontal
		LinkListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		LinkListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		LinkListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		LinkListLayout.Padding = UDim.new(0, 8)

		local LinkBlock = {
			Root = InputFrame,
			Tween = TweenInfo.new(0.25),
		}

		function LinkBlock:AddLink(Name, Default, ToggleColor, ToggleColor_close)
			return Compkiller:_AddLinkValue(
				Name,
				Default,
				InputFrame,
				LinkValues,
				LinkBlock,
				Signal,
				ToggleColor,
				ToggleColor_close
			)
		end

		Compkiller:_Hover(
			InputContainer,
			function()
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Color = Compkiller.Colors.Highlight,
				})
			end,
			function()
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Color = Compkiller.Colors.StrokeColor,
				})
			end
		)

		local UpdateClearButton = function() ClearButton.Visible = (InputBox.Text ~= "") end

		_SafeConnect(ClearButton.MouseButton1Click, function()
			InputBox.Text = ""
			Config.Default = ""
			task.spawn(Config.Callback, "")
			UpdateClearButton()
		end)

		_PropChanged(InputBox, "Text", function()
			local text = InputBox.Text

			if Config.MaxLength and #text > Config.MaxLength then
				text = string.sub(text, 1, Config.MaxLength)
				InputBox.Text = text
				return
			end

			Config.Default = text
			task.spawn(Config.Callback, text)
			UpdateClearButton()
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetText(str: string) BlockText.Text = str or Config.Name end

		function Args:GetText() return BlockText.Text end

		function Args:SetValue(Value)
			Config.Default = tostring(Value)
			InputBox.Text = Config.Default
			Config.Callback(Config.Default)
		end

		function Args:GetValue() return Config.Default end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 0.3,
				})
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.5,
				})
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 0,
				})
				Compkiller:_Animation(InputContainer, TweenInfo.new(0.2), {
					BackgroundTransparency = 0,
				})
				Compkiller:_Animation(InputBox, TweenInfo.new(0.2), {
					TextTransparency = 0,
				})
			else
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 1,
				})
				Compkiller:_Animation(InputContainer, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
				Compkiller:_Animation(InputBox, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})
			end
		end)

		Args.Link = Compkiller:_LoadOption(LinkBlock)

		function Args:SetVisible(bool) InputFrame.Visible = bool end

		function Args:GetVisible() return InputFrame.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	function Args:AddInputNum(Config: InputNumConfig)
		Config = Compkiller.__CONFIG(Config, {
			Name = "InputNum",
			Default = 0,
			Placeholder = "請輸入數字...",
			Min = nil,
			Max = nil,
			Step = 1,
			Round = 0,
			Callback = function() end,
		})

		local InputFrame = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local InputContainer = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local InputBox = Instance.new("TextBox")
		local MinusButton = Instance.new("TextButton")
		local PlusButton = Instance.new("TextButton")
		local MinusCorner = Instance.new("UICorner")
		local PlusCorner = Instance.new("UICorner")
		local BlockLine = Instance.new("Frame")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(InputFrame) end

		local RoundNum = function(num)
			if Config.Round == 0 then return math.floor(num + 0.5) end
			local mult = 10 ^ (Config.Round or 0)
			return math.floor(num * mult + 0.5) / mult
		end

		local ClampValue = function(val)
			if Config.Min and val < Config.Min then val = Config.Min end
			if Config.Max and val > Config.Max then val = Config.Max end
			return RoundNum(val)
		end

		InputFrame.Name = Compkiller:_RandomString()
		InputFrame.Parent = Parent
		InputFrame.BackgroundTransparency = 1.000
		InputFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputFrame.BorderSizePixel = 0
		InputFrame.Size = UDim2.new(1, -1, 0, 55)
		InputFrame.ZIndex = Zindex + 1

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = InputFrame
		BlockText.AnchorPoint = Vector2.new(0, 0)
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0, 2)
		BlockText.Size = UDim2.new(1, -20, 0, 20)
		BlockText.ZIndex = Zindex + 2
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Name
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 14.000
		BlockText.TextTransparency = 0.300
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		InputContainer.Name = Compkiller:_RandomString()
		InputContainer.Parent = InputFrame
		InputContainer.AnchorPoint = Vector2.new(0.5, 0)
		InputContainer.BackgroundColor3 = Compkiller.Colors.DropColor
		InputContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputContainer.BorderSizePixel = 0
		InputContainer.Position = UDim2.new(0.5, 0, 0, 24)
		InputContainer.Size = UDim2.new(1, -24, 0, 24)
		InputContainer.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.DropColor, {
			Element = InputContainer,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = InputContainer

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = InputContainer

		MinusButton.Name = Compkiller:_RandomString()
		MinusButton.Parent = InputContainer
		MinusButton.AnchorPoint = Vector2.new(0, 0.5)
		MinusButton.BackgroundColor3 = Compkiller.Colors.BlockBackground
		MinusButton.BackgroundTransparency = 0.500
		MinusButton.BorderSizePixel = 0
		MinusButton.Position = UDim2.new(0, 2, 0.5, 0)
		MinusButton.Size = UDim2.new(0, 22, 0, 20)
		MinusButton.ZIndex = Zindex + 6
		MinusButton.Font = Enum.Font.GothamBold
		MinusButton.Text = "-"
		MinusButton.TextColor3 = Compkiller.Colors.SwitchColor
		MinusButton.TextSize = 14.000
		MinusButton.AutoButtonColor = false

		MinusCorner.CornerRadius = UDim.new(0, 3)
		MinusCorner.Parent = MinusButton

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = MinusButton,
			Property = "TextColor3",
		})

		table.insert(Compkiller.Elements.BlockBackground, {
			Element = MinusButton,
			Property = "BackgroundColor3",
		})

		PlusButton.Name = Compkiller:_RandomString()
		PlusButton.Parent = InputContainer
		PlusButton.AnchorPoint = Vector2.new(1, 0.5)
		PlusButton.BackgroundColor3 = Compkiller.Colors.BlockBackground
		PlusButton.BackgroundTransparency = 0.500
		PlusButton.BorderSizePixel = 0
		PlusButton.Position = UDim2.new(1, -2, 0.5, 0)
		PlusButton.Size = UDim2.new(0, 22, 0, 20)
		PlusButton.ZIndex = Zindex + 6
		PlusButton.Font = Enum.Font.GothamBold
		PlusButton.Text = "+"
		PlusButton.TextColor3 = Compkiller.Colors.SwitchColor
		PlusButton.TextSize = 14.000
		PlusButton.AutoButtonColor = false

		PlusCorner.CornerRadius = UDim.new(0, 3)
		PlusCorner.Parent = PlusButton

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = PlusButton,
			Property = "TextColor3",
		})

		table.insert(Compkiller.Elements.BlockBackground, {
			Element = PlusButton,
			Property = "BackgroundColor3",
		})

		InputBox.Name = Compkiller:_RandomString()
		InputBox.Parent = InputContainer
		InputBox.AnchorPoint = Vector2.new(0.5, 0.5)
		InputBox.BackgroundTransparency = 1.000
		InputBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputBox.BorderSizePixel = 0
		InputBox.ClipsDescendants = true
		InputBox.Position = UDim2.new(0.5, 0, 0.5, 0)
		InputBox.Size = UDim2.new(1, -54, 1, 0)
		InputBox.ZIndex = Zindex + 5
		InputBox.ClearTextOnFocus = false
		InputBox.Font = Enum.Font.GothamMedium
		InputBox.PlaceholderText = Config.Placeholder
		InputBox.Text = tostring(Config.Default)
		InputBox.TextColor3 = Compkiller.Colors.SwitchColor
		InputBox.TextSize = 12.000
		InputBox.TextXAlignment = Enum.TextXAlignment.Center

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = InputBox,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = InputFrame
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		local LinkValues = Instance.new("Frame")
		local LinkListLayout = Instance.new("UIListLayout")

		LinkValues.Name = Compkiller:_RandomString()
		LinkValues.Parent = InputFrame
		LinkValues.AnchorPoint = Vector2.new(1, 0)
		LinkValues.BackgroundTransparency = 1.000
		LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LinkValues.BorderSizePixel = 0
		LinkValues.Position = UDim2.new(1, -12, 0, 3)
		LinkValues.Size = UDim2.new(1, 0, 0, 18)
		LinkValues.ZIndex = Zindex + 2

		LinkListLayout.Parent = LinkValues
		LinkListLayout.FillDirection = Enum.FillDirection.Horizontal
		LinkListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		LinkListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		LinkListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		LinkListLayout.Padding = UDim.new(0, 8)

		local LinkBlock = {
			Root = InputFrame,
			Tween = TweenInfo.new(0.25),
		}

		function LinkBlock:AddLink(Name, Default, ToggleColor, ToggleColor_close)
			return Compkiller:_AddLinkValue(
				Name,
				Default,
				InputFrame,
				LinkValues,
				LinkBlock,
				Signal,
				ToggleColor,
				ToggleColor_close
			)
		end

		Compkiller:_Hover(
			InputContainer,
			function()
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Color = Compkiller.Colors.Highlight,
				})
			end,
			function()
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Color = Compkiller.Colors.StrokeColor,
				})
			end
		)

		Compkiller:_Hover(
			MinusButton,
			function()
				Compkiller:_Animation(MinusButton, TweenInfo.new(0.15), {
					BackgroundTransparency = 0.2,
				})
			end,
			function()
				Compkiller:_Animation(MinusButton, TweenInfo.new(0.15), {
					BackgroundTransparency = 0.5,
				})
			end
		)

		Compkiller:_Hover(
			PlusButton,
			function()
				Compkiller:_Animation(PlusButton, TweenInfo.new(0.15), {
					BackgroundTransparency = 0.2,
				})
			end,
			function()
				Compkiller:_Animation(PlusButton, TweenInfo.new(0.15), {
					BackgroundTransparency = 0.5,
				})
			end
		)

		local ApplyValue = function(val)
			val = ClampValue(val)
			Config.Default = val
			InputBox.Text = tostring(val)
			task.spawn(Config.Callback, val)
		end

		_SafeConnect(MinusButton.MouseButton1Click, function()
			local current = tonumber(Config.Default) or 0
			ApplyValue(current - Config.Step)
		end)

		_SafeConnect(PlusButton.MouseButton1Click, function()
			local current = tonumber(Config.Default) or 0
			ApplyValue(current + Config.Step)
		end)

		_SafeConnect(InputBox.FocusLost, function()
			local text = InputBox.Text
			local cleaned = string.gsub(text, "[^0-9%.%-]", "")
			local num = tonumber(cleaned)

			if num then
				ApplyValue(num)
			else
				InputBox.Text = tostring(Config.Default)
			end
		end)

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetText(str: string) BlockText.Text = str or Config.Name end

		function Args:GetText() return BlockText.Text end

		function Args:SetValue(Value)
			local num = tonumber(Value)
			if num then ApplyValue(num) end
		end

		function Args:GetValue() return Config.Default end

		function Args:SetMin(val)
			Config.Min = val

			ApplyValue(Config.Default)
		end

		function Args:SetMax(val)
			Config.Max = val

			ApplyValue(Config.Default)
		end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 0.3,
				})
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.5,
				})
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 0,
				})
				Compkiller:_Animation(InputContainer, TweenInfo.new(0.2), {
					BackgroundTransparency = 0,
				})
				Compkiller:_Animation(InputBox, TweenInfo.new(0.2), {
					TextTransparency = 0,
				})
				Compkiller:_Animation(MinusButton, TweenInfo.new(0.2), {
					TextTransparency = 0,
					BackgroundTransparency = 0.5,
				})
				Compkiller:_Animation(PlusButton, TweenInfo.new(0.2), {
					TextTransparency = 0,
					BackgroundTransparency = 0.5,
				})
			else
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})
				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 1,
				})
				Compkiller:_Animation(InputContainer, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
				Compkiller:_Animation(InputBox, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})
				Compkiller:_Animation(MinusButton, TweenInfo.new(0.2), {
					TextTransparency = 1,
					BackgroundTransparency = 1,
				})
				Compkiller:_Animation(PlusButton, TweenInfo.new(0.2), {
					TextTransparency = 1,
					BackgroundTransparency = 1,
				})
			end
		end)

		Args.Link = Compkiller:_LoadOption(LinkBlock)

		function Args:SetVisible(bool) InputFrame.Visible = bool end

		function Args:GetVisible() return InputFrame.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	function Args:AddDropdown(Config: Dropdown)
		Config = Compkiller.__CONFIG(Config, {
			Name = "Dropdown",
			Default = nil,
			Values = { "Item 1", "Item 2", "Item 3" },
			Multi = false,
			Callback = function() end,
		})

		local DaTabarser = function(value)
			if not value then return "" end

			local Out

			if typeof(value) == "table" then
				if #value > 0 then
					local x = {}

					for i, v in next, value do
						table.insert(x, tostring(v))
					end

					Out = table.concat(x, " , ")
				else
					local x = {}

					for i, v in next, value do
						if v == true then table.insert(x, tostring(i)) end
					end

					Out = table.concat(x, " , ")
				end
			else
				Out = tostring(value)
			end

			return Out
		end

		local Dropdown = Instance.new("Frame")
		local BlockText = Instance.new("TextLabel")
		local BlockLine = Instance.new("Frame")
		local LinkValues = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")
		local ValueItems = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local ValueText = Instance.new("TextLabel")
		local MainButton = Instance.new("ImageButton")

		Dropdown.Name = Compkiller:_RandomString()
		Dropdown.Parent = Parent
		Dropdown.BackgroundTransparency = 1.000
		Dropdown.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Dropdown.BorderSizePixel = 0
		Dropdown.Size = UDim2.new(1, -1, 0, 55)
		Dropdown.ZIndex = Zindex + 2

		BlockText.Name = Compkiller:_RandomString()
		BlockText.Parent = Dropdown
		BlockText.BackgroundTransparency = 1.000
		BlockText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockText.BorderSizePixel = 0
		BlockText.Position = UDim2.new(0, 12, 0, 1)
		BlockText.Size = UDim2.new(1, -20, 0, 25)
		BlockText.ZIndex = Zindex + 3
		BlockText.Font = Enum.Font.GothamMedium
		BlockText.Text = Config.Name
		BlockText.TextColor3 = Compkiller.Colors.SwitchColor
		BlockText.TextSize = 14.000
		BlockText.TextTransparency = 0.100
		BlockText.TextXAlignment = Enum.TextXAlignment.Left

		if not BlockText.Text:byte() then Dropdown.Size = UDim2.new(1, -1, 0, 25) end

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = BlockText,
			Property = "TextColor3",
		})

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = Dropdown
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 1, 0)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = Zindex + 3

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		LinkValues.Name = Compkiller:_RandomString()
		LinkValues.Parent = Dropdown
		LinkValues.AnchorPoint = Vector2.new(1, 0.540000021)
		LinkValues.BackgroundTransparency = 1.000
		LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LinkValues.BorderSizePixel = 0
		LinkValues.Position = UDim2.new(1, -12, 0, 15)
		LinkValues.Size = UDim2.new(1, 0, 0, 18)
		LinkValues.ZIndex = Zindex + 3

		UIListLayout.Parent = LinkValues
		UIListLayout.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout.Padding = UDim.new(0, 8)

		ValueItems.Name = Compkiller:_RandomString()
		ValueItems.Parent = Dropdown
		ValueItems.AnchorPoint = Vector2.new(0.5, 1)
		ValueItems.BackgroundColor3 = Compkiller.Colors.DropColor
		ValueItems.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueItems.BorderSizePixel = 0
		ValueItems.ClipsDescendants = true
		ValueItems.Position = UDim2.new(0.5, 0, 1, -7)
		ValueItems.Size = UDim2.new(1, -25, 0, 18)
		ValueItems.ZIndex = Zindex + 5

		table.insert(Compkiller.Elements.DropColor, {
			Element = ValueItems,
			Property = "BackgroundColor3",
		})

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = ValueItems

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		UICorner.CornerRadius = UDim.new(0, 3)
		UICorner.Parent = ValueItems

		ValueText.Name = Compkiller:_RandomString()
		ValueText.Parent = ValueItems
		ValueText.AnchorPoint = Vector2.new(0.5, 0.5)
		ValueText.BackgroundTransparency = 1.000
		ValueText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueText.BorderSizePixel = 0
		ValueText.Position = UDim2.new(0.5, 0, 0.5, 0)
		ValueText.Size = UDim2.new(1, -10, 0, 15)
		ValueText.ZIndex = Zindex + 8
		ValueText.Font = Enum.Font.GothamMedium
		ValueText.Text = DaTabarser(Config.Default)
		ValueText.TextColor3 = Compkiller.Colors.SwitchColor
		ValueText.TextSize = 14.000
		ValueText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = ValueText,
			Property = "TextColor3",
		})

		MainButton.Name = Compkiller:_RandomString()
		MainButton.Parent = ValueItems
		MainButton.AnchorPoint = Vector2.new(1, 0.5)
		MainButton.BackgroundTransparency = 1.000
		MainButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainButton.BorderSizePixel = 0
		MainButton.Position = UDim2.new(1, -5, 0.5, 0)
		MainButton.Size = UDim2.new(0, 13, 0, 13)
		MainButton.ZIndex = Zindex + 5
		MainButton.Image = Compkiller:CacheImage("rbxassetid://109535175596957")

		Compkiller:_Hover(
			ValueItems,
			function()
				Compkiller:_Animation(ValueItems, TweenInfo.new(0.3), {
					BackgroundColor3 = Compkiller.Colors.MouseEnter,
				})
			end,
			function()
				Compkiller:_Animation(ValueItems, TweenInfo.new(0.3), {
					BackgroundColor3 = Compkiller.Colors.DropColor,
				})
			end
		)

		local repi
		local Button = Compkiller:_Input(ValueItems)

		repi = Compkiller:_LoadDropdown(Button, function(value)
			Config.Default = value

			repi:SetData(Config.Default, Config.Values, Config.Multi, false)
			repi:SetDefault(Config.Default)

			ValueText.Text = DaTabarser(Config.Default)

			Config.Callback(Config.Default)
		end)

		repi.EventOut:Connect(function(v)
			if v then
				Compkiller:_Animation(MainButton, TweenInfo.new(0.2), {
					Rotation = -180,
				})
			else
				Compkiller:_Animation(MainButton, TweenInfo.new(0.2), {
					Rotation = 0,
				})
			end
		end)

		repi:SetData(Config.Default, Config.Values, Config.Multi, false)
		repi:Refersh()

		local Args = {}

		Args.Flag = Config.Flag

		function Args:SetValue(Value)
			Config.Default = Value

			ValueText.Text = DaTabarser(Config.Default)

			repi:SetDefault(Config.Default)

			Config.Callback(Value)
		end

		function Args:SetText(str: string) BlockText.Text = str or Config.Name end

		function Args:GetText() return BlockText.Text end

		function Args:SetValues(v)
			local IsSame = #Config.Values == #v
			if IsSame then
				for Index, Value in ipairs(v) do
					if Config.Values[Index] ~= Value then
						IsSame = false
						break
					end
				end
			end

			if IsSame then
				Compkiller.RuntimeStats.DropdownNoops += 1
				return false
			end

			Config.Values = v

			repi:SetData(Config.Default, Config.Values, Config.Multi, true)
			return true
		end

		Args.Signal = Signal:Connect(function(bool)
			if bool then
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 0.100,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.100,
				})

				Compkiller:_Animation(ValueItems, TweenInfo.new(0.2), {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 0,
				})

				Compkiller:_Animation(ValueText, TweenInfo.new(0.32), {
					TextTransparency = 0,
				})

				Compkiller:_Animation(MainButton, TweenInfo.new(0.2), {
					ImageTransparency = 0,
				})
			else
				Compkiller:_Animation(BlockText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(ValueItems, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
					Transparency = 1,
				})

				Compkiller:_Animation(ValueText, TweenInfo.new(0.2), {
					TextTransparency = 1,
				})

				Compkiller:_Animation(MainButton, TweenInfo.new(0.2), {
					ImageTransparency = 1,
				})
			end
		end)

		Args.Link = Compkiller:_LoadOption({
			AddLink = function(self, Name, Default)
				return Compkiller:_AddLinkValue(Name, Default, LinkValues, LinkValues, {
					Tween = TweenInfo.new(0.2),
				}, Signal)
			end,
			Root = Dropdown,
		})

		function Args:GetValue() return Config.Default end

		function Args:SetVisible(bool) Dropdown.Visible = bool end

		function Args:GetVisible() return Dropdown.Visible end

		if Config.Flag then Compkiller:_RegisterFlag(Config.Flag, Args, Parent) end

		return Args
	end

	return Args
end

function Compkiller:GetTheme() return Compkiller.Colors end

function Compkiller:SetTheme(name)
	if name == "Dark Green" then
		Compkiller.Colors = {
			["BGDBColor"] = Color3.new(0.0429964, 0.110345, 0.0727226),
			["BlockBackground"] = Color3.new(0.159287, 0.234483, 0.201811),
			["BlockColor"] = Color3.new(0, 0.137931, 0.0951249),
			["DropColor"] = Color3.new(0, 0.227586, 0.100452),
			["Highlight"] = Color3.new(0.0666667, 0.992157, 0.628343),
			["LineColor"] = Color3.new(0.263258, 0.372414, 0.329504),
			["MouseEnter"] = Color3.new(0, 0.841379, 0.51063),
			["Risky"] = Color3.new(1, 0.398296, 0.152941),
			["StrokeColor"] = Color3.new(0.132342, 0.241379, 0.198517),
			["SwitchColor"] = Color3.new(0.927586, 1, 0.980523),
			["Toggle"] = Color3.new(0, 0.613793, 0.220119),
			HighStrokeColor = Color3.new(0, 0.241379, 0.186445),
		}
	elseif name == "Default" then
		Compkiller.Colors = {
			Highlight = Color3.fromRGB(17, 238, 253),
			Toggle = Color3.fromRGB(14, 203, 213),
			Risky = Color3.fromRGB(251, 255, 39),
			BGDBColor = Color3.fromRGB(22, 24, 29),
			BlockColor = Color3.fromRGB(28, 29, 34),
			StrokeColor = Color3.fromRGB(37, 38, 43),
			SwitchColor = Color3.fromRGB(255, 255, 255),
			DropColor = Color3.fromRGB(33, 35, 39),
			MouseEnter = Color3.fromRGB(55, 58, 65),
			BlockBackground = Color3.fromRGB(39, 40, 47),
			LineColor = Color3.fromRGB(65, 65, 65),
			HighStrokeColor = Color3.fromRGB(55, 56, 63),
		}
	elseif name == "Dark Blue" then
		Compkiller.Colors = {
			["BGDBColor"] = Color3.new(0.0393817, 0.0754204, 0.165517),
			["BlockBackground"] = Color3.new(0, 0.0618311, 0.172414),
			["BlockColor"] = Color3.new(0, 0.0172414, 0.103448),
			["DropColor"] = Color3.new(0, 0.0965518, 0.289655),
			["HighStrokeColor"] = Color3.new(0, 0.132604, 0.234483),
			["Highlight"] = Color3.new(0.0666667, 0.781528, 0.992157),
			["LineColor"] = Color3.new(0, 0.110345, 0.275862),
			["MouseEnter"] = Color3.new(0, 0.606896, 1),
			["Risky"] = Color3.new(0.0310345, 0.819572, 1),
			["StrokeColor"] = Color3.new(0, 0.119857, 0.248276),
			["SwitchColor"] = Color3.new(1, 1, 1),
			["Toggle"] = Color3.new(0.054902, 0.463935, 0.835294),
		}
	elseif name == "Purple Rose" then
		Compkiller.Colors = {
			["BGDBColor"] = Color3.new(0.0459068, 0.030321, 0.117241),
			["BlockBackground"] = Color3.new(0.156272, 0.119596, 0.324138),
			["BlockColor"] = Color3.new(0.0948428, 0.0576457, 0.165517),
			["DropColor"] = Color3.new(0.131034, 0, 0.0813317),
			["HighStrokeColor"] = Color3.new(0.136259, 0.101237, 0.296552),
			["Highlight"] = Color3.new(0.992157, 0.0666667, 0.33474),
			["LineColor"] = Color3.new(0.20872, 0.137408, 0.372414),
			["MouseEnter"] = Color3.new(0.365517, 0, 0.120999),
			["Risky"] = Color3.new(1, 0.6086, 0.152941),
			["StrokeColor"] = Color3.new(0.148499, 0.137836, 0.248276),
			["SwitchColor"] = Color3.new(1, 1, 1),
			["Toggle"] = Color3.new(0.835294, 0.054902, 0.248654),
		}
	elseif name == "Skeet" then
		Compkiller.Colors = {
			["BGDBColor"] = Color3.new(0.114578, 0.125191, 0.151724),
			["BlockBackground"] = Color3.new(0.128181, 0.131124, 0.151724),
			["BlockColor"] = Color3.new(0.0732699, 0.0760008, 0.0896552),
			["DropColor"] = Color3.new(0.0809037, 0.0861197, 0.0965517),
			["HighStrokeColor"] = Color3.new(0.119382, 0.1217, 0.137931),
			["Highlight"] = Color3.new(0, 0.634483, 0.0700119),
			["LineColor"] = Color3.new(0.151724, 0.151724, 0.151724),
			["MouseEnter"] = Color3.new(0.134007, 0.141391, 0.158621),
			["Risky"] = Color3.new(0.984314, 1, 0.152941),
			["StrokeColor"] = Color3.new(0.0769798, 0.0790924, 0.0896552),
			["SwitchColor"] = Color3.new(1, 1, 1),
			["Toggle"] = Color3.new(0, 0.324138, 0.10283),
		}
	end

	Compkiller:RefreshCurrentColor()
end

function Compkiller:RefreshCurrentColor()
	for i, v in next, Compkiller.Elements.Highlight do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.Highlight end
	end

	for i, v in next, Compkiller.Elements do
		if v.Element and v.Property and v.Element:GetAttribute("Enabled") then
			v.Element[v.Property] = Compkiller.Colors.Highlight
		end
	end

	for i, v in next, Compkiller.Elements.Risky do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.Risky end
	end

	for i, v in next, Compkiller.Elements.BlockColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.BlockColor end
	end

	for i, v in next, Compkiller.Elements.BGDBColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.BGDBColor end
	end

	for i, v in next, Compkiller.Elements.StrokeColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.StrokeColor end
	end

	for i, v in next, Compkiller.Elements.SwitchColor do
		if v.Element and v.Property and v.Element[v.Property] ~= Compkiller.Colors.MouseEnter then
			v.Element[v.Property] = Compkiller.Colors.SwitchColor
		end
	end

	for i, v in next, Compkiller.Elements.BlockBackground do
		if v.Element and v.Property and v.Element[v.Property] then
			v.Element[v.Property] = Compkiller.Colors.BlockBackground
		end
	end

	for i, v in next, Compkiller.Elements.DropColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.DropColor end
	end

	for i, v in next, Compkiller.Elements.LineColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.LineColor end
	end

	for i, v in next, Compkiller.Elements.HighStrokeColor do
		if v.Element and v.Property then v.Element[v.Property] = Compkiller.Colors.HighStrokeColor end
	end
end

function Compkiller:ChangeHighlightColor(NewColor: Color3)
	local H, S, V = NewColor:ToHSV()

	Compkiller.Colors.Highlight = NewColor
	Compkiller.Colors.Toggle = Color3.fromHSV(H, S, V - 0.2)

	for i, v in next, Compkiller.Elements.Highlight do
		if v.Element and v.Property then v.Element[v.Property] = NewColor end
	end

	for i, v in next, Compkiller.Elements do
		if v.Element and v.Property and v.Element:GetAttribute("Enabled") then v.Element[v.Property] = NewColor end
	end
end

function Compkiller.new(Config: Window)
	if not Config.Scale then
		if Compkiller:_IsMobile() then
			Config.Scale = Compkiller.Scale.Mobile
		else
			Config.Scale = Compkiller.Scale.Window
		end
	end

	Config = Compkiller.__CONFIG(Config, {
		Name = "Compkiller UI",
		Keybind = "LeftAlt",
		Logo = "rbxassetid://120245531583106",
		Scale = Compkiller:_UseSmallUI() and Compkiller.Scale.Mobile or Compkiller.Scale.Window,
		TextSize = 15,
		default_Toggle = "off",
	})

	local ShowLogo = false
	if type(Config.Logo) == "table" then
		local __Logo = Config.Logo :: any
		ShowLogo = __Logo[2] == true
		Config.Logo = __Logo[1] or "rbxassetid://120245531583106"
	end

	Compkiller.default_Toggle = Config.default_Toggle

	local TabHover = Compkiller.__SIGNAL(false)
	local WindowOpen = Compkiller.__SIGNAL(true)
	local WindowArgs: any = {
		SelectedTab = nil,
		Tabs = {},
		LastTab = nil,
		IsOpen = true,
		AlwayShowTab = true,
		THREADS = {},
		Connections = {},
		Signals = {},
		PerformanceMode = false,
		Notify = Compkiller.newNotify(),
	}
	table.insert(WindowArgs.Signals, TabHover)
	table.insert(WindowArgs.Signals, WindowOpen)
	local OldDelayThread

	WindowArgs.Username = LocalPlayer.Name

	if Compkiller:_IsMobile() then WindowArgs.AlwayShowTab = true end

	local CompKiller = Instance.new("ScreenGui")
	local MainFrame = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local TabFrame = Instance.new("Frame")
	local UICorner_2 = Instance.new("UICorner")
	local LineFrame1 = Instance.new("Frame")
	local CompLogo = Instance.new("ImageLabel")
	local WindowLabel = Instance.new("TextLabel")
	local TabButtons = Instance.new("Frame")
	local SelectionFrame = Instance.new("Frame")
	local UICorner_3 = Instance.new("UICorner")
	local TabButtonScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout = Instance.new("UIListLayout")
	local Userinfo = Instance.new("Frame")
	local UserProfile = Instance.new("ImageLabel")
	local UICorner_4 = Instance.new("UICorner")
	local UserText = Instance.new("TextLabel")
	local ExpireText = Instance.new("TextLabel")
	local TabMainFrame = Instance.new("Frame")

	_PropChanged(
		UIListLayout,
		"AbsoluteContentSize",
		function() TabButtonScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y) end
	)

	CompKiller.Name = "u?name=compkiller_?" .. Compkiller:_RandomString()
	CompKiller.Parent = CoreGui
	CompKiller.ResetOnSpawn = false
	CompKiller.IgnoreGuiInset = true
	CompKiller.ZIndexBehavior = Enum.ZIndexBehavior.Global

	Compkiller.ProtectGui(CompKiller)

	WindowArgs.Root = CompKiller
	Compkiller.WindowArgsByRoot[CompKiller] = WindowArgs

	table.insert(Compkiller.Windows, CompKiller)

	MainFrame.Active = true
	MainFrame.Name = Compkiller:_RandomString()
	MainFrame.Parent = CompKiller
	MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	MainFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor

	table.insert(Compkiller.Elements.BGDBColor, {
		Element = MainFrame,
		Property = "BackgroundColor3",
	})

	MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MainFrame.BorderSizePixel = 0
	MainFrame.Position = UDim2.fromScale(0.5, 0.5)
	MainFrame.Size = Compkiller.Scale.Window
	MainFrame.ZIndex = 4
	MainFrame.BackgroundTransparency = 0

	_PropChanged(MainFrame, "BackgroundTransparency", function()
		if MainFrame.BackgroundTransparency > 0.9 then
			MainFrame.Visible = false
		else
			MainFrame.Visible = true
		end
	end)

	Compkiller:_Animation(MainFrame, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
		Size = Config.Scale,
	})

	UICorner.Parent = MainFrame

	local TabFrameBaseTrans = 0

	TabFrame.Active = true
	TabFrame.Name = Compkiller:_RandomString()
	TabFrame.Parent = MainFrame
	TabFrame.AnchorPoint = Vector2.new(1, 0)
	TabFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor

	table.insert(Compkiller.Elements.BGDBColor, {
		Element = TabFrame,
		Property = "BackgroundColor3",
	})

	TabFrame.BackgroundTransparency = TabFrameBaseTrans
	TabFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabFrame.BorderSizePixel = 0
	TabFrame.ClipsDescendants = true
	TabFrame.Position = UDim2.new(0, 25, 0, 0)
	TabFrame.Size = UDim2.new(0, 85, 1, 0)

	UICorner_2.Parent = TabFrame

	LineFrame1.Name = Compkiller:_RandomString()
	LineFrame1.Parent = TabFrame
	LineFrame1.AnchorPoint = Vector2.new(1, 0)
	LineFrame1.BackgroundColor3 = Compkiller.Colors.BGDBColor

	table.insert(Compkiller.Elements.BGDBColor, {
		Element = LineFrame1,
		Property = "BackgroundColor3",
	})

	LineFrame1.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LineFrame1.BorderSizePixel = 0
	LineFrame1.Position = UDim2.new(1, -5, 0, 0)
	LineFrame1.Size = UDim2.new(0, 20, 1, 0)

	CompLogo.Name = Compkiller:_RandomString()
	CompLogo.Parent = TabFrame
	CompLogo.BackgroundTransparency = 1.000
	CompLogo.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CompLogo.BorderSizePixel = 0
	CompLogo.Position = UDim2.new(0, 9, 0, 7)
	CompLogo.Size = UDim2.new(0, 45, 0, 45)
	CompLogo.Image = Config.Logo
	CompLogo.Visible = ShowLogo

	if Compkiller.CustomHighlightMode then
		CompLogo.ImageColor3 = Compkiller.Colors.Highlight

		table.insert(Compkiller.Elements.Highlight, {
			Element = CompLogo,
			Property = "ImageColor3",
		})
	end

	WindowLabel.Name = Compkiller:_RandomString()
	WindowLabel.Parent = TabFrame
	WindowLabel.BackgroundTransparency = 1.000
	WindowLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	WindowLabel.BorderSizePixel = 0
	WindowLabel.Position = ShowLogo and UDim2.new(0, 60, 0, 17) or UDim2.new(0, 15, 0, 7)
	WindowLabel.Size = UDim2.new(0, 200, 0, 25)
	WindowLabel.Font = Enum.Font.GothamBold
	WindowLabel.Text = Config.Name
	WindowLabel.TextColor3 = Compkiller.Colors.SwitchColor
	WindowLabel.TextSize = 20
	WindowLabel.TextXAlignment = Enum.TextXAlignment.Left

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = WindowLabel,
		Property = "TextColor3",
	})

	TabButtons.Name = Compkiller:_RandomString()
	TabButtons.Parent = TabFrame
	TabButtons.BackgroundTransparency = 1.000
	TabButtons.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabButtons.BorderSizePixel = 0
	TabButtons.Position = UDim2.new(0, 0, 0, 60)
	TabButtons.Size = UDim2.new(1, -25, 1, -125)

	SelectionFrame.Name = Compkiller:_RandomString()
	SelectionFrame.Parent = TabButtons
	SelectionFrame.AnchorPoint = Vector2.new(1, 0)
	SelectionFrame.BackgroundColor3 = Compkiller.Colors.Highlight
	SelectionFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SelectionFrame.BorderSizePixel = 0
	SelectionFrame.Position = UDim2.new(1, 5, 0, 28)
	SelectionFrame.Size = UDim2.new(0, 8, 0, 27)

	table.insert(Compkiller.Elements.Highlight, {
		Element = SelectionFrame,
		Property = "BackgroundColor3",
	})

	UICorner_3.CornerRadius = UDim.new(1, 0)
	UICorner_3.Parent = SelectionFrame

	TabButtonScrollingFrame.Name = Compkiller:_RandomString()
	TabButtonScrollingFrame.Parent = TabButtons
	TabButtonScrollingFrame.Active = true
	TabButtonScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	TabButtonScrollingFrame.BackgroundTransparency = 1.000
	TabButtonScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabButtonScrollingFrame.BorderSizePixel = 0
	TabButtonScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	TabButtonScrollingFrame.Size = UDim2.new(1, -5, 1, -5)
	TabButtonScrollingFrame.BottomImage = ""
	TabButtonScrollingFrame.ScrollBarThickness = 0
	TabButtonScrollingFrame.TopImage = ""

	UIListLayout.Parent = TabButtonScrollingFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 4)

	Userinfo.Name = Compkiller:_RandomString()
	Userinfo.Parent = TabFrame
	Userinfo.AnchorPoint = Vector2.new(0, 1)
	Userinfo.BackgroundTransparency = 1.000
	Userinfo.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Userinfo.BorderSizePixel = 0
	Userinfo.Position = UDim2.new(0, 0, 1, 0)
	Userinfo.Size = UDim2.new(1, -25, 0, 60)

	do
		local Highlight = Instance.new("Frame")
		local _UICornerH = Instance.new("UICorner")

		Highlight.Name = Compkiller:_RandomString()
		Highlight.Parent = Userinfo
		Highlight.AnchorPoint = Vector2.new(0.5, 0)
		Highlight.BackgroundColor3 = Color3.fromRGB(161, 161, 161)
		Highlight.BackgroundTransparency = 1
		Highlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Highlight.BorderSizePixel = 0
		Highlight.Position = UDim2.new(0.5, 0, 0, 4)
		Highlight.Size = UDim2.new(1, -15, 1, -15)

		_UICornerH.CornerRadius = UDim.new(0, 4)
		_UICornerH.Parent = Highlight

		_SafeConnect(
			Userinfo.MouseEnter,
			function()
				Compkiller:_Animation(Highlight, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.925,
				})
			end
		)

		_SafeConnect(
			Userinfo.MouseLeave,
			function()
				Compkiller:_Animation(Highlight, TweenInfo.new(0.2), {
					BackgroundTransparency = 1,
				})
			end
		)

		Compkiller:_Input(Userinfo, function()
			if WindowArgs.UserSettings.Root then WindowArgs.UserSettings:Window(true) end
		end)
	end

	UserProfile.Name = Compkiller:_RandomString()
	UserProfile.Parent = Userinfo
	UserProfile.BackgroundTransparency = 1.000
	UserProfile.BorderColor3 = Color3.fromRGB(0, 0, 0)
	UserProfile.BorderSizePixel = 0
	UserProfile.Position = UDim2.new(0, 13, 0, 9)
	UserProfile.Size = UDim2.new(0, 35, 0, 35)
	UserProfile.ZIndex = 2
	UserProfile.Image = Compkiller:CacheImage("rbxassetid://18518299306")

	UICorner_4.CornerRadius = UDim.new(1, 0)
	UICorner_4.Parent = UserProfile

	UserText.Name = Compkiller:_RandomString()
	UserText.Parent = Userinfo
	UserText.BackgroundTransparency = 1.000
	UserText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	UserText.BorderSizePixel = 0
	UserText.Position = UDim2.new(0, 55, 0, 8)
	UserText.Size = UDim2.new(0, 200, 0, 20)
	UserText.ZIndex = 2
	UserText.Font = Enum.Font.GothamBold
	UserText.Text = "Username"
	UserText.TextColor3 = Compkiller.Colors.SwitchColor
	UserText.TextSize = 13.000
	UserText.TextXAlignment = Enum.TextXAlignment.Left

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = UserText,
		Property = "TextColor3",
	})

	ExpireText.Name = Compkiller:_RandomString()
	ExpireText.Parent = Userinfo
	ExpireText.BackgroundTransparency = 1.000
	ExpireText.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ExpireText.BorderSizePixel = 0
	ExpireText.Position = UDim2.new(0, 55, 0, 25)
	ExpireText.Size = UDim2.new(0, 200, 0, 20)
	ExpireText.ZIndex = 2
	ExpireText.Font = Enum.Font.GothamMedium
	ExpireText.Text = "0/0/0"
	ExpireText.TextColor3 = Compkiller.Colors.SwitchColor
	ExpireText.TextSize = 13.000
	ExpireText.TextTransparency = 0.500
	ExpireText.TextXAlignment = Enum.TextXAlignment.Left

	table.insert(Compkiller.Elements.SwitchColor, {
		Element = ExpireText,
		Property = "TextColor3",
	})

	TabMainFrame.Name = Compkiller:_RandomString()
	TabMainFrame.Parent = MainFrame
	TabMainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	TabMainFrame.BackgroundTransparency = 1.000
	TabMainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabMainFrame.BorderSizePixel = 0
	TabMainFrame.ClipsDescendants = true
	TabMainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	TabMainFrame.Size = UDim2.new(1, 0, 1, 0)
	TabMainFrame.ZIndex = 5

	if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(TabButtons) end

	WindowOpen:Connect(function(v)
		if WindowArgs.PerformanceMode then
			MainFrame.BackgroundTransparency = (v and 0) or 1
			return
		end

		if v then
			Compkiller:_Animation(MainFrame, TweenInfo.new(0.2), {
				Size = Config.Scale,
			})

			Compkiller:_Animation(TabButtonScrollingFrame, TweenInfo.new(0.35), {
				Position = UDim2.new(0.5, 0, 0.5, 0),
			})

			Compkiller:_Animation(CompLogo, TweenInfo.new(0.2), {
				ImageTransparency = 0,
			})

			Compkiller:_Animation(WindowLabel, TweenInfo.new(0.2), {
				TextTransparency = 0,
			})

			Compkiller:_Animation(UserProfile, TweenInfo.new(0.2), {
				ImageTransparency = 0,
			})

			Compkiller:_Animation(UserText, TweenInfo.new(0.2), {
				TextTransparency = 0,
			})

			Compkiller:_Animation(ExpireText, TweenInfo.new(0.2), {
				TextTransparency = 0.5,
			})

			Compkiller:_Animation(MainFrame, TweenInfo.new(0.2), {
				BackgroundTransparency = 0,
			})

			Compkiller:_Animation(LineFrame1, TweenInfo.new(0.3), {
				BackgroundTransparency = 0,
				Size = UDim2.new(0, 20, 1, 0),
			})

			Compkiller:_Animation(TabFrame, TweenInfo.new(0.2), {
				BackgroundTransparency = TabFrameBaseTrans,
			})
		else
			Compkiller:_Animation(MainFrame, TweenInfo.new(0.2), {
				Size = UDim2.new(
					math.max(Config.Scale.X.Scale - 0.05, 0),
					Config.Scale.X.Offset - 10,
					math.max(Config.Scale.Y.Scale - 0.05, 0),
					Config.Scale.Y.Offset - 10
				),
			})

			Compkiller:_Animation(TabButtonScrollingFrame, TweenInfo.new(0.35), {
				Position = UDim2.new(1.5, 100, 0.5, 0),
			})

			Compkiller:_Animation(LineFrame1, TweenInfo.new(0.1), {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 1, 1, 0),
			})

			Compkiller:_Animation(CompLogo, TweenInfo.new(0.2), {
				ImageTransparency = 1,
			})

			Compkiller:_Animation(WindowLabel, TweenInfo.new(0.2), {
				TextTransparency = 1,
			})

			Compkiller:_Animation(UserProfile, TweenInfo.new(0.2), {
				ImageTransparency = 1,
			})

			Compkiller:_Animation(UserText, TweenInfo.new(0.2), {
				TextTransparency = 1,
			})

			Compkiller:_Animation(ExpireText, TweenInfo.new(0.2), {
				TextTransparency = 1,
			})

			Compkiller:_Animation(MainFrame, TweenInfo.new(0.2), {
				BackgroundTransparency = 1,
			})

			Compkiller:_Animation(TabFrame, TweenInfo.new(0.1), {
				BackgroundTransparency = 1,
			})
		end
	end)

	TabHover:Connect(function(value)
		local Style = TweenInfo.new(0.45, Enum.EasingStyle.Quint)

		if value then
			Compkiller:_Animation(TabFrame, Style, {
				Size = UDim2.new(0, 185, 1, 0),
			})

			Compkiller:_Animation(WindowLabel, Style, {
				Position = ShowLogo and UDim2.new(0, 60, 0, 17) or UDim2.new(0, 15, 0, 7),
				TextTransparency = 0,
			})

			Compkiller:_Animation(UserText, Style, {
				Position = UDim2.new(0, 55, 0, 8),
				TextTransparency = 0.1,
			})

			Compkiller:_Animation(ExpireText, Style, {
				Position = UDim2.new(0, 55, 0, 25),
				TextTransparency = 0.5,
			})
		else
			Compkiller:_Animation(TabFrame, Style, {
				Size = UDim2.new(0, 85, 1, 0),
			})

			Compkiller:_Animation(WindowLabel, Style, {
				Position = UDim2.new(0, 60 + 25, 0, 17),
				TextTransparency = 1,
			})

			Compkiller:_Animation(UserText, Style, {
				Position = UDim2.new(0, 55 + 25, 0, 8),
				TextTransparency = 1,
			})

			Compkiller:_Animation(ExpireText, Style, {
				Position = UDim2.new(0, 55 + 25, 0, 25),
				TextTransparency = 1,
			})
		end
	end)

	WindowArgs.UserSettings = {}

	do
		local Signal = Compkiller.__SIGNAL(false)
		table.insert(WindowArgs.Signals, Signal)

		local UserSettings = Instance.new("Frame")
		local _UICornerUS = Instance.new("UICorner")
		local SectionFrame = Instance.new("Frame")
		local _UICornerUS2 = Instance.new("UICorner")
		local _UIListLayoutUS = Instance.new("UIListLayout")
		local Header = Instance.new("Frame")
		local HeaderText = Instance.new("TextLabel")
		local ImageLabel = Instance.new("ImageLabel")

		UserSettings.Name = Compkiller:_RandomString()
		UserSettings.Parent = CompKiller
		UserSettings.BackgroundColor3 = Compkiller.Colors.BGDBColor
		UserSettings.BackgroundTransparency = 1
		UserSettings.BorderColor3 = Color3.fromRGB(0, 0, 0)
		UserSettings.BorderSizePixel = 0
		UserSettings.Position = UDim2.new(0, 50, 0, 50)
		UserSettings.Size = UDim2.new(0, 235, 0, 300)
		UserSettings.ZIndex = 65
		UserSettings.Visible = false

		table.insert(Compkiller.Elements.BGDBColor, {
			Element = UserSettings,
			Property = "BackgroundColor3",
		})

		_UICornerUS.CornerRadius = UDim.new(0, 4)
		_UICornerUS.Parent = UserSettings

		SectionFrame.Name = Compkiller:_RandomString()
		SectionFrame.Parent = UserSettings
		SectionFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor
		SectionFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionFrame.BorderSizePixel = 0
		SectionFrame.Position = UDim2.new(0, 0, 0, 45)
		SectionFrame.Size = UDim2.new(1, 0, 1, -45)
		SectionFrame.ZIndex = 66

		table.insert(Compkiller.Elements.BGDBColor, {
			Element = SectionFrame,
			Property = "BackgroundColor3",
		})

		_UICornerUS2.CornerRadius = UDim.new(0, 4)
		_UICornerUS2.Parent = SectionFrame

		_UIListLayoutUS.Parent = SectionFrame
		_UIListLayoutUS.HorizontalAlignment = Enum.HorizontalAlignment.Center
		_UIListLayoutUS.SortOrder = Enum.SortOrder.LayoutOrder
		_UIListLayoutUS.Padding = UDim.new(0, 5)

		Header.Name = Compkiller:_RandomString()
		Header.Parent = UserSettings
		Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Header.BackgroundTransparency = 1.000
		Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Header.BorderSizePixel = 0
		Header.Size = UDim2.new(1, 0, 0, 45)
		Header.ZIndex = 66

		HeaderText.Name = Compkiller:_RandomString()
		HeaderText.Parent = Header
		HeaderText.AnchorPoint = Vector2.new(0.5, 0.5)
		HeaderText.BackgroundTransparency = 1.000
		HeaderText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		HeaderText.BorderSizePixel = 0
		HeaderText.Position = UDim2.new(0.5, 0, 0.5, 0)
		HeaderText.Size = UDim2.new(0, 200, 0, 25)
		HeaderText.ZIndex = 67
		HeaderText.Font = Enum.Font.GothamMedium
		HeaderText.Text = "User Settings"
		HeaderText.TextColor3 = Color3.fromRGB(255, 255, 255)
		HeaderText.TextSize = 15.000

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = HeaderText,
			Property = "TextColor3",
		})

		ImageLabel.Parent = Header
		ImageLabel.AnchorPoint = Vector2.new(1, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.BackgroundTransparency = 1.000
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(1, -5, 0, 5)
		ImageLabel.Size = UDim2.new(0, 15, 0, 15)
		ImageLabel.ZIndex = 67
		ImageLabel.Image = Compkiller:CacheImage("rbxassetid://10747384394")
		ImageLabel.ImageTransparency = 0.500

		function WindowArgs.UserSettings:Create()
			WindowArgs.UserSettings.Root = UserSettings
			WindowArgs.UserSettings.Signal = Signal

			Compkiller:Drag(UserSettings, UserSettings, 0.15)

			_PropChanged(
				_UIListLayoutUS,
				"AbsoluteContentSize",
				function()
					Compkiller:_Animation(UserSettings, TweenInfo.new(0.2), {
						Size = UDim2.new(0, 235, 0, UIListLayout.AbsoluteContentSize.Y + 50),
					})
				end
			)

			_PropChanged(UserSettings, "BackgroundTransparency", function()
				if UserSettings.BackgroundTransparency < 1 then
					UserSettings.Visible = true
				else
					UserSettings.Visible = false
				end
			end)

			function WindowArgs.UserSettings:Window(Value)
				if Value then
					Signal:Fire(true)

					Compkiller:_Animation(UserSettings, TweenInfo.new(0.2), {
						BackgroundTransparency = 0.250,
					})

					Compkiller:_Animation(SectionFrame, TweenInfo.new(0.2), {
						BackgroundTransparency = 0,
					})

					Compkiller:_Animation(HeaderText, TweenInfo.new(0.2), {
						TextTransparency = 0,
					})

					Compkiller:_Animation(ImageLabel, TweenInfo.new(0.2), {
						ImageTransparency = 0.5,
					})
				else
					Signal:Fire(false)

					Compkiller:_Animation(UserSettings, TweenInfo.new(0.2), {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(SectionFrame, TweenInfo.new(0.2), {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(HeaderText, TweenInfo.new(0.2), {
						TextTransparency = 1,
					})

					Compkiller:_Animation(ImageLabel, TweenInfo.new(0.2), {
						ImageTransparency = 1,
					})
				end
			end

			Compkiller:_Input(ImageLabel, function() WindowArgs.UserSettings:Window(false) end)

			WindowArgs.UserSettings:Window(false)

			return Compkiller:_LoadElement(SectionFrame, true, Signal)
		end
	end

	function WindowArgs:SetVisible(bool: boolean) CompKiller.Enabled = bool end

	function WindowArgs:DrawCategory(config: Category)
		config = config or ({} :: Category)
		config.Name = config.Name or "Category"

		local Category = Instance.new("Frame")
		local CategoryText = Instance.new("TextLabel")
		local Frame = Instance.new("Frame")
		local UIGradient = Instance.new("UIGradient")

		Category.Name = Compkiller:_RandomString()
		Category.Parent = TabButtonScrollingFrame
		Category.BackgroundTransparency = 1.000
		Category.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Category.BorderSizePixel = 0
		Category.ClipsDescendants = true
		Category.Size = UDim2.new(1, -10, 0, 22)

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(Category) end

		CategoryText.Name = Compkiller:_RandomString()
		CategoryText.Parent = Category
		CategoryText.BackgroundTransparency = 1.000
		CategoryText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CategoryText.BorderSizePixel = 0
		CategoryText.Position = UDim2.new(0, 5, 0, 5)
		CategoryText.Size = UDim2.new(1, -10, 0, 12)
		CategoryText.Font = Enum.Font.GothamBold
		CategoryText.Text = string.upper(tostring(config.Name))
		CategoryText.TextColor3 = Compkiller.Colors.SwitchColor
		CategoryText.TextSize = 12.000
		CategoryText.TextTransparency = 0.450
		CategoryText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = CategoryText,
			Property = "TextColor3",
		})

		Frame.Parent = Category
		Frame.AnchorPoint = Vector2.new(0.5, 1)
		Frame.BackgroundColor3 = Compkiller.Colors.Highlight
		Frame.BackgroundTransparency = 0.750
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Position = UDim2.new(0.5, 0, 1, 0)
		Frame.Size = UDim2.new(1, 0, 0, 1)

		table.insert(Compkiller.Elements.Highlight, {
			Element = Frame,
			Property = "BackgroundColor3",
		})

		UIGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 1.00),
			NumberSequenceKeypoint.new(0.05, 0.21),
			NumberSequenceKeypoint.new(0.50, 0.00),
			NumberSequenceKeypoint.new(0.96, 0.17),
			NumberSequenceKeypoint.new(1.00, 1.00),
		})
		UIGradient.Parent = Frame

		local Tween = TweenInfo.new(0.35, Enum.EasingStyle.Quint)

		TabHover:Connect(function(bool)
			if bool then
				Compkiller:_Animation(CategoryText, Tween, {
					TextTransparency = 0.450,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 0.750,
				})
			else
				Compkiller:_Animation(CategoryText, Tween, {
					TextTransparency = 1,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 1,
				})
			end
		end)
	end

	function WindowArgs:DrawContainerTab(TabConfig: ContainerTab)
		TabConfig = Compkiller.__CONFIG(TabConfig, {
			Name = "Tab",
			Icon = "eye",
		})

		local Tween = TweenInfo.new(0.35, Enum.EasingStyle.Quint)
		local TabOpenSignal = Compkiller.__SIGNAL(false)
		table.insert(WindowArgs.Signals, TabOpenSignal)

		local TabArgs = {
			__Current = nil,
			Tabs = {},
		}

		local TabButton = Instance.new("Frame")
		local Icon = Instance.new("ImageLabel")
		local TabNameLabel = Instance.new("TextLabel")
		local Highlight = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")

		TabButton.Name = Compkiller:_RandomString()
		TabButton.Parent = TabButtonScrollingFrame
		TabButton.BackgroundTransparency = 1.000
		TabButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabButton.BorderSizePixel = 0
		TabButton.ClipsDescendants = true
		TabButton.Size = UDim2.new(1, -10, 0, 32)
		TabButton.ZIndex = 3

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(TabButton) end

		Icon.Name = Compkiller:_RandomString()
		Icon.Parent = TabButton
		Icon.AnchorPoint = Vector2.new(0, 0.5)
		Icon.BackgroundColor3 = Compkiller.Colors.Highlight
		Icon.BackgroundTransparency = 1.000
		Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Icon.BorderSizePixel = 0
		Icon.Position = UDim2.new(0, 15, 0.5, 0)
		Icon.Size = UDim2.new(0, 15, 0, 15)
		Icon.ZIndex = 3
		Icon.Image = Compkiller:_GetIcon(TabConfig.Icon)
		Icon.ImageColor3 = Compkiller.Colors.Highlight

		table.insert(Compkiller.Elements.Highlight, {
			Element = Icon,
			Property = "ImageColor3",
		})

		TabNameLabel.Name = Compkiller:_RandomString()
		TabNameLabel.Parent = TabButton
		TabNameLabel.AnchorPoint = Vector2.new(0, 0.5)
		TabNameLabel.BackgroundTransparency = 1.000
		TabNameLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabNameLabel.BorderSizePixel = 0
		TabNameLabel.Position = UDim2.new(0, 43, 0.5, 0)
		TabNameLabel.Size = UDim2.new(0, 200, 0, 25)
		TabNameLabel.ZIndex = 3
		TabNameLabel.Font = Enum.Font.GothamMedium
		TabNameLabel.Text = TabConfig.Name
		TabNameLabel.TextColor3 = Compkiller.Colors.SwitchColor
		TabNameLabel.TextSize = 15.000
		TabNameLabel.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TabNameLabel,
			Property = "TextColor3",
		})

		Highlight.Name = Compkiller:_RandomString()
		Highlight.Parent = TabButton
		Highlight.AnchorPoint = Vector2.new(0.5, 0.5)
		Highlight.BackgroundColor3 = Color3.fromRGB(161, 161, 161)
		Highlight.BackgroundTransparency = 0.925
		Highlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Highlight.BorderSizePixel = 0
		Highlight.Position = UDim2.new(0.5, 0, 0.5, 0)
		Highlight.Size = UDim2.new(1, -17, 1, 0)
		Highlight.ZIndex = 2

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = Highlight

		local ContainerTab = Instance.new("Frame")
		local MainFrame = Instance.new("Frame")
		local Top = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")

		ContainerTab.Name = Compkiller:_RandomString()
		ContainerTab.Parent = TabMainFrame
		ContainerTab.AnchorPoint = Vector2.new(0.5, 0.5)
		ContainerTab.BackgroundTransparency = 1.000
		ContainerTab.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ContainerTab.BorderSizePixel = 0
		ContainerTab.Position = UDim2.new(0.5, 0, 0.5, 0)
		ContainerTab.Size = UDim2.new(1, -15, 1, -15)
		ContainerTab.ZIndex = 6

		MainFrame.Name = Compkiller:_RandomString()
		MainFrame.Parent = ContainerTab
		MainFrame.AnchorPoint = Vector2.new(0.5, 1)
		MainFrame.BackgroundTransparency = 1.000
		MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainFrame.BorderSizePixel = 0
		MainFrame.Position = UDim2.new(0.5, 0, 1, -5)
		MainFrame.Size = UDim2.new(1, 0, 1, -35)
		MainFrame.ZIndex = 6
		MainFrame.ClipsDescendants = true

		Top.Name = Compkiller:_RandomString()
		Top.Parent = ContainerTab
		Top.BackgroundTransparency = 1.000
		Top.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Top.BorderSizePixel = 0
		Top.Size = UDim2.new(1, 0, 0, 25)
		Top.ZIndex = 7

		UIListLayout.Parent = Top
		UIListLayout.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout.Padding = UDim.new(0, 10)

		_PropChanged(Highlight, "BackgroundTransparency", function()
			if Highlight.BackgroundTransparency <= 0.99 then
				ContainerTab.Visible = true
			else
				ContainerTab.Visible = false
			end

			if Compkiller.PerformanceMode then
				if ContainerTab.Visible then
					Compkiller:_SetNilP(ContainerTab, TabMainFrame)
				else
					Compkiller:_SetNilP(ContainerTab, nil)
				end
			else
				Compkiller:_SetNilP(ContainerTab, TabMainFrame)
			end
		end)

		local TabOpen = function(bool)
			if bool then
				WindowArgs.SelectedTab = TabButton

				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0,
				})

				Compkiller:_Animation(Highlight, Tween, {
					BackgroundTransparency = 0.925,
				})

				for i, v in next, TabArgs.Tabs do
					if v.Root == TabArgs.__Current.Root then v.Remote:Fire(true) end
				end
			else
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.35,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.5,
				})

				Compkiller:_Animation(Highlight, Tween, {
					BackgroundTransparency = 1,
				})

				for i, v in next, TabArgs.Tabs do
					v.Remote:Fire(false)
				end
			end
		end

		if not WindowArgs.Tabs[1] then
			TabOpenSignal:Fire(true)
			TabOpen(true)
		else
			TabOpen(false)
		end

		table.insert(WindowArgs.Tabs, {
			Root = TabButton,
			Remote = TabOpenSignal,
		})

		Compkiller:_Hover(TabButton, function()
			if WindowArgs.SelectedTab ~= TabButton then
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.1,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.1,
				})
			end
		end, function()
			if WindowArgs.SelectedTab ~= TabButton then
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.35,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.5,
				})
			end
		end)

		TabOpenSignal:Connect(TabOpen)

		TabHover:Connect(function(bool)
			if bool then
				Compkiller:_Animation(TabButton, Tween, {
					Size = UDim2.new(1, -10, 0, 32),
				})

				Compkiller:_Animation(Icon, Tween, {
					Size = UDim2.new(0, 16, 0, 16),
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					Size = UDim2.new(0, 200, 0, 25),
					Position = UDim2.new(0, 43, 0.5, 0),
				})

				Compkiller:_Animation(UICorner, Tween, {
					CornerRadius = UDim.new(0, 4),
				})

				Compkiller:_Animation(Highlight, Tween, {
					Size = UDim2.new(1, -17, 1, 0),
					Position = UDim2.new(0.5, 0, 0.5, 0),
				})
			else
				Compkiller:_Animation(UICorner, Tween, {
					CornerRadius = UDim.new(0, 10),
				})

				Compkiller:_Animation(TabButton, Tween, {
					Size = UDim2.new(1, -10, 0, 32),
				})

				Compkiller:_Animation(Icon, Tween, {
					Size = UDim2.new(0, 16, 0, 16),
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					Size = UDim2.new(0, 200, 0, 25),
					Position = UDim2.new(0, 80, 0.5, 0),
				})

				Compkiller:_Animation(Highlight, Tween, {
					Size = UDim2.new(1, -10, 1, 5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
				})
			end
		end)

		Compkiller:_Input(TabButton, function()
			for i, v in next, WindowArgs.Tabs do
				if v.Root == TabButton then
					v.Remote:Fire(true)
				else
					v.Remote:Fire(false)
				end
			end
		end)

		function TabArgs:DrawTab(TabConfig: TabConfig)
			TabConfig = Compkiller.__CONFIG(TabConfig, {
				Name = "Tab",
				Type = "Double",
				EnableScrolling = false,
			})

			local InternalSignal = Compkiller.__SIGNAL(false)
			table.insert(WindowArgs.Signals, InternalSignal)
			local Frame = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")
			local UIStroke = Instance.new("UIStroke")
			local Highlight = Instance.new("Frame")
			local UICorner_2 = Instance.new("UICorner")
			local TextLabel = Instance.new("TextLabel")

			Frame.Parent = Top
			Frame.BackgroundColor3 = Compkiller.Colors.BlockColor

			table.insert(Compkiller.Elements.BlockColor, {
				Element = Frame,
				Property = "BackgroundColor3",
			})

			Frame.BackgroundTransparency = 1.000
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.ClipsDescendants = true
			Frame.Size = UDim2.new(0, 75, 0, 26)
			Frame.ZIndex = 10

			UICorner.CornerRadius = UDim.new(0, 3)
			UICorner.Parent = Frame

			UIStroke.Transparency = 1.000
			UIStroke.Color = Compkiller.Colors.StrokeColor
			UIStroke.Parent = Frame

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke,
				Property = "Color",
			})

			Highlight.Name = Compkiller:_RandomString()
			Highlight.Parent = Frame
			Highlight.AnchorPoint = Vector2.new(1, 0.5)
			Highlight.BackgroundColor3 = Compkiller.Colors.Highlight
			Highlight.BackgroundTransparency = 1.000
			Highlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Highlight.BorderSizePixel = 0
			Highlight.Position = UDim2.new(0, 3, 0.5, 0)
			Highlight.Size = UDim2.new(0, 5, 0, 10)
			Highlight.ZIndex = 11

			table.insert(Compkiller.Elements.Highlight, {
				Element = Highlight,
				Property = "BackgroundColor3",
			})

			UICorner_2.CornerRadius = UDim.new(1, 0)
			UICorner_2.Parent = Highlight

			TextLabel.Parent = Frame
			TextLabel.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel.BackgroundTransparency = 1.000
			TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.BorderSizePixel = 0
			TextLabel.Position = UDim2.new(0, 10, 0.5, 0)
			TextLabel.Size = UDim2.new(0, 200, 0, 20)
			TextLabel.ZIndex = 12
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.Text = TabConfig.Name
			TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
			TextLabel.TextSize = 13.000
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TextLabel,
				Property = "TextColor3",
			})

			local UpdateScale = function()
				local scale = TextService:GetTextSize(
					TextLabel.Text,
					TextLabel.TextSize,
					TextLabel.Font,
					Vector2.new(math.huge, math.huge)
				)

				Frame.Size = UDim2.new(0, scale.X + 19, 0, 26)
			end

			UpdateScale()

			local ToggleUI = function(bool)
				UpdateScale()

				if bool then
					Compkiller:_Animation(Highlight, TweenInfo.new(0.2), {
						BackgroundTransparency = 0,
						Size = UDim2.new(0, 5, 0, 10),
					})

					Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
						BackgroundTransparency = 0,
					})

					Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
						Transparency = 0,
					})

					Compkiller:_Animation(TextLabel, TweenInfo.new(0.2), {
						TextTransparency = 0,
					})
				else
					Compkiller:_Animation(Highlight, TweenInfo.new(0.2), {
						BackgroundTransparency = 1,
						Size = UDim2.new(0, 5, 0, 2),
					})

					Compkiller:_Animation(Frame, TweenInfo.new(0.2), {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(UIStroke, TweenInfo.new(0.2), {
						Transparency = 1,
					})

					Compkiller:_Animation(TextLabel, TweenInfo.new(0.2), {
						TextTransparency = 0.5,
					})
				end
			end

			local Id = {
				Root = Frame,
				Remote = InternalSignal,
			}

			InternalSignal:Connect(ToggleUI)

			if not TabArgs.Tabs[1] then
				TabArgs.__Current = Id

				InternalSignal:Fire(true)
			end

			table.insert(TabArgs.Tabs, Id)

			Compkiller:_Input(Frame, function()
				for i, v in next, TabArgs.Tabs do
					if v.Root == Frame then
						TabArgs.__Current = v

						v.Remote:Fire(true)
					else
						v.Remote:Fire(false)
					end
				end
			end)

			return WindowArgs:DrawTab(TabConfig, {
				ID = Id,
				Highlight = Highlight,
				Signal = InternalSignal,
				Parent = MainFrame,
			})
		end

		return TabArgs
	end

	function WindowArgs:AddUnbind(UilistLayout: UIListLayout, Scrolling)
		local upd = function()
			Scrolling.ScrollingEnabled = true
			UilistLayout.VerticalFlex = Enum.UIFlexAlignment.None
			Scrolling.CanvasSize = UDim2.fromOffset(0, UilistLayout.AbsoluteContentSize.Y + 5)
		end

		local Connection = _PropChanged(UIListLayout, "AbsoluteContentSize", upd)
		task.defer(upd)
		return Connection
	end

	function WindowArgs:DrawConfig(Configuration: TabConfigManager, Internal)
		Configuration = Compkiller.__CONFIG(Configuration, {
			Name = "Config",
			Icon = "folder",
			Config = nil,
		})

		local TabOpenSignal = Compkiller.__SIGNAL(false)
		table.insert(WindowArgs.Signals, TabOpenSignal)
		local TabArgs = {}

		local TabButton = Instance.new("Frame")
		local Icon = Instance.new("ImageLabel")
		local TabNameLabel = Instance.new("TextLabel")
		local Highlight = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")

		if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(TabButton) end

		TabButton.Name = Compkiller:_RandomString()
		TabButton.Parent = TabButtonScrollingFrame
		TabButton.BackgroundTransparency = 1.000
		TabButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabButton.BorderSizePixel = 0
		TabButton.ClipsDescendants = true
		TabButton.Size = UDim2.new(1, -10, 0, 32)
		TabButton.ZIndex = 3

		Icon.Name = Compkiller:_RandomString()
		Icon.Parent = TabButton
		Icon.AnchorPoint = Vector2.new(0, 0.5)
		Icon.BackgroundColor3 = Compkiller.Colors.Highlight
		Icon.BackgroundTransparency = 1.000
		Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Icon.BorderSizePixel = 0
		Icon.Position = UDim2.new(0, 15, 0.5, 0)
		Icon.Size = UDim2.new(0, 15, 0, 15)
		Icon.ZIndex = 3
		Icon.Image = Compkiller:_GetIcon(Configuration.Icon)
		Icon.ImageColor3 = Compkiller.Colors.Highlight

		table.insert(Compkiller.Elements.Highlight, {
			Element = Icon,
			Property = "ImageColor3",
		})

		TabNameLabel.Name = Compkiller:_RandomString()
		TabNameLabel.Parent = TabButton
		TabNameLabel.AnchorPoint = Vector2.new(0, 0.5)
		TabNameLabel.BackgroundTransparency = 1.000
		TabNameLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabNameLabel.BorderSizePixel = 0
		TabNameLabel.Position = UDim2.new(0, 43, 0.5, 0)
		TabNameLabel.Size = UDim2.new(0, 200, 0, 25)
		TabNameLabel.ZIndex = 3
		TabNameLabel.Font = Enum.Font.GothamMedium
		TabNameLabel.Text = Configuration.Name
		TabNameLabel.TextColor3 = Compkiller.Colors.SwitchColor
		TabNameLabel.TextSize = 15.000
		TabNameLabel.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TabNameLabel,
			Property = "TextColor3",
		})

		Highlight.Name = Compkiller:_RandomString()
		Highlight.Parent = TabButton
		Highlight.AnchorPoint = Vector2.new(0.5, 0.5)
		Highlight.BackgroundColor3 = Color3.fromRGB(161, 161, 161)
		Highlight.BackgroundTransparency = 0.925
		Highlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Highlight.BorderSizePixel = 0
		Highlight.Position = UDim2.new(0.5, 0, 0.5, 0)
		Highlight.Size = UDim2.new(1, -17, 1, 0)
		Highlight.ZIndex = 2

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = Highlight

		local TabConfig = Instance.new("Frame")
		local ConfigList = Instance.new("Frame")
		local _UICornerTC = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local Header = Instance.new("Frame")
		local SectionText = Instance.new("TextLabel")
		local SectionClose = Instance.new("ImageLabel")
		local ScrollingFrame = Instance.new("ScrollingFrame")
		local UIListLayout = Instance.new("UIListLayout")
		local Space = Instance.new("Frame")
		local AddConfig = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local UIStroke_2 = Instance.new("UIStroke")
		local Header_2 = Instance.new("Frame")
		local SectionText_2 = Instance.new("TextLabel")
		local SectionClose_2 = Instance.new("ImageLabel")
		local Frame = Instance.new("Frame")
		local UIStroke_3 = Instance.new("UIStroke")
		local UICorner_3 = Instance.new("UICorner")
		local TextBox = Instance.new("TextBox")
		local Button = Instance.new("Frame")
		local BlockLine = Instance.new("Frame")
		local Frame_2 = Instance.new("Frame")
		local UIStroke_4 = Instance.new("UIStroke")
		local UICorner_4 = Instance.new("UICorner")
		local TextLabel = Instance.new("TextLabel")

		TabConfig.Name = Compkiller:_RandomString()
		TabConfig.Parent = TabMainFrame
		TabConfig.AnchorPoint = Vector2.new(0.5, 0.5)
		TabConfig.BackgroundTransparency = 1.000
		TabConfig.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabConfig.BorderSizePixel = 0
		TabConfig.Position = UDim2.new(0.5, 0, 0.5, 0)
		TabConfig.Size = UDim2.new(1, 0, 1, 0)
		TabConfig.ZIndex = 6

		ConfigList.Name = Compkiller:_RandomString()
		ConfigList.Parent = TabConfig
		ConfigList.AnchorPoint = Vector2.new(0.5, 0)
		ConfigList.BackgroundColor3 = Compkiller.Colors.BlockColor
		ConfigList.BackgroundTransparency = 0

		table.insert(Compkiller.Elements.BlockColor, {
			Element = ConfigList,
			Property = "BackgroundColor3",
		})

		ConfigList.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ConfigList.BorderSizePixel = 0
		ConfigList.Position = UDim2.new(0.5, 0, 0, 5)
		ConfigList.Size = UDim2.new(1, -10, 1, -110)
		ConfigList.ZIndex = 9

		_UICornerTC.CornerRadius = UDim.new(0, 6)
		_UICornerTC.Parent = ConfigList

		UIStroke.Color = Compkiller.Colors.StrokeColor
		UIStroke.Parent = ConfigList

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke,
			Property = "Color",
		})

		local SheenCLLine = Instance.new("Frame")
		SheenCLLine.Name = Compkiller:_RandomString()
		SheenCLLine.AnchorPoint = Vector2.new(0.5, 0)
		SheenCLLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SheenCLLine.BackgroundTransparency = 0.86
		SheenCLLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SheenCLLine.BorderSizePixel = 0
		SheenCLLine.Position = UDim2.new(0.5, 0, 0, 0)
		SheenCLLine.Size = UDim2.new(1, -8, 0, 1)
		SheenCLLine.ZIndex = 10
		SheenCLLine.Parent = ConfigList

		local SheenCL = Instance.new("Frame")
		SheenCL.Name = Compkiller:_RandomString()
		SheenCL.AnchorPoint = Vector2.new(0.5, 0)
		SheenCL.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SheenCL.BackgroundTransparency = 0.92
		SheenCL.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SheenCL.BorderSizePixel = 0
		SheenCL.Position = UDim2.new(0.5, 0, 0, 1)
		SheenCL.Size = UDim2.new(1, 0, 0, 42)
		SheenCL.ZIndex = 9
		SheenCL.Parent = ConfigList

		local SheenCLGrad = Instance.new("UIGradient")
		SheenCLGrad.Rotation = 90
		SheenCLGrad.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		})
		SheenCLGrad.Parent = SheenCL

		Header.Name = Compkiller:_RandomString()
		Header.Parent = ConfigList
		Header.BackgroundTransparency = 1.000
		Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Header.BorderSizePixel = 0
		Header.Size = UDim2.new(1, 0, 0, 35)
		Header.ZIndex = 9

		SectionText.Name = Compkiller:_RandomString()
		SectionText.Parent = Header
		SectionText.AnchorPoint = Vector2.new(0, 0.5)
		SectionText.BackgroundTransparency = 1.000
		SectionText.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionText.BorderSizePixel = 0
		SectionText.Position = UDim2.new(0, 12, 0.5, 0)
		SectionText.Size = UDim2.new(0, 200, 0, 25)
		SectionText.ZIndex = 10
		SectionText.Font = Enum.Font.GothamMedium
		SectionText.Text = "Config List"
		SectionText.TextColor3 = Compkiller.Colors.SwitchColor
		SectionText.TextSize = 14.000
		SectionText.TextTransparency = 0.500
		SectionText.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = SectionText,
			Property = "TextColor3",
		})

		SectionClose.Name = Compkiller:_RandomString()
		SectionClose.Parent = Header
		SectionClose.AnchorPoint = Vector2.new(1, 0.5)
		SectionClose.BackgroundTransparency = 1.000
		SectionClose.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionClose.BorderSizePixel = 0
		SectionClose.Position = UDim2.new(1, -12, 0.5, 0)
		SectionClose.Size = UDim2.new(0, 17, 0, 17)
		SectionClose.ZIndex = 10
		SectionClose.Image = Compkiller:CacheImage("rbxassetid://109535175596957")
		SectionClose.ImageTransparency = 0.500

		ScrollingFrame.Parent = ConfigList
		ScrollingFrame.Active = true
		ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0)
		ScrollingFrame.BackgroundTransparency = 1.000
		ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.Position = UDim2.new(0.5, 0, 0, 35)
		ScrollingFrame.Size = UDim2.new(1, -10, 1, -45)
		ScrollingFrame.ZIndex = 12
		ScrollingFrame.ScrollBarThickness = 0

		UIListLayout.Parent = ScrollingFrame
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 7)

		Space.Name = Compkiller:_RandomString()
		Space.Parent = ScrollingFrame
		Space.BackgroundTransparency = 1.000
		Space.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Space.BorderSizePixel = 0

		AddConfig.Name = Compkiller:_RandomString()
		AddConfig.Parent = TabConfig
		AddConfig.AnchorPoint = Vector2.new(0.5, 1)
		AddConfig.BackgroundColor3 = Compkiller.Colors.BlockColor
		AddConfig.BackgroundTransparency = 0

		table.insert(Compkiller.Elements.BlockColor, {
			Element = AddConfig,
			Property = "BackgroundColor3",
		})

		AddConfig.BorderColor3 = Color3.fromRGB(0, 0, 0)
		AddConfig.BorderSizePixel = 0
		AddConfig.Position = UDim2.new(0.5, 0, 1, -5)
		AddConfig.Size = UDim2.new(1, -10, 0, 95)
		AddConfig.ZIndex = 9

		UICorner_2.CornerRadius = UDim.new(0, 6)
		UICorner_2.Parent = AddConfig

		UIStroke_2.Color = Compkiller.Colors.StrokeColor
		UIStroke_2.Parent = AddConfig

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke_2,
			Property = "Color",
		})

		local SheenACLine = Instance.new("Frame")
		SheenACLine.Name = Compkiller:_RandomString()
		SheenACLine.AnchorPoint = Vector2.new(0.5, 0)
		SheenACLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SheenACLine.BackgroundTransparency = 0.86
		SheenACLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SheenACLine.BorderSizePixel = 0
		SheenACLine.Position = UDim2.new(0.5, 0, 0, 0)
		SheenACLine.Size = UDim2.new(1, -8, 0, 1)
		SheenACLine.ZIndex = 10
		SheenACLine.Parent = AddConfig

		local SheenAC = Instance.new("Frame")
		SheenAC.Name = Compkiller:_RandomString()
		SheenAC.AnchorPoint = Vector2.new(0.5, 0)
		SheenAC.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SheenAC.BackgroundTransparency = 0.92
		SheenAC.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SheenAC.BorderSizePixel = 0
		SheenAC.Position = UDim2.new(0.5, 0, 0, 1)
		SheenAC.Size = UDim2.new(1, 0, 0, 42)
		SheenAC.ZIndex = 9
		SheenAC.Parent = AddConfig

		local SheenACGrad = Instance.new("UIGradient")
		SheenACGrad.Rotation = 90
		SheenACGrad.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		})
		SheenACGrad.Parent = SheenAC

		Header_2.Name = Compkiller:_RandomString()
		Header_2.Parent = AddConfig
		Header_2.BackgroundTransparency = 1.000
		Header_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Header_2.BorderSizePixel = 0
		Header_2.Size = UDim2.new(1, 0, 0, 35)
		Header_2.ZIndex = 9

		SectionText_2.Name = Compkiller:_RandomString()
		SectionText_2.Parent = Header_2
		SectionText_2.AnchorPoint = Vector2.new(0, 0.5)
		SectionText_2.BackgroundTransparency = 1.000
		SectionText_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionText_2.BorderSizePixel = 0
		SectionText_2.Position = UDim2.new(0, 12, 0.5, 0)
		SectionText_2.Size = UDim2.new(0, 200, 0, 25)
		SectionText_2.ZIndex = 10
		SectionText_2.Font = Enum.Font.GothamMedium
		SectionText_2.Text = "Add Config"
		SectionText_2.TextColor3 = Compkiller.Colors.SwitchColor
		SectionText_2.TextSize = 14.000
		SectionText_2.TextTransparency = 0.500
		SectionText_2.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = SectionText_2,
			Property = "TextColor3",
		})

		SectionClose_2.Name = Compkiller:_RandomString()
		SectionClose_2.Parent = Header_2
		SectionClose_2.AnchorPoint = Vector2.new(1, 0.5)
		SectionClose_2.BackgroundTransparency = 1.000
		SectionClose_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionClose_2.BorderSizePixel = 0
		SectionClose_2.Position = UDim2.new(1, -12, 0.5, 0)
		SectionClose_2.Size = UDim2.new(0, 17, 0, 17)
		SectionClose_2.ZIndex = 10
		SectionClose_2.Image = Compkiller:CacheImage("rbxassetid://109535175596957")
		SectionClose_2.ImageTransparency = 0.500

		Frame.Parent = AddConfig
		Frame.AnchorPoint = Vector2.new(0.5, 0)
		Frame.BackgroundColor3 = Compkiller.Colors.BlockColor

		table.insert(Compkiller.Elements.BlockColor, {
			Element = Frame,
			Property = "BackgroundColor3",
		})

		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Position = UDim2.new(0.5, 0, 0, 35)
		Frame.Size = UDim2.new(1, -20, 0, 20)
		Frame.ZIndex = 15

		UIStroke_3.Color = Compkiller.Colors.StrokeColor
		UIStroke_3.Parent = Frame

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke_3,
			Property = "Color",
		})

		UICorner_3.CornerRadius = UDim.new(0, 4)
		UICorner_3.Parent = Frame

		TextBox.Parent = Frame
		TextBox.AnchorPoint = Vector2.new(0.5, 0.5)
		TextBox.BackgroundTransparency = 1.000
		TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox.BorderSizePixel = 0
		TextBox.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextBox.Size = UDim2.new(1, -15, 1, -2)
		TextBox.ZIndex = 15
		TextBox.ClearTextOnFocus = false
		TextBox.Font = Enum.Font.GothamMedium
		TextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
		TextBox.PlaceholderText = "Config Name..."
		TextBox.Text = ""
		TextBox.TextColor3 = Compkiller.Colors.SwitchColor
		TextBox.TextSize = 12.000
		TextBox.TextXAlignment = Enum.TextXAlignment.Left

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TextBox,
			Property = "TextColor3",
		})

		Button.Name = Compkiller:_RandomString()
		Button.Parent = AddConfig
		Button.AnchorPoint = Vector2.new(0.5, 1)
		Button.BackgroundColor3 = Compkiller.Colors.SwitchColor
		Button.BackgroundTransparency = 1.000
		Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Button.BorderSizePixel = 0
		Button.Position = UDim2.new(0.5, 0, 1, -10)
		Button.Size = UDim2.new(1, -7, 0, 25)
		Button.ZIndex = 10

		BlockLine.Name = Compkiller:_RandomString()
		BlockLine.Parent = AddConfig
		BlockLine.AnchorPoint = Vector2.new(0.5, 1)
		BlockLine.BackgroundColor3 = Compkiller.Colors.LineColor
		BlockLine.BackgroundTransparency = 0.500
		BlockLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BlockLine.BorderSizePixel = 0
		BlockLine.Position = UDim2.new(0.5, 0, 0.5, 12)
		BlockLine.Size = UDim2.new(1, -26, 0, 1)
		BlockLine.ZIndex = 12

		table.insert(Compkiller.Elements.LineColor, {
			Element = BlockLine,
			Property = "BackgroundColor3",
		})

		Frame_2.Parent = Button
		Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame_2.BackgroundColor3 = Compkiller.Colors.Highlight
		Frame_2.BackgroundTransparency = 0.100
		Frame_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame_2.BorderSizePixel = 0
		Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame_2.Size = UDim2.new(1, -15, 1, -5)
		Frame_2.ZIndex = 9

		table.insert(Compkiller.Elements.Highlight, {
			Element = Frame_2,
			Property = "BackgroundColor3",
		})

		UIStroke_4.Color = Compkiller.Colors.StrokeColor
		UIStroke_4.Parent = Frame_2

		table.insert(Compkiller.Elements.StrokeColor, {
			Element = UIStroke_4,
			Property = "Color",
		})

		UICorner_4.CornerRadius = UDim.new(0, 3)
		UICorner_4.Parent = Frame_2

		TextLabel.Parent = Frame_2
		TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		TextLabel.BackgroundTransparency = 1.000
		TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BorderSizePixel = 0
		TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.ZIndex = 10
		TextLabel.Font = Enum.Font.GothamMedium
		TextLabel.Text = "Add Config"
		TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
		TextLabel.TextSize = 12.000
		TextLabel.TextStrokeTransparency = 0.900

		table.insert(Compkiller.Elements.SwitchColor, {
			Element = TextLabel,
			Property = "TextColor3",
		})

		local Tween = TweenInfo.new(0.35, Enum.EasingStyle.Quint)

		_PropChanged(Highlight, "BackgroundTransparency", function()
			if Highlight.BackgroundTransparency <= 0.99 then
				TabConfig.Visible = true
			else
				TabConfig.Visible = false
			end

			if Compkiller.PerformanceMode then
				if TabConfig.Visible then
					Compkiller:_SetNilP(TabConfig, TabMainFrame)
				else
					Compkiller:_SetNilP(TabConfig, nil)
				end
			else
				Compkiller:_SetNilP(TabConfig, TabMainFrame)
			end
		end)

		local TabOpen = function(bool)
			if bool then
				WindowArgs.SelectedTab = TabButton

				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0,
				})

				Compkiller:_Animation(Highlight, Tween, {
					BackgroundTransparency = 0.925,
				})

				Compkiller:_Animation(ConfigList, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(AddConfig, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(UIStroke_4, Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(UIStroke_3, Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(UIStroke_2, Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 0,
				})

				Compkiller:_Animation(SectionText, Tween, {
					TextTransparency = 0.5,
				})

				Compkiller:_Animation(TextLabel, Tween, {
					TextTransparency = 0,
					TextStrokeTransparency = 0.9,
				})

				Compkiller:_Animation(Frame_2, Tween, {
					BackgroundTransparency = 0.1,
				})

				Compkiller:_Animation(BlockLine, Tween, {
					BackgroundTransparency = 0.5,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 0,
				})

				Compkiller:_Animation(SectionText_2, Tween, {
					TextTransparency = 0.5,
				})

				Compkiller:_Animation(TextBox, Tween, {
					TextTransparency = 0,
				})

				Compkiller:_Animation(SectionClose, Tween, {
					ImageTransparency = 0.5,
				})

				Compkiller:_Animation(SectionClose_2, Tween, {
					ImageTransparency = 0.5,
				})
			else
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.35,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.5,
				})

				Compkiller:_Animation(Highlight, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(ConfigList, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(AddConfig, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(UIStroke_4, Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(UIStroke_3, Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(UIStroke_2, Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(UIStroke, Tween, {
					Transparency = 1,
				})

				Compkiller:_Animation(SectionText, Tween, {
					TextTransparency = 1,
				})

				Compkiller:_Animation(TextLabel, Tween, {
					TextTransparency = 1,
					TextStrokeTransparency = 1,
				})

				Compkiller:_Animation(Frame_2, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(BlockLine, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(Frame, Tween, {
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(SectionText_2, Tween, {
					TextTransparency = 1,
				})

				Compkiller:_Animation(TextBox, Tween, {
					TextTransparency = 1,
				})

				Compkiller:_Animation(SectionClose, Tween, {
					ImageTransparency = 1,
				})

				Compkiller:_Animation(SectionClose_2, Tween, {
					ImageTransparency = 1,
				})
			end
		end

		if not WindowArgs.Tabs[1] then
			TabOpenSignal:Fire(true)
			TabOpen(true)
		else
			TabOpen(false)
		end

		table.insert(WindowArgs.Tabs, {
			Root = TabButton,
			Remote = TabOpenSignal,
		})

		Compkiller:_Hover(TabButton, function()
			if WindowArgs.SelectedTab ~= TabButton then
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.1,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.1,
				})
			end
		end, function()
			if WindowArgs.SelectedTab ~= TabButton then
				Compkiller:_Animation(Icon, Tween, {
					ImageTransparency = 0.35,
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					TextTransparency = 0.5,
				})
			end
		end)

		TabOpenSignal:Connect(TabOpen)

		TabHover:Connect(function(bool)
			if bool then
				Compkiller:_Animation(TabButton, Tween, {
					Size = UDim2.new(1, -10, 0, 32),
				})

				Compkiller:_Animation(Icon, Tween, {
					Size = UDim2.new(0, 16, 0, 16),
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					Size = UDim2.new(0, 200, 0, 25),
					Position = UDim2.new(0, 43, 0.5, 0),
				})

				Compkiller:_Animation(UICorner, Tween, {
					CornerRadius = UDim.new(0, 4),
				})

				Compkiller:_Animation(Highlight, Tween, {
					Size = UDim2.new(1, -17, 1, 0),
					Position = UDim2.new(0.5, 0, 0.5, 0),
				})
			else
				Compkiller:_Animation(UICorner, Tween, {
					CornerRadius = UDim.new(0, 10),
				})

				Compkiller:_Animation(TabButton, Tween, {
					Size = UDim2.new(1, -10, 0, 32),
				})

				Compkiller:_Animation(Icon, Tween, {
					Size = UDim2.new(0, 16, 0, 16),
				})

				Compkiller:_Animation(TabNameLabel, Tween, {
					Size = UDim2.new(0, 200, 0, 25),
					Position = UDim2.new(0, 80, 0.5, 0),
				})

				Compkiller:_Animation(Highlight, Tween, {
					Size = UDim2.new(1, -10, 1, 5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
				})
			end
		end)

		Compkiller:_Input(TabButton, function()
			for i, v in next, WindowArgs.Tabs do
				if v.Root == TabButton then
					v.Remote:Fire(true)
				else
					v.Remote:Fire(false)
				end
			end
		end)

		function TabArgs:_DrawConfig()
			local ConfigButton: any = {}

			local ConfigBlock = Instance.new("Frame")
			local ConfigText = Instance.new("TextLabel")
			local LinkValues = Instance.new("Frame")
			local UIListLayout = Instance.new("UIListLayout")
			local SaveButton = Instance.new("Frame")
			local Frame = Instance.new("Frame")
			local UIStroke = Instance.new("UIStroke")
			local _UICorner = Instance.new("UICorner")
			local TextLabel = Instance.new("TextLabel")
			local Icon = Instance.new("ImageLabel")
			local LoadButton = Instance.new("Frame")
			local Frame_2 = Instance.new("Frame")
			local UIStroke_2 = Instance.new("UIStroke")
			local UICorner_2 = Instance.new("UICorner")
			local TextLabel_2 = Instance.new("TextLabel")
			local Icon_2 = Instance.new("ImageLabel")
			local UIStroke_3 = Instance.new("UIStroke")
			local UICorner_3 = Instance.new("UICorner")
			local AuthorText = Instance.new("TextLabel")
			local DelButton = Instance.new("ImageButton")
			local RenameButton = Instance.new("ImageButton")
			local RenameCorner = Instance.new("UICorner")
			local UICorner = Instance.new("UICorner")
			local UIGradient = Instance.new("UIGradient")

			DelButton.Name = Compkiller:_RandomString()
			DelButton.Parent = LinkValues
			DelButton.BackgroundTransparency = 1.000
			DelButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			DelButton.BorderSizePixel = 0
			DelButton.LayoutOrder = -9999
			DelButton.Size = UDim2.new(0, 35, 0, 15)
			DelButton.ZIndex = 14
			DelButton.Image = Compkiller:CacheImage("rbxassetid://10747362393")
			DelButton.ImageColor3 = Color3.fromRGB(255, 107, 107)
			DelButton.ImageTransparency = 0.500
			DelButton.ScaleType = Enum.ScaleType.Fit

			UICorner.CornerRadius = UDim.new(1, 0)
			UICorner.Parent = DelButton

			RenameButton.Name = Compkiller:_RandomString()
			RenameButton.Parent = LinkValues
			RenameButton.BackgroundTransparency = 1.000
			RenameButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			RenameButton.BorderSizePixel = 0
			RenameButton.LayoutOrder = -9998
			RenameButton.Size = UDim2.new(0, 35, 0, 15)
			RenameButton.ZIndex = 14
			RenameButton.Image = Compkiller:_GetIcon("pencil")
			RenameButton.ImageColor3 = Compkiller.Colors.Highlight
			RenameButton.ImageTransparency = 0.300
			RenameButton.ScaleType = Enum.ScaleType.Fit

			RenameCorner.CornerRadius = UDim.new(1, 0)
			RenameCorner.Parent = RenameButton
			ConfigBlock.Name = Compkiller:_RandomString()
			ConfigBlock.Parent = ScrollingFrame
			ConfigBlock.BackgroundColor3 = Color3.fromRGB(33, 34, 40)
			ConfigBlock.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ConfigBlock.BorderSizePixel = 0
			ConfigBlock.BackgroundTransparency = 1
			ConfigBlock.Size = UDim2.new(1, -1, 0, 40)
			ConfigBlock.ZIndex = 10

			if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(ConfigBlock) end

			ConfigText.Name = Compkiller:_RandomString()
			ConfigText.Parent = ConfigBlock
			ConfigText.AnchorPoint = Vector2.new(0, 0.5)
			ConfigText.BackgroundTransparency = 1.000
			ConfigText.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ConfigText.BorderSizePixel = 0
			ConfigText.Position = UDim2.new(0, 12, 0.5, 15)
			ConfigText.Size = UDim2.new(1, -20, 0, 25)
			ConfigText.ZIndex = 10
			ConfigText.Font = Enum.Font.GothamMedium
			ConfigText.RichText = true
			ConfigText.Text = "Config"
			ConfigText.TextColor3 = Compkiller.Colors.SwitchColor
			ConfigText.TextSize = 13.000
			ConfigText.TextTransparency = 1
			ConfigText.TextXAlignment = Enum.TextXAlignment.Left

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = ConfigText,
				Property = "TextColor3",
			})

			UIGradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0.00, 0.00),
				NumberSequenceKeypoint.new(0.29, 0.00),
				NumberSequenceKeypoint.new(0.33, 1.00),
				NumberSequenceKeypoint.new(1.00, 1.00),
			})
			UIGradient.Parent = ConfigText

			LinkValues.Name = Compkiller:_RandomString()
			LinkValues.Parent = ConfigBlock
			LinkValues.AnchorPoint = Vector2.new(1, 0.540000021)
			LinkValues.BackgroundTransparency = 1.000
			LinkValues.BorderColor3 = Color3.fromRGB(0, 0, 0)
			LinkValues.BorderSizePixel = 0
			LinkValues.Position = UDim2.new(1, -12, 0.5, 15)
			LinkValues.Size = UDim2.new(1, 0, 0, 18)
			LinkValues.ZIndex = 11

			UIListLayout.Parent = LinkValues
			UIListLayout.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout.Padding = UDim.new(0, -10)

			SaveButton.Name = Compkiller:_RandomString()
			SaveButton.Parent = LinkValues
			SaveButton.BackgroundTransparency = 1.000
			SaveButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SaveButton.BorderSizePixel = 0
			SaveButton.Size = UDim2.new(0, 77, 0, 30)
			SaveButton.ZIndex = 14

			Frame.Parent = SaveButton
			Frame.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame.BackgroundColor3 = Compkiller.Colors.Highlight
			Frame.BackgroundTransparency = 1
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame.Size = UDim2.new(1, -15, 1, -5)
			Frame.ZIndex = 14

			table.insert(Compkiller.Elements.Highlight, {
				Element = Frame,
				Property = "BackgroundColor3",
			})

			UIStroke.Transparency = 1
			UIStroke.Color = Compkiller.Colors.StrokeColor
			UIStroke.Parent = Frame

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke,
				Property = "Color",
			})

			UICorner.CornerRadius = UDim.new(0, 3)
			UICorner.Parent = Frame

			TextLabel.Parent = Frame
			TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			TextLabel.BackgroundTransparency = 1.000
			TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.BorderSizePixel = 0
			TextLabel.Position = UDim2.new(0.5, 27, 0.5, 0)
			TextLabel.Size = UDim2.new(1, 0, 1, 0)
			TextLabel.ZIndex = 14
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.Text = "Save"
			TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
			TextLabel.TextSize = 12.000
			TextLabel.TextStrokeTransparency = 1
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.TextTransparency = 1

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TextLabel,
				Property = "TextColor3",
			})

			Icon.Name = Compkiller:_RandomString()
			Icon.Parent = Frame
			Icon.AnchorPoint = Vector2.new(0, 0.5)
			Icon.BackgroundTransparency = 1.000
			Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Icon.BorderSizePixel = 0
			Icon.Position = UDim2.new(0, 5, 0.5, 0)
			Icon.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
			Icon.SizeConstraint = Enum.SizeConstraint.RelativeYY
			Icon.ZIndex = 15
			Icon.Image = Compkiller:CacheImage("rbxassetid://10734941499")
			Icon.ImageTransparency = 1

			LoadButton.Name = Compkiller:_RandomString()
			LoadButton.Parent = LinkValues
			LoadButton.BackgroundTransparency = 1.000
			LoadButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			LoadButton.BorderSizePixel = 0
			LoadButton.Size = UDim2.new(0, 77, 0, 30)
			LoadButton.ZIndex = 14

			Frame_2.Parent = LoadButton
			Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame_2.BackgroundColor3 = Compkiller.Colors.Highlight
			Frame_2.BackgroundTransparency = 1
			Frame_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame_2.BorderSizePixel = 0
			Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame_2.Size = UDim2.new(1, -15, 1, -5)
			Frame_2.ZIndex = 14

			table.insert(Compkiller.Elements.Highlight, {
				Element = Frame_2,
				Property = "BackgroundColor3",
			})

			UIStroke_2.Transparency = 1
			UIStroke_2.Color = Compkiller.Colors.StrokeColor
			UIStroke_2.Parent = Frame_2

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke_2,
				Property = "Color",
			})

			UICorner_2.CornerRadius = UDim.new(0, 3)
			UICorner_2.Parent = Frame_2

			TextLabel_2.Parent = Frame_2
			TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
			TextLabel_2.BackgroundTransparency = 1.000
			TextLabel_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel_2.BorderSizePixel = 0
			TextLabel_2.Position = UDim2.new(0.5, 27, 0.5, 0)
			TextLabel_2.Size = UDim2.new(1, 0, 1, 0)
			TextLabel_2.ZIndex = 14
			TextLabel_2.Font = Enum.Font.GothamMedium
			TextLabel_2.Text = "Load"
			TextLabel_2.TextColor3 = Compkiller.Colors.SwitchColor
			TextLabel_2.TextSize = 12.000
			TextLabel_2.TextStrokeTransparency = 1
			TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel_2.TextTransparency = 1

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TextLabel_2,
				Property = "TextColor3",
			})

			Icon_2.Name = Compkiller:_RandomString()
			Icon_2.Parent = Frame_2
			Icon_2.AnchorPoint = Vector2.new(0, 0.5)
			Icon_2.BackgroundTransparency = 1.000
			Icon_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Icon_2.BorderSizePixel = 0
			Icon_2.Position = UDim2.new(0, 5, 0.5, 0)
			Icon_2.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
			Icon_2.SizeConstraint = Enum.SizeConstraint.RelativeYY
			Icon_2.ZIndex = 15
			Icon_2.Image = Compkiller:CacheImage("rbxassetid://10723344270")
			Icon_2.ImageTransparency = 1
			UIStroke_3.Transparency = 1

			UIStroke_3.Color = Compkiller.Colors.StrokeColor
			UIStroke_3.Parent = ConfigBlock

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke_3,
				Property = "Color",
			})

			UICorner_3.CornerRadius = UDim.new(0, 6)
			UICorner_3.Parent = ConfigBlock

			AuthorText.Name = Compkiller:_RandomString()
			AuthorText.Parent = ConfigBlock
			AuthorText.AnchorPoint = Vector2.new(0, 0.5)
			AuthorText.BackgroundTransparency = 1.000
			AuthorText.BorderColor3 = Color3.fromRGB(0, 0, 0)
			AuthorText.BorderSizePixel = 0
			AuthorText.Position = UDim2.new(0.5, -65, 0.5, 15)
			AuthorText.Size = UDim2.new(1, -20, 0, 25)
			AuthorText.ZIndex = 10
			AuthorText.Font = Enum.Font.GothamMedium
			AuthorText.RichText = true
			AuthorText.Text = 'Author: <font color="rgb(17, 238, 253)">NoFi</font>'
			AuthorText.TextColor3 = Compkiller.Colors.SwitchColor
			AuthorText.TextSize = 13.000
			AuthorText.TextTransparency = 1
			AuthorText.TextXAlignment = Enum.TextXAlignment.Left

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TabNameLabel,
				Property = "TextColor3",
			})

			function ConfigButton:SetInfo(Author, ConfigName)
				local R, G, B =
					tostring(math.floor(Compkiller.Colors.Highlight.R * 255)),
					tostring(math.floor(Compkiller.Colors.Highlight.G * 255)),
					tostring(math.floor(Compkiller.Colors.Highlight.B * 255))

				AuthorText.Text =
					string.format('Author: <font color="rgb(%s, %s, %s)">%s</font>', R, G, B, tostring(Author))
				ConfigText.Text = ConfigName

				if ConfigBlock.BackgroundTransparency >= 0.7 then ConfigButton:Update() end
			end

			function ConfigButton:Toggle(v)
				if v then
					Compkiller:_Animation(ConfigBlock, Tween, {
						BackgroundTransparency = 0,
					})

					Compkiller:_Animation(LinkValues, Tween, {
						Position = UDim2.new(1, -12, 0.5, 0),
					})

					Compkiller:_Animation(ConfigText, Tween, {
						TextTransparency = 0.3,
						Position = UDim2.new(0, 12, 0.5, 0),
					})

					Compkiller:_Animation(Frame, Tween, {
						BackgroundTransparency = 0.100,
					})

					Compkiller:_Animation(UIStroke, Tween, {
						Transparency = 0,
					})

					Compkiller:_Animation(AuthorText, Tween, {
						TextTransparency = 0.5,
						Position = UDim2.new(0, AuthorText:GetAttribute("SPC"), 0.5, 0),
					})

					Compkiller:_Animation(Icon_2, Tween, {
						ImageTransparency = 0,
					})

					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 0,
					})

					Compkiller:_Animation(Frame_2, Tween, {
						BackgroundTransparency = 0.100,
					})

					Compkiller:_Animation(UIStroke_2, Tween, {
						Transparency = 0,
					})

					Compkiller:_Animation(TextLabel, Tween, {
						TextStrokeTransparency = 0.900,
						TextTransparency = 0,
					})

					Compkiller:_Animation(TextLabel_2, Tween, {
						TextStrokeTransparency = 0.900,
						TextTransparency = 0,
					})
				else
					Compkiller:_Animation(AuthorText, Tween, {
						TextTransparency = 1,
						Position = UDim2.new(0.5, -65, 0.5, 15),
					})

					Compkiller:_Animation(Icon_2, Tween, {
						ImageTransparency = 1,
					})

					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 1,
					})

					Compkiller:_Animation(LinkValues, Tween, {
						Position = UDim2.new(1, -12, 0.5, 15),
					})

					Compkiller:_Animation(ConfigBlock, Tween, {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(ConfigText, Tween, {
						TextTransparency = 1,
						Position = UDim2.new(0, 12, 0.5, 15),
					})

					Compkiller:_Animation(Frame, Tween, {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(UIStroke, Tween, {
						Transparency = 1,
					})

					Compkiller:_Animation(Frame_2, Tween, {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(UIStroke_2, Tween, {
						Transparency = 1,
					})

					Compkiller:_Animation(TextLabel, Tween, {
						TextStrokeTransparency = 1,
						TextTransparency = 1,
					})

					Compkiller:_Animation(TextLabel_2, Tween, {
						TextStrokeTransparency = 1,
						TextTransparency = 1,
					})
				end
			end

			function ConfigButton:Update()
				local nameScale = TextService:GetTextSize(
					ConfigText.Text,
					ConfigText.TextSize,
					ConfigText.Font,
					Vector2.new(math.huge, math.huge)
				)

				AuthorText:SetAttribute("SPC", math.clamp(nameScale.X + 20, 100, 150))

				AuthorText.Position = UDim2.new(0, AuthorText:GetAttribute("SPC"), 0.5, 15)
			end

			ConfigButton:Update()

			Compkiller:_Input(LoadButton, function() task.spawn(ConfigButton.OnLoad) end)

			Compkiller:_Input(SaveButton, function() task.spawn(ConfigButton.OnSave) end)

			_SafeConnect(DelButton.MouseButton1Click, function() task.spawn(ConfigButton.OnDelete) end)
			_SafeConnect(RenameButton.MouseButton1Click, function()
				if ConfigButton.OnRename then task.spawn(ConfigButton.OnRename) end
			end)

			ConfigButton.OnLoad = nil
			ConfigButton.OnSave = nil
			ConfigButton.OnDelete = nil
			ConfigButton.OnRename = nil

			return ConfigButton
		end

		function TabArgs:Init()
			local __signals = {}
			local Init = {}

			Compkiller:_Input(Button, function()
				if TextBox.Text:byte() then
					WindowArgs.Notify.new({
						Title = "Configs",
						Icon = Compkiller:_GetIcon(Config.Logo),
						Content = 'Create config "' .. TextBox.Text .. '"',
					})

					Configuration.Config:WriteConfig({
						Name = TextBox.Text,
						Author = WindowArgs.Username,
					})
				end
			end)

			local Refresh
			Refresh = function()
				local FullConfig = Configuration.Config:GetFullConfigs()

				for i, v in next, ScrollingFrame:GetChildren() do
					if v:IsA("Frame") and v.Name ~= "Space" then
						Compkiller:_RemoveThemeTree(v)
						v:Destroy()
					end
				end

				for i, v in next, __signals do
					TabOpenSignal:Disconnect(v)
				end
				table.clear(__signals)

				for i, v in next, FullConfig do
					local Button = TabArgs:_DrawConfig()

					Button:SetInfo(v.Info.Author, v.Name)

					table.insert(__signals, TabOpenSignal:Connect(function(v) Button:Toggle(v) end))

					Button.OnLoad = function()
						WindowArgs.Notify.new({
							Title = "Configs",
							Icon = Compkiller:CacheImage(Config.Logo),
							Content = 'Load config "' .. v.Name .. '"',
						})

						Configuration.Config:LoadConfig(v.Name)
					end

					Button.OnSave = function()
						WindowArgs.Notify.new({
							Title = "Configs",
							Icon = Compkiller:CacheImage(Config.Logo),
							Content = 'Save config "' .. v.Name .. '"',
						})

						Button:SetInfo(v.Info.Author, v.Name)

						Configuration.Config:WriteConfig({
							Name = v.Name,
							Author = v.Info.Author,
						})
					end

					Button.OnDelete = function()
						WindowArgs.Notify.new({
							Title = "Configs",
							Icon = Compkiller:CacheImage(Config.Logo),
							Content = 'Delete config "' .. v.Name .. '"',
						})

						Configuration.Config:DeleteConfig(v.Name)
					end

					Button.OnRename = function()
						local NewName = TextBox.Text
						if not NewName:byte() then
							WindowArgs.Notify.new({
								Title = "Configs",
								Icon = Compkiller:_GetIcon("pencil"),
								Content = "Enter a new config name first",
							})
							return
						end

						local Success, ErrorMessage = Configuration.Config:RenameConfig(v.Name, NewName)
						WindowArgs.Notify.new({
							Title = "Configs",
							Icon = Compkiller:_GetIcon("pencil"),
							Content = Success and ('Rename config "' .. v.Name .. '" to "' .. NewName .. '"')
								or ("Rename failed: " .. tostring(ErrorMessage)),
						})
						if Success then
							TextBox.Text = ""
							Refresh()
						end
					end
				end
			end

			Refresh()
			if Configuration.Config.AutoLoad then
				task.defer(function() Configuration.Config:AutoLoadLastConfig() end)
			end

			Init.THREAD = task.spawn(function()
				local OldIndex = Configuration.Config:GetConfigCount()
				local OldDirectory = Configuration.Config.Directory

				while true do
					task.wait(0.5)
					local CountInDirectory = Configuration.Config:GetConfigCount()
					local CurrentDirectory = Configuration.Config.Directory

					if OldIndex ~= CountInDirectory or OldDirectory ~= CurrentDirectory then
						OldIndex = CountInDirectory
						OldDirectory = CurrentDirectory

						Refresh()
					end
				end
			end)
			table.insert(WindowArgs.THREADS, Init.THREAD)

			return Init
		end

		return TabArgs
	end

	function WindowArgs:DrawTab(TabConfig: TabConfig, Internal)
		TabConfig = Compkiller.__CONFIG(TabConfig, {
			Name = "Tab",
			Icon = "eye",
			Type = "Double",
		})

		local TabOpenSignal = Compkiller.__SIGNAL(false)
		table.insert(WindowArgs.Signals, TabOpenSignal)
		local TabArgs = {}
		local Upvalue = {}
		local BASE_PADDING = 10

		if Internal then
			local TabContent = Instance.new("Frame")
			local Left = Instance.new("ScrollingFrame")
			local UIListLayout = Instance.new("UIListLayout")
			local Right = Instance.new("ScrollingFrame")
			local UIListLayout_2 = Instance.new("UIListLayout")

			TabContent.Name = Compkiller:_RandomString()
			TabContent.Parent = Internal.Parent
			TabContent.AnchorPoint = Vector2.new(0.5, 0.5)
			TabContent.BackgroundTransparency = 1.000
			TabContent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TabContent.BorderSizePixel = 0
			TabContent.Position = UDim2.new(0.5, 0, 0.5, 0)
			TabContent.Size = UDim2.new(1, -5, 1, -5)
			TabContent.ZIndex = 6

			Left.Name = Compkiller:_RandomString()
			Left.Parent = TabContent
			Left.Active = true
			Left.AnchorPoint = Vector2.new(0.5, 0.5)
			Left.BackgroundTransparency = 1.000
			Left.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Left.BorderSizePixel = 0
			Left.ClipsDescendants = false
			Left.Position = UDim2.new(0.25, -3, 0.5, 0)
			Left.Size = UDim2.new(0.5, -3, 1, 0)
			Left.ZIndex = 8
			Left.BottomImage = ""
			Left.ScrollBarThickness = 0
			Left.TopImage = ""

			Left.CanvasSize = UDim2.new(0, 0, 0, 0)

			_PropChanged(
				UIListLayout,
				"AbsoluteContentSize",
				function() Left.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y) end
			)

			UIListLayout.Parent = Left
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.VerticalFlex = Enum.UIFlexAlignment.None
			UIListLayout.Padding = UDim.new(0, BASE_PADDING)

			Right.Name = Compkiller:_RandomString()
			Right.Parent = TabContent
			Right.Active = true
			Right.AnchorPoint = Vector2.new(0.5, 0.5)
			Right.BackgroundTransparency = 1.000
			Right.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Right.BorderSizePixel = 0
			Right.ClipsDescendants = false
			Right.Position = UDim2.new(0.75, 3, 0.5, 0)
			Right.Size = UDim2.new(0.5, -3, 1, 0)
			Right.ZIndex = 8
			Right.BottomImage = ""

			Right.CanvasSize = UDim2.new(0, 0, 0, 0)
			Right.ScrollBarThickness = 0
			Right.TopImage = ""

			Upvalue.Left = Left
			Upvalue.Right = Right
			Upvalue.LeftLayout = UIListLayout
			Upvalue.RightLayout = UIListLayout_2

			_PropChanged(
				UIListLayout_2,
				"AbsoluteContentSize",
				function() Right.CanvasSize = UDim2.fromOffset(0, UIListLayout_2.AbsoluteContentSize.Y) end
			)

			UIListLayout_2.Parent = Right
			UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout_2.Padding = UDim.new(0, BASE_PADDING)
			UIListLayout_2.VerticalFlex = Enum.UIFlexAlignment.None

			WindowArgs:AddUnbind(UIListLayout_2, Right)
			WindowArgs:AddUnbind(UIListLayout, Left)

			if TabConfig.Type == "Single" then
				Right.Visible = false
				Left.Position = UDim2.new(0.5, 0, 0.5, 0)
				Left.Size = UDim2.new(1, 0, 1, 0)
			end

			local _Tween = TweenInfo.new(0.35, Enum.EasingStyle.Quint)

			_PropChanged(Internal.Highlight, "BackgroundTransparency", function()
				if Internal.Highlight.BackgroundTransparency <= 0.99 then
					TabContent.Visible = true
				else
					TabContent.Visible = false
				end

				if Compkiller.PerformanceMode then
					if TabContent.Visible then
						Compkiller:_SetNilP(TabContent, Internal.Parent)
					else
						Compkiller:_SetNilP(TabContent, nil)
					end
				else
					Compkiller:_SetNilP(TabContent, Internal.Parent)
				end
			end)

			Upvalue.Left = Left
			Upvalue.Right = Right

			if Compkiller:_IsMobile() then
				Compkiller:_AddDragBlacklist(Left, function() return Left.CanvasSize.Y.Offset > Left.AbsoluteSize.Y end)
				Compkiller:_AddDragBlacklist(
					Right,
					function() return Right.CanvasSize.Y.Offset > Right.AbsoluteSize.Y end
				)
			end

			TabOpenSignal = Internal.Signal

			if not TabOpenSignal:GetValue() then
				TabContent.Visible = false
			else
				TabContent.Visible = true
			end

			if Compkiller.PerformanceMode then
				if TabContent.Visible then
					Compkiller:_SetNilP(TabContent, Internal.Parent)
				else
					Compkiller:_SetNilP(TabContent, nil)
				end
			else
				Compkiller:_SetNilP(TabContent, Internal.Parent)
			end
		else
			local TabButton = Instance.new("Frame")
			local Icon = Instance.new("ImageLabel")
			local TabNameLabel = Instance.new("TextLabel")
			local Highlight = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")

			TabButton.Name = Compkiller:_RandomString()
			TabButton.Parent = TabButtonScrollingFrame
			TabButton.BackgroundTransparency = 1.000
			TabButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TabButton.BorderSizePixel = 0
			TabButton.ClipsDescendants = true
			TabButton.Size = UDim2.new(1, -10, 0, 32)
			TabButton.ZIndex = 3

			Icon.Name = Compkiller:_RandomString()
			Icon.Parent = TabButton
			Icon.AnchorPoint = Vector2.new(0, 0.5)
			Icon.BackgroundColor3 = Compkiller.Colors.Highlight
			Icon.BackgroundTransparency = 1.000
			Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Icon.BorderSizePixel = 0
			Icon.Position = UDim2.new(0, 15, 0.5, 0)
			Icon.Size = UDim2.new(0, 15, 0, 15)
			Icon.ZIndex = 3
			Icon.Image = Compkiller:_GetIcon(TabConfig.Icon)
			Icon.ImageColor3 = Compkiller.Colors.Highlight

			table.insert(Compkiller.Elements.Highlight, {
				Element = Icon,
				Property = "ImageColor3",
			})

			TabNameLabel.Name = Compkiller:_RandomString()
			TabNameLabel.Parent = TabButton
			TabNameLabel.AnchorPoint = Vector2.new(0, 0.5)
			TabNameLabel.BackgroundTransparency = 1.000
			TabNameLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TabNameLabel.BorderSizePixel = 0
			TabNameLabel.Position = UDim2.new(0, 43, 0.5, 0)
			TabNameLabel.Size = UDim2.new(0, 200, 0, 25)
			TabNameLabel.ZIndex = 3
			TabNameLabel.Font = Enum.Font.GothamBold
			TabNameLabel.Text = TabConfig.Name
			TabNameLabel.TextColor3 = Compkiller.Colors.SwitchColor
			TabNameLabel.TextSize = 15.000
			TabNameLabel.TextXAlignment = Enum.TextXAlignment.Left

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = TabNameLabel,
				Property = "TextColor3",
			})

			Highlight.Name = Compkiller:_RandomString()
			Highlight.Parent = TabButton
			Highlight.AnchorPoint = Vector2.new(0.5, 0.5)
			Highlight.BackgroundColor3 = Color3.fromRGB(161, 161, 161)
			Highlight.BackgroundTransparency = 0.925
			Highlight.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Highlight.BorderSizePixel = 0
			Highlight.Position = UDim2.new(0.5, 0, 0.5, 0)
			Highlight.Size = UDim2.new(1, -17, 1, 0)
			Highlight.ZIndex = 2

			UICorner.CornerRadius = UDim.new(0, 4)
			UICorner.Parent = Highlight

			local TabContent = Instance.new("Frame")
			local Left = Instance.new("ScrollingFrame")
			local UIListLayout = Instance.new("UIListLayout")
			local Right = Instance.new("ScrollingFrame")
			local UIListLayout_2 = Instance.new("UIListLayout")

			TabContent.Name = Compkiller:_RandomString()
			TabContent.Parent = TabMainFrame
			TabContent.AnchorPoint = Vector2.new(0.5, 0.5)
			TabContent.BackgroundTransparency = 1.000
			TabContent.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TabContent.BorderSizePixel = 0
			TabContent.Position = UDim2.new(0.5, 0, 0.5, 0)
			TabContent.Size = UDim2.new(1, -15, 1, -15)
			TabContent.ZIndex = 6

			Left.Name = Compkiller:_RandomString()
			Left.Parent = TabContent
			Left.Active = true
			Left.AnchorPoint = Vector2.new(0.5, 0.5)
			Left.BackgroundTransparency = 1.000
			Left.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Left.BorderSizePixel = 0
			Left.ClipsDescendants = false
			Left.Position = UDim2.new(0.25, -3, 0.5, 0)
			Left.Size = UDim2.new(0.5, -3, 1, 0)
			Left.ZIndex = 8
			Left.BottomImage = ""
			Left.ScrollBarThickness = 0
			Left.TopImage = ""

			Left.CanvasSize = UDim2.new(0, 0, 0, 0)

			_PropChanged(
				UIListLayout,
				"AbsoluteContentSize",
				function() Left.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y) end
			)

			UIListLayout.Parent = Left
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.VerticalFlex = Enum.UIFlexAlignment.None
			UIListLayout.Padding = UDim.new(0, BASE_PADDING)

			Right.Name = Compkiller:_RandomString()
			Right.Parent = TabContent
			Right.Active = true
			Right.AnchorPoint = Vector2.new(0.5, 0.5)
			Right.BackgroundTransparency = 1.000
			Right.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Right.BorderSizePixel = 0
			Right.ClipsDescendants = false
			Right.Position = UDim2.new(0.75, 3, 0.5, 0)
			Right.Size = UDim2.new(0.5, -3, 1, 0)
			Right.ZIndex = 8
			Right.BottomImage = ""
			Right.ScrollBarThickness = 0
			Right.TopImage = ""

			Right.CanvasSize = UDim2.new(0, 0, 0, 0)

			Upvalue.Left = Left
			Upvalue.Right = Right
			Upvalue.LeftLayout = UIListLayout
			Upvalue.RightLayout = UIListLayout_2

			_PropChanged(
				UIListLayout_2,
				"AbsoluteContentSize",
				function() Right.CanvasSize = UDim2.fromOffset(0, UIListLayout_2.AbsoluteContentSize.Y) end
			)

			UIListLayout_2.Parent = Right
			UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout_2.Padding = UDim.new(0, BASE_PADDING)
			UIListLayout_2.VerticalFlex = Enum.UIFlexAlignment.None

			WindowArgs:AddUnbind(UIListLayout_2, Right)
			WindowArgs:AddUnbind(UIListLayout, Left)

			if UserInputService.TouchEnabled then
				Compkiller:_AddDragBlacklist(Left, function() return Left.CanvasSize.Y.Offset > Left.AbsoluteSize.Y end)
				Compkiller:_AddDragBlacklist(
					Right,
					function() return Right.CanvasSize.Y.Offset > Right.AbsoluteSize.Y end
				)
			end

			if TabConfig.Type == "Single" then
				Right.Visible = false
				Left.Position = UDim2.new(0.5, 0, 0.5, 0)
				Left.Size = UDim2.new(1, -1, 1, -1)
			end

			local Tween = TweenInfo.new(0.35, Enum.EasingStyle.Quint)

			_PropChanged(Highlight, "BackgroundTransparency", function()
				if Highlight.BackgroundTransparency <= 0.99 then
					TabContent.Visible = true
				else
					TabContent.Visible = false
				end

				if Compkiller.PerformanceMode then
					if TabContent.Visible then
						Compkiller:_SetNilP(TabContent, TabMainFrame)
					else
						Compkiller:_SetNilP(TabContent, nil)
					end
				else
					Compkiller:_SetNilP(TabContent, TabMainFrame)
				end
			end)

			local TabOpen = function(bool)
				if bool then
					WindowArgs.SelectedTab = TabButton

					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 0,
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						TextTransparency = 0,
					})

					Compkiller:_Animation(Highlight, Tween, {
						BackgroundTransparency = 0.925,
					})
				else
					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 0.35,
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						TextTransparency = 0.5,
					})

					Compkiller:_Animation(Highlight, Tween, {
						BackgroundTransparency = 1,
					})
				end
			end

			if not WindowArgs.Tabs[1] then
				TabOpenSignal:Fire(true)
				TabOpen(true)
			else
				TabOpen(false)
			end

			table.insert(WindowArgs.Tabs, {
				Root = TabButton,
				Remote = TabOpenSignal,
			})

			Compkiller:_Hover(TabButton, function()
				if WindowArgs.SelectedTab ~= TabButton then
					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 0.1,
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						TextTransparency = 0.1,
					})
				end
			end, function()
				if WindowArgs.SelectedTab ~= TabButton then
					Compkiller:_Animation(Icon, Tween, {
						ImageTransparency = 0.35,
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						TextTransparency = 0.5,
					})
				end
			end)

			TabOpenSignal:Connect(TabOpen)

			TabHover:Connect(function(bool)
				if bool then
					Compkiller:_Animation(TabButton, Tween, {
						Size = UDim2.new(1, -10, 0, 32),
					})

					Compkiller:_Animation(Icon, Tween, {
						Size = UDim2.new(0, 16, 0, 16),
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						Size = UDim2.new(0, 200, 0, 25),
						Position = UDim2.new(0, 43, 0.5, 0),
					})

					Compkiller:_Animation(UICorner, Tween, {
						CornerRadius = UDim.new(0, 4),
					})

					Compkiller:_Animation(Highlight, Tween, {
						Size = UDim2.new(1, -17, 1, 0),
						Position = UDim2.new(0.5, 0, 0.5, 0),
					})
				else
					Compkiller:_Animation(UICorner, Tween, {
						CornerRadius = UDim.new(0, 10),
					})

					Compkiller:_Animation(TabButton, Tween, {
						Size = UDim2.new(1, -10, 0, 32),
					})

					Compkiller:_Animation(Icon, Tween, {
						Size = UDim2.new(0, 16, 0, 16),
					})

					Compkiller:_Animation(TabNameLabel, Tween, {
						Size = UDim2.new(0, 200, 0, 25),
						Position = UDim2.new(0, 80, 0.5, 0),
					})

					Compkiller:_Animation(Highlight, Tween, {
						Size = UDim2.new(1, -10, 1, 5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
					})
				end
			end)

			Compkiller:_Input(TabButton, function()
				for i, v in next, WindowArgs.Tabs do
					if v.Root == TabButton then
						v.Remote:Fire(true)
					else
						v.Remote:Fire(false)
					end
				end
			end)
		end

		function TabArgs:_UpdateScrolling(Frame: ScrollingFrame, ListLayout: UIListLayout)
			local frame

			local last = 0
			local scale = 0

			local Offset = ListLayout.Padding.Offset
			local Childrens = Frame:GetChildren()

			for i, v in next, Childrens do
				if v:IsA("Frame") then
					if v.LayoutOrder > last then
						scale += v.AbsoluteSize.Y + Offset

						last = v.LayoutOrder
						frame = v
					end
				end
			end

			if frame then
				local originalScale = frame:GetAttribute("OrigninalScale")

				if originalScale then
					local Maximum = Frame.AbsoluteSize.Y

					local remainingHeight = Maximum - (scale - frame.AbsoluteSize.Y)

					if originalScale >= Frame.AbsoluteSize.Y then
						Frame:SetAttribute("LayoutStacks", originalScale + 5)
					else
						Frame:SetAttribute("LayoutStacks", (remainingHeight + 5))
					end

					local caller = WindowArgs.THREADS[frame]

					if caller then caller(true) end
				end
			end
		end

		TabArgs.SectionInfo = {}

		TabArgs.SectionClose = {
			[Upvalue.Left] = {},
			[Upvalue.Right] = {},
		}

		TabArgs.LeftThread = coroutine.wrap(function()
			task.wait()

			while true do
				task.wait(0.01)
				TabArgs:_UpdateScrolling(Upvalue.Left, Upvalue.LeftLayout)
			end
		end)

		TabArgs.RightThread = coroutine.wrap(function()
			task.wait(0.1)

			while true do
				task.wait(0.01)
				TabArgs:_UpdateScrolling(Upvalue.Right, Upvalue.RightLayout)
			end
		end)

		function TabArgs:DrawSection(config: Section)
			config = Compkiller.__CONFIG(config, {
				Name = "Section",
				Position = "left",
				Canclose = true,
				DefaultOpen = true,
			})

			local Parent = (
				TabConfig.Type == "Double"
				and ((string.lower(config.Position) == "left" and Upvalue.Left) or Upvalue.Right)
			) or Upvalue.Left
			local ParentLayout = (
				TabConfig.Type == "Double"
				and ((string.lower(config.Position) == "left" and Upvalue.LeftLayout) or Upvalue.RightLayout)
			) or Upvalue.LeftLayout

			local IsOpen = config.DefaultOpen

			local Section = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")
			local UIStroke = Instance.new("UIStroke")
			local UIListLayout = Instance.new("UIListLayout")
			local Header = Instance.new("Frame")
			local SectionText = Instance.new("TextLabel")
			local SectionClose = Instance.new("ImageLabel")

			Section.Name = Compkiller:_RandomString()
			Section.Parent = Parent

			if TabConfig.Type == "Single" then Section.Parent = Upvalue.Left end

			Section.BackgroundColor3 = Compkiller.Colors.BlockColor
			Section.BackgroundTransparency = 0

			table.insert(Compkiller.Elements.BlockColor, {
				Element = Section,
				Property = "BackgroundColor3",
			})

			if Compkiller:_IsMobile() then Compkiller:_AddDragBlacklist(Section) end

			Section.LayoutOrder = #Parent:GetChildren() + 3
			Section.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Section.BorderSizePixel = 0
			Section.Size = UDim2.new(1, 0, 0, 0)
			Section.ZIndex = 9
			Section.ClipsDescendants = true

			UICorner.CornerRadius = UDim.new(0, 6)
			UICorner.Parent = Section

			UIStroke.Color = Compkiller.Colors.StrokeColor
			UIStroke.Parent = Section

			table.insert(Compkiller.Elements.StrokeColor, {
				Element = UIStroke,
				Property = "Color",
			})

			UIListLayout.Parent = Section
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Padding = UDim.new(0, 5)

			Header.Name = Compkiller:_RandomString()
			Header.Parent = Section
			Header.BackgroundTransparency = 1.000
			Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Header.BorderSizePixel = 0
			Header.LayoutOrder = -100
			Header.Size = UDim2.new(1, 0, 0, 35)
			Header.ZIndex = 9

			SectionText.Name = Compkiller:_RandomString()
			SectionText.Parent = Header
			SectionText.AnchorPoint = Vector2.new(0, 0.5)
			SectionText.BackgroundTransparency = 1.000
			SectionText.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionText.BorderSizePixel = 0
			SectionText.Position = UDim2.new(0, 12, 0.5, 0)
			SectionText.Size = UDim2.new(0, 200, 0, 25)
			SectionText.ZIndex = 10
			SectionText.Font = Enum.Font.GothamBold
			SectionText.Text = config.Name
			SectionText.TextColor3 = Compkiller.Colors.SwitchColor
			SectionText.TextSize = 14.000
			SectionText.TextTransparency = 0.150
			SectionText.TextXAlignment = Enum.TextXAlignment.Left

			table.insert(Compkiller.Elements.SwitchColor, {
				Element = SectionText,
				Property = "TextColor3",
			})

			SectionClose.Name = Compkiller:_RandomString()
			SectionClose.Parent = Header
			SectionClose.AnchorPoint = Vector2.new(1, 0.5)
			SectionClose.BackgroundTransparency = 1.000
			SectionClose.BorderColor3 = Color3.fromRGB(0, 0, 0)
			SectionClose.BorderSizePixel = 0
			SectionClose.Position = UDim2.new(1, -12, 0.5, 0)
			SectionClose.Size = UDim2.new(0, 17, 0, 17)
			SectionClose.ZIndex = 10
			SectionClose.Image = Compkiller:CacheImage("rbxassetid://109535175596957")
			SectionClose.ImageTransparency = 0.400
			SectionClose.Visible = config.Canclose

			if not SectionText.Text:byte() then
				Header.Visible = false
			else
				Header.Visible = true
			end

			TabArgs.SectionInfo[Section] = {
				UIListLayout = UIListLayout,
			}

			local refresh = function(Upvalue)
				if not SectionText.Text:byte() then
					Header.Visible = false
				else
					Header.Visible = true
				end

				Section:SetAttribute("OrigninalScale", UIListLayout.AbsoluteContentSize.Y)

				if IsOpen then
					local FullScale = Section.AbsolutePosition.Y + UIListLayout.AbsoluteContentSize.Y
					local RefPos = Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y

					if Section:GetAttribute("Height") and not Compkiller:_IsMobile() and FullScale <= RefPos then
						Compkiller:_Animation(Section, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {
							Size = UDim2.new(1, 0, 0, math.abs(Section:GetAttribute("Height")) + 5),
						})
					else
						Compkiller:_Animation(Section, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {
							Size = UDim2.new(1, 0, 0, math.max(0, UIListLayout.AbsoluteContentSize.Y - 1)),
						})

						if
							Section:GetAttribute("Lasth")
							and UIListLayout.AbsoluteContentSize.Y > Section:GetAttribute("Lasth")
						then
							Section:SetAttribute("Lasth", math.abs(UIListLayout.AbsoluteContentSize.Y) - 1)
						end
					end

					TabArgs.SectionClose[Parent][Section] = nil
				else
					TabArgs.SectionClose[Parent][Section] = Section

					Compkiller:_Animation(Section, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {
						Size = UDim2.new(1, 0, 0, 35),
					})
				end
			end

			WindowArgs.THREADS[Section] = refresh

			local refreshScale = function()
				local Childrens = Parent:GetChildren()
				local Latest = 0
				local frameFound = 0
				local allscale = 0

				for i, v: Frame in next, Childrens do
					if v:IsA("Frame") then
						if v ~= Section then
							frameFound += 1
							allscale += v:GetAttribute("HEIGHTSCALE") or v.AbsoluteSize.Y

							if v.LayoutOrder < Section.LayoutOrder then
								if WindowArgs.THREADS[v] then
									v:SetAttribute("Height", nil)
									WindowArgs.THREADS[v]()
								end

								Latest += 1
							end
						end
					end
				end

				if frameFound == 0 then Latest = math.huge end

				if Latest >= frameFound then
					local lscale = 25

					if
						allscale >= (Parent.AbsoluteSize.Y - lscale)
						or UIListLayout.AbsoluteContentSize.Y >= (Parent.AbsoluteSize.Y - lscale)
					then
						Section:SetAttribute("Height", nil)
					else
						local parentScale = 0

						for i, v in next, Parent:GetChildren() do
							if v:IsA("Frame") then
								parentScale += v:GetAttribute("HEIGHTSCALE") + ParentLayout.Padding.Offset
							end
						end

						local remainingHeight = UIListLayout.AbsoluteContentSize.Y
							+ math.max(0, Parent.AbsoluteSize.Y - parentScale)

						if Section:GetAttribute("Lasth") then
							remainingHeight = math.max(remainingHeight, Section:GetAttribute("Lasth"))
						end

						Section:SetAttribute("Height", remainingHeight)
						Section:SetAttribute("Lasth", remainingHeight)
					end
				else
					Section:SetAttribute("Height", nil)
				end

				refresh()
			end

			_SafeConnect(Section.ChildAdded, function() task.defer(refreshScale) end)

			Section:SetAttribute("HEIGHTSCALE", UIListLayout.AbsoluteContentSize.Y)

			_PropChanged(UIListLayout, "AbsoluteContentSize", function()
				Section:SetAttribute(
					"HEIGHTSCALE",
					math.max(UIListLayout.AbsoluteContentSize.Y, Section:GetAttribute("HEIGHTSCALE"))
				)

				refresh()
			end)

			TabOpenSignal:Connect(function(bool)
				if bool then
					Compkiller:_Animation(Section, TweenInfo.new(0.21), {
						BackgroundTransparency = 0,
					})

					Compkiller:_Animation(SectionText, TweenInfo.new(0.21), {
						TextTransparency = 0.150,
					})

					if config.Canclose then
						Compkiller:_Animation(SectionClose, TweenInfo.new(0.21), {
							ImageTransparency = 0.400,
						})
					end
				else
					Compkiller:_Animation(Section, TweenInfo.new(0.21), {
						BackgroundTransparency = 1,
					})

					Compkiller:_Animation(SectionText, TweenInfo.new(0.21), {
						TextTransparency = 1,
					})

					if config.Canclose then
						Compkiller:_Animation(SectionClose, TweenInfo.new(0.21), {
							ImageTransparency = 1,
						})
					end
				end
			end)

			if config.Canclose then
				Compkiller:_Input(Header, function()
					IsOpen = not IsOpen

					if IsOpen then
						Compkiller:_Animation(SectionClose, TweenInfo.new(0.35), {
							Rotation = 0,
						})
					else
						Compkiller:_Animation(SectionClose, TweenInfo.new(0.35), {
							Rotation = -180,
						})
					end

					refresh()
					refreshScale()
				end)

				_SafeConnect(
					Header.MouseEnter,
					function()
						Compkiller:_Animation(SectionText, TweenInfo.new(0.2), {
							TextTransparency = 0.05,
						})
					end
				)

				_SafeConnect(
					Header.MouseLeave,
					function()
						Compkiller:_Animation(SectionText, TweenInfo.new(0.2), {
							TextTransparency = 0.150,
						})
					end
				)
			end

			if not config.DefaultOpen and config.Canclose then SectionClose.Rotation = -180 end

			task.delay(2.5, function()
				refresh()
				refreshScale()
			end)

			local SectionArgs = Compkiller:_LoadElement(Section, true, TabOpenSignal)

			function SectionArgs:SetVisible(bool)
				Section.Visible = bool

				if bool then
					refreshScale()
				else
					if WindowArgs.THREADS[Section] then Section:SetAttribute("Height", nil) end
				end
			end

			function SectionArgs:GetVisible() return Section.Visible end

			return SectionArgs
		end

		return TabArgs
	end

	do
		local CloseWindow = Instance.new("Frame")
		local _UICornerCW = Instance.new("UICorner")
		local ImageLabel = Instance.new("ImageLabel")

		CloseWindow.Name = Compkiller:_RandomString()
		CloseWindow.Parent = CompKiller
		CloseWindow.AnchorPoint = Vector2.new(1, 0)
		CloseWindow.BackgroundColor3 = Compkiller.Colors.BGDBColor

		table.insert(Compkiller.Elements.BGDBColor, {
			Element = CloseWindow,
			Property = "BackgroundColor3",
		})

		CloseWindow.BackgroundTransparency = 1
		CloseWindow.BorderColor3 = Color3.fromRGB(0, 0, 0)
		CloseWindow.BorderSizePixel = 0
		CloseWindow.Position = UDim2.new(1, -10, 0, 10)
		CloseWindow.Size = UDim2.new(0, 0, 0, 23)
		CloseWindow.ZIndex = 150
		CloseWindow.ClipsDescendants = true

		_UICornerCW.CornerRadius = UDim.new(0, 3)
		_UICornerCW.Parent = CloseWindow

		ImageLabel.Parent = CloseWindow
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.BackgroundTransparency = 1.000
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
		ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
		ImageLabel.ZIndex = 151
		ImageLabel.Image = Config.Logo
		ImageLabel.ImageTransparency = 1
		ImageLabel.ClipsDescendants = false

		local ToggleCloseUI = function(v)
			ImageLabel.Image = Config.Logo

			if v then
				ImageLabel.ClipsDescendants = true

				Compkiller:_Animation(CloseWindow, TweenInfo.new(0.2), {
					Size = UDim2.new(0, 45, 0, 23),
					BackgroundTransparency = 0.025,
				})

				Compkiller:_Animation(ImageLabel, TweenInfo.new(0.2), {
					ImageTransparency = (ImageLabel:GetAttribute("Hover") and 0.1) or 0.35,
				})
			else
				ImageLabel.ClipsDescendants = false

				Compkiller:_Animation(CloseWindow, TweenInfo.new(0.2), {
					Size = UDim2.new(0, 0, 0, 23),
					BackgroundTransparency = 1,
				})

				Compkiller:_Animation(ImageLabel, TweenInfo.new(0.2), {
					ImageTransparency = 1,
				})
			end
		end

		function WindowArgs:Watermark()
			local Signal = Compkiller.__SIGNAL(true)
			table.insert(WindowArgs.Signals, Signal)

			local Watermark = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")
			local Logo = Instance.new("Frame")
			local UICorner_2 = Instance.new("UICorner")
			local Frame = Instance.new("Frame")
			local CompLogo = Instance.new("ImageLabel")
			local WaternarkList = Instance.new("Frame")
			local UIListLayout = Instance.new("UIListLayout")

			Watermark.Name = Compkiller:_RandomString()
			Watermark.Parent = CompKiller
			Watermark.AnchorPoint = Vector2.new(1, 0)
			Watermark.BackgroundColor3 = Compkiller.Colors.BGDBColor

			Compkiller:Drag(Watermark, Watermark, 0.1)

			table.insert(Compkiller.Elements.BGDBColor, {
				Element = Watermark,
				Property = "BackgroundColor3",
			})

			Watermark.BackgroundTransparency = 0.025
			Watermark.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Watermark.BorderSizePixel = 0
			Watermark.Position = UDim2.new(1, -10, 0, 10)
			Watermark.Size = UDim2.new(0, 45, 0, 23)
			Watermark.ZIndex = 150

			UICorner.CornerRadius = UDim.new(0, 3)
			UICorner.Parent = Watermark

			Logo.Name = Compkiller:_RandomString()
			Logo.Parent = Watermark
			Logo.AnchorPoint = Vector2.new(1, 0.5)
			Logo.BackgroundColor3 = Compkiller.Colors.BGDBColor

			table.insert(Compkiller.Elements.BGDBColor, {
				Element = Logo,
				Property = "BackgroundColor3",
			})

			Logo.BackgroundTransparency = 0.300
			Logo.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Logo.BorderSizePixel = 0
			Logo.Position = UDim2.new(0, 5, 0.5, 0)
			Logo.Size = UDim2.new(1, 10, 1, 0)
			Logo.SizeConstraint = Enum.SizeConstraint.RelativeYY
			Logo.ZIndex = 149

			UICorner_2.CornerRadius = UDim.new(0, 3)
			UICorner_2.Parent = Logo

			Frame.Parent = Logo
			Frame.AnchorPoint = Vector2.new(0, 0.5)
			Frame.BackgroundColor3 = Compkiller.Colors.Highlight
			Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Frame.BorderSizePixel = 0
			Frame.Position = UDim2.new(1, -5, 0.5, 0)
			Frame.Size = UDim2.new(0, 2, 1, 0)
			Frame.ZIndex = 151

			table.insert(Compkiller.Elements.Highlight, {
				Element = Frame,
				Property = "BackgroundColor3",
			})

			CompLogo.Name = Compkiller:_RandomString()
			CompLogo.Parent = Logo
			CompLogo.AnchorPoint = Vector2.new(0.5, 0.5)
			CompLogo.BackgroundTransparency = 1.000
			CompLogo.BorderColor3 = Color3.fromRGB(0, 0, 0)
			CompLogo.BorderSizePixel = 0
			CompLogo.Position = UDim2.new(0.5, -2, 0.5, 0)
			CompLogo.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
			CompLogo.SizeConstraint = Enum.SizeConstraint.RelativeYY
			CompLogo.ZIndex = 159
			CompLogo.Image = Config.Logo

			if Compkiller.CustomHighlightMode then
				CompLogo.ImageColor3 = Compkiller.Colors.Highlight

				table.insert(Compkiller.Elements.Highlight, {
					Element = CompLogo,
					Property = "ImageColor3",
				})
			end

			WaternarkList.Name = Compkiller:_RandomString()
			WaternarkList.Parent = Watermark
			WaternarkList.AnchorPoint = Vector2.new(0.5, 0)
			WaternarkList.BackgroundTransparency = 1.000
			WaternarkList.BorderColor3 = Color3.fromRGB(0, 0, 0)
			WaternarkList.BorderSizePixel = 0
			WaternarkList.Position = UDim2.new(0.5, 0, 0, 0)
			WaternarkList.Size = UDim2.new(1, -10, 1, 0)
			WaternarkList.ZIndex = 155
			WaternarkList.ClipsDescendants = true

			UIListLayout.Parent = WaternarkList
			UIListLayout.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout.Padding = UDim.new(0, 3)

			local BackFrame = Instance.new("Frame")

			BackFrame.Name = Compkiller:_RandomString()
			BackFrame.Parent = Watermark
			BackFrame.AnchorPoint = Vector2.new(1, 0.5)
			BackFrame.BackgroundTransparency = 1.000
			BackFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			BackFrame.BorderSizePixel = 0
			BackFrame.Position = UDim2.new(1, 0, 0.5, 0)
			BackFrame.Size = UDim2.new(1, 30, 1, 0)

			Compkiller:_Blur(BackFrame, Signal)

			local lastWmW = -1
			_PropChanged(UIListLayout, "AbsoluteContentSize", function()
				local w = UIListLayout.AbsoluteContentSize.X + 8

				if math.abs(w - lastWmW) < 2 then return end
				lastWmW = w
				Compkiller:_Animation(Watermark, TweenInfo.new(0.4), {
					Size = UDim2.new(0, w, 0, 23),
				})
			end)

			local Args = {}

			function Args:AddText(Watermark: Watermark)
				Watermark = Compkiller.__CONFIG(Watermark, {
					Text = "Watermark",
					Icon = "info",
				})

				local Icon = Instance.new("ImageLabel")
				local TextLabel = Instance.new("TextLabel")

				Icon.Name = Compkiller:_RandomString()
				Icon.Parent = WaternarkList
				Icon.BackgroundTransparency = 1.000
				Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
				Icon.BorderSizePixel = 0
				Icon.Size = UDim2.fromOffset(15, 15)
				Icon.SizeConstraint = Enum.SizeConstraint.RelativeYY
				Icon.ZIndex = 156
				Icon.Image = Compkiller:_GetIcon(Watermark.Icon)

				TextLabel.Parent = WaternarkList
				TextLabel.BackgroundTransparency = 1.000
				TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.BorderSizePixel = 0
				TextLabel.Size = UDim2.new(0, 50, 0.699999988, 0)
				TextLabel.ZIndex = 156
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.Text = Watermark.Text
				TextLabel.TextColor3 = Compkiller.Colors.SwitchColor
				TextLabel.TextSize = 10.000
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left

				table.insert(Compkiller.Elements.SwitchColor, {
					Element = TextLabel,
					Property = "TextColor3",
				})

				local lastTxt = nil
				local Update = function()
					if TextLabel.Text == lastTxt then return end
					lastTxt = TextLabel.Text
					local scale = TextService:GetTextSize(
						TextLabel.Text,
						TextLabel.TextSize,
						TextLabel.Font,
						Vector2.new(math.huge, math.huge)
					)

					TextLabel.Size = UDim2.new(0, scale.X + 2, 0.7, 0)
				end

				Update()

				local Arg = {}

				function Arg:SetText(text)
					TextLabel.Text = text
					Update()
				end

				function Arg:Visible(v)
					Icon.Visible = v
					TextLabel.Visible = v

					if Compkiller.PerformanceMode then
						if v then
							Compkiller:_SetNilP(Icon, WaternarkList)
							Compkiller:_SetNilP(TextLabel, WaternarkList)
						else
							Compkiller:_SetNilP(Icon, nil)
							Compkiller:_SetNilP(TextLabel, nil)
						end
					else
						Compkiller:_SetNilP(Icon, WaternarkList)
						Compkiller:_SetNilP(TextLabel, WaternarkList)
					end
				end

				return Arg
			end

			return Args
		end

		function WindowArgs:Toggle(Value: boolean)
			WindowArgs.IsOpen = Value

			if WindowArgs.PerformanceMode then MainFrame.Visible = Value end

			if Compkiller:_IsMobile() then
				ToggleCloseUI(true)
				Compkiller:_Animation(ImageLabel, TweenInfo.new(0.2), {
					ImageTransparency = Value and 0.35 or 0.1,
				})
			else
				ToggleCloseUI(not Value)
			end
			WindowOpen:Fire(Value)

			if Value then
				for i, v in next, WindowArgs.Tabs do
					if v.Root == WindowArgs.SelectedTab then v.Remote:Fire(true) end
				end
			else
				for i, v in next, WindowArgs.Tabs do
					v.Remote:Fire(false)
				end
			end
		end

		function WindowArgs:_ToggleUI()
			WindowArgs.IsOpen = not WindowArgs.IsOpen

			WindowArgs:Toggle(WindowArgs.IsOpen)
		end

		local Button = Compkiller:_Input(CloseWindow, function() WindowArgs:_ToggleUI() end)

		if not Compkiller:_IsMobile() then
			Compkiller:_Hover(
				Button,
				function() ImageLabel:SetAttribute("Hover", true) end,
				function() ImageLabel:SetAttribute("Hover", false) end
			)
		end

		if Compkiller:_IsMobile() then
			ToggleCloseUI(true)
		else
			ToggleCloseUI(false)
		end

		WindowArgs.MenuInputConnection = _SafeConnect(UserInputService.InputBegan, function(Input, Typing)
			if not Typing and (Input.KeyCode == Config.Keybind or Input.KeyCode.Name == Config.Keybind) then
				WindowArgs:_ToggleUI()
			end
		end)
	end

	function WindowArgs:SetMenuKey(new: string | Enum.KeyCode) Config.Keybind = new end

	function WindowArgs:SetLocked(bool: boolean) Compkiller.DragLocked = bool end

	function WindowArgs:IsLocked(): boolean return Compkiller.DragLocked end

	function WindowArgs:Destroy(SkipRootDestroy)
		if WindowArgs.Destroyed then return end
		WindowArgs.Destroyed = true

		local KeybindCache = Compkiller.__KEYBINDS_CACHE
		local KeybindRef = type(KeybindCache) == "table" and KeybindCache[CompKiller]
		if KeybindRef then KeybindRef:Destroy() end

		if OldDelayThread then
			task.cancel(OldDelayThread)
			OldDelayThread = nil
		end

		if WindowArgs.MenuInputConnection then
			WindowArgs.MenuInputConnection:Disconnect()
			WindowArgs.MenuInputConnection = nil
		end
		if WindowArgs.RootDestroyingConnection then
			WindowArgs.RootDestroyingConnection:Disconnect()
			WindowArgs.RootDestroyingConnection = nil
		end

		if WindowArgs.Connections then
			for _, Connection in next, WindowArgs.Connections do
				Connection:Disconnect()
			end
			table.clear(WindowArgs.Connections)
		end

		if WindowArgs.THREADS then
			for i, thread in pairs(WindowArgs.THREADS) do
				if type(thread) == "thread" then task.cancel(thread) end
			end
			table.clear(WindowArgs.THREADS)
		end

		if WindowArgs.LOOP_THREAD then
			task.cancel(WindowArgs.LOOP_THREAD)
			WindowArgs.LOOP_THREAD = nil
		end

		if WindowArgs.Tabs then
			for i, tab in pairs(WindowArgs.Tabs) do
				if tab.Remote then tab.Remote:Fire(false) end
			end
			table.clear(WindowArgs.Tabs)
		end

		if WindowArgs.Signals then
			for _, Signal in next, WindowArgs.Signals do
				Signal:Destroy()
			end
			table.clear(WindowArgs.Signals)
		end

		local windowIndex = table.find(Compkiller.Windows, CompKiller)
		if windowIndex then table.remove(Compkiller.Windows, windowIndex) end
		Compkiller.WindowArgsByRoot[CompKiller] = nil
		if #Compkiller.Windows == 0 then _DisconnectDragRelease() end

		for Flag, WindowRoot in next, Compkiller.FlagOwners do
			if WindowRoot == CompKiller then
				Compkiller.Flags[Flag] = nil
				Compkiller.FlagOwners[Flag] = nil
			end
		end

		for Element, WindowRoot in next, Compkiller.WindowsNil do
			if WindowRoot == CompKiller then
				Compkiller:_RemoveThemeTree(Element)
				Element:Destroy()
				Compkiller.WindowsNil[Element] = nil
			end
		end
		Compkiller:_RemoveThemeTree(CompKiller)

		if CompKiller and not SkipRootDestroy then CompKiller:Destroy() end

		WindowArgs.Root = nil
		WindowArgs.SelectedTab = nil
		WindowArgs.LastTab = nil
	end

	WindowArgs.RootDestroyingConnection = _SafeConnect(CompKiller.Destroying, function() WindowArgs:Destroy(true) end)

	function WindowArgs:Update(config: WindowUpdate)
		config = config or ({} :: WindowUpdate)
		config.Logo = config.Logo or Config.Logo
		config.Username = config.Username or LocalPlayer.DisplayName
		config.ExpireDate = config.ExpireDate or "NEVER"
		config.WindowName = config.WindowName or Config.Name
		config.UserProfile = config.UserProfile
			or WindowArgs.Profile
			or string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150", tostring(LocalPlayer.UserId))

		if Compkiller.SecureMode and string.find(config.UserProfile, "rbxassetid://", 1, true) then
			config.UserProfile = Compkiller:_GetIcon("user")
		end

		UserText.Text = config.Username
		CompLogo.Image = config.Logo
		ExpireText.Text = config.ExpireDate
		WindowLabel.Text = config.WindowName
		UserProfile.Image = config.UserProfile
		WindowArgs.Username = config.Username

		Config.Logo = config.Logo or Config.Logo
		WindowArgs.Username = config.Username or WindowArgs.Username
		WindowArgs.ExipreDate = config.ExpireDate or WindowArgs.ExipreDate
		Config.Name = config.WindowName or Config.Name
		WindowArgs.Profile = config.UserProfile or WindowArgs.Profile
	end

	WindowArgs.LOOP_THREAD = task.spawn(function()
		local _TimeTic = tick()
		local LastSelectionVisible = nil
		local LastSelectionY = nil
		local LastMovementWidth = nil

		local MovementFrame = Instance.new("Frame")

		MovementFrame.Name = Compkiller:_RandomString()
		MovementFrame.Parent = MainFrame
		MovementFrame.AnchorPoint = Vector2.new(1, 0.5)
		MovementFrame.BackgroundTransparency = 1.000
		MovementFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MovementFrame.BorderSizePixel = 0
		MovementFrame.Position = UDim2.new(1, 0, 0.5, 0)
		MovementFrame.Size = UDim2.new(1, 0, 1, 0)
		MovementFrame.ZIndex = 9

		Compkiller:Drag(MovementFrame, MainFrame, 0.1)

		SelectionFrame.Position = UDim2.new(1, 5, 0, 28)
		SelectionFrame.Size = UDim2.new(0, 8, 0, 22)

		table.insert(Compkiller.Elements.Highlight, {
			Element = SelectionFrame,
			Property = "BackgroundColor3",
		})

		while true do
			task.wait(0.05)

			local MovementWidth = TabFrame.AbsoluteSize.X - 35
			if LastMovementWidth ~= MovementWidth then
				LastMovementWidth = MovementWidth
				MovementFrame.Size = UDim2.new(1, MovementWidth, 1, 0)
			end

			if SelectionFrame.BackgroundColor3 ~= Compkiller.Colors.Highlight then
				SelectionFrame.BackgroundColor3 = Compkiller.Colors.Highlight
			end

			if WindowArgs.SelectedTab and WindowArgs.IsOpen then
				local vili = -(TabButtons.AbsolutePosition.Y - WindowArgs.SelectedTab.AbsolutePosition.Y) + 4
				local distance = (SelectionFrame.Position.Y.Offset - vili)

				if vili < 0 or vili > TabButtons.AbsoluteSize.Y then
					if LastSelectionVisible ~= false then
						LastSelectionVisible = false
						Compkiller:_Animation(SelectionFrame, TweenInfo.new(0.1), {
							BackgroundTransparency = 1,
						})
					end
				else
					local TargetY = math.ceil(vili)
					if LastSelectionVisible ~= true or LastSelectionY ~= TargetY then
						LastSelectionVisible = true
						LastSelectionY = TargetY
						if math.abs(distance) <= 10 then
							Compkiller:_Animation(SelectionFrame, TweenInfo.new(0.1), {
								BackgroundTransparency = 0,
							})

							SelectionFrame.Position = UDim2.new(1, 5, 0, TargetY)
						else
							Compkiller:_Animation(SelectionFrame, TweenInfo.new(0.15), {
								BackgroundTransparency = 0,
								Position = UDim2.new(1, 5, 0, TargetY),
							})
						end
					end
				end
			else
				if LastSelectionVisible ~= false then
					LastSelectionVisible = false
					Compkiller:_Animation(SelectionFrame, TweenInfo.new(0.15), {
						BackgroundTransparency = 1,
					})
				end
			end

			if WindowArgs.AlwayShowTab then TabHover:Fire(true) end
		end
	end)

	WindowArgs:Update()

	local DurationTime = tick()

	Compkiller:_Hover(TabFrame, function()
		if OldDelayThread then
			task.cancel(OldDelayThread)
			OldDelayThread = nil
		end

		if WindowArgs.AlwayShowTab then return end

		DurationTime = tick()

		TabHover:Fire(true)
	end, function()
		if OldDelayThread then
			task.cancel(OldDelayThread)
			OldDelayThread = nil
		end

		if WindowArgs.AlwayShowTab then return end

		OldDelayThread = task.delay(math.clamp((tick() - DurationTime), 0.01, 5), function()
			if TabHover:GetValue() then TabHover:Fire(false) end
		end)
	end)

	return WindowArgs
end

function Compkiller:GetDate(Time)
	Time = Time or tick()

	local val = os.date("*t", Time)

	return string.format("%s/%s/%s", val.day, val.month, val.year)
end

function Compkiller:GetTimeNow(Time)
	Time = Time or tick()

	local val = os.date("*t", Time)

	return string.format("%s:%s:%s", val.hour, val.min, val.sec)
end

function Compkiller:GetConfig(Type: string)
	local ConfigFlags = {}

	for i, v in next, Compkiller.Flags do
		local Value = v:GetValue()
		local Suf = {}

		if typeof(Value) == "table" and Value.ColorPicker and typeof(Value.ColorPicker) == "table" then
			Suf.Color3 = {
				R = Value.ColorPicker.Color.R,
				G = Value.ColorPicker.Color.G,
				B = Value.ColorPicker.Color.B,
			}

			Suf.Transparency = Value.ColorPicker.Transparency

			Suf.Type = "ColorPicker"
		else
			Suf.Value = Value
			Suf.Type = "NormalElement"
		end

		if Type == "KV" then
			ConfigFlags[v.Flag] = {
				Flag = v.Flag,
				Value = Suf,
				Functions = v,
				AutoKeybind = (v.AutoKeybind and v.AutoKeybind:GetSettings()),
			}
		elseif Type == "MK" then
			ConfigFlags[v.Flag] = {
				Flag = v.Flag,
				Value = Suf,
				AutoKeybind = (v.AutoKeybind and v.AutoKeybind:GetSettings()),
			}
		else
			table.insert(ConfigFlags, {
				Flag = v.Flag,
				Value = Suf,
				AutoKeybind = (v.AutoKeybind and v.AutoKeybind:GetSettings()),
			})
		end
	end

	return ConfigFlags
end

function Compkiller:_Path(...)
	local args = { ... }

	return table.concat(args, "/")
end

function Compkiller:ConfigManager(ConfigManager: ConfigManager): ConfigFunctions
	ConfigManager = Compkiller.__CONFIG(ConfigManager, {
		RootDirectory = nil,
		Directory = "Compkiller",
		Config = "Software",
		AutoLoad = false,
	})

	local RootDirectory = ConfigManager.RootDirectory or ConfigManager.Directory or "Compkiller"
	local ConfigDirectory = ConfigManager.Config or "Software"
	if type(RootDirectory) ~= "string" or RootDirectory == "" then RootDirectory = "Compkiller" end
	if type(ConfigDirectory) ~= "string" or ConfigDirectory == "" then ConfigDirectory = "Software" end

	local EnsureDirectory = function(Directory)
		if type(Directory) ~= "string" or Directory == "" then return false, "invalid directory" end
		local Success, ErrorMessage = pcall(function()
			if not isfolder(Directory) then makefolder(Directory) end
		end)
		return Success, (not Success and tostring(ErrorMessage)) or nil
	end

	EnsureDirectory(RootDirectory)
	EnsureDirectory(Compkiller:_Path(RootDirectory, ConfigDirectory))

	local Args: any = {
		RootDirectory = RootDirectory,
		ConfigDirectory = ConfigDirectory,
		Directory = Compkiller:_Path(RootDirectory, ConfigDirectory),
		EnableNotify = false,
		AutoLoad = ConfigManager.AutoLoad == true,
		LastConfigFile = "__last_config.json",
		AutoLoadAttempted = false,
	}

	local notify = Compkiller.newNotify()

	local ConfigPath = function(ConfigName) return Compkiller:_Path(Args.Directory, ConfigName) end

	local IsValidConfigName = function(ConfigName)
		return type(ConfigName) == "string"
			and ConfigName ~= ""
			and ConfigName ~= "."
			and ConfigName ~= ".."
			and ConfigName ~= Args.LastConfigFile
			and not string.find(ConfigName, "/", 1, true)
			and not string.find(ConfigName, "\\", 1, true)
	end

	local GetFileName = function(Path)
		local Normalized = string.gsub(tostring(Path), "\\", "/")
		return string.match(Normalized, "([^/]+)$") or Normalized
	end

	function Args:SetRootDirectory(NewRootDirectory: string, NewConfigDirectory: string?)
		local TargetConfigDirectory = NewConfigDirectory or Args.ConfigDirectory
		if
			type(NewRootDirectory) ~= "string"
			or NewRootDirectory == ""
			or type(TargetConfigDirectory) ~= "string"
			or TargetConfigDirectory == ""
		then
			return false, "invalid directory"
		end

		local Success, ErrorMessage = EnsureDirectory(NewRootDirectory)
		if not Success then return false, ErrorMessage end
		local NewDirectory = Compkiller:_Path(NewRootDirectory, TargetConfigDirectory)
		Success, ErrorMessage = EnsureDirectory(NewDirectory)
		if not Success then return false, ErrorMessage end

		Args.RootDirectory = NewRootDirectory
		Args.ConfigDirectory = TargetConfigDirectory
		Args.Directory = NewDirectory
		Args.AutoLoadAttempted = false
		return true
	end

	function Args:GetRootDirectory() return Args.RootDirectory end

	function Args:SetConfigDirectory(NewConfigDirectory: string)
		return Args:SetRootDirectory(Args.RootDirectory, NewConfigDirectory)
	end

	function Args:GetConfigDirectory() return Args.ConfigDirectory end

	function Args:WriteConfig(Config: WriteConfig)
		Config = Compkiller.__CONFIG(Config, {
			Name = Compkiller:_RandomString(),
			Author = LocalPlayer.Name,
		})
		if not IsValidConfigName(Config.Name) then return false, "invalid config name" end

		local Flags = Compkiller:GetConfig("MK")

		Flags["__INFORMATION"] = {
			Type = "Information",
			Author = Config.Author,
			Name = Config.Name,
			CreatedDate = Compkiller:GetDate(),
		}

		if Args.EnableNotify then
			notify.new({
				Title = "Configs",
				Icon = Compkiller:_GetIcon("settings"),
				Content = 'Create config "' .. Config.Name .. '"',
			})
		end

		local Success, ErrorMessage = pcall(
			function() writefile(ConfigPath(Config.Name), HttpService:JSONEncode(Flags)) end
		)
		return Success, (not Success and tostring(ErrorMessage)) or nil
	end

	function Args:LoadConfigFromString(str: string)
		local DecodeSuccess, decoded = pcall(HttpService.JSONDecode, HttpService, str)
		if not DecodeSuccess or type(decoded) ~= "table" then return false, tostring(decoded) end

		local Flags = Compkiller:GetConfig("KV")

		for i, v in next, decoded do
			if v and v.Flag then
				local Value = Flags[v.Flag]

				if Value then
					if v.Value.Type == "NormalElement" then
						Value.Functions:SetValue(v.Value.Value)
					elseif v.Value.Type == "ColorPicker" then
						local Color = Color3.new(v.Value.Color3.R, v.Value.Color3.G, v.Value.Color3.B)

						local Transparency = v.Value.Transparency

						Value.Functions:SetValue(Color, Transparency)
					end
				end
			end
		end
		return true
	end

	function Args:GetCurrentConfig() return Compkiller:GetConfig("MK") end

	function Args:ReadInfo(ConfigName: string)
		local _path = ConfigPath(ConfigName)

		if isfile(_path) then
			local Success, decoded = pcall(function() return HttpService:JSONDecode(readfile(_path)) end)
			if Success and type(decoded) == "table" and type(decoded.__INFORMATION) == "table" then
				return decoded.__INFORMATION
			end
		end

		return false
	end

	function Args:GetConfigs()
		local names = {}

		for i, v in next, listfiles(Args.Directory) do
			local Name = GetFileName(v)
			if Name ~= Args.LastConfigFile and isfile(v) then table.insert(names, Name) end
		end
		table.sort(names)

		return names
	end

	function Args:GetFullConfigs()
		local names = {}

		for _, Name in next, Args:GetConfigs() do
			local Info = Args:ReadInfo(Name)

			if Info then table.insert(names, {
				Name = Name,
				Info = Info,
			}) end
		end

		return names
	end

	function Args:DeleteConfig(ConfigName)
		local _path = ConfigPath(ConfigName)

		if Args.EnableNotify then
			notify.new({
				Title = "Configs",
				Icon = Compkiller:_GetIcon("settings"),
				Content = 'Delete config "' .. ConfigName .. '"',
			})
		end

		if isfile(_path) then
			local WasLastConfig = Args:GetLastConfig() == ConfigName
			local Success, ErrorMessage = pcall(delfile, _path)
			if Success and WasLastConfig then Args:ClearLastConfig() end
			return Success, (not Success and tostring(ErrorMessage)) or nil
		end
		return false, "config not found"
	end

	function Args:GetConfigCount() return #Args:GetConfigs() end

	function Args:SetLastConfig(ConfigName: string)
		if not IsValidConfigName(ConfigName) or not isfile(ConfigPath(ConfigName)) then return false end
		return pcall(
			function() writefile(ConfigPath(Args.LastConfigFile), HttpService:JSONEncode({ Name = ConfigName })) end
		)
	end

	function Args:GetLastConfig()
		local LastPath = ConfigPath(Args.LastConfigFile)
		if not isfile(LastPath) then return nil end
		local Success, Data = pcall(function() return HttpService:JSONDecode(readfile(LastPath)) end)
		local ConfigName = Success and type(Data) == "table" and Data.Name
		if IsValidConfigName(ConfigName) and isfile(ConfigPath(ConfigName)) then return ConfigName end
		return nil
	end

	function Args:ClearLastConfig()
		local LastPath = ConfigPath(Args.LastConfigFile)
		if isfile(LastPath) then pcall(delfile, LastPath) end
	end

	function Args:RenameConfig(OldName: string, NewName: string)
		if not IsValidConfigName(OldName) or not IsValidConfigName(NewName) then return false, "invalid config name" end
		if OldName == NewName then return true end

		local OldPath = ConfigPath(OldName)
		local NewPath = ConfigPath(NewName)
		if not isfile(OldPath) then return false, "config not found" end
		if isfile(NewPath) then return false, "config already exists" end

		local WasLastConfig = Args:GetLastConfig() == OldName
		local Success, ErrorMessage = pcall(function()
			local Content = readfile(OldPath)
			local DecodeSuccess, Data = pcall(HttpService.JSONDecode, HttpService, Content)
			if DecodeSuccess and type(Data) == "table" and type(Data.__INFORMATION) == "table" then
				Data.__INFORMATION.Name = NewName
				Content = HttpService:JSONEncode(Data)
			end
			writefile(NewPath, Content)
			delfile(OldPath)
		end)
		if not Success then
			if isfile(NewPath) and isfile(OldPath) then pcall(delfile, NewPath) end
			return false, tostring(ErrorMessage)
		end
		if WasLastConfig then Args:SetLastConfig(NewName) end
		return true
	end

	function Args:LoadConfig(ConfigName: string)
		local _path = ConfigPath(ConfigName)

		if isfile(_path) then
			local info = readfile(_path)

			local decoded = HttpService:JSONDecode(info)

			local Flags = Compkiller:GetConfig("KV")

			if Args.EnableNotify then
				notify.new({
					Title = "Configs",
					Icon = Compkiller:_GetIcon("settings"),
					Content = 'Load config "' .. ConfigName .. '"',
				})
			end

			for i, v in next, decoded do
				if v and v.Flag then
					local Value = Flags[v.Flag]

					if Value then
						if v.Value.Type == "NormalElement" then
							Value.Functions:SetValue(v.Value.Value)
						elseif v.Value.Type == "ColorPicker" then
							local Color = Color3.new(v.Value.Color3.R, v.Value.Color3.G, v.Value.Color3.B)

							local Transparency = v.Value.Transparency

							Value.Functions:SetValue(Color, Transparency)
						end

						if Value.Functions.AutoKeybind then
							if v.AutoKeybind then Value.Functions.AutoKeybind:LoadSettings(v.AutoKeybind) end
						end
					end
				end
			end
			Args:SetLastConfig(ConfigName)
			return true
		end
		return false
	end

	function Args:LoadLastConfig()
		local ConfigName = Args:GetLastConfig()
		if not ConfigName then return false end
		return Args:LoadConfig(ConfigName)
	end

	function Args:AutoLoadLastConfig()
		if Args.AutoLoadAttempted then return false end
		Args.AutoLoadAttempted = true
		if not Args.AutoLoad then return false end
		return Args:LoadLastConfig()
	end

	return Args
end

function Compkiller:Loader(IconId, Duration)
	local CompKiller = Instance.new("ScreenGui")

	CompKiller.Name = Compkiller:_RandomString()
	CompKiller.Parent = CoreGui
	CompKiller.Enabled = true
	CompKiller.ResetOnSpawn = false
	CompKiller.IgnoreGuiInset = true
	CompKiller.ZIndexBehavior = Enum.ZIndexBehavior.Global

	local Loader = Instance.new("Frame")
	local Icon = Instance.new("ImageLabel")
	local Vignette = Instance.new("ImageLabel")

	Loader.Name = Compkiller:_RandomString()
	Loader.Parent = CompKiller
	Loader.AnchorPoint = Vector2.new(0.5, 0.5)
	Loader.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Loader.BackgroundTransparency = 1
	Loader.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Loader.BorderSizePixel = 0
	Loader.Position = UDim2.new(0.5, 0, 0.5, 0)
	Loader.Size = UDim2.new(1, 0, 1, 0)

	Icon.Name = Compkiller:_RandomString()
	Icon.Parent = Loader
	Icon.AnchorPoint = Vector2.new(0.5, 0.5)
	Icon.BackgroundTransparency = 1.000
	Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Icon.BorderSizePixel = 0
	Icon.Position = UDim2.new(0.5, 0, 0.5, 0)
	Icon.Size = UDim2.new(0, 750, 0, 750)
	Icon.ZIndex = 100
	Icon.Image = IconId or Compkiller.Logo
	Icon.ImageTransparency = 1

	Vignette.Name = Compkiller:_RandomString()
	Vignette.Parent = Loader
	Vignette.BackgroundTransparency = 1.000
	Vignette.BorderColor3 = Color3.fromRGB(27, 42, 53)
	Vignette.BorderSizePixel = 0
	Vignette.Size = UDim2.new(1, 0, 1, 0)
	Vignette.Image = Compkiller:CacheImage("rbxassetid://18720640102")
	Vignette.ImageColor3 = Compkiller.Colors.Highlight
	Vignette.ImageTransparency = 1
	Vignette.AnchorPoint = Vector2.new(0.5, 0.5)
	Vignette.Position = UDim2.fromScale(0.5, 0.5)

	Compkiller:_Animation(Loader, TweenInfo.new(0.55, Enum.EasingStyle.Quint), {
		BackgroundTransparency = 0.5,
	})

	local Event = Instance.new("BindableEvent")

	task.delay(0.12, function()
		Compkiller:_Animation(Icon, TweenInfo.new(0.75, Enum.EasingStyle.Quint), {
			ImageTransparency = 0.01,
			Size = UDim2.new(0, 200, 0, 200),
		})

		task.delay(0.08, function()
			Compkiller:_Animation(Vignette, TweenInfo.new(5), {
				ImageTransparency = 0.2,
			})

			task.wait(Duration or 4.5)

			Compkiller:_Animation(Vignette, TweenInfo.new(3, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
				Size = UDim2.new(2, 0, 2, 0),
			})

			Compkiller:_Animation(Icon, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
				ImageTransparency = 1,
			})

			Compkiller:_Animation(Loader, TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
				BackgroundTransparency = 1,
			})

			task.delay(0.1, function()
				Compkiller:_Animation(Vignette, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
					ImageTransparency = 1,
				})

				task.wait(0.2)

				task.delay(0.6, function()
					Compkiller:_RemoveThemeTree(CompKiller)
					CompKiller:Destroy()
				end)
			end)

			task.delay(0.08, function() Event:Fire() end)
		end)
	end)

	return {
		yield = function() return Event.Event:Wait() end,
	}
end

function Compkiller.newNotify()
	if Compkiller.NOTIFY_CACHE then return Compkiller.NOTIFY_CACHE end

	local Notification = Instance.new("ScreenGui")
	local NotifyContainer = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")

	Notification.Name = Compkiller:_RandomString()
	Notification.Parent = CoreGui
	Notification.ResetOnSpawn = false
	Notification.ZIndexBehavior = Enum.ZIndexBehavior.Global

	NotifyContainer.Name = Compkiller:_RandomString()
	NotifyContainer.Parent = Notification
	NotifyContainer.AnchorPoint = Vector2.new(1, 0)
	NotifyContainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	NotifyContainer.BackgroundTransparency = 1.000
	NotifyContainer.BorderColor3 = Color3.fromRGB(0, 0, 0)
	NotifyContainer.BorderSizePixel = 0
	NotifyContainer.Position = UDim2.new(1, -10, 0, 1)
	NotifyContainer.Size = UDim2.new(0, 100, 0, 100)

	UIListLayout.Parent = NotifyContainer
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 3)

	local LayoutREF = 0

	Compkiller.NOTIFY_CACHE = {
		new = function(Notify: Notify): NotifyPayback
			Notify = Compkiller.__CONFIG(Notify, {
				Icon = Compkiller.Logo,
				Title = "Notification",
				Content = "Content",
				Duration = 3,
			})

			LayoutREF -= 5

			local BlockFrame = Instance.new("Frame")
			local NotifyFrame = Instance.new("Frame")
			local UICorner = Instance.new("UICorner")
			local CompLogo = Instance.new("ImageLabel")
			local Header = Instance.new("TextLabel")
			local Body = Instance.new("TextLabel")
			local TimeLeftFrame = Instance.new("Frame")
			local UICorner_2 = Instance.new("UICorner")
			local TimeLeft = Instance.new("Frame")
			local UICorner_3 = Instance.new("UICorner")

			BlockFrame.Name = Compkiller:_RandomString()
			BlockFrame.Parent = NotifyContainer
			BlockFrame.AnchorPoint = Vector2.new(1, 0)
			BlockFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor
			BlockFrame.BackgroundTransparency = 1.000
			BlockFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			BlockFrame.BorderSizePixel = 0
			BlockFrame.ClipsDescendants = false
			BlockFrame.Size = UDim2.new(0, 200, 0, 0)
			BlockFrame.LayoutOrder = LayoutREF

			NotifyFrame.Name = Compkiller:_RandomString()
			NotifyFrame.Parent = BlockFrame
			NotifyFrame.BackgroundColor3 = Compkiller.Colors.BGDBColor
			NotifyFrame.BackgroundTransparency = 0.100
			NotifyFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			NotifyFrame.BorderSizePixel = 0
			NotifyFrame.ClipsDescendants = false
			NotifyFrame.Size = UDim2.new(1, 0, 1, -5)
			NotifyFrame.ZIndex = 2
			NotifyFrame.Position = UDim2.new(1, 200, 0, 0)

			UICorner.CornerRadius = UDim.new(0, 4)
			UICorner.Parent = NotifyFrame

			CompLogo.Name = Compkiller:_RandomString()
			CompLogo.Parent = NotifyFrame
			CompLogo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			CompLogo.BackgroundTransparency = 1.000
			CompLogo.BorderColor3 = Color3.fromRGB(0, 0, 0)
			CompLogo.BorderSizePixel = 0
			CompLogo.Position = UDim2.new(0, 6, 0, 6)
			CompLogo.Size = UDim2.new(0, 25, 0, 25)
			CompLogo.ZIndex = 4

			if string.find(Notify.Icon, "cache-ck-", 1, true) then
				CompLogo.Image = Notify.Icon
			else
				CompLogo.Image = Compkiller:_GetIcon(Notify.Icon)
			end

			if Compkiller.CustomHighlightMode then CompLogo.ImageColor3 = Compkiller.Colors.Highlight end

			Header.Name = Compkiller:_RandomString()
			Header.Parent = NotifyFrame
			Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Header.BackgroundTransparency = 1.000
			Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Header.BorderSizePixel = 0
			Header.Position = UDim2.new(0, 40, 0, 10)
			Header.Size = UDim2.new(1, -50, 0, 15)
			Header.ZIndex = 3
			Header.Font = Enum.Font.GothamBold
			Header.Text = Notify.Title
			Header.TextColor3 = Compkiller.Colors.SwitchColor
			Header.TextSize = 14.000
			Header.TextXAlignment = Enum.TextXAlignment.Left

			Body.Name = Compkiller:_RandomString()
			Body.Parent = NotifyFrame
			Body.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			Body.BackgroundTransparency = 1.000
			Body.BorderColor3 = Color3.fromRGB(0, 0, 0)
			Body.BorderSizePixel = 0
			Body.Position = UDim2.new(0, 10, 0, 33)
			Body.Size = UDim2.new(1, -15, 0, 30)
			Body.ZIndex = 3
			Body.Font = Enum.Font.GothamMedium
			Body.Text = Notify.Content
			Body.TextColor3 = Compkiller.Colors.SwitchColor
			Body.TextSize = 12.000
			Body.TextTransparency = 0.500
			Body.TextXAlignment = Enum.TextXAlignment.Left
			Body.TextYAlignment = Enum.TextYAlignment.Top

			TimeLeftFrame.Name = Compkiller:_RandomString()
			TimeLeftFrame.Parent = NotifyFrame
			TimeLeftFrame.AnchorPoint = Vector2.new(0, 1)
			TimeLeftFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TimeLeftFrame.BackgroundTransparency = 1.000
			TimeLeftFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TimeLeftFrame.BorderSizePixel = 0
			TimeLeftFrame.Position = UDim2.new(0, 0, 1, 1)
			TimeLeftFrame.Size = UDim2.new(1, 0, 0, 5)
			TimeLeftFrame.ZIndex = 5

			UICorner_2.CornerRadius = UDim.new(0, 4)
			UICorner_2.Parent = TimeLeftFrame

			TimeLeft.Name = Compkiller:_RandomString()
			TimeLeft.Parent = TimeLeftFrame
			TimeLeft.BackgroundColor3 = Compkiller.Colors.Highlight
			TimeLeft.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TimeLeft.BorderSizePixel = 0
			TimeLeft.Size = UDim2.new(0, 0, 1, 0)
			TimeLeft.ZIndex = 5

			UICorner_3.CornerRadius = UDim.new(0, 1)
			UICorner_3.Parent = TimeLeft

			local UpdateText = function()
				local TitleScale = TextService:GetTextSize(
					Header.Text,
					Header.TextSize,
					Header.Font,
					Vector2.new(math.huge, math.huge)
				)
				local BodyScale =
					TextService:GetTextSize(Body.Text, Body.TextSize, Body.Font, Vector2.new(math.huge, math.huge))

				local MainX = (TitleScale.X >= BodyScale.X and TitleScale.X) or BodyScale.X
				local MainY = TitleScale.Y + ((Body.Text:byte() and BodyScale.Y) or 1)

				if BlockFrame:GetAttribute("Already") then
					Compkiller:_Animation(BlockFrame, TweenInfo.new(0.3), {
						Size = UDim2.new(0, MainX + 55, 0, MainY + 35),
					})
				else
					BlockFrame:SetAttribute("Already", true)
					BlockFrame.Size = UDim2.new(0, MainX + 45, 0, 0)

					Compkiller:_Animation(BlockFrame, TweenInfo.new(0.3), {
						Size = UDim2.new(0, MainX + 55, 0, MainY + 35),
					})
				end
			end

			UpdateText()

			local Close = function()
				Compkiller:_Animation(NotifyFrame, TweenInfo.new(0.65, Enum.EasingStyle.Quint), {
					Position = UDim2.new(1, 200, 0, 0),
				})

				task.wait(0.3)

				Compkiller:_Animation(BlockFrame, TweenInfo.new(0.3), {
					Size = UDim2.new(1, 0, 0, 0),
				})

				task.wait(0.35)
				Compkiller:_RemoveThemeTree(BlockFrame)
				BlockFrame:Destroy()
			end

			local Show = function()
				Compkiller:_Animation(NotifyFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {
					Position = UDim2.new(0, 0, 0, 0),
				})
			end

			if typeof(Notify.Duration) == "number" and Notify.Duration ~= math.huge then
				Compkiller:_Animation(TimeLeft, TweenInfo.new(Notify.Duration + 0.2, Enum.EasingStyle.Linear), {
					Size = UDim2.new(1, 0, 1, 0),
				})

				return task.delay(0.25, function()
					Show()

					task.delay(Notify.Duration + 0.2, Close)
				end) :: any
			end

			Show()

			return {
				Title = function(self, new)
					Header.Text = new
					UpdateText()
				end,

				Content = function(self, new)
					Body.Text = new
					UpdateText()
				end,

				SetProgress = function(self, new, Time)
					if Time and Time <= 0 then
						TimeLeft.Size = UDim2.new(new, 0, 1, 0)

						UpdateText()
						return
					end

					if new > 1 then new = (new / 100) end

					Compkiller:_Animation(
						TimeLeft,
						TweenInfo.new(Time or 0.85, (Time and Enum.EasingStyle.Linear) or Enum.EasingStyle.Quint),
						{
							Size = UDim2.new(new, 0, 1, 0),
						}
					)

					UpdateText()
				end,

				Close = Close,
			}
		end,
	}

	return Compkiller.NOTIFY_CACHE
end

return Compkiller
]=====]
	local function loadLib(src)
		if type(src) ~= "string" or #src == 0 then return nil end
		local ok, result = pcall(function()
			local __lfn = loadstring(src)
			if __lfn == nil then return nil end
			return __lfn()
		end)
		if ok and type(result) == "table" then return result end
		return nil
	end
	Library = loadLib(LIB_EMBED)
	if not Library then return end
end
pcall(function() getgenv().OldPos = getgenv().OldPos or nil end)
pcall(function() getgenv().FPDH = getgenv().FPDH or Workspace.FallenPartsDestroyHeight end)

local LOGO = "rbxassetid://10747374003"
Library.Logo = LOGO

do
	local ICON_DIR = "otase-icons"

	local ICON_PACK = {
		["chevron-109535175596957"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAACZklEQVR42u2aTXPTMBCG5dgcO4X+DlJ6oaem4f/yMUD7"
			.. "lzLAobXTE7RxHi7ysGOsItlyLId9ZzJxnNh5d/WsVmPbGJVKpVKpVCqVSqVSqVQq1R8BGZD9d/6BBbBwfZ5B4P39tw48"
			.. "AU66vks5eLF9Cpx6+29wAc6BT8A3+/oILO13ecLB58L/Z+A78MNuX8gYXdhkwBK442/dA1f2t0WCwRf2fQWUHf5L4NxJ"
			.. "QrMT+GoP+Ans7etJnGSVWhJE8NdAZb0+Cf+/7L6bzgQI9M+AjThQqk6RBMfI1y3vTTwb4EzGHDKpLYwxtTHmlTHmFrjK"
			.. "smw3ZRKAwnpYGWNujTEvrcd2XHjPnsCNQKhLkoTJyqGFvWvkacXyxWcOeONxwknLwRP7RjvhdflsOxRJWAMPnifeHjIJ"
			.. "reC3LS+ugdoCa9+1QC6SUHkm4SDdIRD7Zn8lvOWhf+SThFokYTQSArGXnq57eWolwbccqt5/6D/yIdgP8zKAhGjl0BP7"
			.. "MtpATJmEAdivo1I4oBx6JyEQ+2b/wxglOJSEYEMDsB+3Ewlj78SohLShYiTsq+jYP2PwRUc57DwWS/8kwYF9PRn2hyyH"
			.. "yWf7geUwqDskj32k7tC1Li8cFzPq0Rc5E5XDrt2rRfD3niu8MpngI3SHS+BtwMhPj70nCduAOaEMwH6VZPA9y2Hv2J4H"
			.. "9pHKYe8RfLrYR1rQzBt7z3IoA5IwP+wjTYxp9vkDlkM95lWlFLvDo5gEH48Ge8/u4Lr5uj7K4Dsuub8G3tt7dRvgg7hz"
			.. "m5tj1qAHGI4pCXN+BCdmImb9EJZKpVKpVCrVrPUbzg6D8UQfB2UAAAAASUVORK5CYII=",
		["lucide-activity"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAEpElEQVR42u1by24URxQ9t9qsIgEaW4r9B/wAsrKyg1hE"
			.. "QsISXiNFYs3XsGCFxGsbyeNVJEMCG6SQH8gPgI1EeCyMEPbUYZFbcHXT0zP9GE9N2yWVeqa6q6a6+pz7ONUDnJWzcqqL"
			.. "zGpgksGMTxGJp2ZVSco0bb1EAEkREZJcB3BLm++JyF/pXJ+ffCApJNdJHvJ7OdQ2IVn0eQEKPT7WG/+slSQfG9vQX96T"
			.. "XCb5mmQkOdJj1Lbl3OxBmMFYmwDWAFDb0s2u6bmufzebBUhlS2/eur1ozkHP9xL+A4U6Ff50n1+TXMmJBqHjcX5WqEc3"
			.. "dtCnvgZgIycadDUJOoiXRX2eBr2D/4qBfzTHWEKDbLxB6HCMDWP9xUSaYq6LuXmDMGP4f9Carkt1q2/w99b/WKF/V2vU"
			.. "tuxoEDrqb62/mPqb1vQ9Oxp09eM++AkA3gB4CeBvAAfGFXoasE/wjwb+D821D/X8UW40CDOE/465dmj6SE40CB3CnyYB"
			.. "2gfw3Fzzp7YF5xEWkwZjgp+Rh78KJMHQIDoa7JMczJMGoWW/DRf7J/gPSwKhofEEiQarSqG50aDpj7IC/gcK+RQUxV7R"
			.. "wCk/+wb+Rx7+po+nwbHJEebqDYK/OZJF4m5ZBbCkx02FcHTQtvCH+7zjPEVsmiLrfCrnWlKLsYtcd/Wdb49VRq1ELyyN"
			.. "GaZVjNsixfZfSg2q5a8AuA3gUgUnE9d/0e+FMYJ7IvKOZLA7QTp2EJF/ST4BcBPASPsKgKskB9q3cu/AzPUnAL8CuGhQ"
			.. "WFUEwD8A7ojI22+/o7AXkj+QfMFmJbm17XFP0kjm26ZPNH1vTEJBgrDuMXxqONcXeq9CUuzErukFXxSak2p0N1JpzKYN"
			.. "nav2DcbsOxzXqF+037U0XhvfGxXGRwqvPxTiRRmEDQ3eAXhikqfgaBDHLaCIjHSRr2j/c0qj0MogdECBT9NsfZkneGMM"
			.. "DepSqDUFlvTJiIgckrw+hRH0xvADgPtm83M0ATUA8EyDojWHhC3VD1gj+BIAHwH87uS4KiN4+D9j26VrmXBdUTcoGhN8"
			.. "pbyCJB80nWtwHJWGwUVosO1dJyiy226rTngBgF2dy7lpAqG5btHXCIqqQmkvrMw1o2yyCOmGHoyhwcAaaOM+95u4z5PQ"
			.. "BOuW9KR2XcqcaGBTZKs8rVYoT7JIC2BTZCuYxpIUucz6xxLlabFewppAg29JVZdJVE4IQIlSZGlglaJk/ScJrwsrqy87"
			.. "XTH59kcu9a40lou6CMFpC54GF0ieJ3nggp+Ygp+2b53Ne3fWKkVwQdEqgMsA1gH86IIfqzy1KktzXoB0U89NbhCNtd8u"
			.. "8QbJ+j9bSOtfMzd4r5WGIjTwb43gnF5aHDoLD5W7LpbMd9gm+MnVGwyczO5fsUnHV13K6HNHgGahhSpFey73t2gYaftT"
			.. "VZ5CF1ldbu/tDivmFbqI/XOnwYpCvOpFy06DnywQYATTtwCeOhrAuMa071B0JWrkRAEfFIUS+O+ir8XlBq+MWjya5ev2"
			.. "2SDAbp+pTiD4b89hqn2HvqCgmOIvN2EWvMuKCqf2T1feHkxq6yUCnFZwOv94eVbOysmVr58fZ3lJeVOuAAAAAElFTkSu"
			.. "QmCC",
		["lucide-anchor"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHgElEQVR42t2bXYxV1RXH/+veYQArMuqAokI//EjTmviB"
			.. "GNDQRBPS1EdtSR9aExPFJ5uQNDxVk2r8emkV3oxNW6jRoW000doKib4oNia2tSTYgt9Dlbagk0JGdO49Px9ce1xszrlz"
			.. "5zL3zr3dycncOeesvdd/fe29117HNA8NqEmy/LaZFb3mxXoI2iTVJBVmRqfvDKQAgFrULnCepEskneW3PpS038zer6IZ"
			.. "2AbUEyBgI/AscIST2xHgT8D3A039/wX8ZcDzJaCbfuXtBeCygRZCAH8D8KEDa/hVVFzpebKIGwZSCB7lBawDjjmgqaDh"
			.. "JITUigA8vnsMuCb2OQjgzf19BNgfAJOBTlrO40GR0ez3vmo+SwyM6d+VaTOC/xVwHbDCr+v8Xi6ERHvXQLhC0hCwFHjX"
			.. "gTTD3yng5hb0N/s7zYz2XWBpHGMQAh8hwidz/qk/HwLq7i7mv4f82d0ZTeqjKwGxW4Hl6iQTv+qSDkna5sGsMLOmmeFX"
			.. "U1Lhz7ZK+rfTJHpJWtMNRrslgFXhd1rNvWZmh6vW/H4Pf+dvGW3eZ98KIGlrUcmzo+6/rXzY/J2jJc8WZ2P0pQASuImS"
			.. "e+f7Boc2BHh+yV7lo27sX7rlAgcyASDpCuBSMyMFvDyAuoAulXSF01hFn30/C6zJVnspkj8dpso0E8QZwIBnMpq0Sryq"
			.. "79cCYVpbALycLXEToN8A55TQLgd2lEyfhfe1IPXf1/kAN+UmcJOk30lqSBoKUb0maVzSbyX9w+9/XdL3JK0M7yjQftfM"
			.. "fp/6HqTN0E7X5KfZFriqxWeJZmygNkOZK5wFvBIANQPQRnZFn0/gX/E+bCA2QhVWsMwzPVVb4aot8XPAsoHTfoUQ6sCP"
			.. "gXFmbv8CtoSZYTDB5zvEEOlvBQ6UpMQOAJviDDFwZj9DTKiH/3dkKTKAHXEm6RX4oV4M4iu8pgvBJA2XvDbsZk8vp7pe"
			.. "+xdm1qjYD7R61hsLCCcztKfY/liUuGW1xbOyU6ehCD6Z6qDFmNkqImDVULwBjEq6w5emrSRaSNptZr+Mnc1HcHW+b5G0"
			.. "YQaXNl96bzOzw9N8h1Xb6cAeZtfunM1cHdYFT5TMAk902Neds+R5j2M1wGqSaq7B9ZLWSZpyN2h1TbkVbAJGzKzo5Zzt"
			.. "2iuAEUmbnJd2+V4nab1jrsUguCQkMKMWBi4mZK1ekpxZUjYNTvoLVtJBfi1w2kfMbMKPsulh0MPHnJD0iPOyoILXPA6Y"
			.. "Yz1pGpysGG+XpMP+LhVBsJiHyF/42PcAB7MgaJ5LWOb38zZZFky+CRwPO7O0Y1vfhc3RKQfBNsf7Vgme48A30lhx0fNB"
			.. "ls1NWl3ta/NhP6BMV9/k5py/yNuw87c6w5Kyy4cSaXSBCUlvSTpHJ57IXO4pLvVryUq+EAKazvPl6VbIMr8VFV3zgFJ3"
			.. "cHsDQTLFtcAi77Dvt6ceF5rAIklrQ7BPCt3r8aNuZif520tZtETSxZKuDPuEfm+pjmC1pIuC5i3DeMI0mKTzoqRj4X7K"
			.. "0N7UxqlO3xiB83qj814ErMcc4zTmWpxSJL0t6c/+MKanN/qqi352A+cN53VjAF44ppclvROn7mjSaTGzM5iMOfEFkn6Q"
			.. "lo/9bP7O4w+d5yLDsjPHEMEk837Sp0QL5oOkzcAZLuFaH2q/5rwtlbQ5W7SZT31PZVi/EECIjIclbQ9BMJnQ1yRtcdPp"
			.. "RzdIZr1F0leDC6cg+GvfBtcrp/NUiQWs9OqtWMPXBCZP5ZCyWyvB7FB2MtQWpesIcEGqYKvMCbpkamY2Lunh4AZJ44sl"
			.. "/cJdoegHV0glN87To/qikCLy/pCZHXRsRTsp7BqwBHi9othpLFrMfFlA1CgwVlFctc+xtM9r6HRDOMfLCxi3BiHMS0Yo"
			.. "9Le1pCAznTdu6Mi1gl/dX1HqOi2EdmPCXAkgO2TJwUde7+s0XkVXGAL+2EIIj7v/paoP65YAnKeUyD3Dx64C/6zz03mJ"
			.. "bShnGQX+WjJY+v0XYG2gKxVEpwKIwP3/tcCrM/AzOifH6oHplSEollnCceBe4Mxsn14PgmxbAKGCNJr7CHAP8HELzb8O"
			.. "rJzT5EqIB6uC5KdKiqAA3gB+BJxdErSGHdRYiQDGQuKlntGeDdzhfVNSRJXAvwqs6tjv2xTCKPCHMHizosBhHPg5cC2w"
			.. "OOvrsRIBPJa9s9Bpfwa8V1Fg0Qy/n/GDne5VkmUFD/e2YKqRHUb8E9gObAau9+qPXADP+bPNXjq/L+ujUaF1nJf6XOcU"
			.. "WwZG//1t4O+zEEQnrdHCyvYC3wkxozd7lFjwAHwJ+Anwn4zpRraPaLSoD8rrhKay9XwjA/5f/yDj9GCRvd+gZRH6y8AD"
			.. "wMESDZZ9LFUGPgecW9D7wIPAV2azAOuZNfj/y4HbgF3A/2bQdjMLZGXtKLAbuD2rH5oTrdscB8gTiiaACyVdI+lafV4E"
			.. "faGkMyUtrOjmE09Zvy3pNU9g7jGzNzONz9l3xtalIFn6/a8vklZIOlfSaZJGwpnEpGdtDkn6KNJ285ti67J7TH8l3kEV"
			.. "Rz1kebt2INPrr8eV5egty9FNp957ddr8GUc0C2WchHfrAAAAAElFTkSuQmCC",
		["lucide-bell"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAGUklEQVR42u1bXYhVVRT+1r13Gn/KGU3TJFHQrNRQMUwI"
			.. "xLTesp60JymRnhKhJ1+CCMG3pHyrXgIfFZGSJpJA0Re1gtKQrLSodGpsbGRMc+45Xw+uBcvtvuP9mbPvnaENm3PuOfue"
			.. "/a2111p7rbX3FiQsJEVvResdr7VCRIiJVEiWSJYbaF8mWUqBTQomvAwg9yNKchaABQBmArhfH18HMADgZxEZCCSmJCLZ"
			.. "uGKAjh6NcJKrALwA4FkASwA8CCAc4RzAXwDOATgG4GMR+dIxQkQkHw/iXnb3G0l+TrLKu0tOMtOaR95XSR4h+VLs2x1N"
			.. "PMmlJA9HCKoqsXmEAVarEYYdJrnUSVfHES4GjORWklcVeOaIyQMmxCQiZFJVv0H95lZnVKWTiLeRfysY8di9lWGSA1qH"
			.. "a6hA7P5tN1NIJxG/24HN3Kjm7v4oyZ0k15NcSHK21oX6bKe2YeT/Xpp2dwQTHPE7HPEesJX9JNc08N01JA+4/2eBmpDk"
			.. "6201jE7nnyE5ElhzA/wnyc2BxFTM0dHfYo6SvhPXfrN+I2RCRvJfY2pyw+hATyX5TQDQRugHksua8ey0vZ9Rfgz6sOvX"
			.. "JCcnN4oO3BsB0QbsV5KLtU2lhX4qen2M5G81GL0jqSo4se0l+YsTSS+a61olPsKEDSRvBX3lJC+Q7DFcKRhggF4NRsKu"
			.. "74wV8ZE+360hca+MdZ/1GL8+Z5VzZ/TmeMdoDKNJIfmw+g0M+v40iTE0ESM5l+RgZGp6ryh9dHZnb2TKHSQ5N8g51FUa"
			.. "5Zi1XwFguiUw9DkBHCxSD/XbBwMsVCzLm6GpWZF5Qq+ZAhAAlwCc0RC4iLDV8gpntC/RvrMAE1Iw4BGXTzApuCgigySl"
			.. "iJSWiFAlYBDAxUhOY14KBhhhMyPvribIMhlzBwM8HhNTSEB35NmNhM7ojToxFcaAmJXPEjIgqxNTYQyYFHl2M4UKBH3d"
			.. "C1NSBgwnlIDhtqiAy8pOiYz2UEIGXItIxdRCjaDzAqcCmBGZGa4lZMBQhNgZJKe46bIwFXgAQG9kBC4nZMDliAT2AJhW"
			.. "pApYZ7McA8R9oz8hA/5w+A3XdMXWkCFuhgHzANzn3F1Rq3ypGR1s0hH7Xfs0TLlimpeCAcscGAN0RUGlZMCVCI5lRTLA"
			.. "OlkeeXdBRIbMZy/QD7bl8yEAFyJNljc6CHUxQAOcjGQ3gJWOy6YG3xaVB6iVF7A+FYON+EqS3YpVxlICxIWciyIG8DTS"
			.. "l9MRQ7gIwOONqEGpQUlZD6DL+eIlNUYnE+h/qIonte+Siw+6ADzXopcbVwGtx4OVXpI85ZKWkkAFzCGraN8hnuONZIhL"
			.. "dXTo02BP6wh4Xe8TkSrJcoq9PerplUWkCqAviAapGFcE2FtSAUtCbFMRy91/RwAcQvvKIcVQcgaxC8A2xSytipuloxfo"
			.. "+nwepKOPtWuF1lamFUMe7Cu4qphbS8+7VPT7NRYktqSa/kbBtqXGktkH9WCTUTqoqG6vA3DETTfU+58ArMLtHV6pZgDU"
			.. "CIO/ArDQ+QSWmX5eRI4aLQ2Jvl4fInk+sjKbkdyEDikkNwUbM+x6nuTs0QxipYbXl5PsBXAAwKM6x5bd6PcD6Na1f2nD"
			.. "6HspoAZCAwDmOIyZYt9P8kUR+TuWspfYHKth5ScAVjviQ2dE0PnFsJ8CsFGZdEe8EopFSV9uV+JHEM+2WhzQSTVWykrD"
			.. "agDblbbSaCpgnFkMoNom49aqixwrVVWHu9pValjWPgAv12mFO7106fWzGO5K4PJZGLkPwHwAW9Fkvr2Dyk0AHwHYZ2F9"
			.. "3aNIcprOs+N1/74AuC4ijWesO35j8hjRci8JkAJGhGPQpqlUWtsMmR18cI/yEFQ9bf4vBQYUhY28JjB6AOwA8CSALwB8"
			.. "GIi63b8GYANub4PZKyJDRe04SRmzT9KTH77sibTdE7Q5ov+V8Uq8xetrlaARrRav7yI5X+suF8tbO5JcO25npAgDqsE5"
			.. "AJK8ppXBKZLqRGCAOBU44aTgXidCrM0JU4HxrAaWWFlCst8RGB6Uss3Pt7RNP8kloyUyxiMTVpE8GzkoFR6gOkvyqQlB"
			.. "fMQe9JB8k+S54EhNRvJ7PXTVk1LvJaUk2B4jkpNxeyl7rs7/lwF8JyL/hG0nVPGnzGpJSmqDJ+1iBO48Qk+4s8Ypy3+H"
			.. "iMDNZY+mIQAAAABJRU5ErkJggg==",
		["lucide-bomb"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAIaklEQVR42tWbXYxVVxXH//vOncJQoThAIDKOYkNCCpWP"
			.. "oLZNLH6AiU2MrRWf7EMfNMiTJn6koeKDD9WkiVZansSv+NgEtJr4otGQWhpopWgtLU1TMFIgDB+VDkzm3vPzgbXrynbv"
			.. "O3dm7p175yQn59xz9tl7r7XX+q+111o3aB4eQJBUSx5XIQQK7WvWnhBCU/P1AGpGTNvvM7+D/x3mEfEDcfWAZZLukLTS"
			.. "Xp+X9M8Qwphv666jku6SdCaEcGTeiXtcNWAT8DPgLP9/nAUOAJsjE+x6P3De2lTAD3OS0M/E1+z+28A7CdFNO/3xDvCI"
			.. "ffMAMGHPJ12bj+bUY05WMj3bJH6fm/ykrWTubLh2zwBXHaNw77/kpaRrKwcM2BnaALd6bJsQvz8hPLfy/neVvKsSJlwB"
			.. "PtAVCYhEt3i3BFgGrACGgUUtzJyAp9zKpYQAjAGXEkaQ+SZeJ4D7PfGhUwhtNrZyBKyTtFXSJrtfJWlY0pCN25R0TdJF"
			.. "Sf+S9A9JxyUdtWdPSNotqSGpbkM1JQ1IOiXpUUmH7fm9kr4vaa1r8+707Lwk6WshhKe9RemoXQbWA98FngduMLPjHHAs"
			.. "s6Lx/iVgJDOXEXuXAl7U+99bu/qsLYDp6ID7/UngaWA8g9KTNolmi7OR6HiJ+GNOf+sOL+qOCScyTIjfPzJr3U9WfBNw"
			.. "MCE6Els5QGokZ+lZVQCxyhD9wzbuYEENBawB/p6sfuzjOrBxxhbADVI3Ub/mBmhkiJ7uUdnKNTPPG8DLwOdSBykzv9XA"
			.. "8YIJ/OWMQBCohxAaJoIHJH06AaZ4X3P9NiW9KullA65zBkYNA8PlkkYMJDdIWu2GbFo/OXH9gaRHzc2tRfBN3OARSX80"
			.. "YMTN6YKk9SGEsbaxwHH2buB0wS57/X0O+CawEVjY5hjvBXYATwBnCubMj3MIWFrY8Aza9YvJd/HbbW2rgSN+uzkRJOLt"
			.. "738H7Cj5By3OVJSXAbuBk5lxKgdwh4HlGWyK4LjKfIXUQWrPE3TE3wu8nZlIvH8VeCBVGSM8TMeyJNZlMbDXYU0jcYkB"
			.. "ngWWeCZ0hAGus3VuN9VMUBXgp8Bwzjx20MxuBf7Wggm/8dI0axVwvvxi4MWCSamAr6fS0oU9RZTCpc7k5pjwWKL/IyaZ"
			.. "VcKAcxZPKG+J3aD7k0Eq57w8HNt2e1vp5lMDfpWZU2TIfdbu/S3M4C9aOkNusM9kUDh2sqvkkHQ5HBZx4lAyn0jkKwV1"
			.. "iQvnHaFaK9Efcn51ysHHO+ZTz9ALBW5zLm/qNF3L4FWUlu+0u/pfTYhuOPs+2M4efw7UYYtFf1IfJGVKJP6pdoAvAItM"
			.. "lLx727SNzuauRlKmz4S9GVCsWhBfawf4dhZEf18/EJ+xUqcyGyjPiP1TEp9EYX6brH4MI63xoap+CJPbdVdh+1xNh/gI"
			.. "LqPO3fXgcWDOo6jtB1mXur2Djw0eS4OruaOWJEi2SbpNUtxdDdhO6tfGwb6JpVsarBZCuCLpYEyPuTmOAKtcWKwlA+Ri"
			.. "az6OFiS9LumIDVj1aZ7wGbdgcf4rJW2NjCoyAAgxjSRpo5OISOyzIYTrts+mz+iPCdEXJJ21eWOxBEnaPFUK0HNmWNIa"
			.. "90H86Gi/5hFDCNgCXraospLgx3qnGkUGvKszkpZmmHNyqk56fMR5vpJJ+o4ag9piwHKLv+M6uSHprXmSR/135tlyC70V"
			.. "d35eBRZlEHNc0pV5woCLmWfvkbSwHfGRpAVJNiWKfXMqU9Inx3gGqwZaWYCUAY2MDvUl+BWOwcxC0S6ASNL1DMFDkm6d"
			.. "J4wYzjy7LmmiXQZcSUxIxIWVfU54nO+qzLtLTjWKDMCh6DXvZFjnH+pzCYgmbm1G9N8yJy+UnDjPgPPOlHi3d3O/Ln20"
			.. "8ZZ82eAWisSHKbvC5k3VQggTiTcVP7rHdlNVH4v/Okm3u2dx7sfbdYXj9blM51tsgL7aDidz3GFWoOnoueHc+GoqBsQG"
			.. "fzZz6JOdCyR9wXSo33Cgsk3czkT8kXRC0uvmAdJucGEQOJrE/wFeA26dqrKrRxGh7UlILIbw9k4rhOc6/FYh5r6rX2KC"
			.. "yXz/kOQvKgvg3jEttXVhsdWWUKyStNJpq+yq9VoKHPGfLwRwD84Is1zHPy7kBWJ4ud5D4msuFvhawoCotttmJK2u81Gr"
			.. "v6uStFgFPNhLJriCqJ8XVv/QrCxWCyyIzBhzCZJ6j4j/RiH3Nw5smC0DYtJhIXCkAIhvAmvniglJKdzDmXKZGL7f0xGg"
			.. "doB4p5WnNRM9A3gD2BIH7BYwJoUSu91cUuL/ZGa8MyDtVOHLLdLkY8BOL6KdYoSvOwYWAI9nqlPiPM7YnyI66606sdtT"
			.. "qAyLx5PACs+8mUykUCf0MasDSsU+En8ZuKtrrrpbhceSStB0Nd40EV2Sfh8Z4qxMcL8HYql88t3twE9czXGuLOZtYHtX"
			.. "HbSkdn9PoTzO358CvhfLWqc51iLgU/bXl6uF/iddUfXHZwvEbZewSYp774ck7dPNHGLcOMVMEm4jNambGZu/SnpR0hsW"
			.. "cxi3tnXr43222/yIpHuSwIavPPX3xyQ9FEI4GStY59oF3WhFihSwoVQn/B/gInDBHK0bhXrhRov+ngQW92xf4phwizlL"
			.. "51tUijcKxc85gicz3/rvXgA+m5rqnvnj7v6DwI9cRaZnRsqQKlO3l1aYp8w6AXwFuMW7630Rj0vM1ahJxPMtVKBK/ihR"
			.. "FdpdtlK4ncBQzinqdEhpttIQ/H9wbK/wCUl3S7rTgG5xYbxJSVcNJE9I+oukwyGE0wnhVTfS86HDahHSPyNZxHaF/pd9"
			.. "HjILMGEW4YJu5vbHkrr/iPhVN+sSQjdUw0Vmq1ap6RZ+P9P5rq8Y0IIhpbFiEFO9qED5L6usL5a9VVEnAAAAAElFTkSu"
			.. "QmCC",
		["lucide-box"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAGT0lEQVR42u2bW4hWVRTH1/q+UcgyyMwgqPHSQ3npqbGR"
			.. "ICLErB4LJamnyoqehC4SdJEKAqN6ySx6U5wZ7NVbQRCVl140G1MRb1iRFTWTYmjzfb9e1q7tbp9z9pn5bjPNhsOcM+fb"
			.. "Z6/132utvfZaa6u0oQEqIpXg33VVRSZyAxSo5ryvGjgta9rKGVfVmj1fISKLROQG+8mPIjKoqhccEBNGIvwZB64FXgEO"
			.. "A3X+bXXgKPAyMDPWdzwyXgEqdj8FeBI4zeWtZpffzgDPAFPD74xLPQeWAV95DI4Y0/Xgqtk71/YC97XTPoyV8YXAQIRx"
			.. "J/Ijwbt6xrutwG0dDUTA+CzgTeCcx1AW48N2xYCoeffngPXArI6yD4GeV03PTwYMxe5/BtYC3Xa9AJxN6HcKeAroaqt9"
			.. "iIj7cmBPzkw6CfgL+ACYHfnmTcAG4GKkXyg5XwP3t1wtIozPB/oT9XwnsCQgumKX/807gG05YIb2YVFLgAiIvM70/HyC"
			.. "nn8LrAgZz1Anf4wHgW8S7MMFsw/XN8U+RNbz1Yl6/qvp+XRPeiqJ46ndXwk8ZzajaLzTwNMN9R/8DwD3ArsTZuQSsBHo"
			.. "HsuMBNJwI/CeZx/yJG5vaB/GxDwwG+hL1PNdET3XBtqcXmB7on0YAOaEE1mW+cXmmsbc1iI91yYa34eAgxm0+HR+Dywu"
			.. "BYLTQWAO8IO3fMXaWeB54KqU7W6D7FFoH37KoO2SB8KcVBvkz/7HEead3/478C4wrx2eWSANc4G3gd88Gglo35okBR7z"
			.. "iwzBWvBB93wAuNnr19VK/9xms8t7ngfs92gkMJaXgIWFIHgu5pqIboXtT+Ctpq2/6fuO9UZLOPuhfVjj85j7cXNXs8Q/"
			.. "HOiU7QGqzfTPM/YdpwL6Qjp9HjYWTpI3QH+OBGQtgXua4Z9HVoBUfySUgP6YClRKxArPeX1qdl8Vkbo994rINlt/F6hq"
			.. "TVUZLRCOcVVFVWvArcAWEdkpIktszLrRIPZcMdrPp8Y/U0TVMbtDRJaLyEEbVO2dekAgIitEZJ/tFWb6QJTRc4/xGcAb"
			.. "IrJPRB62MeoZNAyKyAMisj2gvbQDNOCJjxOhAXs3HXg2cf9+EngCmJJiHyJ6/hhwImGcXyymcHUC/ZVRAxDxzzd4Dkfe"
			.. "/v1LYGmWfYjo+T3A5wnxhZHYvqNpAHgDhPv3VP98CzA/INb/1i3ApjHsO6pNlYDgNxrsFlcCgwnWeQh4DZjh9b0GWGce"
			.. "ZshsyPh3wKoM97jSMgAyCJhmupiyfz8OPAKsAo4l6vmLefuOtgCQ459/6PXNsw9Fel4DPkrZd4yG/oZ5bLZkubX7hKqu"
			.. "FpG7RORTGyfmP9SDZc1fzysi8pmI3K2qj6vqcWc8XY6xEa2hLqu3dlcMiN2qukxEVonIEW/txmPSpcrx1vMjIvKoiCxV"
			.. "1S9cHNH5FI2kuSkxdVWtOyDsuc88xZdEZMgD4R/ptf8Ni8irItKrqpvNgXKM15tBa1OTCo5ok4ZhVX1dRG4Xkf32E6cG"
			.. "IiIHRKRHVdep6rAn7vVm0tiSrIpnH6ao6nEROeRJgZv9QVU9ZpFnbYa4tw0AZx9ExKnF1MhPptq7WisLI1qeVzORjjFI"
			.. "s8W9IwDotDYJwCQAkwBMAhDdV0T+V7ddn3YwP2o0ksjTfwBwzA1FOs2z9bneifV7QXHl3AjjQ7HgaBYAR71nt3PrAdZ6"
			.. "G55qJ9TveRsvF3xdKyI9QeA05KkwHrAwkhpzf3cAvaOJ/2fkHXLj9iXyBX5orh6kxi4mpcYCIvsi2SE/GHlZsVOKWjQK"
			.. "gIDxbuD9IPgSZoX6ksH10uPdllr2U81hmKpUenysACSkx0cy0uPdyenxgNCsAomUQihtFACJBRKxcNoZoKeMasWI7W5U"
			.. "iUxZAMZYItPvVHTUxrpkkVStqEiqDAANLJKqNGKZaVSZXFcCAF0dUyaXY3nLFkquDNQiJfXWGYWSBcaobKnsndZvUwSA"
			.. "zZ6ed16pbAEQZYql3wE+ibzbZSU3KcnW9hRLF9iHMuXyRa2zy+UL7IM7MPFHgn0oSo919oGJArVYkHNkJq+NvyMzBUDk"
			.. "HZoK6/nG76GpBP/h/3FsrsA+zLTDkYcDxmvtOjjZrqOz00RkgRe5OSEihybk0dk8+xCTlgl5eDpLIsKgaztm/G/iW/al"
			.. "9nuQuQAAAABJRU5ErkJggg==",
		["lucide-clock"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAIV0lEQVR42tVbS4wVVRA91W9gBvkIIwgkfGXhPzGKDoIL"
			.. "BfwQ3bhhpe7Ehb+4M0aJQQVcgJGVSlyigHFhBDSi7lRigAliBBUwijqoERQUx2FeHxdTBeXldr/PdL953KQz/aa7761T"
			.. "t6pu3aq6ghY1kqK3olf0Nb0gImwFXVIy6MTGEJFqg99W7FZE0guGATrTCYA0nEWS3QCmA5gKYCyALn3UD+BvAMcA/ALg"
			.. "hAed12fbMMBm2880yXkAFul1DYDLAHQDGJ3Rzb8A/gTwHYB9AD4B8KmIHAoko1SpaHjGnbiC5KUkHyT5AclTzG4pyape"
			.. "ac57p0h+SPIhklM9I5xdGTHwHvgcki+S/CkAMOiuNLg8A/zlv/HtZx1jboyGEZl1kuNIPkPy1whoD9T/L08q7L1qhCHW"
			.. "fiP5LMnxLZcGPxDJu0juD4AbwGpkBq0NkDyhQH7T+4GMd40ZnkHWviS5LEZbKUaQZCIiKckOAM8BeFIfDQKoaH+pruVe"
			.. "NL8G8DmA3QAOqrU/DuCMPh+lxnEagCsAXAdgAYArXR9V7T/R/qsAOvTZGgArRWTQaCxN30lOIbk9MGSx2fmB5HqSC0l2"
			.. "NTFeJ8lFJNeR/D5Hyux+O8kppdgFB342yb064JmAEGuHSD5K8pJQekh2qL4mGVfF3gn9B5KPaN8MxkyVFiptswtlgq7v"
			.. "IDmT5AEH3s8ISf5D8nmSE4OlKmqgHOCKjREztMFKM5HkKh2LgcQZTQdIzvS0D9vgqdj3RgYddJxf4L7ryDNIGQyRGqtO"
			.. "h/vdQ3JPDj29JCc3axj9oAnJUSTfz5n5N9xy1FFrQMfUHpKv6dVTD7GeESTHk9yUIwnvKT1JU0xwer82B/zLjTgkTp1u"
			.. "JvmX6+8vkjfXK7aBWrycw4Q1TdkDR+gdbj1Pg4E2OF1OGmTqRu2jXy+S3NgIsX7cCBNS5z/c3pA9cKI/wRm9ajDAZkeE"
			.. "NMHYLYGHl5Lc0qjhMlr1fnNAY9UZxfFZtMYGM0fiCXVKqrYVVedmH4AV1lmT29M0cMLMgWrMi9OxlZYVAL5QGlOluaoY"
			.. "nlBMST1iJSRnkTwe2bicJnlDs+tsxmydJ1XDsFfzlcZwg/W7LuMS9p+cz1QhgIcBTHIzZdxbJyJ7SFYajfCUGtYSqSpN"
			.. "uwGsdxJrtHcDeFixSa3ZmUKyL7JdPax2IWnWwShLArxRVBoPR+jvc75BEpMA48y9uimhey4A1ovISZWSFG3WlCZRGl9y"
			.. "eGzzNE2x/W8T6BmQqjFZ7qKzxoSjADbp87YDH8GwSWlOAizLQwyJ2+YSwFwAPW7baS9uFZE/nI1oy2Y6LiInALzlVhyL"
			.. "Ti8AMFdEaGqQBCJxC4BxDrgx4W3lnKD9myitbzvwxohxivEs5tDgLAoSFALgWwC9yt30AmCAhc73Ku3iEy4O49AMkxRd"
			.. "RhIA10Yck89EpF+XGbb99A+Jd0VE+gHsijhe16rKV0mKl4CJGrcP01e9rcgilZTw6Y3gmatYz+q4PZjuHzj1OOjUomzd"
			.. "LSqUxYB2P9GTFCsAiGfAVACd7mPRoOWxFjFgQL3LIhhhtPYpBnH/71SsZxlgbWyko781elt4jDUQVwK4keRSEamafhbA"
			.. "iOOKIWwXxRyhrmAFgHJvoAQJSFx/JoWXA9hJchvJxSLCYTDC+h7QkH2IqytvO9wK43RS7wcjRN8N4COSO1QijBFJGWkw"
			.. "z4B/IhZzFM5lcqVA0X9dx+t0SQ5xCRACWBZIRGoS0QCjR7vkicfVH2PA6UhHY3UrWdiGRf2OXQCWANihRFUceMswGSNM"
			.. "It4leVuDvkh3hm07HduiXu3ic6mLAd5RaKIh2I6SvE3BMSPDFCZUX4wFNjICJHdG8PSTvOosHS5M3U3yWISIxyzkXegy"
			.. "EMToSC5Wca+HETflxQ5c6PzxyLd9WqmC0BP8A8CRiMW8vgw/QHWaljkSkY9F5B4ASzNUI3FGc1YNu5RGaDf6jyjWqMi8"
			.. "GklJH7TkZpk5+IhE3BqohrUTmqOUvAwTyS6SX0dS9a+cp9KOAQ8EWVcLKy0syDGpK8AZMGIJyXdI/qIpuDtriH9FaV0Y"
			.. "wUGS98cYYIbwMlfX43Vw3XDidQUx4lKn21JH3HFdRP9PWXnNeVhMpEjudODtw6OamZVWFyZFGJFn/Q3DRKWZAZadIQbf"
			.. "mYXFtjqnweICMwDcp89b6j3q3oBGeI2ArGG4X2lOAyxbMzE40Zms1ViFh8VLlhQLi19M8ki9YfGs1WBtkGezv88X7RQV"
			.. "qSr694UM2tfWpN2lxmZqOimWGpvfbkxw4G/MSY3NqOVBhp2tzMi27lNVkHZQBTdpE5S2WDb7mbonzaXHx+ekx7fEnJcR"
			.. "AC9Byj02YV/lpcdrraW3F1kgUYbR0/sNhRVIRFRhTU6JzIbw/VbqfAZ4T+vqpmlzqtChBUdZTHiT5ATbhZW8X/BFUhN0"
			.. "7CzwO4ZVJBVsLCYXWSY3HOD6e0GNMrm9SvPwPdcGCiX7dQ2eFLixTVVy5xRKPucCN+UWSkbswSzH+bxS2cfqLJUVp2p5"
			.. "pbKXaPltrVLZPSRnlWKTHBMm11ksfZTkS1rwPKaJ8axYer0WXtcqlt7mXN26wTdbLl8BsArAU0HEJqtc/hsMJSr3arqq"
			.. "D/Fy+ek4Vy7fg/rL5VdjqFy+Wlq5fGgYXdDxixE8MLHfDky0dKseHJkZS/Lpgo/MnKnjyMxKkuNiMYOWb0L0frbuIn9s"
			.. "waGpOSPhgNWUBhe6smNzJws6NrezrGNzrTg4uRDnDk7Ow1B+vjOjm381ZB0enDwczHhhBydbfXTWihOmYShFPcblJU9j"
			.. "qBbhGIaOzrKePtuOATGpsNhek/blwjo8Xcfy2VbH5/8DVR2uITLPuAIAAAAASUVORK5CYII=",
		["lucide-crosshair"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHiUlEQVR42tWbXaxcVRXH/3tm7C3a1ttyK5BAC0VfVBJC"
			.. "MS0UTcCAGn3jVRJfqg+i0XeoRgotiWDoo03UmGB7SXgTP6iPovDQllKhGmmNIBQ/KNU2t7e2c34+3LVhsd3nzJy5c86d"
			.. "2cnOzL1zzt7rv9baa62919pBLTUg2NdgXe4T94kkhRBog67QMOhOnCOE0K/5bjd+DSEUU8MAk3RHUpFKEdgg6RpJV0n6"
			.. "oKRZ++mspAVJb0n6u6R3POiqMSeGAVHaXtLAjZJ2WP+kpC2SNkhaVTLMRUn/lvQXScckPSfpdyGEVxPNaFQrakvcqauA"
			.. "jwA7gWeBc5S3AuhbL6zn2jngN8DXgKs8I5xdWTHwHvj1wKPAGwmAy64XFWD9b/4d3960OW7I0bAiUgfWAA8C/8iALpyk"
			.. "/f+qtCI+188wJLZ/At8F1rauDX4i4PPA8QR4BNjPSHCUFpnhGRTbH4Av5Ghr0q0J6AF7HCGXBgD/I/BT4FvAncCvE03B"
			.. "/nenPfMj4JUBjLjkfnsE6HkaG1vvwEbgmcSQ5aTzGvA4cDuwOhnryQwDnkyemQF2AI8Bf63Qsvj9GWBjI3bBgd8MHCmR"
			.. "emyvAt8Arky1B1hl63U+w4B5+21VCgDYANxvY5PM6bXhCLB5rExwan8dcMKB9xIBuADsBmYTV/WugXJjHcww4GDyTIjv"
			.. "u/Fmge/ZXCQaF2k6AVw3luXgCN8IHM1Metlxfrt7r5czSHUYkPE6Pff3NuBwBT1HgbllGUabtAN8APhVheR/5txRr2rC"
			.. "URmQYwSwNrElqSb80ujpjMQEt+73VoB/ok5A4hhwIMOAA8OqbbIsnqhgwp6R7IEj9B7n1opkon3OuHVqjjufBDgFMF9n"
			.. "3fp5M0wonNu8u5Y9cKq/zhm9fjLBQUdEGEGr9ts4i9YB9teVVqQ1s6w8zSdsuQxHqyPyOyUDvmjMCXWtrCP2NuC8U9nz"
			.. "wG2jWO4IzGg6ViKwXUMx1w22CTiTbFD6wAKwdTl+1nmWbcAPrW9bjsV2QrvVaOwntL9tbrxaaG6gRxMOxs+HxhFklLjI"
			.. "sMwxI+27S2jfW0m7U8+NwOnMfv2kqVlnHPG2jRMDpXGNF23XyQz9p11s0Kni4FeTdRQ/v75i++/6WnB/CYadpRhsfQQ7"
			.. "fSkS1/eahaFhxU9hBnuFAKw3mkmwHMpicOq/xR1j+d3d9xvdajazZX8ss3s8B2zxz3WSw9E7JK2RFA8cO/b9aeNa0OS3"
			.. "KOGnjfaIsTBsd3jMqUR3JAmKIOnPko7acXQxBQyIR+dHjPbgEy4O45KEgRBC6JtK3OS4E8E+H0JYBLptZWuWJf4QMFoX"
			.. "JT3vpB+19yagY5hDz707a+f2afrqRbOaXYCS3ELr5/Qu65SjqWukHsvgucGwnpGknhvkGpep8cvjsCU7+oMscFsaYnNV"
			.. "Mfy/9tzhBIskrTesZySFnuPM1ZJm3NqP7QHgX8YsDxAb+Kykn4QQft8GE+Ictnf4igmtSGgOki5LmvNaan3GUnMvSwo+"
			.. "ePiSc39124KL57sNgu+6fcTCCHRGbF+M43USG6CMpe8P6BclXSFpZ4smYKfNeXEI+t7nIRKsmvjApunmGXC2hCndAX1G"
			.. "0gVJ+1uke7/NOTMEfTm8Eau8G1womexZScMYwRdiTNGgj+/bHC8Anx3SCN6TGepCLnb+hDue8hncT4+6x2/SEwz53Gcy"
			.. "eBaBj0fsHSfV0141nMHY6jI2nUzvWmTVWpRobvDduTM9Zpe2Zgz7O1qqRJEkeokNOGU+0sfON5vqaWKqMpaYUFRIvm80"
			.. "35zZ25zygu642LmQdDxZ35K0HVgd198UbIfj3ma1pO3O+EWBHg8hFHFvk1r855LYGUkfk3SLK1SaeM9mtN4i6aNO8iHB"
			.. "+D63ELnzW0nnkz10R9K9tsaZAgZgtN7rzjMi1vOGUf+HxR0nHcocib0+ZUdis0bzwCMxr9LRkj/lVCaeC1wr6cv2+yQv"
			.. "g4jhPqO5SLA8VYrBxQNzVo01rcfiHwZO1T4WT3Zbe0uSC7vHseNrODHy8EiJEcfFYGmkt0tSY7cuhwkNp8Y+VZEau3ao"
			.. "fKYbbFdJcvTYFCZHHxxaaC49vrYiPT7vJx9BUk2kx+dLBPZKrfR4Iqm7p6RAYt/YCiQy0tpTUSKzL31+SAaMs0RmX0WJ"
			.. "zCMj2yu3FHpWcFTGhAPAOnunzSKpdQkjU/C/WFaRVGKx5yasTG77gDK5I0bz8iPXGoWSi+aD13tVbaBQ8iFnOJstlMzY"
			.. "g02O81Wlst8cc6nslVZ+O6hU9jCwqZHjeceEuSGLpV8HfmAFz1ckY9Upln7c5fqriqV/7kLdZnITTj27LuQc5p7An6xc"
			.. "/tvAXRXl8nfZMz+uWS7/sBNQs5u15MLE54CXVvDCxPF4YaLVrXpyZeZDwANjvjJzaYgrM7uANU4j2z+nSCz0ZttF/q2F"
			.. "S1PX1wnAWtMG+9tfm/tPjWtzVFybO9TUtbk2Lk7ervcuTt6opfz8TMkwF+3IOr04eTKR+NgKMtq+OhuLE67We1dn0dJt"
			.. "0Xh19i0tXZ1lmDEnjgE5rYh5vRHty3Rdnh7CfU7U9fn/AdUzKIMghm/OAAAAAElFTkSuQmCC",
		["lucide-eye"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAGX0lEQVR42u2aSYyUVRDH/68ZViOLRpmBhEWMS8KqEYXE"
			.. "6AkR5KARjyreOLCJB02MmsBxOCAQcUk8AHpS0MSgCTdxS/QwOIBAIrKERSMSdhj6+3mgHnk8v61nuluWruTLfPP1W6rq"
			.. "1faqSmpBC1rQgha0oAW3KrhmbgY42zNrXyThnOOmYABQ8Xs456o1zu3nX51zyQ3DADvliqQkPkngTkntku6SdJukQfbT"
			.. "BUlnJf0l6Zhz7u+ya143DPBIhicNjJP0uKQZkqZKGi9phKSBGctclHRC0kFJXZK2S/rOOfd7JBlJM9WkkPBAXAWMABYA"
			.. "W4HTpEMCVKMnyRh7Gvja1hwRMsKY/r8SXwne24G3gQMRAVWgJyI0iZiQ9s3PCeEA8A7QkYZDs4nvZ3/bgCXAwQDRy/aE"
			.. "RPlvVbIhHufn+28eDgPLgP6RwWyayDt7nwF8HxFeDcS8J0O0LwEngOP2nLBvaapyOVijGjHiB2BmjFfDjCBQ8S4JeE3S"
			.. "CrPkVbPSznx5Iik8lb2SfpT0i6Tdkv6U9I+kHvu9vxnHuyU9KOlhSdMlPRCskbXHRUlvOuc6Yxwbou/AUGBTdOpp70eB"
			.. "NcATwJBe7DfY5r4LHIn2SFL22wQMbYhdCPR9FLDdNuyJRNO/HwHeANrjNYKnkvFcHRPNbQdeDxiRpKgahtuoutqFgPix"
			.. "wI6A+PjUE2BtSHhAkAslKYURV/+P3WvkYttNIqopEuBx2gGMrQsTArEfDXTnEL8XeCqY1xYbJE9smT3jcSmxxixgXw4T"
			.. "dgKjy6iDK4jsJGm4pG8kPSLpsqS2yAhtlbTAOXc8K0oD+vkIERhv0eFkSSNtyHFJOyR965zbH89JizaBkZI+lvR0ZCA9"
			.. "jj9JmiXptN1FqNXVebH8IufkPwhUpF+By5wEbABO5sQBJ82YTc5zbeGehkOWJHyepoa16P3KFOL9++oAyUqBCr0KnE0J"
			.. "lOLHw1lgeZ4Im6p45q7OwXNlTfYgIH5eEIjEJ78+RiJnnVURUklG1BdbdIBVeciHzAfWZ7jlKjCvFBM8QWZtDweIhgtv"
			.. "9hvnEO+RWlrgMtMuSDEjlhVIggu8yZcRrtUgdG7Pk9b41DZmLPQrMKxINAOdPxdcbojuATuNmZvtnWiMn3cOmFhS1YYb"
			.. "jmkHtyFXCgLi50ai70/mNDC1SJQCZD5NiRMA9gPPA4OCOYPs2/5orJ/7SZFLC/CfarhWo3USYG7qOoEYDQa6Mji4yPv4"
			.. "EsSPMyTC22BiBE7I8vnAPTYmiW6Dpyy5UsSENvu7KEOCu4zGa71LwL2F0UT/d1sQsbkSp/BSijgDPGu/D4iiQwcMsPfn"
			.. "Mua+WEL6XBBhbsugZeE16wSuZDCwJ4X754EpZaKqgAGdgRp5AnYZ4ZUM3+6lcACwO/IUCdBZxpIHUjjFcI+lcF9waXIV"
			.. "i6Ak6QVJ91mUV7FIz0la65zrssis6Jrpo62RQZTpv+1xzl3Kisr8NxvzWzTXBVFjbkTnnEsM1y5J62xuEtB5r0WiklSp"
			.. "pCB/a4E3CE1Qgd0lVWBgM1WgZQRrcIOLm+AGJwB/1MENLi5wg/+VwuD05uQEQtPqFAjNBwZH6a/5RnxfA6FpOYHQnLLR"
			.. "4IYMDnYDw0uGwhMLQuFdwBZ7dtUxFO7uVSicchk6lLHQliZfhpbW4TJ0qNRlqIbr8Hs1XIc7m3Qdfj/nOvxMb3MCK3Ky"
			.. "QbUkRJYBZ2pIiJwpkxAJ3uuXEElJiW3JYcKHDUiJbQQm1ZAS+ygnJfZZUUqsTFJ0mCVFp+ckRV9xzh1rclK03ZKis+ue"
			.. "FO1FWnwfMDuvdF2HtHhb8P/sgrR4d9m0eC32YEyJwsi6Ggsj8VNUGOmwcluSQ3wXMKauJbJelsY66lga67A1j5YojXU0"
			.. "pGQeqMPtQc4wrzh6zCTiyT4WR9cEhOft16viaF/K48slrQzK476RKa08vs/K4z/bXf94Rnl8pJXHH5L0qKT7S5THL1h5"
			.. "fFVDy+MZru2xBjdIUKJBYkZfGiRu5BaZJUGLTNv10iT1VnCju7mbpAra5F4GvrJ7fF/b5E5Zy11D2uQa3Sg51qK+mbrS"
			.. "KDnOjN2gjGUumHE8oGsbJfdHqle3Rslmt8reIalDV1plh0jySZHzks7pSqvsUefcibJrXncMSLERt1azdAnpuK7a5VvQ"
			.. "gha0oAUtaMGtC/8Cz9I2atWilEoAAAAASUVORK5CYII=",
		["lucide-folder"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAD7ElEQVR42u2bv4tcVRTHP+fNTCBL4g8Im1JBtFhCBEWU"
			.. "QAgiYqGWGt0qiJDOMoiCRcBO/wKLYBstbDaCWigEbPyBKbTQwkLWJIgaCMu6M/O+FnPu7vE5u5mZ3Xm+N94Dlzc/3rv3"
			.. "ns8599wz3DOQJcv/WmyvLyUZUKS3M/ZdmplaRUWSSeocYH+d1niAJEsWk3QceAZ4BFgGJlVkC/gF+BL4zMw2Yr+Ntrxf"
			.. "u5LelLSu/csPklaDZ1mT3d4kHZG0FhQYSOr7dZrWlzQM/bzT6OUgqfB22Se8FRQYzgCgrDwrSa83EkKakKSXfaL9YLnh"
			.. "Ptw/PVs6hC1JpxLwRgTBsCYL4CrwOFB6wJMHyp+Br/zzO/IEloDTwD2hj9LHuAacAjYBmVn5n7u+X1ckbQaLJetdkXRs"
			.. "hn5XJP1U8YRBNR54K+bQUt82qfs/H5RPbVPSCf++N8XgPX/mTCUmlOH9uTqX+G4guiEXWKpkfAVwC7jhDw+m2MdLSV0z"
			.. "+0LSu8AFYOjLqvAxL0l6BVgP2eZByRC4AXwDfGpmv1ZznEin69ezwV2Ty970ZIhp92/fUgtJS5K+riyBUvXJdUlvBD3/"
			.. "oUcxYVCbPro6aTPbAF4FbrsHDCqWmnc7DrwNfCTpriqEuW5FZlZK6pjZt8BLwJ9h2Q1qSPPTTtYHngXe88/rAeAQhpIK"
			.. "M1sDzgBrviV2fYLzaoWPY0DPgb8InE2GSUGQGiAkT7gGPCfpMeAp4EHg6EEHfdfrUeC+kIcU/vo1SZc9UNskQXB5liC4"
			.. "R7pdy48hScckfRx0SoH3L0kraT61eED0hJB82X6C7B2kY2a/SboAPAkcCmMdAh4AvgesVgBVEHO0vtzTrnsusxzSeAs5"
			.. "jzXiB8mcICskXbvKwgKYdHktOgAygAwgA8gAMoAMIAPIADKADCADyAAygAwgA8gAMoAMIAPIADKADGByAFoAHcfpsH1Y"
			.. "0g039MfccBjo+VleR1LZFsNKGjI6Fj8cdEq6biU48WxwnZ1SNvnro8B5M3uLyUrkmiJDAEnnXYdUJ5BqBtYTAEuFQ5KO"
			.. "MKrhu5+dM/VE7n3gE/cSa/DSSHPrAU8D58JcY83jSTO7vX1UH0rlLo6pFF0USTpdjDqn6vBk7XsZlbg/5NbuBZeyFga/"
			.. "TohvPeBH4AngD8DMrCxg+yjZzOx3YJVRjV2PnUora2H0tzD/HnATWHUdbWyNQiibPSHp8wVy/6uSTkYd/7UfRghe1GTA"
			.. "C94eBu5umQfcAr4DPgQ+cJ2KquXHunb1RklLjMpKrEXrf8OLNMfqtCeAEBgLmlDSPiuFnWKsXf+5ZhN21MYgSOv+rpcl"
			.. "S5YsdcvfJKByo5SSzr4AAAAASUVORK5CYII=",
		["lucide-gem"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAH3ElEQVR42u1aXYhVVRT+9r0zo42mZKkPYc3QSzKWvhTm"
			.. "b4UIjhX4UA+aki9Kpfgk9aKBCGkIivhkP+hDPvmSmBooqSWJIvlDNKJC9KtROmM46ty59+vBtWK53fucc8/cmTtjHjic"
			.. "yz17/ey1vrX2Wnsf4MH14PpfXy4vIcmC0DMPeUA2c+rjANA5Vxkwq5F0g82TeXVyeTzvnKuQnArgLQBjqkABATQBGAbg"
			.. "hqFzAEYAuA2gpwq9HICrAHY4546rbv1p5YI8p5G8wcFz3SA5zepYcwQIxByA4QCOA3hGvFWsM/rLgqpzAKYCuCU5IRMq"
			.. "q7GWwmutTF4FFzMYshi4C54eoTFpziuKDmXR6QPRsVBTBJi4nwngkAiwq0C9kiKNDhV5vuyc+yZrPnA5oa9WVgWOAfhJ"
			.. "vGETWxnAQwDaATQapQGgG8A++d0OoNnTqSTvb4qnLd8eAE8CmGF0UJ1yhUKSAYry3CAJp1eeZXmeIdmcQL9QxpY9+i1m"
			.. "zJYA7zLJhQl8m0U2A7w3Wt1rkfVnkuwRQRW5e0mWSM6QMY0kC3IXSTaQHE3yglFSaa+RbDHjW0h2mvc6oQvCo0F46vhG"
			.. "kTlddOj1aHtIzsqzKtwFfRHWTPJsNZY2qFkeodus48zYzRGELU+REUPmWZIjZA6uv6B/jwAxnBPDdRivqIe6SLYaAxfk"
			.. "d4u8q3g0HcLLBeQURIfahkKV0M/r/UJAXl4UTA/oqaEwsyojeNA/UyX01fsjSP4Y8H6neNr5BjAo6IygYISPgipCoTlz"
			.. "KBiGG6uBvke7LGK4LTFvGNotEbnLEoyuoXA6IvejTCgwSsyIZNck6KsiI0meD2T+oPczooDCc2SK4VVvlUsTssmhkAJ9"
			.. "fW6SsU0mgend5Hm/13tuDSyX/q3L29YIj+UZ5G+K6J4cChli6ViG8BkWyPwkeYXk2CqS8FihocfrPMlhGeiPZc1dzqv1"
			.. "ZwE4aBocW+ufBNAhJTEDJXUJwOMAZgdq9d8AHDblcNpVAvCi8PN7jSPCrzGixy0ATwN4zusVtF+Y45w7onO2WXUUgO8A"
			.. "TDR1dV8alP5sfvJcOqcO6RWu/9eGSsMwN2XyFWlu0m4XUbxc5c1I85aFthJp/SuCjrky52IhomzevQOXYP08HsvbwhcS"
			.. "EHQ3MxMCowF8C6CtjyEwWC+d0w/SRneFkuAUAF+LMeAlwesA9iYkn14AzwN4SoQ5k5T2Sw9fyLCBqr19E4B5JulS6C8B"
			.. "OAGgISEZvyI5jd7WfReAl5xzp+/ZMDHL4EJv6dDl5DbJN1OWn6WGVguZHpKTczRjk4XW9iAkuTSFbpHoWjb6K+2itGKo"
			.. "IdKU6Hp+k+QLOtYUIfq7leQ/hkbp12uhk1AEFbwx6z1jUni3ejJtATWVZLens9+ENWRphIaRPBwpiDpIPmZLWtukkDxk"
			.. "6JTmuPT+LqkhMc1UUWhUrupwKCBPS+hHpQELFUBHZE7pDZGZVCvJ3yMMd5sNDeehZ3XAc7dItqXt0BjZbULjI2m1J8uZ"
			.. "0N0dcdgfJFur2h0yTNuFYW8AUu97yqjyUyR2feVXpUHQ8FoVMGKPJGkrS8e/FwhZ1Xt+3k0RNcIaYVrymJdIzg0goZHk"
			.. "qQB896ed4Rke+wNhdMrEuvX8HK9ztbquzb05amLRkfwiAq9fSD5hYlGV+jDgwU6SE2JQNF6dIGN9BG0wxrZjf46E6R6z"
			.. "QZuvfDYJZpy3u2sFHRSvFw0kZ5vly9Istt7zESfvFns0yme2WX2KIvNgxDEXSY7r065wIBSmyTJYDkBNd1wUoiNFCRsG"
			.. "FZK7MiBgl/G8ndBIT8bGSGjeJDm9JucCASO8GxFKkm/oZoU8t5uxOpFfSY7xc4GJ/UdkDM0OFElu93i/HggxHbuippMP"
			.. "JJ0dnkBFxN8kJ5rxCwLbYgxlZcN7vgd7NdwCY6SJJP/y3qsuO/2kXGsjOIH395F8cFLeu8Cujo7ZlmCAbQHPXhFeutt8"
			.. "IrLldZrkw2nFVq2Oytq8jUtrhE+MwXYHlrMOksMDFd1weecvn7vNmI8D670etkyqSdKrIh8sDHhLFXvHOxzxd5enBY7G"
			.. "pgcOYOxG6NuRYie9yelHI4SaprI0JJNl+bwZUHhdwADrAgbtJjleeHUHtrsTzxr69Yss07kdjazF5yVmD6Q1RwnNz1fm"
			.. "jDGUc46aLfKB/UjD5IMWkpcjCn5GcqW3Gmhb3WZ4+c2P8llJ8tOIgS+TbBmQuM8QCvMMxP3qb5d8DxBsjhKan2skPw9U"
			.. "hTqmfcChn7FpsjtJqnB3YHfmgOFxIEDb7RnEvl87KCYfaJr2BCbiXzqhLklw4+U3vcn6l21yXL8UO33JB6ZpuujBNnTp"
			.. "u9fkzjr+kshwtYr7mjDRb/Occ38CWII7n7wmnTHo/6/KnWXsbQBLREZhQD+OrgIJ2g6vyBAKJHlVbmaA/orUTc1BZoQd"
			.. "GY2QZfI7h8TkvSJpVKBpCiXESkrcnxZeBQ7Cz/TTiqRJsp5XUjJ8zDCdJJ+ta7FTw6aplNEI9WtyBqBpKmUwQKluTU4/"
			.. "5oOmwElTUtLLfpIzhPJB6KQplPSqP8kZQqEQOmnyT3Lahzz0U+qDNYF84J/kNOB+u0wDUyD5pTnv03PEfX0+yRlC+WAC"
			.. "yXMGAeeSjs3683L1QIJzjiRH486nLACw1znXpe9wv18hiNcL9q7ORtBMX66X5/8FUvRpkRaRof8AAAAASUVORK5CYII=",
		["lucide-info"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAH5ElEQVR42uVbS4yURRD+6t9ZdnFhXd5LwkNAE0wkMYhh"
			.. "hJsJKt4MCRcVD4Z4URNuxsiqgDyMQODqWQUuXkSNEE+gGyOsuEYQeaiooETej92F+T8PUw1l0/MzO3/P7G7spDP//I/u"
			.. "+qqrq7q6qgUNKiRFL0Vr8DWtEBE2gi6pM+jE9SEipUF+2+QuRSQdMQzQkU4ApP4okhwPYCqAKQDaALTqoz4AVwGcAfAX"
			.. "gPMWdFabw4YBbrTtSJOcA2Cx1ocAzAYwHsCoCs30A7gI4CSAQwD2A/hKRI55klFXqRj0iBtxBcnJJFeS/ILkZVYuKcmS"
			.. "1jTjvcsk95J8ieQUywijV4YMvAV+H8lNJP/wANw0NfWqZYCt9htb/tQ+ZoVoGJJRJzmG5GqSfwdAW6D2XpZUuPdKAYa4"
			.. "cpbkWyTHNlwabEcknyLZ6wF3AEuBEXRlgOR5BXJWrwcqvOuYYRnkyg8kl4Zoq4sSJJmISEqyAGAtgNf00U0ATdpeqrbc"
			.. "iuZPAL4B8C2AI6rtzwG4oc+bVTl2ApgL4GEARQAPmjZK2n6i7ZcAFPTZBgBdInLT0Vi3+U5yEsndniILjc5vJLeQXESy"
			.. "tYb+WkguJrmZ5K8ZUuaud5OcVBe9YMDPJHlQO7zhEeLKMZKvkJzgSw/Jgs7XRKtodf+b3Dv++oHky9o2vT5TpYVK28yo"
			.. "TFD7DpLTSR424O2IkOR1kutIdnimqiYF5RStZ2k6SK7RvuhJnKPpMMnplvbcCk/FvifQ6U3D+aL5rhBTKyszCub/QpIH"
			.. "MujpITmxVsVoO01INpP8PGPkPzTmqFBPc2QZQXIsyQ8yJOEzpSepiSYz7zdmgN82FAsSb1psy2DChppoM/P+CWPPU6+j"
			.. "7Ua5JWhwsf0GmJCa9cOSQekDI/rtRumVvA52GCIkhzg35VnFOVr1eodHY8koxbFV02pE/80KDX6nzJFaRz5ESA4mOHPa"
			.. "TvJQhQHrqmoqmMZmkDwXcFyukXwkz5w3lqWV5FKST5McnZMJbtAWKI2+g/WPmvHsQTMNbfI46H7X5gWvdRLJfUZpdZPs"
			.. "zClVjvZ1FWjfmEm7mUuTSJ4OuKvHVcySCESuNU6Rc4LezcncxOiu4wH6T5u1wS36k4Bj9Iw6JTTPBcAWEbmkuz61Ohtu"
			.. "O+sB4whBr+/33hmcV1emSZTGrQaPc546FVvYCTTiudeYkdQ4Nh3unQg+xQsBt3dl3vWEwTBOaaaHZU8QgxH/2WYby3p3"
			.. "70VZW/+XyC4l8hTJt505zLuSNFg2B7zHyyRn34HFjMwKz8108+gxf+8v0mKmneS9sVeJSuuiAA6SXGEx+yO62AtQCICf"
			.. "AfTodnQak1ARuSQiFyOvJN3W+UGlXWzAxWAsKwiSIiIlJWKeURIO7Nci0qcER9uT1z5F+08jtkultQ9At2OKUXzzdNeo"
			.. "RFIs5zt0394PX/XUI4iiDE90EGL7EiHa3b1ZivWWiXAPptoHZnocyWOeKilCEUlFpKQ1jexG06PdMnicYgUAsQyYAqDF"
			.. "fCxqn8/EZICCJ8kiyfe1FvWeRGbAacUg5n6LYgUAKZiP2gINXdXd22hir6NdBPAlgNH66FmSj4tId+Rd3XOKocO7f09o"
			.. "JdjqWQC3QhuIKAFuJF5U8P1aR+u9WLrG0TqgW/Y+rlu71IVG72Pob7teF8z99ti6pppiJeB6QGM243YkN6aSSr32JOYa"
			.. "w7Q9yjDZ4uoLMeBaoKE2jdjELlLlvbxlfAXddg2epwSUExP6PY3ZrF5UvQisV7GmvdmzbP3WsiWeybjgiSlQjtWNVAbM"
			.. "9bAAwHmfAa5cAHAioDHnD4VyiqBjfNod/SfsQCdm7ZwC6DUfOOYUSba6tfNwR+5WmRqQLQameq8+bxKRO9bg+z2NSd29"
			.. "mW8SlYZ7cdvf83WXiZ4F2B8yg447+wBcMfdTvV6mnuBImAZUWpcp7anBekUx3sKcuP005dpJdSFpwAPAco36xlqvs17i"
			.. "rzR2AFhugLukjW4Av1gX3Ip0opzbZUTGLVCmAXhOn8eYBomnmdNIVsZheF5pTj0su3wMSWBUPlaTaFdnBLCKZLtyuFYm"
			.. "OJBHDROcpB3NY26VJuoW2yqDxzHhjGKrLIGBiLAfXFiXZ+fWbIhO9gIj+/SeRIgOvVNTYMRxUYmYruGkUGhsQV4m6K8L"
			.. "jS11OUQRwD+aERqbVlXkyTTWVSE4emgEBkdXVz1oJjw+NiM8vtN2nmM6xAyP76wwYD8OKjxuFApILhkhCRLboyVIBKbC"
			.. "howUme3++w0Cb1NktmekyKyvmTYzFQqacFSJCR+peWx0klS79l0J/Ke5kqQ8jT1xmKXJFe+SJndQac4daxxMomSf2uBx"
			.. "VlTrkCi5Vvuqf6JkQB/MMJzPSpV9NXKq7ARNv71bquwBkjPqopMMEyZWmSx9iuRWTXgeXUN/Lll6i4n1ZyVLf2IyQKoG"
			.. "X2u6fBOANQBe10cl3A6zhdLlj6ondhDlcNVphNPlp+J2uvxCVJ8uvx7ldPlS3dLlQys2kk+S/H4ID0z0ugMTURTeYBWU"
			.. "XreRfCPykZkbVRyZ6SI5xijbxm/XeRp6pnqRvzfg0NR9Q7EAu6s06H97bO5SpGNze+p1bK4RBycX4fbByTkox+dbKjTT"
			.. "r1vW/sHJ496IRzs42eijsy45oRPlELUzj9dRDled0Xrefjsijs5mSYVuvP4/Dk9XYT6H1fH5fwF7ZpcZ8KXDmwAAAABJ"
			.. "RU5ErkJggg==",
		["lucide-locate-fixed"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHQElEQVR42u1b3W9URRT/ndsWKEgQWr6NokSoCgQimvig"
			.. "gia+IOCD/AFCjb4Y+ZA/gOIjHzU+IfggoD4ZfPQjfEQIxpiIFlsgEVoUGjCC1NIa2d3788Ez9TDMvbttd+8u1Ukmuzv3"
			.. "zpw5Z2bO+Z1zZgVVKiQFQKQ/YxEh/itFmS/alkWRajAvIiQ5HsDz2nxYRP5yz8b0ymudSfIE/y0ntE2qtROyEkC9fm5X"
			.. "xnNaSXK7fSerUp+xDGL9XKjfxbQv9N7JpERV2gwFj3akbZmXaglAakEhV0MAQjJKEkDKs7tXB4QAD8l84NW8iMRqCeqy"
			.. "Akj1FWQ8AiAiUnDnm2QDyRkAmgJdmkjOBfCriOTMOHUAKCJxVmexLCuujIPkNAU8LwB4AsADAKYEaBNAH4CLAL4F8AWA"
			.. "IyJyzQiitiGz2bog2UJyJ8mLHHn5heRuki0hGrXGfKSfM3TS/YaRggKeAsm4SLXvutJPsp3kTEurluCtY34tyfNm4nll"
			.. "ygkhrzVUYvO84LW5coHkS04IVYfNFruTbDMTzQUY98sNkle09gWeFzxB5Myzt336mStBJez67wHQamBspEotBuDO7CUA"
			.. "RwAcB9AJ4CqAQX02EcBMAI8BeAbASgD3GWjsaNnx9wF4XekwU+VobTXJfQmr7sp3JDeoNSh1/KkkX9G+9Ma0u+F9pxgz"
			.. "PQ6G+TbDvD33JHmT5BaSjbaf1iih1nmWpFHH6PfGtjTbMrUOhvk1AUXnJvgjyeUe42KUly+Iod/+DtPfj5Ps9GhYBbk6"
			.. "EyE4zUtyOsmfva3pJvMNydnOt/cYj0qkYQXhYgizdGxLy9G+SLLZWqSKKEGSkeL1dgBvKsStU+UUATgDYKWIXCVZLyJ5"
			.. "tzIGGT4I4GkAS1TxQRViB4DjItId6FMvInnFAUcBPGJoujm8IyIb3RwrCXQW6vkueOCln+RS75hYM7mY5AE1f0nlBskP"
			.. "SS4J9HdjLlVaIfoLKgaUzATaE7bhFj+kZYS2meSApyhD1ZUBM14UCKltSTh+7RXRBWYVppHsDQCVH0iOt+jMCGxnEYCU"
			.. "TwE8OwM7KlJaHYF5XHbmtqxm0UxgnSd597neWyG38hsTGI8ToHBIEJu8Md1cNiTMZV3Zd4EhutdMzhG8pMBFPL9gMclB"
			.. "b4UsQOokeUhrZwDwuH6DJBeZ1XeWaJquuHW2YpLvjVgAzv6GwAnJcSS/D+D7DzwhOQF8HLDbJNlN8mWSEwzdCdrW7b3r"
			.. "+n6UsAv2m/ec4E7pXKMEXiT1nKcIZzrJ3wMgZIMVnL47T7Wy1dKxMjg/ZPP190P6Tuxp+T9IzvMWSUi2BsDYdZLNpei0"
			.. "oZCYSVc1A3gDQIs6GQ4r5AE0ayQHnsPTpX1pcMWzAO4xtto92ywi50mOA5Bz9lon1CAiF1T7f2L6xAAmq5PU48ZTml2B"
			.. "4O4UAAdJXlP+LB9nAbwrIr8NpeHM2Z1E8mSJkRon7T4FNkMQV7/vMLvEbc0uszUlKa6g75zxjlpMcoeB1ZHZMX3enIqV"
			.. "k8qrkJRI43cEsALAUwByiq5C1S9/arVxPSjCE6/tnIjcwj+R0jtcV9em75z1+opBjbbvoEffJl5CNac8rlB6Ue2ElqpU"
			.. "IgCxbsljAL4G0KDYOlT90qjV9y2ueqsHAC169lPvB2javMXrSx3T918mavVL0vwblMdjSi+uV2UiIjJAck2KEmzS0Lad"
			.. "1GQAswB0exM4baI4kSqyFgCrROSQnvOc2/ZGCd4iuUrfjU1fUWfJL7N0DvQSsF8CSFOCA3fcRSjBDDYnmMFWa5pGaQbn"
			.. "k+zJ0gyWCoSiFCC0fwRAaJ0XKWrUtp5hAqEDZQNCo4DClxWW+lB4UREo3EXyU61dI4TCvQEovKeSvkA1nKGNCavfmqUz"
			.. "VMwd7khxh3dUwB2eQPJ0gjs8tezucBkCIps0ilRqQORmkYDI1oSAyO6KBUcNMwtSQlLLyhASO0hycUpIbFkK/YeHGxIr"
			.. "d1D0rMLMagRF20VkU8WCol5YvNmkvbMKi89OCYv3jDQsPhpdsDolMdJVYmLEr0mJkeVFEiMvVis7tK1IamwryYmjTI29"
			.. "ZRRoKDW2LfOLE8NMjp4i+WoxeOqN30RyvfZNS47uHW1yNMv0eC+AwwC+AtAF4IpJj09ShfioRpNWAphrfPsoIT3+mptO"
			.. "Ve4OeWZq2zAvSPSN4oJEW7kuSJT7isxqkj+VcEUmHuEVmfMk19bMFZkExTiD5C51Yct5SWp3TV6SCgnBJFHLcU1uVyWv"
			.. "yWV1UfI5jSY9CeB+APcGaMe4/aLk5wCOish1w/jd898iGyY3bQ0k55D8zHOKqG1zSDb4u6qSW75id4W9pIdjIC8ivZq0"
			.. "8Ms1feZflq7o/wgqfltct2zBrGacQLfePz5ZhcUzPRkqEA7z2ZgRAALZnbS2MSuAOtz+56g4IfEy5gTg6J0z/gL1+7kq"
			.. "L0p2vkMt/XHy/7/OVmsnlNI2JneAD5kN4KnKyv8Nexqy4V5sqVcAAAAASUVORK5CYII=",
		["lucide-lock"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAFGklEQVR42u2bTYgcRRTHf69nNxITNkqChigYzcVIjuYi"
			.. "wYMa/AAFxS828WrOGkWIZwVR0JuCJ2+aiHjToMfoxSXxILn4kQREYlCSVaO77k7/PeRV9qW2e3dnZ2e2B7ug6J7qmtfv"
			.. "/696r159tDHkJMmAlK95BMjMNEx9bIigCwdYLlO3cL3KYZBhwwBuZt1QthnYCewANnvxX8AvwDkz+zPU7QyLiEGAL8L9"
			.. "hKRJSR9J+knSrBanWUlnJR2V9JykLVWyRgV8x6+bJL3soPNUSup6Liuen5H0iveYqzJHCfw+SScDoHnPCXBV7oZ6KZ2S"
			.. "dO9IkBDAH5L0TwDeDa0ef8eUwJfZb0makXSo0SQE8C9krR6BxzQj6TfPM9mzSES8f7GRJCQn5Y5OwbaV2fevkt6T9ISk"
			.. "3ZK2e77Ty96VdD7zE7m8yUaREMDvljQdbFnhOifpDUm3rEDeDq87l8lIvmNa0u7GjA6SCs/Hs26fFL8gaX80Fc+FJPNc"
			.. "pPJQb7//N8pKso8nGU2x+0crbL6U9LukvV5n3AOjZYMnSeN+v9dllJlPkKTH1t0UEiBJX7qCebd9MoFfhexEwlMV5lRK"
			.. "+iLqsJ62v8ejuDLz9sf8+Vgf7xjz68fZiFD6yLGnX1/Qjw0l5h8ANgCllxXAHPCWt47641kGvOkyr06UgOuA+/ud0/RD"
			.. "QAJ2TyjrujLfAlMAcSLUM8ML/51ymebvIHu3hk6AmZXugO6oaIUTrvxaeOk0mzxR0ft2SeosN8VecwKC45kAtlVU+X4A"
			.. "bueHirJtrsOqnWG/LbTBc94ylwZAwMWKnpa/f+gEWI0D6g6AgG4P7x8aASOfWgJaAv7nacVharaeb5IE1E1ECo8ROleq"
			.. "9ZWSjGKJ552gU0/7C2MrBN/xYERZ+aWaKOyy11+L0aDr77pcE41eqoo2g86rJyAFF0mQpLuA24FNHo/fCGysGJ/vk7QB"
			.. "GPd6/ZrpHLCv4j0bgUlJF73eZeCMmZ02s27Qv/duGCMrSQclfV2znt+0NOu6HqzCUjejWwTezCRpAngfeDo8LlfgSNXn"
			.. "LLCXoGspfY4Cz5vZdMK0LAHB2Y0DnwIPBVselVGj9AYYAz4DHnczWuQci5rZVwm85ODn3Nt3XKg1PKfRacx1fxg47JiK"
			.. "JXtA6Prbge/cySWiEvg5n+wUA+jm/ZhHCdzgPVehLE2k9pjZ+dwU8lGgA8wDDwJbXUARrp8DR4BzDTSHErgNeN17btR9"
			.. "q2P6IGCsHu/9+k5Y5OyGzcqJphu/70SfDQupaRH17YixrgekrnFTZlMAU2b2hy9UdhuKv+M6fuO9Ifqsm6uWz+oCoaoQ"
			.. "t/QRorEHFrylrSb46vQ9GRqFkxq96thOh1sCWgJaAloCWgJaAloCWgJaAloCWgJaAloCWgKWTut2Jm+AOtatCFWtqBS+"
			.. "YtzRGux4DqpBzWy+5txgdyUEJPYusLC7k4TdLWmLmU03uAPM+6c2ewOetElyIcO4JAEnWTj0mJaWdwIfSnoV+JlrF0zX"
			.. "OyVdbgVe48qCaNwIMeBUFQGr3Ri5yJA+uevF/F3fnjZGqpxIOgN8xNfW/80+a2l6ijom3Y9EbLU9IHjRtDn6CfAIizdH"
			.. "m+oELXPiHXrdHPUKMrNZ4FngGAubo40fBl3HpO8x4BnH0ttnudkBiQOSvqr4uKmJacZ1PbCS2MCWIyGy5kdkdgHXN7T1"
			.. "/wZ+NLPTdRhWG12Nxlebq9DZejSJuk/fmzQU9nRM7j+POXk3E4xdqAAAAABJRU5ErkJggg==",
		["lucide-pencil"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAEY0lEQVR42u1bQYscRRT+qnrCBpKLKIjp3dwUguKeBA/e"
			.. "vEgIOek5l4CCd9FrcvKUPexMfoH+AkEMiohmE0jE3QmBeFEQjwpCLklmuj8PeWWeZXV1tZnd7upJQdHVTc/Q33vf+6r6"
			.. "1WuDTBtJA8DKaW2MIdalCfjWaynN5AjeGEOSGwDelsvfGGMekrTGmHrUnpf+Iskf+KRdJ7kp9xRjNkAhx8sCfEFyKeN9"
			.. "kmVXI9hMbfEygKWMCxlvA/iSZGmMqUbJBMWAC4oBtYwdEw5GHQ4krfRdBbxWBnHhkLcRROwK6cYXQhlPPeB6fCdbI5C0"
			.. "sWtiBCvj3ZZw2MrKCArYBsmz0o+3GGHqAddMyEcTlMiVJPcUmL0QiIZwCBlhPngjKPCbImIOzFKB2Gowgg1oQiwc7JA9"
			.. "vx8RtoMIE7qGgx0i+IMA+CQ6dwiHmyRP6vuHSHvXKulMUfcOs8PZ3vUggfZVw/j/hMNC9f4NkEB756kdklcimjBPMMKu"
			.. "F0p7vYZAC+1rBe6q+s2s62LH04QLJD8neYnkC0+TQFkV+FMNMf8v8G4pHBE2bYQyZoRVZI8Og/Yh8DMv+dEkbL4R5k1T"
			.. "nHqnKIZE+4Wi/dIDbwMvQDaRCVu9eTmB9geRhw+CbzDCLDI73CB5YojzfIz20xj4BiNcCRih8zxvDxO8pKZKAF8AeF1S"
			.. "VwUAAqgATADMjDEfCjAm5PdjXmUutF+k0D7i/WkkBG4OaZ5fJXgTWBOEFkZlby87LcvbOlXwEjwfygP2+6anwL/U4vmr"
			.. "Twm+aQ3QX+rrCGg/TaR9sc60L4ai9osV0n53HWmfGvNrS/v9oXg+lfZmrGq//4z2z2h/ZLTfHDPtZ5EcwdovcnqlvW1J"
			.. "XY9a7W1i6noVnk/K8B4leJeJPSH5tSYvTQ9J7fvdxlZxf75hr+4/qetRqH3AADue0FWjpb2/Y0JyQvJ2oEjh2gpWeP7W"
			.. "1nAqutQDnyH5IDDdfeAMNCraqwefyPFiQKgekdxuy7l1rNYoBwPeY8Bn6sErVXe3Edt2yrp8TcX/SZK/KOFb+ju2HXJ4"
			.. "+VRsKfV/S4DX0h0D3vMf2nlcRDNP2gcM8Ekg/v8iedrdp/ftvf+YZkX7hhC4Fpj+vtdeVr85RnKb5Pskv2qhfTlk8FZt"
			.. "avwRWPN/pO49TfJdEbl5pLApi1JVN587VX8DwPMAarlWyPgYyY8BvIPHu7zPef9TybFQ5xMAcwDnjDG/u91iDLF5y1+f"
			.. "xnWgaLFSU6QWy2U2tA/EfkHyxwCV6WmCD3gZuPdWLhXaE6E6AbwC4FUvJP6xEx4XU9TSC++ehwDuArgO4FsAXxtj7stn"
			.. "bFUOBgCA1wBsCEAroKnOrYpxAPgVwA0BvAfgZw1Wvu8b/Dd8EzwpK/lNjlZEzHnZTX1/AvhJAH8HYG6MuR/SEuT2KavS"
			.. "gU9VHD+QV+IdSY6UoenTrQ8GU5bWsYXK0d4EsCUxfU/TePQfLDfU5/VXYdkTA1zs10grW8u6/Q2tfcO8SersDwAAAABJ"
			.. "RU5ErkJggg==",
		["lucide-plane"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAIW0lEQVR42u2bXahc1RXH1557cw25MTGx1kIrgYAgVkpj"
			.. "tElrNJUWmloVSXyqD+ZBH0Togz6oxVpjaE20FLERgsGKGKomfRDqB35BaeRq/EhiWttaqqht6MeDTUNzk8nMOb8+uDas"
			.. "LvY+c87M3Elumg3DzJ17zj57rf1f//3fa+0ROdX+v1s4mYwBgrOJEAIntQOAloi0RKRIGav/lxBCeVI5IGUYsFhEzhaR"
			.. "+SIyLSIHQggHIzp6oWHWwBwYM39/Efg+8ApwAJgGCuAI8BfgCeArJkRmPdzj55XADjW0VzsMrPDOm23Gj+n7IuBBoG0M"
			.. "7ABdnfnSveJ1T3knzibjx/V9ObDfGN5VI1HjoxNsi474GFg460LBGP8d4KCZcWt4WQH/+L9p4HyPgvET3fgQQhdYKyJP"
			.. "iMiEiBRm3IWIxJh+U0SeEZFdIrJERB513U2IyLxB2bcFjOnnMKKZX2fiuHCwBngduNKtDKsT6DgMnNeYB6qYU50xro4J"
			.. "M2T80YTxsW0ATjP3TehYfmg4It73V2BRIw6wFwLzlYRWAl9IdRKdpa++nGKMXwscc0ZHY44C17mJCOb5bzliBHi5L+PV"
			.. "kNuBPxvy+QR4A9gK3ABcDJxRgZL4CgPAPr63gXXxejPOMUOW9vrogDvsM2qJDh309hpCIy4zzwIbgauBpanQ0Vka9yhx"
			.. "M380Y/wxa3wCeRNu9iNXTDeKf+PNm82DvcgojABJtX8De4HHgJs0dBY1gH2RgP261Cya++9xsx7fdzYxvqXv5wD/1AF4"
			.. "9u0mlFfhvk+1A8CLwCbgWuDcSGIZwmti/HfN2Ow428ByO7F1Z3+D82JVKzJy1Dol1aZV2e3UZSoH+7U9jI9hY5e9+MwH"
			.. "Gy19JiZfMV6Mg/kT8C0NjUeBfcB/MsZVoaSTQUnZx8yvTRBmNP5d4IzaK5JlVODtxFKyw10/R8nuGiW/54GPMtK06OGU"
			.. "sortG+iE+H4QuLAv4ZNAgJ2d3wAXV9y/ELgIuBHYpqz8rwqUdIxDulVs32C1aANX1I77DAfcYTYeHqKH9f8TRoGNV4ij"
			.. "JRo6PwCeVk2R44V2n7BPhc1Yv5o/AJ/RgWKWJk+Kr1o0GEUWNUROQk8CXwbWA1uAKeDvipZvDwD7rPP6yrzoIN8zD7HL"
			.. "Ydeg4S5grnVCZhM1notHdfh4KmZ7wL7sFTaDOuEs4GGXfUmhYQr4qg+lGjvLsVzaqwHs28C1QzM+k4O7Cvij8XoKDW1d"
			.. "DeZ6rV439DKT0Av2wzfez5Z+PlM3QCkE2HV9N7CqDhpqIHBNBezbQ4V9ndVBP19RAw3HgB8Bk/0kI9XxE8A7ztllL5E0"
			.. "kpw8sFizs2UmQRnbHuCSJntxo0XO1NXBZ3oPjtz4CjSsAX6X0AqlIcxpYEXTcFCinEoo0p19r/MzhIYFwE+d8VbYAGxr"
			.. "MmjT9xaz+kRk7TdEO1Aqru8iQQiBEEIBjIUQDoUQbhGRy0Xkb9GGAZ8RDXvL9BO/O1dEzhlGfXPgKok6IcbhIRGZtBOp"
			.. "z+gm0tS9Wix67tP7W+b7uSLypROiwGtEzSTw28y2dHPTlcAQ4XzgA5d3ALh3ZCRo8nep1xy9ZrMzOjrhHXVOy0lkmyxt"
			.. "9dACT7scA8CLM17mqlsAAS5121qbM7zUkVpIGZzZSUYZfFciz3+gcZ4/0cZ7QTCEALBeRL6h5SVPVF0RWaV9lfpdLFn9"
			.. "JISwS4kyEmbxafdcIiLXaz+PhBB2Ay13kgNT9orPi8Z+TkTOE5HX9DuGHtf6+SHqtTIB/XkmVOJsztNw6bj6/dcS+484"
			.. "hiWmMGrV5k1D1wMW9sb4jkl6pl6lG5yF/hzT99dNqi322044LLjcxBjwZkIQ/XyoDjAPbDnjq/J79tV2rD9hEiCbXL6+"
			.. "TGyxf5xQmpE7tiV4YE+THWcT9XV9og5ft70WN0Bm1vdmNk6l+74dcwoG/nFMNyacdwhYOsjJD0+CkUjWKLmlhEZXRF5Q"
			.. "xbdIiS8Knt+LyM9CCIeB+SJyp4jcqs8p9JqW3tNyZIqS7BYlyGNuZvcZckX7OF1EzheRD4YiiIy3NxodXzqiK4BdMeWc"
			.. "6edss4nxs94xxPcPR6AxRDb49Jpmmz9OEOE9Q+OBSEDAZxXKqWSHdcb9wOkm+zOh96ccaB25VyvKqzN1gqMx2epI8bmE"
			.. "IHpmqILIPMwvV1X7/f9hfD2+ViRS3x3gPg2P+LwHMgpyN3CaW0I3JnaGHwELZsQJ+vkyNZJEWqrj13G950nntFL1/Gqr"
			.. "8tS4BcAfMnuIO91qck2CQLvARYMQYZ39/iRwr6kPdBNL2H7duARFgIfq9opDDd808LehcARYZsa01NQiLQ/cMJNJUX/4"
			.. "aE8ipuNA7tfrfplwwI7UxieR+PC1/SnDLXO0IOt3hltnNEPk0DBPRY0/hREV4HInWrpVJzUN8S7U6nP2eIte/1hCEL0x"
			.. "khOgDg33ZchrCvhVQrZmj6oa565JFGQL5Zhl6qjvJUj5E+DzQ+eBHmeHJs2xVZ+vT1WPKs/qGidszTj2Vf3/ioySXDmy"
			.. "RKmRqauUGLuZ9b6JA2IoLAbezzh2u4qw1Epw4UgQkJixTT2O0sQ1+xe9Bmj6vDLRZ+7QRQF8aARZGJUDbC5wf0YxWq2w"
			.. "vg5EjRMeyYSTRUXcfd59XOoEZrCpULCDf8hAPNTgmKBVofdNma2bOXT1a9UfLY7HMXjjhM1G/3es8U3yi45jlpkapG9H"
			.. "gMfjCdXj9hsAk7GZdBsoa3zj2TFOWAzcBrykJ0heBu4GLqhKqI7cCfp+lp7WfNzEfN9H63OHJXy4DFTYGaYT/M/SbGZ5"
			.. "QOe2RKTUDHX8m9xvAY+LA9xg+dTuUAy7/5Pit3+n2ql24rT/AsnTtG8gD9iRAAAAAElFTkSuQmCC",
		["lucide-rocket"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAJd0lEQVR42u1be4wdZRX/nbl3S6llaevSYEPwVWgwSEWg"
			.. "CCgS0/IoJkSpEURNaQ2mPoJCRCiRRB5mAbEqSYOBRiAEakKqCUqiUaNEQ1Ww1AI1aupWaZciYFOo3du9Mz/+2HPo6fG7"
			.. "c5/7KPolk5k7O/N9c875nfe3gjfYICl6KXrA/aaI5Ag33wgEZ0pLISJFs+dFhIc0AxzRiBIlWQEwG8AAgLkAZgLoAzAd"
			.. "wHYR2XjIIoBkNkbzAaJJzgLwHgCnAXgvgPkAjgXQr0THcZuIfDUiYcoT7nQbJAdIfoLkQySHWD4KPeru3iKbt3oISBym"
			.. "1yRPBbACwEUA5vlHARQlxg8AKgByVZ13APg9AKlOZR03qJM8G8BVAD6shEAJpiM403uF+x1V3J6t2Y3qVJS6SjwnuQDA"
			.. "DQAuMaMHoK5MyILkM8ccOCZ5RNh5ZEoygGRFRHKSVQDXArgGwBH6Z4NvVa8lEP0ygC0AngLwFwBbVU3utxjAMWDvVIR9"
			.. "Rc8LST7mDFY9XBfu93Mk7yb5UZLzEnOeHQwhSe5TZL1uYyZd383Ck/wkyd36oaPuo3M9bDxG8tMkB1KMJDldz6sSjNtF"
			.. "8s0hapx890byphKp2/g5yfMTBFeCm6zqeY1jps3zpEObTLalNyasc5IuErD9M8lLEoRLk7l/4ZhoDFg/6fA32JOsknyg"
			.. "AeRtrNVoz5hVaZGxc0m+4JhpDFjtUTJZxGd6fZ8jPkL+XyQ/Ho1kK8ZU11gakGTMXdzOfC0TpNKsOp2shHuZSV3fu72E"
			.. "+C0k390M6k28yXfd/IaoYTOcXeu/ElPpUO+vSBBv178h+ZZOYOpUaybJvzl1Mi/ww6j/1U6tt4vWKgAWAjgZwFsBzAIw"
			.. "TaOtPQCeB/BXANsBDJE8GcAajdIqLsipAvgtgItE5CUNiuptflqmgdRiAO/UNTIXET7SdRbsIDaD5JfUreRsPvaR3Exy"
			.. "p9NND/s/OXhWOhWMnh9J+P+XLVjqGP5ugRNIbgwE1hXG8YjRGxPWfpjkcT0ifpHzKN7639eV+3MLnEhyRzAwtljufG49"
			.. "/K1I+Hl77oJuLbP7vg0BWbb2OR2v4Sz9HJLPlljvdoa9c0u3ftmp5bkhbLY1fh2LKm2VxMzokfwegCs0Ja26YoQA2KdZ"
			.. "2C5n1OZoRjagdTmfpmYANgM4Q/NzdlKiUqIEwGEANgI4KRi/DMCFIvKoZZudcvf0EFN7Hf4OyQUkpyWCkuNJPh/gmJPc"
			.. "T/IDPYC+xRW3Bqnb+acq/a51/0dhYiP+pkZhrv5e3eDD7uoB8SacpQmbk5OskTylY+PniF9IciRhWR8PkZ9PcITkMep+"
			.. "Ykj6Asl5PizugnhDWJHQ/du6YrJbZDBhWUny3JQBc+99vYH0V3fp8iou4XkqINLW2EzyTR3D30lzOslnQlhJjQP6XJyf"
			.. "uZwg09L1TicZg+cQyVm+ENIh8bM1bI6CyUn+pyvoB/if5bjr4b+8yftfbiD9qzqVviP+qAbE2/VnWl2jzPeaGzlHr3ON"
			.. "3W3SS0ku0TkYXGsdwGK9n7m4fxjA/Sr5ok00VkSkrvW8H2j+kbvvqaurvUNE7unI5TVQgUe7CHZi0HNtu9IPZbPzXC5R"
			.. "T2SS91qW2lW66xbsd62nGM/HsDceRSJeWKnz9rWTbitBqxPqVDjiH3TFkO5zfceAHS5wqbd5FME47SV5cVnoG+sMJE8l"
			.. "+asEM73O36vGV3pW6HRG8GvsbhThXEsxwQdPztANKtOYYKiNb7rgq23ipRkSRIQkLwewxLWnWhl9AC7UGD3G5vsBXCYi"
			.. "D6s6FK4POBPAcgBXA3ibK5hUQu4xAuBqEVlrhE+5drd2bGoBunYeIbnMPduvjYxnSzpBFkn+0+cR417fTwQ7rRxVx4SR"
			.. "hP6aOqwkeQ3JbYHwPAF3u7dpwohvUnzMGuXZIVMrYwJLCK83sCf7SB4/4Q2OMh9rKGnChFqCCXkTwnerB4pMWNKL+n7W"
			.. "jlcQEYpIroaxn+TRaq0rer+IiNDorSoiGwBcqsWPzBkza3GLa3tXAOwGMKiR6IvOAFoEOb/rCm8HMfjhJFdo1XWI5Iva"
			.. "bd1E8tuWgKQqrw4JF5PcE+qDfuzSpsl89+6TofBKkjdOSIvLEf9B7diUjRrJO6wyVMKEhxNWfpjkV0ge459XtftZggFr"
			.. "eqEC1RZgn5P8CICH1KfnDnoSoDkNY3t5FpD8GIAaSe+fC7UTo6E+WAHwSxG53RFFAKZuqQbJ4b0QcNZCIfR0AA844v3+"
			.. "HK+TlhWOagB0q3aPDkJB6p69b/1Esyfubykp18aNAS4XmAngHgAzHPF0hioLDBEc2MPzOZKLlImtwNT28RYhCu0DcHTC"
			.. "4O3uhRHMSnpsBYAvAjgxQfx+AHdibL/eKgCbcPBGJOrzl3fzbaouxwI4LqF2Q+Pm6129bTh0dCwrXBbeOYLk7xL7ebZ4"
			.. "g+gSrPVlOzdCgfXOhMGsa5O160AoK7l3mUIvJjJrLInRD50mIq8AWBuSFej7s1uE6uvZoKpCleTNAL7gDKXZnS0Annbr"
			.. "9cYLqN7lqnefcsQY8c8BGFSu11VHzWq/lCA0a2DAUqOuQZOQXArgOgDvd2U18xhVAN8XkdGuy14JN2i1v9O05obAgHUi"
			.. "8m9duHBbWkdJnhckIgBe0SMiI5WSD5BcAWAlgDMTabC1454AsE6FUPRa/y3ouSWxcWmvNiFsc5MvXizTBMU3TgqSPw6N"
			.. "kpQNaFREyRNlrx0kT+hlEhQnsUDlQ0H60MbjNpW4wXUuyUEA63Fgb77fl7vBeZVWdDV3+YC4oKuqOn+BiGx1O1R6Kn2T"
			.. "zts1Vo+Z2Sr37LtI3kjyH4kszZ5/Rvfq+J2gzRBQhOaLeZW1JOf0IvQtswEmuVMwtkHZbzvPMbYf6Er1/Wc4idsmZnE6"
			.. "WwPwWRF5tYG0Chy8td2se9V9Rw1je3q+JSKP+9B8vJOewYR08haKF6anr2ru8F966tZYXpJQPU3yGyRPSvUGxjPry1po"
			.. "hPhydwqufyT5vjKoumrSDapC20n+hOT1JM8keVggfPwrPk5HZ5Dc2kDqnujR8LedJK/T3KGdXZ39JI9stbo0EQwY0IKE"
			.. "3+RUD3D34w8kryR5VERSqyrnewKTVuQMvnpDiX7u0bb4zdo1zoLUpF3GT/ae/WrI1Uny82qdz9KU8+8Y28z0BIBNIrIt"
			.. "IcmiE+s8pf9vT4OcGSV9gspkS68XQxrZA5OO/bemK1oU+F8YU0E//z8mYLwGZ80CJtXFSCoAAAAASUVORK5CYII=",
		["lucide-sailboat"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAG3UlEQVR42uVbW6hVVRQdc+9zfFbexMwXSJGPSO1N2NdF"
			.. "yUdRVCBp0QOhMnvRT3/RT/jRRx8SZFIiGPqRUFDWVSKhj4QeWKGUJKUhVmrkNb336t1njz6aS6ertfc599zz2Oe6YLPO"
			.. "Pfu15phzjTXmPOsKWtBIRgAiABSRCi6lpsbbv+WSM57kbJKrSXZfMkAY4x8keZIX2lvu/IgFgaSogRNJHlHDz5Gs6Od1"
			.. "el08UgGItX9NDR7UPjWfX9JrSiM19OeQ/Ee9npopkJJM9PPqEQeCAWC7Gpnw/y1VYBKS948YEIzxy9RQ3/s+CKlGSXfH"
			.. "c4IhvjEkvzMA5DV3/i+SN3c0CIb4XswJfQYiw4HwG8lZHQmCW9NJTid5zMzxWpsDaz/JKSEF2Slz/+0avJ+Q/Fh1QWoi"
			.. "wd2zh2RXx4BgjL/DiJ3UEF1ozi8n+ZQxPPX0wk7lEim0WjTEF5PcXePcJ8lVev8bnuH281bzfCk68T3iGe88ekA5gR4v"
			.. "rHRGkdyYA4LLG+LCgeDCk2QXyV88A53kXUnyoPG+O/+QEz/q4fdzQFhXSBACej/x+s0kx5E8kQNAWUEcR/KzQBQlhcwb"
			.. "DPHN9fS+i4KTJGeSnEDyeA4AsXnWlSS/zgFhdWE0gvH+9gzvv6rnpxkOCALg9TNI/hQAIS1M3mAGu8yb9y4KDpC8XEP7"
			.. "6loA8J4719QQ/Ge3N2/w9P5eb5DOYyvM9ZNrBcAD4XbND3wQqJxyS1tAyNH7rt/pXTckAGx4k1xMss+LMveewy3PG4ze"
			.. "n0byTzMw1/ebjK5ULwDe/SvMfb5k3kdyassks/Hqhgzvr/eLnfUC4IEQksytzRuM8b7ed/1RNVYaBYAHwss5eUOPyRui"
			.. "ZhJfRPLzDOJ7xgOqIQB4z3w9Ry1ua1rekKP3Xf+VKjrr+UYCIGYMGwMJV9K0vMGgGtL7rqi5KLCmNwyAQBRub1neUIPe"
			.. "3xoioEYD4K1CrckbzAvnZOj9v0leGyKfZgDg5SATdepVyxtKwwKgit5/JUfMNAUAb1zTq+QND9QNQhW9T83xu5T8yjrn"
			.. "7FHSfmoGAKv0/KjAvbUco3R880j+npE3nK4rbzCEMzqg9yskz5JcWuOzxqpq9AG4r4Gr1GySv2Y46jjJW/NACIVHJCIV"
			.. "kmsA3ASgAiAGQPy3y+MogCtIrtTvQk0AJAC6AIwx37m2SENzNIB0GPbHAHoB9AB42rwj0udOAvAByUUicpBkJCKpP9CL"
			.. "5peIpCRnAPgWwFWh6zqoOeftB7AYwDEAEJHzjosCnoOiOVlRDBmfDuEIRu4Qn1HPO1yEDAK4AcCzanhUbQoAwHWKXhoA"
			.. "aSitVZHDKucTALNCJ7KM61H0ymqEf0Q1HpIDTNTAQ3KOsjq6pyoJKvkJgC0AZgJ4AsBlirDU4ZUIwMQA0L0ABoYZXbW8"
			.. "XwCcBrAZwHskxd+mJ1WWmCsAjK0hxEIediz8hfapibonAXyo3mnmvkEB0C8ip7IuKOWJIb3x1DDW6CQDvJMicqKVpbys"
			.. "DZqZAJjpIHUinwIYlQW8PrvU5AgAquxOLQU0fFRHyGcRbDUSbEWzvzALgNTqgJI1Xk9UGhh6pzPA7FevtGXfsLEVYr8g"
			.. "OQnACwCuzxFBtbZUZfBSI4cdM+8BcEhJkK2wWSPuRwDrReSEs9mGx3gAuwAsxMhuewAsAXDGzY9YCW85gE9UNTVSwcUZ"
			.. "0cF2RL9O+7tF5FOSsSXBcUb6RgHdPpyEpF3NJ2KXO4wNrQK9xnCr/CTDi53WbCLUawFwoXgIQL9Bx0XDPgA/6JrOYbx4"
			.. "PICzAM61IEkSfc8CAPM8Qu8DcPj82Ez9rqw7PO0+XpLc3bEuv3jjliuV7SVZdqtfSZe/WEQGSe4CcKMiFmvfTfI5EXmT"
			.. "5BjNr1lQmwVAWUQGSD4PoNvYUtFI3KW2XpDHptI6n+RAoAR+xtUBtWZYMj9UFOUomWheomP27RggOd/aHCo3b8rY8tZH"
			.. "cm2Rd28qEGt1rAz8mrzJN148AAhgGoBvAEzxCqJihMQWAF9qja3d/wYXa/nuTgCPGiHnxuxs+APAbVrUFVcclVDaqKLo"
			.. "I8MDDhy7lCS6nKRtBiACMMEs6ampBrmxVwDc68RP7v8umh9FHjM/Og5629sTFq8lgY2abuyPW9uqVoRMJNwDYAOAGUbV"
			.. "+TUCFoD57VhohNsRAGtEZEeW56OcYkgsIjt0Tr2jIin25GURlkN6NYZY643vAliYZ3wtNcHzN5JcAOBhAHcBmKu5Q5Fa"
			.. "H4Cftfq7TUS+r1YOqwqAXTIca+o8ukarxhM0p29nG1QyPgzgkIgkoXE3ao0tfFJk9x8PlUBqLid5RCgF4QBqAXRIvPQv"
			.. "i5mmpJrPIh4AAAAASUVORK5CYII=",
		["lucide-settings"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAJE0lEQVR42uVbXYxdVRX+1r0z06lCW346o0ANikqxFGn0"
			.. "AUJJjU5L4rQxJfpgAiUhESPyV0h4a4hAhJLyoAUewAZNjYaG0FZoEwkIiRDAoaglUn8Spvx0Oi2otX+WmXvO5wNrJ8vF"
			.. "OueeO/cy9NKdnNxz99n77LXWXnvtb621j2CaC0kBkK7/ewSAIkJ8XAvJeifadLLINM460uySPBfA5wF8UpscAfAPEfl7"
			.. "1L7bZ13M/UqSz5L8Lz9Yjuqzy6O+Xcu8Xn0kH3IM5yQzvXL37CGSM1L/bma+ptdGZayhVx4IIDfPSfKXpr90rcEj+X1l"
			.. "aNLMcBYsAVuX2l7zURjGjq17krNIjpqZplH3jOQ+vaJnGcnXSc7qOntgZn95wBhJPk/yIpIDel2kdQyEsbzrtIBkj/7e"
			.. "ZlQ6MbSf5BlBnzP1WWI+9bnNvrPTpTYF5moVjBP12RxTl+vvn0RkjGTd7BJ1EdkD4M+urQCYo+9iBWPbMj89Lazpmohk"
			.. "IpJ7gbyPWSSzghWRLK1fVyb1fbkBRrnWTQbtTxYR6jiZW2ZUehgswbwKkOqpMuM6SKb/PwPgdP2/V0T2O9WniEySHAQw"
			.. "pMTVdVYJYFwZqhuGksD2Gmbqer+U5KdEZFz7iIg0ksBJDgD4tLZ/V0TeNM9qfsJaVnf9/QTJH6qh+pcaqkmSYyS3klzh"
			.. "+i0h+UqBAbzaGzVjNK8uMIQ7SC5xY6zQsceUlkxpe15pnWl5aIf580mOsHl5luSdJDc7tGe3tb06Yx4ip21zgOR4wbZJ"
			.. "ffedOlazMkJy4ZSEYJhfoATRSDl3VyOAsn4WJ/T+hiKCzJg3aNuJQHs8lG4E9GQGSI2TXNCSEIxV7Sf5siGGBs4yYL6h"
			.. "A/u6RPzDzSy1seYPG8b9eJNNaKCjeUR5qQapzXpcHUDYotIIrtwQeY/d9io4TzWSd7t3RGM0K4n2myuBKbMWT1Pjkhu1"
			.. "T78/IXkJyWUkH2kioKet8aoyA842LNF3lDH4iNKymORPC2geI3laRIP42dftaBWAX+jWVTO/94nI9a7PVwB8C8AiACcD"
			.. "OAZgF4BtIvKU35cTbjBhMEsHRSS3uEP7DwEYBnAegH4AhwD8EcBWEdnh6FkP4LqA9lUisjHx2Ez9HzBwNK3hPSTnqnr2"
			.. "qErXWjCotartbZ+K7etKU01p3GNsSILU90fLoCcITALAWSZwmeqeFpF3VIINjwT97GlIK9O6upnNzwK4FMAFAAb1NfsA"
			.. "7ATwexEZtdroiPZaRAt0tM87JH8H4AqlPfExz/FYigQngrpTkrqSlAQzHQGpPnOxvUz35FsBrAAwu2Dc/5DcBmCtiOy0"
			.. "/d0YeUm02dJqy3ut7AB3OS8u1zjeN621bkH9byZ5pMmuYa36EZK3tLAMxBjwYaU1N8uYJH/cdCcwAhgqgKRHSa4h2dvM"
			.. "qpt33eusdu72+IYbx+4q9zYj2jA+g+TtSmMEwYeqCMAGMV8KgE8q2zTaE2qCmfmbChjPC5BdJIjVJegx0TuH5JMBBE+0"
			.. "v0iyt5LmGuIXGzjaCGDtJgNaJOi/UGfD4noLaf+i2H6z3nsInfodVX9ErBBcHGBLAJ8bRviLW4XDiYmrzExEQcvvBp5d"
			.. "6vvrAg0aJfltkv2mT7/WjRbM4K88A2aJXVkSdJ0kedVUHSJrD3YFhOUkX9D9VxzzZ5M85ByUXBk8J9rz9f/ntE3uHK+D"
			.. "JM92Y4iq9R8CLU0aNlQJAlcQwikktwdr+BjJL1lAYjSHgeqv1Od93h0m2af3lxf0XZVocq76scCG/MZEk9sLphqLv8Bt"
			.. "L2mwYUNYEsA6Myup3WvKeK3AcKY13Wc0LjPati4YZ7mblFxtxnmW9naDog0leBzAQYcOAWBWgCQHA7z/NxGZKEp6GmA1"
			.. "AeCvga8wGCC5k9zYojTuV5obnY4Ks2Jd15QqAujR2RlQCEvnRR4KvMt9gac336xzKQM0AOZ7L1Hf6T3Yw25sKo0DSnNP"
			.. "WwLQqOokydkA1qorStN3AsDuQBNeNU5IcknnAxhWHN8bxAR79dmwtk1ubHrPzkDrdivGr5n6fgBrSc5W2mvt7gBDBqj4"
			.. "bfClhLA6tA2eQ3J3h7bBXcZ3qbfKfFUgdMUUgdB3Utha287Uut0dBkI5ye9NFQVe2gQKPxalyNweXQaFX1MIu0Xv24HC"
			.. "mwugcKL9a5WE0IIz9KQ6INPhDN1U0Rn6bYkzNJLAV6kzZNRqaYk7fLta6qru8LppdId/RPJwgTu8rJV4wF0uRZ0Q1lQD"
			.. "IqsNYVUCIodbDYiY+2UaUPEBkburCCAR/KgjlCQfTwnQIuZ9vYvULNSzQgdKwtwH9GzQwiJBl41tziVsDeh/NBJoEVDo"
			.. "C+r+bULXrBoUNcHKVwFc+WEFRbWeAThLpbdKejxJ920FFTQg4xua2Hw3pcF9VNZg+syBqSxJXhkcbaaFqY+I5D6O7wKx"
			.. "Fizlmpb/uuEnpeXfinIhRRrwIoAfKPMJyZ0BYI0mRiwBX9XEyIWaGHlPEyNPiMhTKSxekBj5AP9Ji5wGLDWJkRkKgV8p"
			.. "SIys0fMCuZk8AfBCK6e7ylJj6zVcdtlxlBq7TGlaX0DzWyRPrUTDcZQcvaeDydEbK0Nilx4f6WB6/OddkR4/Dg5I3NjB"
			.. "AxJ7Wz4g0eYRmTvURyg6IjPe5hGZx3SMqkdkzu/UOaGZJK8l+RzJf6rkJzQLuyWd5nTGa8eHfEhquY49prQ0lLbnlNb2"
			.. "Dkl5IZj/80guInkBybn+hKhhZpDkG8FS2VAigA2Bar+he3sKiPa4MQeUlkUk55XR3o4QpMiC2nB4EEneYOxHMlDb/W5g"
			.. "rP92Z1BJ8mdRhLfsfELacTp2UtSlvGseuARdEiQ+GEHSdFCSZO4OSkZw9VA6WepoyoK0OCLk2LYAimBoeTMhyQMuhggA"
			.. "XyZ5pp4NTiUjeZaiydQ2074H9F1SMjlTjkx3Zo0Uh8p36OzUDS6fC2ATyYvNcfmLAWzC+0dwc9fn5a4Lv7sPJl4v2NZy"
			.. "88FE/rH6YMJZ9mtOuE9mHKSWKX40tTE6f9CNQkhB1gdPqM/mCtzblSSfMed4/IeTz6QU+nSt+4/q09kvAvgCToRPZyPD"
			.. "2G6brtOAQBuOm8/n/wfBn41W9KzOUAAAAABJRU5ErkJggg==",
		["lucide-shield"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAFpUlEQVR42u2bTYiVVRjH/+fOh1SWFY2uSoRqU1ZmCTr0"
			.. "MZrKRNmqolIi3A0uK9tkCbVq06JVZLVoEZSzqcAkUChCKSPNggqKRGs0Uwg15+PeX4ueU4+nc2fu3K/3Tt0Dl/f7nOf/"
			.. "P//nOed9z3ODCipAkFSyw0oIgSLsCAWADpJCCKGcXOuRhCTaSUZoE/BSChq4XNKgHX4aQjidkhFCqGiuFiAAPQb+byKA"
			.. "QeBl4Ef+KT8BrwB3Gnh/f48pZ86ALnkQdv5a4ElgPxeWiv18+RzYClyfuojVHToReA70ZcCDwE7g9wTkFFB2BJTtnC9n"
			.. "gFHgYXOXf5ExlyTuQceej8cRfFRCjoyWuUhoRhQHrpO0QdJDkla4RyoW2Uv2XDzuqdJE2e4r2X0VdxzLAUnvSBoNIXzf"
			.. "6CgSGojiCyStlfSIpHWS5s8ApOTam5S0V9Jbdu9GSUOS5sXqk2dSIiXpjKSPJL0taXfLRpFE4gFYZRL/oQaJp1I+DGwH"
			.. "bsq0cwPwLHAwU2+tLnJH6iLNmLgIWAw8BexLGq7Ff38GdgBrgXmZGHKBDwP9wGrgVXu2ljjiy2fAM8Bij6HungfWAydq"
			.. "MMQPZ+PALuBxYKCWCF5lJBmwOnYB55PhM0e8t+EEsL4uJVjvBOuNQw7UTBL/CngOWJoBXVO09spIzt9odR+qwUXGbf+Q"
			.. "YQizUoKT/oAxmZuwxPLLDBIPTRhqUxdZYy5yrIpN0d4TUYGNEDDmKo3lnMnyCWBhOyYpVVzkKmAT8IHZRGLrWDMIOO6k"
			.. "FV1gpF6JN3EClpIxkrHz+EwE9NZpx5hV2C9pIn21benr61+TnLID1S9pQtJYPfXVK9U+M2SqqA8ZjoxoQ187CSgMdLNt"
			.. "Kul/XroEdAnoEtAloEtAl4AuAV0CugR0CegS0CWg2hsWmTeuvg7E0pd5K6zYr24CJiSdz5y/sgMJyNk0bhjqJuCMpJOZ"
			.. "81d3IAHXZM79KunsrAkIIQCUbGnpSEZaS53Eii6VxCZv65EQQsWwMFsFxGsHXaXx3HJgwIgqbL0eCGbDgKRbnd0R7Jcz"
			.. "4SzNEAAlaZ9texzjA5KGkkSnIoP4kNlUSWzdn1Fv7eza9grgqPvkPGn779n1UoEKiMt375tNk+6T+NGYWNHI+mCPbXe4"
			.. "Zai46jIBLC+KBAf+NlsKq7glO4DXPIZGCbjbpbTgGnm34UYat200sSmm3NzVFNvcSswnSUNxBWa43SQ48MMOsLft46at"
			.. "VLnG7nfA/fZbS4gqtXFprAQssLZzNt3XtE5xDZaA3QnTcbsjNthKEqIabf/1KrZ86GwOzQ44twB/JCluU37BFOhtIQG9"
			.. "th3JBOWy2XZzSwKzY36bG3J80Jl08aC3heCH3XBXSWzZ1rJ45IJhP7A3ExABTgODzSbBgR+0NsgEvj1mW+vc0LnCEpfA"
			.. "lAagk8DKZpHgwK+0unNtHgOWtGVO4lxhyBKXKkl+DsBvwNoIoJ4eMcVF8GusTpI8pYrZMNTWodiRsMkZlZJwFtgUe2U2"
			.. "PePvBzZaXSn4uL+xkMmYI2FkGhIAtqfP1FKv7T+f5CSm4EeKmomm/rklY5zfHwUWTTdXSMb4hW6KmxIb97e0etidrRI2"
			.. "ZyYlfp7wHbCuSk/7/XvcDG8q8/4xBWwutOenIWEDcCoZm9Ph8iXgUqeG+Ox8u5YOb76uU8ADHQU+4w7LgK8zPejlexC4"
			.. "1z07nCRJlzMK+gZY1pHgM0pYZP8UYRqXAHgDeDO5r5JRwE4fQ9TJJUmvf9rm5zk1kMk8T0k6D2zN1d3xJLhPaquAA9Oo"
			.. "oVqvf+Gm1WHOgK/iEhcDL7gs7jTP36e3jgMvApfMCcnP0iVut/f1HHDse8OK2Uyc5goJIRnrH03y/g8Dj3ng7VpvaPd/"
			.. "h+Nqk4CLJK22S3tCCOfSe/6zJSftouRe6LKWOuDv838CfXRMZlwKN1AAAAAASUVORK5CYII=",
		["lucide-shield-alert"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAGpklEQVR42u2bW4ydUxTH//ucmbbul5jyQiOhL+5KEyYu"
			.. "U0oqLk8I2og0XibtG+pFkfDkgQdPoniQkGBeqFCSSohUXKJVEpcQdauqNpreZ875ebA2y7bPnO9835lzZmR28uV8173X"
			.. "+u//Wvuy1gnqUwGCpJpdNkMI9EOO0Aelg6QQQmgkz+qSkEQvwQg9UryWKg0cL2nYLt8PIexOwQghNDVTCxCAuin/NxDA"
			.. "MPAE8B3/lO+BJ4HLTXn/ft2YM2OUrnkl7P4ZwD3AB/y7NO3w5SNgDbAwNRGrO0xHxXNKHwvcDLwC7EmUnAAaDoCG3fNl"
			.. "LzAG3Grm8h8wZhLFvdKx5+N1VD4yIQfGlJlI6IYXB86UdKOkWyQtdp80zbPX7Lt4XW/RRMPeq9l7TXcdy8eSXpI0FkL4"
			.. "uuooEip48eMkLZV0m6RrJB3dRpGaa29c0juSnrd3l0sakTQ3Vp98kwIpSXslvS3pRUkbpmwUSSgegEuN4t8WoHhK5a3A"
			.. "w8C5mXbOAh4ANmfqLWoil6Um0o2Ji4AFwL3ApqThIvb7M7AOWArMzfiQf9kwMAdYAjxl3xbxI758CNwPLPA6lO554Fpg"
			.. "RwFB/HB2CHgDuBMYKuLBW4wkQ1bHG8DBZPjMAe9l2AFcW4oJ1jvBemOLU6odxT8DHgTOyShdyFt7ZiT3z7a6txQwkUN2"
			.. "vsV0CB0xwVF/yJDMTVhi+aUNxUMXhtrURK4yE/mphUxR3h2RgVUA2O4qjWW/0fIuYH4vJiktTOQkYAWw3mQikXV7NwD4"
			.. "1VErmsBoWYp3cQKWgjGakfPXdgAMlJRju1U4R9LhdGk7lfsB9l7D1TFH0mFJ28soUpaqgybIRJm1OxBCCIQQGnZQhj2J"
			.. "DINlFCnLAKpQ2BSeZ7M/SdoYQjgYn/VSpp6uqJxvmW/T2NfteDs6014vd3u9pKxZD6+23aBxO4YlrbZnPZVpoMcARJou"
			.. "dIuduGpcWNW8ZgID/DK5lsjRl/2/fgEQ+r1D3W8Apk2ZBWAWgFkAZgGYBaAPhW6uL2YiALVEYfolS61AT5HppcGS7cXJ"
			.. "zh47n7AjSPqj4oRoMMOkZrsZZjsADks6mLl/YkXqr5N0QH8FQuba+TMVTSEn0yHTofRiaK+knZIWJPdPLdX9ITRtzb8J"
			.. "WCJpZQTE7oUK0ZzTMvd+k7SvYwBsw6JmAm+TtCjpmXMcxToFgQiCpE3pRknJhZWXybNom+lQawVsrYB5bM44qkXAUJWt"
			.. "LBfZrZuApbfWbOPzwoyD/bSdnrUC9hp7qe4QH5I0kmxsdmwO0UlVoH1se8RkaiayflDar7jtqxOAH92W87idv2rPSwHQ"
			.. "jSCmC9+9ZjKNuy3xH2NiRZX4YN1+17kwVIy6HAYWVVTgWAuzV1H+IguFNV3IDuDpFOgqAFzpUlpwjbzcaSMu7rgW2Ab8"
			.. "YCHzeicxPCfbWCJTTLm5ojIATuA68F7SUIzALCvakBP6zkw87+4S9SxzCnvZ3u1apMo1doNT3P9+aVRum8HlaPuCmZA/"
			.. "xoqYk8tEO87azsl0fVEwi9hu04RaL+kt+6bhfhdKetw8eTsQ4rNvkun0oN2bdCocRx1r63Fru5HItEHSepO5OxutrufO"
			.. "Bw4kKW4TPmAKDBSw/yFnUljmySmxdyf5fsB+RzNOuWGynVfFMRcxhbVuyPFOZ9z5g4ECw+s8s+HrgCPaDVdO+WVuuGsm"
			.. "sqztiuNr4wznAO9kHCLAbmC4KAjt7mWUH7Y2yDi+jSbb1IXpnSmc7hKYUge0E7ikoDm0zStwyl9idefa/Ak4fUqoP4kp"
			.. "jFjiUjPJzwH4HVgaFSjTIwZQVP4qq5MkT6lpMoxMGfXbgLDCCZWCsA9YEXulk57x7wPLra5U+Xi+vKfKZ0AYnQQEgIdz"
			.. "8/+Ca4SHkpzEVPnRviifsc9VGeH8+RhwchS2lRN0oM53U9wU2Hi+qp2f6TUTVjqPPJHkEwJ8BVzToqf9+dVuhjeRWX9M"
			.. "ACv72vOTgHAjsCsZm9Ph8jHgGMeG+O3R9iwd3nxdu4CbppXyGXO4APg804OevpuB69y3y5Ik6UaGQV8AF0xL5TNMONn+"
			.. "KcIkJgHwLPBc8l4zw4BXvA/RdC5Jev19Nj/PsYFM5nkK0kFgTdWdo76A4Ob8lwIfT8KGVr3+iZtWhxmjfAuTOBJ4xGVx"
			.. "p3n+Pr31EPAocNSMoHyHJnEx8GYLxQE2AIs7mTjNFBBCMtbfnuT9bwXu8Ir3KmGy1/8d/jtCY3sAS+zRxhDC/vSd/23J"
			.. "UbtfdA/9NAtNg7/P/wlaTCxQ0gRXxgAAAABJRU5ErkJggg==",
		["lucide-target"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAKpUlEQVR42uVbXYxV1RX+1jkzzMDIMCAWhso/CI0tNKmV"
			.. "Hx8bqn2wL760Gq22IEkFTexL01QwQkVjsZFoU4qN0MSWSdo+CEYitA9W0aCAA01BKxqldLCGf4Fh7tz79aFr42K5z7nn"
			.. "3pk70PQkO3PnnL33+tlrr7X2WmsLhughKfpTtEW7aYOIcCjwkgYTnQQYIlKucWwafopI5X+GAbrSCYCKX0WSYwB0AhgH"
			.. "oA1Aq37qBXAWwFEAHwM4YYnOm/OKYUBYbbvSJKcDuEnblwFMAzAGwLCMaS4AOAXgAwDdAF4DsFNE3nOS0VCpqHnFjbiC"
			.. "5BdILiH5MskzzH4qJMvaKjn9zpDcQXIpyXGWEUavXDbiLeFTSD5O8ogjoN+0imuWAbbZMfb5l8KYGsPhsqw6yatIPkTy"
			.. "3xGiLaH2XZ5UhH7lCEPC8wnJh0mOHHJpsIBI3kJyvyM8EFiOrGB4+kieUEI+0d99GX0DMyyDwvM3kt+K4dYQJUgyEZEK"
			.. "ySYAqwD8WD/1A0h1voraciua7wDYBeAtAAdV2x8HUNLvzaocxwOYDeCrAOYD+JKZo6zzJzp/GUCTflsDYIWI9AccG7bf"
			.. "SV5D8kWnyGKr8xHJJ0kuJNlaB7wWkjeRXEvywxwpC79fJHlNQ/SCIX4yyT0KsOQQCc97JJeTvNpLD8km3a9JRktDH+8/"
			.. "kFymc9PBrCguVNwmDyoT1L6D5ESSBwzxdkVI8jzJ1SQ7nKlKVWmKITJ1jPDvQv/UWZoOko8oLDqJCzgdIDnR4j5ghadi"
			.. "vzcCtN9wfr4Z12TGJvWsRmCGsTpN5ts8krtz8NlLcmwRxShViBdVZlsA3KzKrskopRTA7wEsFZEzimRZRBiQDwpJ/58N"
			.. "YC6AmeoSB2k5CaAHwLsA9gE46MZBla8ASFXZjQTwKwC3G1xgcNwG4NaglGt2oc2+fyxH7J/KcIrs71kkV5J8i2Qvqz+9"
			.. "JN9UOz+7wPxP5WyHNXXpAyN63zT2vOIArTMibkU1iP4Mkr+OuMNlRbDftZJTpsEN3kByRmR+C9czoWL8h0U16QOjrNqN"
			.. "0is7AJsNEuIBkHxAnRvvzMQ8w/6M71biTpB8ILJAYn5vdjiWjVIcaXEtKvorMyZ8W5ljgYe/o0h21eEZFvX8ukiOcjCD"
			.. "1Wgn2Z2xYCsKbQUz2SSSxyMHl3Mkv+YYlRhL8UqGj1B2bvABPeH9UdsOfdfntkrM1v/VODyJw+UGxdEfsI6pGZfcrWAm"
			.. "etxxMPxd5foFez2S5KuGQEYU0x6SD5L8CskREdgj9NuDxuT6OcLcrypMqxMCTqszcH8sVwrcSvZEjquHVMwSIykB6B9y"
			.. "LMUHJL9n7bhVYlaZOT/ibh2bpeG77EnQzNWuuHr8e4xvkOSt/r1uH4W/92WI/v05xG8h2ekIs56eb4lzeDp1jiwm/DBj"
			.. "KyzLoGFJphQYJHYY5VMxB5sOh6iQnE7ypDuUBEQ3GcSqeoZZnp/23xQxc2XVU1McTkJytOJMR8t2u21i4j/N2G2rgX/u"
			.. "Na/+/U2GpdhiRdObLMOUsdqavCJ2Sjk1J1Cv4ddn4LY2YonOkJz2uW1gROcud8wMnF5gEAkAZpL81PWr6NF1nLfXzo9/"
			.. "WpVij7Y9+m5e5BySmO1w2MGqkDxtHKXEMH5hhA6SvOtz28AwYH3EFh8M53knmg+7/Rj63xlW2BHSpkT2V/EBniHZ5saG"
			.. "ue5xsALslZGt1qq4ex9k/SUMcOK207mrJPmc07aigHY7lzM4Sc1uPyZK/LaIm2qbFdVtOsbPM4zkPkdURc8ZTfYYrThv"
			.. "NIwKOO60kmnNQYfG7X36aq99p6eq6wBc70JUAPBbESmZfqKnuif0NBlCYKlPhZl3Je37hI61c/UB2GTGhszT9QBmhn5Z"
			.. "uOvvqeYUenECuONp+AaN4QWAoe9cAC161AzI9wF4+bNddTF+eCOApSaGJwb5VFti5m/SvveSvFHnSHROURh9hmEVzTDN"
			.. "NcTS4W4XerTSCgBiGTBOiaKZqKQBTJj30PO8X8H3ARyKMOseg4CYb68DWAxgif4WNy4FcLcdpyt8SDNHHv5Ml2SFxhhK"
			.. "Zk4qjSHBItY7a4s4iGc1euufzgiwIyJyPqyWiJRJNmt0FyZinAB4A8A3ROS8isvzAP6ifSsG4QUkm0WkFPSAiJwjeQTA"
			.. "LLcoEyJ4HlcaOtz7EYiIRmuEqyUVN09sRwTYqci7URrq9uM3KLNaSLYoI56NSNp4naMIrI7I+D6NEHm6WmMMuKJT7UVC"
			.. "GfUMsgw4H9GYzS6TKyaG55/2jJU6Ghm/hORwEbkgIhdIDldd4Bl5NEey/HMyMn6YiWFaunpjDDgXmbRNMzb+6YkQdS3J"
			.. "ESaYmapJfMOZLepe/zPJxSQX6/6f5/oAwOu6/1MTGB0B4IsRYnsieI7J0G0XaW0ywD7W/HyL2S/Nug/3OWD/yLCv0wHs"
			.. "d6boObO6NN8WaEPkW4g6b7TfSALADIWFDJzgTHuzs2wXrGVLnMmwoh1s/OyIfe3WiRKD7DAAi0LfYL9FZBeA9WrW+g2h"
			.. "FR1XNpqfJs+4XkR2mVxfcIgWKayykeJexcmb4NmOFgA4cYlpL+AKb6zBFe5WdzXmCr80SK5wdwFXOLi6myKu8GuXuMKa"
			.. "xEiVy/vdfgWA+SRbTelLKiL9AF5wXl0FwBwA39W5Ul0xishZALcBeFr7Be/PtlS/PQPgNh0TnJ+A3x0Ko+KcqxcUJ6sr"
			.. "Wo0PYiV9v35PLyZLChyHF9ZwHP6o4HF4tzkO7x7AcfhTkjNrOA7fGTsOVwuIrM0IOjybERDZakSy0QGRDTUGRKZG44Jm"
			.. "/2yPhMQOZ4TEpmnS4nKFxI5lhMQ6FOdiITG3DZZkBBSXZQRFl+cERbeSnDCAoOgEnaNaUDR1f5fXExQNBI3VaqzBCot/"
			.. "SPIHejCqJSz+fVMZEiN+c0ZYfBTJ92sOi2dkhH1yYfUAEiNvk/wRyTk5iZE52mcgiZGf1ZUYcUpnou6vWGrshgKpMas/"
			.. "KpHU2EENv/9J2w59VyqQGnslJzX29ZzU2LVVU2NushUZGr47JznaTvL5BiZHf0eyvY7k6EOF6wTMfhqZkx7vqpIev0/r"
			.. "/wYrPX6M5PIq6fGujAX7e03pcQdgUR0FEokpnf0lyVORAon+jOYLJE5rqH5qho8QYK0btAKJyFZYk6Ph1xUoYblOt9Ob"
			.. "pror7zmvfVeSnFVg/nU5luLRaqJfpEgq0SKpWzKKpDZrkdTpgkVSczSs3mkCG6f0NPqOKZJilSKpdj1lfiejSOolAN+u"
			.. "u0jK+eNjr7AyuflVyuT2KM4y4CLqGgole9UGj25woeQqU23W2ELJiD6YZDifVyp7/yCXyl6t7m21UtndJCc1ul54bMFi"
			.. "6cMkf6EFz8MHUCz9pMn15xVLbzWubmHi6y2XTwE8AuAnRiEmOeXy72pwdI+mq3oyyuU7Tbn8vBrK5R/Vcvlyw8rlMy5M"
			.. "3GyytZfjwsT+cGFiUBReLUwwW6KN5E8H+cpMqcCVmRUkr7InwqFPxVyqoSfrKfKfQ3BpakoMh8uTj8q/Nnd6kK7NbW/U"
			.. "tbmhuDi5EJ9dnJyu+fmWjGkuaG7CX5w85FZ80C5ODvXV2VCcMF5T1MNNXvKcJiyO4r9XZ1lkzis6o/t/eXm6gPm8oq7P"
			.. "/wes7yEIvs0D3gAAAABJRU5ErkJggg==",
		["lucide-tornado"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAADYElEQVR42u2aP4sUdxjHP9/ZkxijiRK0MMVVvgIF5cJB"
			.. "Om19BcYEy/MFCFbXpI+1f3stD1IlxaUIpEkVSCCoYHOoScRLvLvdb4p9BibH7s7tzfx2Ztd5YFiYZXn+P8/3efaBjjrq"
			.. "qKP3mDTpS9taCCUlT/0j29mieHmSLmURcAI4BgzmVPcM2Jb05kAGKIS8gNvAdeBDwGXGaqPjQ+Z/gHvAerz7X0rsN0BP"
			.. "Ut/2NeD+gtW7LyU9yHXMXy6NsBrAFWAvQv9I4f08Fvnd+LwCPNivSzYmJX4P42iO85+QXeHE30ZFvUZUSwOngSfAyoKE"
			.. "/4/AVWBrWAI0GNsFbEuSbR8FvgA+nvMU+Bv4XtK/uW4H6ZtiwWicTir5waKAocE4z6uiRbO2KzjTcGpjiFcahsYx2lck"
			.. "P2mwVWbAX1MXuSpDhW3ZPmN70+2hTdunQ7ZsWgtOOVnKwFpghF2gHxHQxNMPGVaAmyGbUhogD69zwZiGC2HOezdkYlrM"
			.. "kh2yZmwEvDwS77KGHhXk2DhMXVuatt1EtX0ELANfNTguF8fdu8CjkG2QtAu0bGFSuvBI2RF6LcIAh5alagQoNY+DiFGl"
			.. "9yuhV/IiNctJUjOHxW2EytPwVwrmAZUvMVyqnixsZlJ7/1fgjqSt5LB4Qthj+6Lt7QZh8fGAxaVGX0rgBYAbgQ/eJeAx"
			.. "EacELF6VtBHdoV8nEuxo0VKgK4JdG3zPgZBm7JGq/Nw4yjuM8nWmRN13C5qhIT4FehVSQsArSXt1FriUNSDvBmeBb4HP"
			.. "K/DMlx/PgVuSvrOdFf/jayUmiOdxzX3+te3lutIhS+j9AXAKWGV4a1B1e2yGy8+TwIW6IjhLmQLAW+BFzANVw3VQmCue"
			.. "FVKj9bD4su2tmsJ/YPubOruBEhshL4TLwPnwoCtE6x+SfprLAamtMFszNEIdvFx360uKA0qKrFvdx2cRpm04x025Dxh3"
			.. "P6DABT9Letro3J5q8In/6svuB7ZsX25LJNRlgF58roeSO7b7I56d+P4X2x80uUSp2/Kj7gc0hu8e8BnwUZNOyxLVlLL7"
			.. "gV6Aoh+AP5tcodW6s49LcwEPGd4PfM3w/4HiUjSPkk1gTdKgyUKYGgqPuh8Q0Jf0kkWmsspe96qstcPQhHQxHXXUUUcd"
			.. "NUv/AW8uaVbYgYQ7AAAAAElFTkSuQmCC",
		["lucide-user"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAFbElEQVR42u1bzW9UVRT/nfmoooBGGVFrYkqBlSvRkOhG"
			.. "ooaYmuheTf8Bw1I3sMMVIVHiHwCJtYFFVxpNhI0pKahR00jCRluNysKiNG2pMH3v52LO1cPldfpe352ZO3VO8vLuvPfu"
			.. "uef+7tf5GmBAA/pfk3SzMZKibVYAUC8nhwBIAVBEuKVQJikkqwW+rypY/T8DSFZFJNHyEIADAJ4FMAJgl362AGAOwNcA"
			.. "vhWRW37dfh31ipYfIvkOye+5Mc3qtw9r3Uq3ZkPote7Kb5Kc9zq5RrKpd1u29DPJt7J49sPIi47c+16nE5KpXmve5Z4n"
			.. "Hhin3CyIHgS32en9tNdxmo6vRw4IekCcsbxjBsCt+fdU8KbXIUdLJGdITuk1o8/ofZuSvK3l47aNmDt/yIye3/kFkkdJ"
			.. "jmbU36vvFjJAcLPohShBMOu+TvKSmc62I1+R3O+D5neG5H6Sl726jtclkrXo9gOn5JB81RM8MUdbQ7+p+Ueb2TRr+ruh"
			.. "dbJ4jdk2Y5v+k96IpSRXSR7U9/UcvOp6P6h1U4/nRFTLwI0kyZ0k5zJ28I+LjpiZUZMZJ8kcyZ2hdIMQKDohRgE84Rk3"
			.. "AHBuM4JqnXMZ/IYB7AmlyocE4BEANbXoHO8VAFfUuiti4TmL8AcAN42cKYA6gN0xAeDo/oxnNwEsuk4VAUDviwCWc7bV"
			.. "cwBuZzyrA7inBM97AQxlPL8VIwB/6siJGcUHAIzoei7SljsmR5SHdZwQwF8xAeDW/DyA6waAVMuHN+Ph0TqHjafIAXBd"
			.. "27JtR6MJXvBUV5L8TRUbyXN2G8uvQfJ371hNSZ4PqQmGWgIVHbEpMwMqABIAjwM46U6CdvqAvnMnwEkAjymPipkBU/o+"
			.. "HnvAKEMNkteMXW81uBPeKNfUvK069di8P5FhT6Q6I3ZF6SAx2tsRYwrT68gnJA+04fE0yU8zzGfH60hoO0ACzwIBUAXw"
			.. "GYAXAaypcuQ2LLcszgOYBvCLvnsSwPMAXtL6qZnijscFAK9o/Thd58YoGiZ5tc1M4AZeIX/kr5IcjtohkgHCPs+kXfMc"
			.. "HE19nhinaJph/MyS3NcXnc8AoUHyIzOi1hmaZDhCLQgkOWH8CP3ReR8ELb9G8kvmp2mSr2fxCk3SYRCkpdRJquXnAIwB"
			.. "eEY3vgf10xuq3X0D4HMA0yJC7XhHNzzp0my4K8RFchuAbfpzVURWN6rTtwCY2fCvXe+Pqr6vqrGTduuYkx7tD9LGAOoq"
			.. "SSfWPO6O/4eQM978gaLx/xB7SihbQEIIY+L/dfwX/9+DVvx/KICnaQHAT2jlD3wXRf5Aifh/WZol+W5P8we8qM4bOeL/"
			.. "Za948ge8+P8HBeL/Za/e5w8EiP+XpfXyB05vNn+gVtxXKYnG6sfVVq+aI6qiv5fRCmpcA9AsiXtdXWNPAdju+RaoMowD"
			.. "+FVEjjr1uZMen0NmpHPH/wO0P9qz/IGc8f/L68X/y14ez3b5AzMqY9j9wIz+2Gbi/6GO3J7lD5jzfsLL/Skc/w8gi80f"
			.. "+NvI0exI/oBxee8w573dgSeDI55/RmblD8yT3JFXN8iDkmOyF60ghzVOAOBsL3z02ubZDHmGVdZcqn4RAB7VIylE/L90"
			.. "/7XNK7gzf4B6tO8OCYCj+6wAel8GsOQ96woAel/y2nfPc+cPFAGg2kaQnlrjOWUtDcCWpAEAAwCKeY8Yi2O1TduFcgeK"
			.. "ALCoDSZqgaV6X+khACueLInKeKMThtB2khc9+/xYR6yvYur5MU+miyprLoNI8oKgoaoGgLfRygr9QkTOuEa67aq27ZIc"
			.. "B/AygB8BfCgifziZO+IHjJ2KyCqbYOw8LhLLX9pccpXzTG25P14OaECdo38AI26TAP0/asEAAAAASUVORK5CYII=",
		["lucide-users"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHTUlEQVR42u1b328VVRD+5t62CFgJyA2UIqLQmhjjA0KI"
			.. "xgcJaAwYw5OJCkLiq+FJfJHigyQmkhCFP0AxIGAMvBjjA7wQAohoUNBgYigVFH8URcBW2t79fGCOTA9n9+7e3XtLpJNs"
			.. "9nZ3v3POzDlnZs7MFBincbqtSYpsjKRomyUA1Mv1IwAiABQRZmy3pHjWg284kRSS5Qzfl1VYaZmvG9/wFUCyLCJV/d0K"
			.. "4BEAiwDcD2C6ftYP4AyA4wC+EpFrPjZOsCJCkrO1zQsAvhSR4TT4Zsx6SX9PI/kayROsTd/ot3e7GQ7Npml7GclfFBuR"
			.. "/Jrk+lr4hjNvfr9I8qzH5AjJYb3b35b6SK6KaVP0ajNCHQ7gV4fwzZh5Ucm/6zFd1VmKDPPucs+rnjC2ull0TJj7NJL9"
			.. "RoAh/DanExouBKfs9P6+xzgN43HkmKDHyHbbtlnaJZL7UuA/MJMijRSA25ebzLK0A3J0heQRknv1OqLP6H0bkRzS35u8"
			.. "PpwgOrWNqzF4tzXeirMaRTFf1vsSM9M+8/0kN5CcF8DP03f9ASbcKnoiwfR1kexJwEcklzZECGbft5I8apajHcgxkt3+"
			.. "ivEHQ7Kb5Oce1rV1VPsYpQ88BdmVgD+mirNYfWBmf4XXcdWYtop+0+LvRbM/W/TvimJCba2wfXrCdPjpag5D+GdD+KL2"
			.. "/ofe3o9IDpJcbByhWm05JhaT/MdsIzeLO5OWseuD5CLtOzK6ICK5p9BtYJZiu7H3VgPvyipxs6J2BSxJL8m7kmy7we8I"
			.. "WIdzJKek9Q3SSMk1Mh9Ap3e4AYDd9ew3xXwUaG+2utGJrrri9wS+6wDQndbVzyKAmQBa9ETnsH8D+E5PZ1lOaO5EdwrA"
			.. "oBkHtY+ZNRhw+G8BXDH4CEA5BT6TABxNtAPQ+xW9kFUAev9Theg/n5QSfzWm/zvTDiSLAIYDz+4A0JbjZGnxtfoKUWsM"
			.. "fqgRAvhDpSwmODEFwL0mEJK6X8XMA9BuZs8FUi6mxM8BMM0bF1LgMwnA7fkzKgQxzwXA0/VEaBTzlLZR9QTd6/UdgP+H"
			.. "L5nvBMAlAD/UwNdtCg94ritJ/qSOiaSxvebkVyH5s2dWI5L7kzw5g59K8scA/mAWT7CUcaXsNSugpDM3C8AWZwmS/AF9"
			.. "5zT4FjVZVdO+ANin70sxeDf7bwO4Jwu+iBVQIXnBnMutC7rZd1v1eFt27rF5vzlwnoh0RVQCAZKyh38z4AZHJH8jOaMh"
			.. "ARLjfa0LRGgcI5+QXJDQxgL9hl7cwLW1LsmrJPmwiQ9UA/j1Wd1gybgKRB2VTwEsBTCifzuF47bFAQCHAPTpuzkAHldM"
			.. "i/kWpo39AJYrnhoMdUHRVQCeV/yEGPxBVYrDDQudm0NRJ8nTCSuBNaJC/sydJtnp9eHur6fAnyE5t6EBkYAQurwj7YgX"
			.. "oBjW51Uvpkfz3B2lu2KiQe0kz+u3QzHhsO9JPtgU5gNCqJDcaWYkMsxWA4FQKwQqtuIP3gjgLjWzTgA+/mOSHU1lPpSx"
			.. "IblS7W9aOkRyZY3sjxPyGwH8UZLPJeGbkhlyilFEIv39mCqyhQDmApiqbuolAGc1M/QZgEOq3EpJCsuYspdVwfWpAj4o"
			.. "IlX3Po/Ck6JMpJ+iIjnRnCAHRWSwFiZvn2MmADNbLotb9WdF35d1RURZZs15kPYcUpSZkwbpB0k4AN1SJPXsedyc/y9i"
			.. "HLdu/UDW/H8ROqVZ9QOSRdmQbMP1/P9C3Mj/t+Xk95oGMHoBfIH89QPHRWQkt6LMkf/PS3nrB06QfJXk1CR8aiWWMv+f"
			.. "94qrH1gdMyaXqpuQUD/QS/IF+32Wma8n/5/3qqd+oKIxgKT6gXd8fE1llyP/n5fy1A9ECfj34rZDSyDYWNVc/Ro9a5eN"
			.. "iSrp31cBnATwa5YQdAy1aSLjIRPPj4ypHQbwEoBzIrLBuc8mZvCKYp4EMDmAHwGwluR5Eekx+NiIzxIvyJgq/1+A6Zuf"
			.. "s36gm+RGkhcz4/Pm//NeAUaS6gdaatQPPKBjDeGP+PUH/uw/U0/+vyBHK239wPJQ3DCAP5kab2zqTk9ikebwU+f/CxCG"
			.. "y/8vNvn/euoHHo2pP9gxCu+Fn/oC2j5z/r/ACHTe+oHdAevSR7Ld4UsYnf+fFXCT9zS9EhOJ9QOdyFc/MEt5BYBRAuhQ"
			.. "s2gTlQMATtWR/8/Nv6kfGMDo/H8rgBk1BODwJz28qz/osAJwNMl85JgdAHDZPG+aAPT+F0bXDzianBJ/2eAtX5Ntzs9J"
			.. "sZzQ0FiRHTQTHLisVAqtgNuSxgUwLoDRv9mswGmOmCUzjCkOXwoxfcmc+kb0PqSWYKxoQE+DbkxV3CiDSYsf8niyeNqD"
			.. "UDvJw975vCfJ7WywI+Tc843emA7rWBMDHAbfk4QXL7g4HcA6APcB2C8i24tIP+XJLei41gJYhuuFWttE5Hc35pT4NYrv"
			.. "BbBVRPpvwo+Fu1t04qUevAReOL0gY/YvaeHDjVN+UR2Jk1z4cRqn/zH9C4B2pX2s9aYVAAAAAElFTkSuQmCC",
		["lucide-wifi"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHB0lEQVR42u2aW4ydVRXH/+ucsRdbBhxEILSN4dY0WFAa"
			.. "y4O8lMaYCBiJYNCChIQ0QAIJ0fiioIRogMiDlkDgRcFIAB98JNEID5iANHLRCinRQihDoVLKpS1Me77v54Nr19Wd/c35"
			.. "ZubMpXBWsjNnvrO/tdf9to80hCEMYQhDGMIQPqlgc3EIYOG8fmfiS2bGUSkAZ7jj+Gszq6eJp+N4cDwsWAEEYqucUBfI"
			.. "ZySNSfqcpGWSlkha7FsmJH0kab+k3ZLekbS3AU9HEtMV6kAFkAgysyp7fqKkL0o6V9I5kk6TdIqkUWd+Mtgn6QNJr0v6"
			.. "t6QXfD1vZruyc7oztQybgbYtMg6slfRVSV+TtE7S8W38PKNlMnr2SHpO0p8k/dHMns8EMS2rsGkwrnQQcIqkSyR9W9J5"
			.. "khZlTFYZY5Z930QLmaC62fc9SU9LekTSH8xsvETfQIOaSzn9/wXgl8BujoSerzqsXlgV/aHK3inhirAbuNst8LBFhMwz"
			.. "MwsAusnUgdWSbpJ0RfDl5AadoLW6oLXczyfCu10PiMsncZkqZJbcOiTpgKSHJP3CzLbntE9ZAC5BM7MaOE7S9yXd6IFM"
			.. "GUF1RkyCNyW9KGmbpJc9qO2R9K4TXAfhfTpkitMkrZZ0lqQ1kk7O8CbX6mQCl6T3Jf1K0l1m9q67BVMKlMmX/PNFwD8z"
			.. "M68zc43fPQ3cBmwEPjsA9zse2ADcCjwFHMrOS25VZ7S8CFxc4qmvyfvf5cCWSRiP/rwDuB1Y1xQ/wuqEZb7is7jXCvi+"
			.. "BPwc+FcWN5oEcTewPPLWhvm1wNYWyJ8FrgGOzfFMJRC1CcDASPZ8FLga+FsLJW1NQbJRCMlEgG8Cb/uLhzIpR/P6XiQq"
			.. "aXcO+opOlpG6wJWZm0ZaEw9vA5cU3SEwvzloOPdtgP3ATz0oTjnlzHJqHgV+4jQ20d8DNh8hhMD8GmAik2AdPv8l+vhU"
			.. "GA9+3m25OlPEHQWxzmlNfNQZTxPAmsO8B7+/PDOZKME7gEW+b6QNcZHhGWi529a1XBAj/nkRcGfBAhJvlyf8I6Hs3Ob5"
			.. "dSTk9AOSNpvZ70Jh0WvRBh9RlwNLJH3e16mSTpJ0rKSlvuVDz9+7JO2Q9KqkV8xsIu8/mpoff9ZzGg9K+iHwgqT7vcbA"
			.. "eauc1/+X3MENrvdg0QO2Aee3Nfdc08BK4CrgN8BLwAHawwF/57eOY2XBMqyNWwDnOy895+36pkBo/ncFsB5Y2iZ3ZkVT"
			.. "F7gQeBR4p0WdX1qlfmEv8HvgG1nm6bRM60udpxXZhKqZmX4HZFLuAN8B/trQHFWhoakaBFEV9pWan2eATeHsftbQmqcY"
			.. "vDptkQJfAR4vaLkuaL0t9BrK3GgdTyQXbamsTmmPTScym1kFLJZ0qzdJI1ljkxqUTnbGIR95veUN0UF/vkjScZJO9JHZ"
			.. "p7JOsM4ar3ROJekuSbeY2USb7m+mxUcyu9XAk4XyuC5oejtwn5vt2cBYSROuoTHfs8nfeblgGXXh85PAma3q/RkOPeWd"
			.. "2XjIq3Wh/PzIA+HXgWWTmOXh1bBnueN42HFSKNRSbh8HNkyp85sG8xcDH0xSatbAA8A5TQVNE8NZZ9gtpNWzgQczC8jP"
			.. "35da4IEJITC/ytNRznAVOsONhUrQZnC25ZUgcIGflZe6vZAyVw1MCMHvL8vKyWjyW5Kpz1ZXGLtAYJn3+blLJNouG1g8"
			.. "CBawvsHkr2uqBvs0RSPZatUEZY3PdQ0usX7QbpD8844g7d3At9oWI/lAo0UT1LYIuzRMpyun0QY2FS4cvl7SSklbzey1"
			.. "yXJvfoHiRJ3qA89Vnvslaa+knZK2S9qRmp1+Fx6hJlkl6cuSdprZM3Nxy9um+oqmejrwIx+Y7p+kAtzne34MnNHGtQql"
			.. "7uwOZ4IPd1rEjRXAPcB7GaOpYDrkKxY1Cd4H7k2dYL/z5mok19pKgO8CbxRG2HlT1NQEJdgFbJoT7Q7IOgz4WTaUbLpH"
			.. "KDVBpSoPH4XbgtByH7O/uYGZKsvb48A/fI0Xvi8J7eZZKXUHaPbHBGaqQsH0HPADv9wYAxb7GgPO9e+eLRQ4VRDaMQvO"
			.. "HYIARoMADvoC2ANc6y10P1yLfe8efzfhSQIYXZDxoOACCf6eXV2PZNdisQmK4661/m6EgbuADdoSzAzgakkbfcK7xcz+"
			.. "48xV/W5pXbNdM+sBJ0i6wYunP5vZr9MZOppgOhqbq0A3Wz+T6/ooq3GOH+4Q1GIPyn6TdFRD00BkPmiZl0tNjxNLJG1w"
			.. "Gp4wsw+PSv+eZlt9QrjAxBugkxZ0pTfgqfJtWY4HuHNWp7oNMNfSTuZ9ht8RxPuC07M9H0sBpJjzmP53+RHXY/MVl+Yr"
			.. "DtwCvAbs9F+Adacyyvq4CGM0/4HVJ4n57lxXfQvWHTSEIQxhCEOYH/gvFlxyptMLKDAAAAAASUVORK5CYII=",
		["lucide-wrench"] = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAHKElEQVR42u2bXahc1RXH/2tmcm9MbmionzQRLSnSmhZE"
			.. "jPpgEkslFNQWc69grKg0UKT6Jvos5KWKDxJQMBH7Eo2B+EH9KC0t2rSBfvmF0JoISglJSaRoouL9mDm/PmTvsNzsM2fu"
			.. "JGfuuZINh5m55+xz9n/v/1r7v9Y619TQBpikeCh8Ek9Lwsw43edYA0G3JMnMegNc3woYimEnw5oE3IMGOpJWS7pE0kpJ"
			.. "50jqSjou6bCkQ2b2mbu+PcxEWAPAtyNwYLmkGyTdKOlqSWskTWS6zUg6KulNSb+V9JqZHdZiaoAFCgv4JvAgcJB867mj"
			.. "yJz/GHgMWB7ua00H33LftyTAe0DXgY1H7nc3HLE9lt6/seCBZcBON/i5AIoAMAXXr3VD/w+Apc6vVLbOqMGbWQGcL2mv"
			.. "pA2SesEXdcL21pPUDkfc8o4HBzgj6SJ3Tu6ajqRjkuYaaQJxUMB5wD/cqnvqx/Y/4Fng58A64FJgArgXmE38QOw3DWxq"
			.. "pAlEhwcsAf6QAR+pfhzYBlySucdPgBPOB3jwM8DmHPhGOEVn97/qA/6PwPd8H2fPU65PkVn5SacFypxta0EmIg4KuM45"
			.. "tiIB/zSwJAqgMNhO+D0ZVtiD9uCnnHAqA79sIalvQBvYl4COIHa561oeTAA/XQLe075dMumbgD8D7wedsGykJuEGcmMJ"
			.. "iHeCc/PgY5/NweFV0T5d+U6m/8LoBAfqN8nqF2Fw1yWg4/W3VKz8VAV4z5w5Z3qfAKvmoxPOBPhvB+/tBQ7AnhLwVwFf"
			.. "lICfdbQfBHwv42x/kTObOul/d8b2e8D10T84L90Cfp/sFMU8aT+TAY9zvs+PigER2A43gDiofwPjGbasCaufav4vgFuH"
			.. "XPlUMH0ETNQ+CU75/clNwKltr4T+G92qF27Q94TzY31WPgWfRo2eSZfH57bqAm9mhJn+Vial9a+SfETU/Er63AVcbGaz"
			.. "btI6ZtYNPmG3pHFJRcgo4e7dTWKGcUmr4v3r3g6WSlrhfsfnHXUD8p8HJH3g/hYn4FpJrwKrzawHjAXwk5KelTTmwBeh"
			.. "35eS7gsBkpLnrEgHVFdrlTxj+itpqZNsaZvZl5IejXm+MOBWiBB/IOkVx4QpSc9kVr4laU7SbZJ2hPMevCQtGVXkdy5w"
			.. "JEl0AGztp92B7cnO4b//DfilEzn95PGlwKfOB8RrflrrVugmYBx4zw0wbm0PhS2w0ydN9nhFyExJVDjpttV1JU5xQ5yA"
			.. "WkwgULplZjOSDiU2LUlXhuxtkfY7OS5aZnavpMdDoqPr6F048zBH/zlJt5vZ82GLJZhNNKHYPpf0n4xZ1KYDHk6ECMDR"
			.. "kBXK7sUJE55IdITXCHO5qND13Z3RIO+6yLNWHdAONNyYZHN7/fxAySRsL6E+wGdeIca4H1gVMkupBH9yVFK447K+aQ6g"
			.. "AF6uisx86ApsDf4kAjkBvAasSxgXP7eVhN831z4BGXnq01iRtnsHCU2TSRgHrgA2AN/J7B7x87IQ+fWSlPpBF37bqMCX"
			.. "xfPr5xOb51YsMZNI/SVOfvcSFtxf9/bXLyrLblVDJlfbScqr7b7/OkP9AvgQWFnb6g8AvqhKYLqjXTVIl2qLNr8CeCaT"
			.. "eIkmN1Xb6s8jhzdZlcDMTEo7OTqZyfsh8HZGPUbwT9WWChuC9p0SvbAe2BPSZ1uBiyqeuxT4EfBcxtY9+L+Eomk2LW6n"
			.. "C74iKmuFctbPgkLrmFm3pP+uED3GdkzS3yW9FdTkiXD+QklrJV0j6bvueh8Q9YKC/Kekm8zsaCzLNYn2VQnMQVpRojEA"
			.. "fufUZmsUtC+GAF+WwyscuDknZXvJb39dz03iw07utup0eMNUbPr1LzLl8V7m6JYw5Q1gY5VzbRrty3J4g7bjwIvATUkc"
			.. "MpB/syEcXszBjWVC0kEcnu+fOsxZSXdL+q+kH4dw9mJJ54YsThGc4RFJByXtl7TPzD7y4Ad5w+x0bH76NGhf1r8IzLk1"
			.. "8+yx8A7RBeHdgokyvTAKeTvdp2IzOST42N/H8+1U7papwFrrfCWFxmKIWt3mkhxe0Y85SYXZFqqyO1mh8KaGcHiV/Re0"
			.. "uRDz5gFp3z6TZtMU8GtDUmFYh3dLReq6eeCTCXg5E1p+fWmfgL/S6Wp/DCtymk37DIgHMlmVLnDHENq++bTPeP6dmddX"
			.. "9+dk5mKnfTqYWCmZyJS0DyWVH5PUdvF8v0LlFjN7IZXHTWbAdpdPi6t4IL7VEdSafS1oX2LLW0sAPem1OHDnMFFhkycg"
			.. "7gKrQ1m5l8TokQl7gP2ZUlWxKLz9gGbwyIDl6WJR075P8eEb7rX22QRotyQD21yRM99JcKbw18x/ZsRPz45Pan/zYoH8"
			.. "wfKQZPy4z7+rvAR8fzGCryo/ncqlA6slbZJ0haTzdfJNiwOSXjezN2tLRzXEJ7QH8RuLEZ/N0yTMKcb4f73FGa24nG1n"
			.. "29k2yvZ/C2Ki3DBBe1YAAAAASUVORK5CYII=",
	}

	local ICON_PACK_RAW = {
		["rbxassetid://109535175596957"] = "chevron-109535175596957",
	}

	pcall(function()
		local wf = writefile
		local custom = getcustomasset or getsynasset
		local isf = isfile

		if type(wf) ~= "function" or type(custom) ~= "function" or type(isf) ~= "function" then return end

		if type(isfolder) == "function" and not isfolder(ICON_DIR) then pcall(function() makefolder(ICON_DIR) end) end

		local A64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local B64T = {}

		for i = 1, 64 do
			B64T[A64:sub(i, i)] = i - 1
		end

		local function b64d(s)
			local n = string.len(s)
			local out = table.create(math.floor(n * 3 / 4) + 4)
			local w = 0
			local i = 1

			while i + 3 <= n do
				local a = B64T[s:sub(i, i)]
				local b = B64T[s:sub(i + 1, i + 1)]
				local c = B64T[s:sub(i + 2, i + 2)]
				local d = B64T[s:sub(i + 3, i + 3)]
				local v = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)

				w = w + 1
				out[w] = math.floor(v / 65536) % 256

				if c then
					w = w + 1
					out[w] = math.floor(v / 256) % 256

					if d then
						w = w + 1
						out[w] = v % 256
					end
				end

				i = i + 4
			end

			local parts = table.create(math.floor((w + 1023) / 1024) + 1)
			local p = 0
			local a1 = 1

			while a1 <= w do
				local e = a1 + 1023

				if e > w then e = w end

				p = p + 1
				parts[p] = string.char(table.unpack(out, a1, e))
				a1 = e + 1
			end

			return table.concat(parts)
		end

		local override = {}

		for name, b64 in pairs(ICON_PACK) do
			local path = ICON_DIR .. "/" .. name .. ".png"

			pcall(function()
				if not isf(path) then wf(path, b64d(b64)) end
			end)

			local ok, asset = pcall(custom, path)

			if ok and type(asset) == "string" and #asset > 0 then override[name] = asset end
		end

		for rawId, name in pairs(ICON_PACK_RAW) do
			local path = ICON_DIR .. "/" .. name .. ".png"

			pcall(function()
				if not isf(path) then wf(path, b64d(ICON_PACK[name])) end
			end)

			local ok, asset = pcall(custom, path)

			if ok and type(asset) == "string" and #asset > 0 then override[rawId] = asset end
		end

		if next(override) then Library.AssetOverride = override end
	end)
end

local PREMIUM_MONO = {
	Highlight = Color3.fromRGB(250, 250, 250),
	Toggle = Color3.fromRGB(232, 232, 232),
	Risky = Color3.fromRGB(200, 200, 200),
	BGDBColor = Color3.fromRGB(6, 6, 6),
	BlockColor = Color3.fromRGB(15, 15, 15),
	StrokeColor = Color3.fromRGB(28, 28, 28),
	SwitchColor = Color3.fromRGB(250, 250, 250),
	DropColor = Color3.fromRGB(22, 22, 22),
	MouseEnter = Color3.fromRGB(30, 30, 30),
	BlockBackground = Color3.fromRGB(9, 9, 9),
	LineColor = Color3.fromRGB(52, 52, 52),
	HighStrokeColor = Color3.fromRGB(58, 58, 58),
}

local THEMES = {
	["Premium Mono"] = PREMIUM_MONO,
	["Obsidian"] = {
		Highlight = Color3.fromRGB(240, 240, 240),
		Toggle = Color3.fromRGB(218, 218, 218),
		Risky = Color3.fromRGB(196, 196, 196),
		BGDBColor = Color3.fromRGB(4, 4, 5),
		BlockColor = Color3.fromRGB(10, 10, 11),
		StrokeColor = Color3.fromRGB(26, 26, 28),
		SwitchColor = Color3.fromRGB(248, 248, 248),
		DropColor = Color3.fromRGB(19, 19, 21),
		MouseEnter = Color3.fromRGB(27, 27, 29),
		BlockBackground = Color3.fromRGB(7, 7, 8),
		LineColor = Color3.fromRGB(44, 44, 46),
		HighStrokeColor = Color3.fromRGB(54, 54, 56),
	},
	["Dark"] = {
		Highlight = Color3.fromRGB(88, 101, 242),
		Toggle = Color3.fromRGB(71, 82, 196),
		Risky = Color3.fromRGB(235, 69, 158),
		BGDBColor = Color3.fromRGB(12, 13, 16),
		BlockColor = Color3.fromRGB(18, 19, 23),
		StrokeColor = Color3.fromRGB(34, 35, 40),
		SwitchColor = Color3.fromRGB(237, 237, 240),
		DropColor = Color3.fromRGB(24, 25, 29),
		MouseEnter = Color3.fromRGB(44, 45, 50),
		BlockBackground = Color3.fromRGB(28, 29, 34),
		LineColor = Color3.fromRGB(52, 53, 58),
		HighStrokeColor = Color3.fromRGB(58, 59, 64),
	},
	["Light"] = {
		Highlight = Color3.fromRGB(90, 90, 215),
		Toggle = Color3.fromRGB(70, 70, 190),
		Risky = Color3.fromRGB(190, 60, 60),
		BGDBColor = Color3.fromRGB(238, 238, 240),
		BlockColor = Color3.fromRGB(250, 250, 252),
		StrokeColor = Color3.fromRGB(205, 205, 210),
		SwitchColor = Color3.fromRGB(28, 28, 32),
		DropColor = Color3.fromRGB(244, 244, 246),
		MouseEnter = Color3.fromRGB(228, 228, 232),
		BlockBackground = Color3.fromRGB(252, 252, 254),
		LineColor = Color3.fromRGB(188, 188, 193),
		HighStrokeColor = Color3.fromRGB(160, 160, 166),
	},
	["Purple"] = {
		Highlight = Color3.fromRGB(168, 85, 247),
		Toggle = Color3.fromRGB(139, 62, 219),
		Risky = Color3.fromRGB(244, 114, 182),
		BGDBColor = Color3.fromRGB(14, 10, 24),
		BlockColor = Color3.fromRGB(22, 16, 38),
		StrokeColor = Color3.fromRGB(44, 32, 72),
		SwitchColor = Color3.fromRGB(243, 236, 252),
		DropColor = Color3.fromRGB(30, 22, 52),
		MouseEnter = Color3.fromRGB(52, 38, 88),
		BlockBackground = Color3.fromRGB(38, 28, 66),
		LineColor = Color3.fromRGB(64, 48, 104),
		HighStrokeColor = Color3.fromRGB(78, 58, 128),
	},
	["Red"] = {
		Highlight = Color3.fromRGB(239, 68, 68),
		Toggle = Color3.fromRGB(204, 48, 48),
		Risky = Color3.fromRGB(251, 146, 60),
		BGDBColor = Color3.fromRGB(20, 10, 10),
		BlockColor = Color3.fromRGB(30, 16, 16),
		StrokeColor = Color3.fromRGB(56, 30, 30),
		SwitchColor = Color3.fromRGB(252, 238, 238),
		DropColor = Color3.fromRGB(40, 22, 22),
		MouseEnter = Color3.fromRGB(66, 36, 36),
		BlockBackground = Color3.fromRGB(52, 28, 28),
		LineColor = Color3.fromRGB(78, 44, 44),
		HighStrokeColor = Color3.fromRGB(96, 54, 54),
	},
	["Blue"] = {
		Highlight = Color3.fromRGB(59, 130, 246),
		Toggle = Color3.fromRGB(37, 99, 235),
		Risky = Color3.fromRGB(125, 211, 252),
		BGDBColor = Color3.fromRGB(9, 13, 22),
		BlockColor = Color3.fromRGB(14, 20, 32),
		StrokeColor = Color3.fromRGB(28, 40, 62),
		SwitchColor = Color3.fromRGB(236, 243, 252),
		DropColor = Color3.fromRGB(19, 27, 44),
		MouseEnter = Color3.fromRGB(36, 48, 74),
		BlockBackground = Color3.fromRGB(30, 42, 66),
		LineColor = Color3.fromRGB(48, 62, 92),
		HighStrokeColor = Color3.fromRGB(58, 74, 110),
	},
}

Library.Colors = table.clone(PREMIUM_MONO)
Library:RefreshCurrentColor()

task.defer(function()
	pcall(function() Library:PreloadIcons() end)
end)
pcall(function() Library:CustomIconHighlight() end)

local IS_MOBILE = Library:_IsMobile()
local TAB_TYPE = IS_MOBILE and "Single" or "Double"
local TEXT_SIZE = IS_MOBILE and 16 or 14

local Window = Library.new({
	Name = "OTASE",
	Keybind = Enum.KeyCode.RightShift,
	Logo = { LOGO, true },
	TextSize = TEXT_SIZE,
})
Window.AlwayShowTab = true

task.defer(function()
	for _, d in ipairs(Window.Root:GetDescendants()) do
		if d:IsA("ImageLabel") and d.Image == LOGO and d.Size == UDim2.new(0, 45, 0, 45) then
			d.Size = UDim2.fromOffset(34, 34)
			d.Position = UDim2.new(0, 15, 0, 13)
		end
	end
end)

local BTN_BG = Color3.fromRGB(234, 234, 234)
local BTN_TX = Color3.fromRGB(15, 15, 15)
local BTN_RISKY_BG = Color3.fromRGB(200, 200, 200)
local BTN_RISKY_TX = Color3.fromRGB(21, 21, 21)

local RT_DIM = '<font color="#8b8b8f">'
local RT_BRIGHT = '<font color="#fafafa">'
local RT_ACTIVE = '<font color="#ffffff">'
local RT_END = "</font>"
local RT_B = "<b>"
local RT_BX = "</b>"
local function rtKey(key, value, isActive)
	local label = tostring(key)
	label = label:sub(1, 1):upper() .. label:sub(2)
	return RT_DIM
		.. label
		.. ":"
		.. RT_END
		.. "  "
		.. (isActive and RT_ACTIVE or RT_BRIGHT)
		.. RT_B
		.. tostring(value)
		.. RT_BX
		.. RT_END
end

local G = {
	version = OTASE_VERSION,
	uiLocked = false,
	targetOwnTeam = false,
	linkSpectate = true,
	selTarget = { type = "All", model = nil, mainPart = nil, name = nil, island = nil },
	selIslands = {},
	spectating = nil,
	activeModule = nil,
	moduleSync = false,
	moduleToggles = {},
	ringToggle = nil,
	autoFreezeToggle = nil,
	statusRpg = nil,
	statusFling = nil,
	statusBomb = nil,
	statusDef = nil,
	statusAak = nil,
	statusDpl = nil,
	statusVly = nil,
	statusVeh = nil,
	statusUtl = nil,
	uptimeLabel = nil,
	moduleLabel = nil,
	targetInfoLabels = {},
	targetSections = {},
	tSync = false,
	VEHICLE_LABELS = {},
	VEHICLE_RECORDS = {},
	PLAYER_LABELS = {},
	PLAYER_RECORDS = {},
	GameEvent = nil,
	aimPart = nil,
	PLANE = nil,
	DCS = nil,
	BC = nil,
	GUNSHIP = nil,
	broadcastTarget = function(...) end,
	getLocalRoot = function(...) return nil end,
	setAimTarget = function(...) end,
	stopSpectate = function(...) end,
	RPG = { start = function(...) end, stop = function(...) end },
	FLG = { start = function(...) end, stop = function(...) end, releaseRingParts = function(...) end },
	BMB = {
		start = function(...) end,
		stop = function(...) end,
		setMaster = function(...) end,
		unfreezePlane = function(...) end,
		autoFreeze = function(...) end,
		reconcile = function(...) end,
		scanPads = function(...) end,
	},
	DEF = { setMaster = function(...) end },
	AAK = { start = function(...) end, stop = function(...) end },
	DPL = { start = function(...) end, stop = function(...) end },
	AIM = { silent = false, radius = 130, rifleAura = false, rpgAura = false, loopKill = false, prev = nil },
	TUR = {
		full = false,
		airShoot = false,
		airAim = false,
		ships = false,
		islands = false,
		priority = "Closest",
		gun = nil,
		fireLoop = nil,
		engaged = 0,
	},
	VEH = {
		autoBuy = false,
		autoDef = nil,
		lastModel = nil,
		lastDef = nil,
		DEFS = nil,
		getDef = function(...) return nil end,
		spawnAndSit = function(...) return false end,
		reSit = function(...) end,
	},
	ESP = {
		players = false,
		boxes = false,
		names = true,
		health = false,
		dist = true,
		tracers = false,
		teamOnly = false,
		vehicles = false,
		vPlanes = true,
		vShips = true,
		vSubs = false,
		draws = {},
		highs = {},
	},
	VLY = {
		on = false,
		speed = 150,
		reload = false,
		bv = nil,
		bg = nil,
		conn = nil,
		part = nil,
		joyVec = Vector3.zero,
		joyY = 0,
		start = function(...) end,
		stop = function(...) end,
	},
	UTL = {
		god = false,
		respawn = false,
		capture = false,
		gen = 0,
		deathCF = nil,
		antiAfk = true,
		conn = nil,
		bringPlayers = false,
		bringPlanes = false,
		captured = 0,
		getIslandModel = function(...) return nil end,
		getFlagPart = function(...) return nil end,
	},
	DIAG = {
		enabled = false,
		gui = nil,
		label = nil,
		frameTime = 0,
		lastTarget = "none",
		lastIntercept = 0,
		lastState = "idle",
		lastReason = "",
		bombCount = 0,
		hitCount = 0,
	},
	THEME = { current = "Premium Mono", accent = Color3.fromRGB(245, 245, 245) },
	PANIC = { hotkey = "End" },

	stats = { rockets = 0, homed = 0, flings = 0, bombsHit = 0, blocked = 0, engaged = 0, captures = 0, spawned = 0 },
	RPGSTATE = {
		active = false,
		dock = nil,
		forceField = nil,
		noclipConn = nil,
		fA = nil,
		fAP = nil,
		fAO = nil,
		fConn = nil,
		height = 40,
		rate = 0.03,
		batch = 10,
	},
	FLGSTATE = { active = false, ring = false, ringLock = true, lockCenter = nil, targets = {}, burst = 2.35 },
	BMBSTATE = {
		master = false,
		group = true,
		arc = false,
		freeze = false,
		busy = false,
		speed = 4600,
		interval = 0.60,
		homingDist = 0.01,
		arcH = 250,
		projectiles = {},
		assignments = {},
		pid = 0,
		lastFire = 0,
		waterFolder = nil,
		frozen = nil,
		lbBomber = nil,
		lbSeat = nil,
		hBP = nil,
		hConn = nil,
		freezeLabelFn = nil,
		waterArmed = false,
	},
	DEFSTATE = {
		master = false,
		sky = true,
		harbour = true,
		glide = true,
		block = true,
		nextTP = 0,
		lastTP = 0,
		remoteLast = {},
		touchLast = {},
		scan = 0,
		root = nil,
		hotkey = "V",
		skyHeight = 10000,
		flySpeed = 85,
	},
	AAKSTATE = {
		active = false,
		seat = nil,
		seated = false,
		fireLoop = nil,
		scanLoop = nil,
		lastSeat = 0,
		firing = false,
	},
	DPLSTATE = {
		active = false,
		destroyer = nil,
		seat = nil,
		seated = false,
		bringLoop = nil,
		scanLoop = nil,
		lastSpawn = 0,
	},
}

local espHighlightFolder = nil

local Cleanup = { conns = {}, threads = {} }
local function trackConn(c)
	table.insert(Cleanup.conns, c)
	return c
end
local function trackThread(t)
	table.insert(Cleanup.threads, t)
	return t
end
local function pruneCleanup()
	local conns = Cleanup.conns
	local n = #conns
	local j = 0
	for i = 1, n do
		local c = conns[i]
		if typeof(c) == "table" or c.Connected ~= false then
			j = j + 1
			conns[j] = c
		end
	end
	for i = n, j + 1, -1 do
		conns[i] = nil
	end
end

local function notify(title, content, dur, icon)
	pcall(
		function()
			Window.Notify.new({ Title = title, Icon = icon or "lucide-bell", Content = content, Duration = dur or 4 })
		end
	)
end

local function fireRemote(eventName, payload)
	local event = G.GameEvent
	if not event then return false end
	local ok = pcall(function() event:FireServer(eventName, payload) end)
	return ok
end

local function normKey(k)
	if typeof(k) == "EnumItem" then return k.Name end
	return tostring(k)
end

do
	local function setLock(v)
		G.uiLocked = v
		pcall(function() Window:SetLocked(v) end)
	end
	G.setUILock = setLock
end

task.delay(0.35, function()
	pcall(function()
		local env = (type(getgenv) == "function" and getgenv()) or _G
		local b = rawget(env, "__otase_boot")
		if type(b) == "table" and type(b.kill) == "function" then b.kill() end
		rawset(env, "__otase_boot", nil)
	end)
end)

do
	local function inVehicleSp(inst)
		return inst:FindFirstAncestor("VehicleSP")
			or inst:FindFirstAncestor("VehicleSp")
			or inst:FindFirstAncestor("vehiclesp")
	end
	local function killTouchers(parent)
		local killed = 0
		for _, child in ipairs(parent:GetChildren()) do
			local isTouch = child:IsA("TouchTransmitter")
			if not isTouch and child.ClassName == "TouchInterest" then isTouch = true end
			if not isTouch and child.Name == "TouchInterest" then isTouch = true end
			if isTouch then
				pcall(function() child:Destroy() end)
				killed = killed + 1
			end
		end
		return killed
	end
	local function sweepNoDamage()
		local total = 0
		for _, inst in ipairs(Workspace:GetDescendants()) do
			if not inVehicleSp(inst) and inst:IsA("BasePart") and inst.Name:lower() == "baseplate" then
				total = total + killTouchers(inst)
			end
		end
		return total
	end
	G.noDamageSweep = sweepNoDamage
	G.noDamageRemoved = 0
	task.spawn(function()
		local ok, n = pcall(sweepNoDamage)
		if ok then G.noDamageRemoved = (G.noDamageRemoved or 0) + (n or 0) end
		G.noDamageConn = Workspace.DescendantAdded:Connect(function(desc)
			local isTouch = desc:IsA("TouchTransmitter")
			if not isTouch and desc.ClassName ~= "TouchInterest" and desc.Name ~= "TouchInterest" then return end
			local parent = desc.Parent
			local isBase = parent and parent:IsA("BasePart") and parent.Name:lower() == "baseplate"
			if isBase and not inVehicleSp(parent) then
				task.wait()
				pcall(function() desc:Destroy() end)
				G.noDamageRemoved = (G.noDamageRemoved or 0) + 1
			end
		end)
	end)
end

do
	local islandCache, islandCacheTime = nil, 0
	local aimPart = Instance.new("Part")
	aimPart.Name = "OTASE_AimTarget"
	aimPart.Size = Vector3.new(1, 1, 1)
	aimPart.Anchored = true
	aimPart.CanCollide = false
	aimPart.CanTouch = false
	aimPart.CanQuery = false
	aimPart.Transparency = 1
	G.aimPart = aimPart
	G.PLANE = { ["Bomber"] = true, ["Torpedo Bomber"] = true, ["Large Bomber"] = true }
	G.DCS = { ["Destroyer"] = true, ["Cruiser"] = true, ["Heavy Cruiser"] = true, ["Submarine"] = true }
	G.BC = { ["Battleship"] = true, ["Carrier"] = true }

	G.GUNSHIP = {
		["Destroyer"] = true,
		["Cruiser"] = true,
		["Heavy Cruiser"] = true,
		["Battleship"] = true,
		["Carrier"] = true,
	}
	local GameEvent = nil
	do
		local attempts = 0
		while not GameEvent and attempts < 100 do
			GameEvent = ReplicatedStorage:FindFirstChild("Event")
			if not GameEvent then
				task.wait(0.1)
				attempts = attempts + 1
			end
		end
	end
	G.GameEvent = GameEvent

	function G.getLocalRoot()
		local char = Player.Character
		if not char then return nil end
		return char:FindFirstChild("HumanoidRootPart")
	end
	function G.getPlayerTeam()
		if Player and Player.Team and Player.Team.Name then return tostring(Player.Team.Name) end
		return "USA"
	end
	function G.getEnemyTeam() return G.getPlayerTeam():lower() == "usa" and "Japan" or "USA" end
	function G.getIslands()
		local now = tick()
		if islandCache and (now - islandCacheTime) < 0.5 then return islandCache end
		local islands = {}
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj:IsA("Model") and obj.Name == "Island" then
				local codeObj = obj:FindFirstChild("IslandCode")
				if codeObj and codeObj:IsA("StringValue") then
					local mainPart = obj.PrimaryPart
						or obj:FindFirstChild("Main")
						or obj:FindFirstChildWhichIsA("BasePart")
					if not mainPart then
						for _, d in ipairs(obj:GetDescendants()) do
							if d:IsA("BasePart") then
								mainPart = d
								break
							end
						end
					end
					if mainPart then
						table.insert(islands, { model = obj, mainPart = mainPart, code = codeObj.Value })
					end
				end
			end
		end
		islandCache = islands
		islandCacheTime = now
		return islands
	end
	function G.getNearestIslandCode(position)
		if not position then return nil end
		local bestCode, bestDistance = nil, math.huge
		for _, island in ipairs(G.getIslands()) do
			local d = (island.mainPart.Position - position).Magnitude
			if d < bestDistance then
				bestDistance = d
				bestCode = island.code
			end
		end
		return bestCode
	end
	function G.isCodeSelected(code)
		for _, c in ipairs(G.selIslands) do
			if c == code then return true end
		end
		return false
	end
	function G.isIslandAllowed(code)
		if #G.selIslands == 0 then return true end
		if not code then return false end
		return G.isCodeSelected(code)
	end
	function G.resolveMainPart(model)
		if not model or not model.Parent then return nil end
		local main = model.PrimaryPart
			or model:FindFirstChild("MainBody", true)
			or model:FindFirstChild("Main", true)
			or model:FindFirstChildWhichIsA("BasePart")
		if main and main:IsA("BasePart") and main.Parent then return main end
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("BasePart") then return d end
		end
		return nil
	end
	function G.scanModels(nameSet, allowOwn)
		local my = G.getPlayerTeam():lower()
		local out = {}
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj:IsA("Model") and nameSet[obj.Name] then
				local tv = obj:FindFirstChild("Team")
				if allowOwn or (tv and tostring(tv.Value):lower() ~= my) then
					local mp = G.resolveMainPart(obj)
					if mp then
						table.insert(
							out,
							{
								model = obj,
								mainPart = mp,
								name = obj.Name,
								team = tv and tostring(tv.Value) or "?",
								island = G.getNearestIslandCode(mp.Position),
							}
						)
					end
				end
			end
		end
		return out
	end
	function G.scanHealParts(allowOwn)
		local my = G.getPlayerTeam():lower()
		local out = {}
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj.Name == "Healpart" and obj:IsA("Model") then
				local tv = obj:FindFirstChild("Team")
				if allowOwn or (tv and tostring(tv.Value):lower() ~= my) then
					local mb = obj:FindFirstChild("MainBody", true) or G.resolveMainPart(obj)
					if mb and mb:IsA("BasePart") then
						table.insert(
							out,
							{
								model = obj,
								mainPart = mb,
								name = "Healpart",
								team = tv and tostring(tv.Value) or "?",
								island = G.getNearestIslandCode(mb.Position),
							}
						)
					end
				end
			end
		end
		return out
	end
	function G.getDockMainBodies(allowOwn)
		local out = {}
		local function add(name)
			local dockModel = Workspace:FindFirstChild(name)
			if dockModel and dockModel:IsA("Model") then
				local mb = dockModel:FindFirstChild("MainBody", true)
				if mb and mb:IsA("BasePart") then table.insert(out, mb) end
			end
		end
		if allowOwn then
			add("USDock")
			add("JapanDock")
		else
			add(G.getEnemyTeam() == "USA" and "USDock" or "JapanDock")
		end
		return out
	end
	function G.filterIslands(list)
		if #G.selIslands == 0 then return list end
		local out = {}
		for _, info in ipairs(list) do
			local code = info.island or (info.mainPart and G.getNearestIslandCode(info.mainPart.Position))
			if G.isIslandAllowed(code) then
				info.island = code
				table.insert(out, info)
			end
		end
		return out
	end
	local targetCache = { Parts = {}, Signature = "", LastRefresh = 0 }
	local function getTargetCacheSignature(allowOwn)
		local parts = {}
		local _sig = ""
		if G.selTarget.type == "None" then return "", parts end
		if G.selTarget.type == "Vehicle" then
			if
				G.selTarget.model
				and G.selTarget.model.Parent
				and G.selTarget.mainPart
				and G.selTarget.mainPart.Parent
				and G.isIslandAllowed(G.selTarget.island)
			then
				table.insert(parts, G.selTarget.mainPart)
			end
			return "vehicle:" .. tostring(G.selTarget.mainPart), parts
		elseif G.selTarget.type == "Aim" then
			if aimPart.Parent then table.insert(parts, aimPart) end
			return "aim:" .. tostring(aimPart.Parent), parts
		elseif G.selTarget.type == "Dock" then
			for _, mb in ipairs(G.getDockMainBodies(allowOwn)) do
				if G.isIslandAllowed(G.getNearestIslandCode(mb.Position)) then table.insert(parts, mb) end
			end
			return "dock:" .. #parts, parts
		elseif G.selTarget.type == "AllEnemyHealParts" then
			for _, h in ipairs(G.filterIslands(G.scanHealParts(allowOwn))) do
				table.insert(parts, h.mainPart)
			end
			return "heal:" .. #parts, parts
		elseif G.selTarget.type == "Planes" then
			for _, v in ipairs(G.filterIslands(G.scanModels(G.PLANE, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			return "planes:" .. #parts, parts
		elseif G.selTarget.type == "DCS" then
			for _, v in ipairs(G.filterIslands(G.scanModels(G.DCS, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			return "dcs:" .. #parts, parts
		elseif G.selTarget.type == "BattleshipsCarriers" then
			for _, v in ipairs(G.filterIslands(G.scanModels(G.BC, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			return "bc:" .. #parts, parts
		elseif G.selTarget.type == "Islands" then
			for _, island in ipairs(G.getIslands()) do
				if #G.selIslands == 0 or G.isCodeSelected(island.code) then table.insert(parts, island.mainPart) end
			end
			return "islands:" .. #parts, parts
		elseif G.selTarget.type == "All" then
			for _, v in ipairs(G.filterIslands(G.scanModels(G.PLANE, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			for _, v in ipairs(G.filterIslands(G.scanModels(G.DCS, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			for _, v in ipairs(G.filterIslands(G.scanModels(G.BC, allowOwn))) do
				table.insert(parts, v.mainPart)
			end
			for _, h in ipairs(G.filterIslands(G.scanHealParts(allowOwn))) do
				table.insert(parts, h.mainPart)
			end
			return "all:" .. #parts, parts
		end
		return "", parts
	end
	function G.getAllTargetMainBodies(allowOwn)
		local now = tick()
		local sig, parts = getTargetCacheSignature(allowOwn)
		if sig == targetCache.Signature and (now - targetCache.LastRefresh) < 0.2 then return targetCache.Parts end
		targetCache.Parts = parts
		targetCache.Signature = sig
		targetCache.LastRefresh = now
		return parts
	end
	function G.isRecordValid(rec) return rec and rec.model and rec.model.Parent and rec.mainPart and rec.mainPart.Parent end
	function G.startSpectate(rec)
		if not G.isRecordValid(rec) then return end
		local camera = Workspace.CurrentCamera
		if not camera then return end
		camera.CameraSubject = rec.mainPart
		camera.CameraType = Enum.CameraType.Track
		G.spectating = rec
	end
	function G.stopSpectate()
		local camera = Workspace.CurrentCamera
		if camera then
			camera.CameraType = Enum.CameraType.Custom
			local chr = Player and Player.Character
			local hum = chr and chr:FindFirstChildOfClass("Humanoid")
			if hum then camera.CameraSubject = hum end
		end
		G.spectating = nil
	end
	function G.setAimTarget()
		local pos = nil
		if Mouse and Mouse.Hit then
			pos = Mouse.Hit.Position
		else
			local camera = Workspace.CurrentCamera
			if camera then
				local ray = camera:ScreenPointToRay(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
				pos = ray.Origin + ray.Direction * 2000
			end
		end
		if not pos then return end
		aimPart.CFrame = CFrame.new(pos)
		if not aimPart.Parent then aimPart.Parent = Workspace end
		G.selTarget.type = "Aim"
		G.selTarget.model = nil
		G.selTarget.mainPart = aimPart
		G.selTarget.name = "AimTarget"
		G.selTarget.island = G.getNearestIslandCode(pos)
		G.broadcastTarget()
	end
	function G.rejoinSameServer()
		local pid, jid = game.PlaceId, tostring(game.JobId or "")
		trackThread(task.spawn(function()
			if jid ~= "" and jid ~= "00000000-0000-0000-0000-000000000000" then
				for _ = 1, 3 do
					local ok = pcall(function() TeleportService:TeleportToPlaceInstance(pid, jid, Player) end)
					if ok then return end
					task.wait(2)
				end
			end
			pcall(function() TeleportService:Teleport(pid, Player) end)
		end))
	end
	function G.serverHop()
		trackThread(task.spawn(function()
			local ok, response = pcall(
				function()
					return HttpService:JSONDecode(
						(game :: any):HttpGet(
							"https://games.roblox.com/v1/games/"
								.. game.PlaceId
								.. "/servers/Public?sortOrder=Desc&limit=100"
						)
					)
				end
			)
			if ok and response and response.data then
				for _, server in pairs(response.data) do
					if server.playing < server.maxPlayers and server.id ~= game.JobId then
						pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player) end)
						return
					end
				end
			end
		end))
	end
	function G.setAntiAfk(on)
		if G.UTL.conn then
			G.UTL.conn:Disconnect()
			G.UTL.conn = nil
		end
		if on then
			G.UTL.conn = trackConn(Player.Idled:Connect(function()
				pcall(function()
					local vu = game:GetService("VirtualUser")
					vu:CaptureController()
					vu:ClickButton2(Vector2.new(0, 0))
				end)
			end))
		end
	end
	G.setAntiAfk(true)
end

do
	local AA_PATTERNS = { "aa", "antiair", "antiaircraft", "minigun", "turret", "cannon", "gunner", "aagun" }

	local function equip(name)
		local char = Player.Character
		if not char then return end
		if char:FindFirstChild(name) then return end
		local backpack = Player:FindFirstChild("Backpack")
		if not backpack then return end
		local tool = backpack:FindFirstChild(name)
		if tool then
			local humanoid = char:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.Health > 0 then humanoid:EquipTool(tool) end
		end
	end
	G.equip = equip

	function G.isAATurretSeat(seat)
		if not seat or not seat.Parent then return false end
		if not (seat:IsA("VehicleSeat") or seat:IsA("Seat")) then return false end
		local lower = seat.Name:lower()
		for _, pat in ipairs(AA_PATTERNS) do
			if lower:find(pat) then return true end
		end
		local ancestor = seat:FindFirstAncestorWhichIsA("Model")
		if ancestor then
			local an = ancestor.Name:lower()
			for _, pat in ipairs(AA_PATTERNS) do
				if an:find(pat) then return true end
			end
		end
		return false
	end
	function G.findNearestAATurret(maxDist)
		local root = G.getLocalRoot()
		local origin = root and root.Position or Vector3.new(0, 0, 0)
		maxDist = maxDist or math.huge
		local best, bestDist = nil, math.huge
		for _, d in ipairs(Workspace:GetDescendants()) do
			if (d:IsA("VehicleSeat") or d:IsA("Seat")) and not d.Anchored then
				local isAA = G.isAATurretSeat(d)
				if isAA and not d.Occupant then
					local dist = (d.Position - origin).Magnitude
					if dist < maxDist and dist < bestDist then
						bestDist = dist
						best = d
					end
				end
			end
		end
		return best
	end
	function G.findAATurretOnModel(model)
		if not model or not model.Parent then return nil end
		for _, d in ipairs(model:GetDescendants()) do
			if (d:IsA("VehicleSeat") or d:IsA("Seat")) and G.isAATurretSeat(d) and not d.Occupant then return d end
		end
		return nil
	end
	function G.findAnySeatOnModel(model)
		if not model or not model.Parent then return nil end
		local aa = G.findAATurretOnModel(model)
		if aa then return aa end
		for _, d in ipairs(model:GetDescendants()) do
			if (d:IsA("VehicleSeat") or d:IsA("Seat")) and not d.Occupant then return d end
		end
		return nil
	end
	function G.sitInSeat(seat, timeout)
		if not seat or not seat.Parent then return false end
		local character = Player.Character
		if not character then return false end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then return false end
		if humanoid.SeatPart == seat then return true end
		timeout = timeout or 3
		local deadline = tick() + timeout
		while tick() < deadline do
			if not seat or not seat.Parent then return false end
			if humanoid.SeatPart == seat then return true end
			root.CFrame = seat.CFrame + Vector3.new(0, 2, 0)
			task.wait(0.06)
			pcall(function() seat:Sit(humanoid) end)
			task.wait(0.18)
			if humanoid.SeatPart == seat or seat.Occupant == humanoid then return true end
			task.wait(0.12)
		end
		return humanoid.SeatPart == seat
	end
	function G.getPlaneForPlayer(targetPlayer)
		if not targetPlayer then return nil end
		local character = targetPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.SeatPart then
				local current = humanoid.SeatPart
				while current do
					if current:IsA("Model") and G.PLANE[current.Name] then return current end
					current = current.Parent
				end
			end
		end
		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Model") and G.PLANE[child.Name] then
				local owner = child:FindFirstChild("Owner", true)
				if owner then
					local v = owner.Value
					if v == targetPlayer.Name or v == targetPlayer or v == targetPlayer.DisplayName then
						return child
					end
				end
			end
		end
		return nil
	end

	function G.predictPlayerPosition(targetPlayer, projectileSpeed, speedOffset)
		local character = targetPlayer and targetPlayer.Character
		local localRoot = G.getLocalRoot()
		if not character or not localRoot then return nil end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then return nil end
		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then return nil end
		local position = root.Position
		local velocity = root.AssemblyLinearVelocity or Vector3.zero
		local plane = G.getPlaneForPlayer(targetPlayer)
		if plane then
			local mb = plane:FindFirstChild("MainBody", true) or plane.PrimaryPart or G.resolveMainPart(plane)
			if mb and mb:IsA("BasePart") then
				local pv = mb.AssemblyLinearVelocity or Vector3.zero
				if pv.Magnitude > velocity.Magnitude then velocity = pv end
				position = mb.Position
			end
		end
		local distance = (position - localRoot.Position).Magnitude
		if projectileSpeed > 0 then
			local lead = distance * 0.5 / math.max(projectileSpeed - (speedOffset or 50), 1)
			position = position + velocity * lead
		end
		return position
	end
	G.predictPlanePosition = G.predictPlayerPosition

	local function findVehicleModelFromSeat(seat)
		local cur = seat
		while cur do
			if
				cur:IsA("Model")
				and (G.PLANE[cur.Name] or G.DCS[cur.Name] or G.BC[cur.Name] or cur.Name == "SBTurretSeat")
			then
				return cur
			end
			cur = cur.Parent
		end
		return nil
	end
	G.findVehicleModelFromSeat = findVehicleModelFromSeat

	function G.aimSeatedTurret(aimPos)
		if typeof(aimPos) ~= "Vector3" then return false end
		local char = Player.Character
		local humanoid = char and char:FindFirstChildOfClass("Humanoid")
		local seat = humanoid and humanoid.SeatPart
		if not seat or not seat.Parent or seat.Anchored then return false end
		local vehicle = findVehicleModelFromSeat(seat)
		if not vehicle or not vehicle.Parent then return false end
		local vName = vehicle.Name
		local ok = false
		pcall(function()
			if G.GUNSHIP[vName] then
				local gunNum = vehicle:FindFirstChild("GunNum")
				local wantAA = gunNum ~= nil and gunNum.Value == 1
				for _, t in ipairs(vehicle:GetChildren()) do
					if t.Name == "Turret" then
						local idv = t:FindFirstChild("ID")
						local base = t:FindFirstChild("Base")
						local gyro = base and base:FindFirstChild("BodyGyro")
						if base and base:IsA("BasePart") and gyro then
							local isAA = idv ~= nil and idv.Value == 1
							if wantAA == isAA then
								gyro.CFrame = CFrame.new(base.Position, aimPos)
								ok = true
							end
						end
					end
				end
			elseif vName == "SBTurretSeat" then
				local seatID = vehicle:FindFirstChild("ID")
				local container = vehicle.Parent
				if seatID and container then
					for _, t in ipairs(container:GetChildren()) do
						if t.Name == "Turret" then
							local tid = t:FindFirstChild("ID")
							local base = t:FindFirstChild("Base")
							local gyro = base and base:FindFirstChild("BodyGyro")
							if tid and tid.Value == seatID.Value and base and base:IsA("BasePart") and gyro then
								gyro.CFrame = CFrame.new(base.Position, aimPos)
								ok = true
							end
						end
					end
				end
			elseif G.PLANE[vName] then
				local mb = vehicle:FindFirstChild("MainBody", true) or vehicle.PrimaryPart
				local gyro = mb and mb:FindFirstChild("BodyGyro")
				if mb and mb:IsA("BasePart") and gyro then
					gyro.CFrame = CFrame.new(mb.Position, aimPos)
					ok = true
				end
			end
		end)
		return ok
	end

	function G.stopGunnerFire()
		fireRemote("shoot", { [1] = false })
		fireRemote("bomb", { [1] = false })
	end

	function G.broadcastTarget()
		for _, section in ipairs(G.targetSections) do
			pcall(function() section:sync() end)
		end
	end
end

do
	local R = G.RPG
	local S = G.RPGSTATE
	local FAST_SPEED, SLOW_SPEED, SLOWDOWN_DISTANCE, TELEPORT_DISTANCE = 45000, 500, 600, 50000

	local function getEnemyDock()
		if S.dock and S.dock.Parent then return S.dock end
		local dockName = G.getEnemyTeam() == "USA" and "USDock" or "JapanDock"
		S.dock = Workspace:FindFirstChild(dockName, true)
		return S.dock
	end
	local function getDockMainPart()
		local dock = getEnemyDock()
		if not dock then return nil end
		return dock.PrimaryPart or dock:FindFirstChildWhichIsA("BasePart", true)
	end
	local function getTeleportPosition()
		local mainPart = getDockMainPart()
		if not mainPart then return nil end
		local pos = mainPart.Position - (mainPart.CFrame.LookVector * TELEPORT_DISTANCE)
		return Vector3.new(pos.X, mainPart.Position.Y + S.height, pos.Z)
	end
	local function getDockPosition()
		local mainPart = getDockMainPart()
		if not mainPart then return nil end
		local backwardShift = mainPart.CFrame.LookVector * -math.random(20, 60)
		local bottomY = (mainPart.Position.Y - (mainPart.Size.Y / 2)) + 12
		local targetPos = mainPart.Position + backwardShift + Vector3.new(math.random(-50, 50), 0, 0)
		return Vector3.new(targetPos.X, bottomY, targetPos.Z)
	end
	local function setCollision(target, state)
		if target:IsA("BasePart") then
			target.CanCollide = state
			target.CanTouch = state
		end
		for _, child in ipairs(target:GetDescendants()) do
			if child:IsA("BasePart") then
				child.CanCollide = state
				child.CanTouch = state
			end
		end
	end
	local function isMissile(part) return part:IsA("BasePart") and part.Name:lower():find("missile") ~= nil end
	local function makeMissileHoming(missile)
		if not missile or not missile.Parent then return end
		if missile:FindFirstChild("HomingAttachment") then return end
		local attachment = Instance.new("Attachment")
		attachment.Name = "HomingAttachment"
		attachment.Parent = missile
		local lv = Instance.new("LinearVelocity")
		lv.Attachment0 = attachment
		lv.MaxForce = math.huge
		lv.RelativeTo = Enum.ActuatorRelativeTo.World
		lv.Parent = missile
		local ao = Instance.new("AlignOrientation")
		ao.Attachment0 = attachment
		ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
		ao.MaxTorque = math.huge
		ao.Parent = missile
		local randomOffsetX = math.random(-50, 50)
		local backDistance = math.random(20, 60)
		local homed = false
		local conn
		local function cleanup()
			if conn then
				conn:Disconnect()
				conn = nil
			end
		end
		missile.Destroying:Connect(cleanup)
		conn = trackConn(RunService.Heartbeat:Connect(function()
			if not missile or not missile.Parent then
				cleanup()
				return
			end
			local mainPart = getDockMainPart()
			if not mainPart then return end
			local backwardShift = mainPart.CFrame.LookVector * -backDistance
			local bottomY = (mainPart.Position.Y - (mainPart.Size.Y / 2)) + 12
			local base = mainPart.Position + backwardShift + Vector3.new(randomOffsetX, 0, 0)
			local targetPos = Vector3.new(base.X, bottomY, base.Z)
			local dir = (targetPos - missile.Position)
			local dist = dir.Magnitude
			setCollision(missile, dist <= 15)
			if dist < 3 then
				if not homed then
					homed = true
					G.stats.homed = G.stats.homed + 1
				end
				cleanup()
				return
			end
			local speed = (dist <= SLOWDOWN_DISTANCE) and SLOW_SPEED or FAST_SPEED
			lv.VectorVelocity = dir.Unit * speed
			ao.CFrame = CFrame.new(missile.Position, missile.Position + dir.Unit)
		end))
	end
	local function enableProtection()
		if not Player.Character then return end
		if not Player.Character:FindFirstChildOfClass("ForceField") then
			S.forceField = Instance.new("ForceField")
			S.forceField.Visible = true
			S.forceField.Parent = Player.Character
		end
		if S.noclipConn then S.noclipConn:Disconnect() end
		S.noclipConn = trackConn(RunService.Stepped:Connect(function()
			local char = Player.Character
			if char then
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					for _, part in ipairs(char:GetDescendants()) do
						if part:IsA("BasePart") then part.CanCollide = false end
					end
				end
			end
		end))
	end
	local function disableProtection()
		if S.forceField then
			S.forceField:Destroy()
			S.forceField = nil
		end
		if S.noclipConn then
			S.noclipConn:Disconnect()
			S.noclipConn = nil
		end
	end
	local function teleportAndFloat()
		if not Player.Character then return end
		local root = Player.Character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local targetLockPos = getTeleportPosition() or (root.Position + Vector3.new(0, S.height, 0))
		root.CFrame = CFrame.new(targetLockPos)
		if S.fA then S.fA:Destroy() end
		if S.fAP then S.fAP:Destroy() end
		if S.fAO then S.fAO:Destroy() end
		if S.fConn then S.fConn:Disconnect() end
		S.fA = Instance.new("Attachment")
		S.fA.Parent = root
		S.fAP = Instance.new("AlignPosition")
		S.fAP.Attachment0 = S.fA
		S.fAP.Mode = Enum.PositionAlignmentMode.OneAttachment
		S.fAP.MaxForce = math.huge
		S.fAP.Position = targetLockPos
		S.fAP.Parent = root
		S.fAO = Instance.new("AlignOrientation")
		S.fAO.Attachment0 = S.fA
		S.fAO.Mode = Enum.OrientationAlignmentMode.OneAttachment
		S.fAO.MaxTorque = math.huge
		S.fAO.CFrame = root.CFrame
		S.fAO.Parent = root
		S.fConn = trackConn(RunService.Heartbeat:Connect(function()
			if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
				local currentRoot = Player.Character.HumanoidRootPart
				local dockPos = getDockPosition()
				if dockPos then S.fAO.CFrame = CFrame.new(currentRoot.Position, dockPos) end
			else
				if S.fConn then
					S.fConn:Disconnect()
					S.fConn = nil
				end
			end
		end))
	end
	local function startFiring()
		trackThread(task.spawn(function()
			while S.active do
				local char = Player.Character
				if char and char:FindFirstChild("HumanoidRootPart") then
					local humanoid = char:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.Health > 0 then
						G.equip("RPG")
						local targetPos = getDockPosition()
						if targetPos then
							for _ = 1, S.batch do
								fireRemote("fireRPG", { targetPos })
								G.stats.rockets = G.stats.rockets + 1
							end
						end
					end
				end
				task.wait(S.rate)
			end
		end))
	end
	local function startSweeper()
		trackThread(task.spawn(function()
			while S.active do
				for _, obj in ipairs(Workspace:GetDescendants()) do
					if isMissile(obj) and not obj:FindFirstChild("HomingAttachment") then makeMissileHoming(obj) end
				end
				task.wait(0.5)
			end
		end))
	end
	function R.start()
		if S.active then return end
		S.active = true
		startFiring()
		startSweeper()
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if isMissile(obj) and not obj:FindFirstChild("HomingAttachment") then makeMissileHoming(obj) end
		end
		if Player.Character then
			G.equip("RPG")
			teleportAndFloat()
			enableProtection()
		end
	end
	function R.stop()
		S.active = false
		disableProtection()
		if S.fA then
			S.fA:Destroy()
			S.fA = nil
		end
		if S.fAP then
			S.fAP:Destroy()
			S.fAP = nil
		end
		if S.fAO then
			S.fAO:Destroy()
			S.fAO = nil
		end
		if S.fConn then
			S.fConn:Disconnect()
			S.fConn = nil
		end
	end
	trackConn(Workspace.DescendantAdded:Connect(function(child)
		if S.active and isMissile(child) then
			task.wait(0.05)
			makeMissileHoming(child)
		end
	end))
	trackConn(Player.CharacterAdded:Connect(function(newChar)
		if S.active then
			trackThread(task.spawn(function()
				local root = newChar:WaitForChild("HumanoidRootPart", 5)
				local humanoid = newChar:WaitForChild("Humanoid", 5)
				if not root or not humanoid then return end
				Player:WaitForChild("Backpack", 5)
				task.wait(0.5)
				if S.active and Player.Character == newChar then
					G.equip("RPG")
					teleportAndFloat()
					enableProtection()
				end
			end))
		end
	end))
end

do
	local F = G.FLG
	local S = G.FLGSTATE
	Player.ReplicationFocus = Workspace
	trackConn(RunService.Heartbeat:Connect(function()
		pcall(function() sethiddenproperty(Player, "SimulationRadius", math.huge) end)
	end))
	local function ReSolidify()
		local chr = Player.Character
		if not chr then return end
		for _, part in ipairs(chr:GetDescendants()) do
			if part:IsA("BasePart") then pcall(function() part.CanCollide = true end) end
		end
	end
	local pingCache, lastPing, trackers = 0.08, 0, {}
	trackConn(RunService.Heartbeat:Connect(function()
		if tick() - lastPing > 0.5 then
			lastPing = tick()
			pcall(function()
				local ping = Player:GetNetworkPing()
				if ping and ping > 0 then pingCache = ping end
			end)
		end
	end))
	local function GetPredictedCFrame(BasePart)
		if not BasePart or not BasePart.Parent then
			if BasePart then trackers[BasePart] = nil end
			return nil
		end
		local now = tick()
		local data = trackers[BasePart]
		local vel = BasePart.AssemblyLinearVelocity or Vector3.new()
		if data then
			local dt = now - data.t
			if dt > 0.0001 and dt < 0.4 then
				local measured = (BasePart.Position - data.pos) / dt
				if measured.Magnitude > 2500 then measured = measured.Unit * 2500 end
				vel = vel:Lerp(measured, 0.85)
			end
		end
		trackers[BasePart] = { pos = BasePart.Position, t = now }
		if vel.Magnitude < 2 then return BasePart.CFrame end
		local lead = math.clamp(pingCache * 2.2 + 0.06, 0.12, 0.4) + math.clamp(vel.Magnitude / 220, 0, 0.75)
		lead = math.clamp(lead, 0.12, 1.1)
		local offset = vel * lead
		if offset.Magnitude > 260 then offset = offset.Unit * 260 end
		return BasePart.CFrame + offset
	end
	local radius, height, rotationSpeed, attractionStrength, SAFE_BUBBLE = math.huge, 300, 1000000, 2500000, 0
	local ringParts = {}
	local ringInit = false
	local function RetainPart(part)
		if part:IsA("BasePart") and not part:IsA("Terrain") and not part.Anchored then
			local chr = Player.Character
			if chr and part:IsDescendantOf(chr) then return false end
			pcall(function() part.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0) end)
			part.CanCollide = false
			return true
		end
		return false
	end
	local function addRingPart(part)
		if not S.ring then return end
		if RetainPart(part) then ringParts[part] = true end
	end
	local function removeRingPart(part) ringParts[part] = nil end
	trackConn(Workspace.DescendantAdded:Connect(addRingPart))
	trackConn(Workspace.DescendantRemoving:Connect(removeRingPart))
	local function ensureRingInit()
		if ringInit then return end
		ringInit = true
		for _, part in ipairs(Workspace:GetDescendants()) do
			if S.ring then addRingPart(part) end
		end
	end
	local function releaseRingParts()
		for part in pairs(ringParts) do
			if part and part.Parent then pcall(function() part.CanCollide = true end) end
		end
		ringParts = {}
	end
	G.FLG.releaseRingParts = releaseRingParts
	trackConn(RunService.Stepped:Connect(function()
		if not S.ring then return end
		ensureRingInit()
		local chr = Player.Character
		local hrp = chr and chr:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local center
		if S.active and S.ringLock and S.lockCenter then
			center = S.lockCenter.Position
		else
			center = hrp.Position
		end
		for part in pairs(ringParts) do
			if not part or not part.Parent then
				ringParts[part] = nil
			else
				local localChr = Player.Character
				if not localChr or not part:IsDescendantOf(localChr) then
					if not part.Anchored then
						part.CanCollide = false
						local pos = part.Position
						local dist = Vector3.new(pos.X - center.X, 0, pos.Z - center.Z).Magnitude
						if dist > SAFE_BUBBLE then
							local ang = math.atan2(pos.Z - center.Z, pos.X - center.X) + math.rad(rotationSpeed)
							local r = math.min(radius, dist)
							local target = Vector3.new(
								center.X + math.cos(ang) * r,
								center.Y + height * math.abs(math.sin((pos.Y - center.Y) / height)),
								center.Z + math.sin(ang) * r
							)
							local dir = target - pos
							if dir.Magnitude > 0.01 then
								part.AssemblyLinearVelocity = dir.Unit * attractionStrength
								part.AssemblyAngularVelocity = Vector3.new(rotationSpeed, rotationSpeed, rotationSpeed)
							end
						else
							part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						end
					end
				end
			end
		end
	end))
	local function GetSeatedVehiclePart(THumanoid, TCharacter)
		if not THumanoid then return nil end
		local seat = nil
		pcall(function() seat = THumanoid.SeatPart end)
		if not seat then
			local root = THumanoid.RootPart or TCharacter:FindFirstChild("HumanoidRootPart")
			if root then
				for _, joint in ipairs(root:GetJoints()) do
					pcall(function()
						local other
						if joint:IsA("JointInstance") then
							other = (joint.Part0 == root and joint.Part1) or joint.Part0
						else
							local a0 = joint.Attachment0
							local a1 = joint.Attachment1
							if a0 and a0.Parent ~= root then
								other = a0.Parent
							elseif a1 and a1.Parent ~= root then
								other = a1.Parent
							end
						end
						if other and other:IsA("BasePart") and (other:IsA("Seat") or other:IsA("VehicleSeat")) then
							seat = other
						end
					end)
				end
			end
		end
		if not (seat and seat.Parent) then return nil end
		local model = seat:FindFirstAncestorWhichIsA("Model")
		if model then
			local mainBody = model:FindFirstChild("MainBody")
			if mainBody and mainBody:IsA("BasePart") and not mainBody.Anchored then return mainBody end
			if model.PrimaryPart and model.PrimaryPart:IsA("BasePart") and not model.PrimaryPart.Anchored then
				return model.PrimaryPart
			end
		end
		local vehicleRoot = seat.AssemblyRootPart
		if vehicleRoot and vehicleRoot.Parent and not vehicleRoot.Anchored then return vehicleRoot end
		return seat
	end
	local function FlingPartForPlayer(targetPlayer)
		local TCharacter = targetPlayer.Character
		if not TCharacter or not TCharacter.Parent then return nil, false end
		local THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
		local vehicle = THumanoid and GetSeatedVehiclePart(THumanoid, TCharacter) or nil
		if vehicle then return vehicle, true end
		local TRootPart = THumanoid and THumanoid.RootPart or TCharacter:FindFirstChild("HumanoidRootPart")
		if TRootPart and TRootPart.Parent and not TRootPart.Anchored then return TRootPart, false end
		local THead = TCharacter:FindFirstChild("Head")
		if THead and THead.Parent and not THead.Anchored then return THead, false end
		local Accessory = TCharacter:FindFirstChildOfClass("Accessory")
		local Handle = Accessory and Accessory:FindFirstChild("Handle")
		if Handle and Handle.Parent and not Handle.Anchored then return Handle, false end
		return (TRootPart or THead or Handle), false
	end
	local function RunFlingOnPart(FlingPart, isVehicle, burstTime, THumanoid)
		local Character = Player.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
		local RootPart = Humanoid and (Humanoid.RootPart or Character:FindFirstChild("HumanoidRootPart"))
		if not (Character and Humanoid and RootPart) then return end
		if not Character.PrimaryPart then pcall(function() Character.PrimaryPart = RootPart end) end
		if not FlingPart or not FlingPart.Parent then return end
		if not getgenv().OldPos or RootPart.AssemblyLinearVelocity.Magnitude < 50 then
			getgenv().OldPos = RootPart.CFrame
		end
		pcall(function() Workspace.CurrentCamera.CameraSubject = FlingPart end)
		pcall(function() FlingPart.CanCollide = true end)
		pcall(function() FlingPart.CustomPhysicalProperties = PhysicalProperties.new(1, 0.3, 0.5) end)
		for _, part in ipairs(Character:GetDescendants()) do
			if part:IsA("BasePart") then pcall(function() part.CanCollide = (part == RootPart) end) end
		end
		local FLING_VELOCITY, FLING_Y_VELOCITY, FLING_ROT, MAX_FORCE, IMPULSE_MULT =
			90000000, 900000000, 900000000, 9000000000, 100000
		local floorY = (getgenv().OldPos and getgenv().OldPos.Position.Y) or RootPart.Position.Y
		local function FPos(BasePart, Pos, Ang, WorldOffset)
			if not RootPart or not RootPart.Parent then return end
			local baseCF = GetPredictedCFrame(BasePart)
			if not baseCF then return end
			local cf = baseCF * Pos * Ang
			if WorldOffset then cf = cf + WorldOffset end
			if cf.Position.Y < floorY - 2 then
				cf = CFrame.new(cf.Position.X, floorY - 2, cf.Position.Z) * (cf - cf.Position)
			end
			RootPart.CFrame = cf
			pcall(function() Character:PivotTo(cf) end)
			RootPart.AssemblyLinearVelocity = Vector3.new(FLING_VELOCITY, FLING_Y_VELOCITY, FLING_VELOCITY)
			pcall(function() RootPart.Velocity = Vector3.new(FLING_VELOCITY, FLING_Y_VELOCITY, FLING_VELOCITY) end)
			RootPart.AssemblyAngularVelocity = Vector3.new(FLING_ROT, FLING_ROT, FLING_ROT)
			pcall(function() RootPart.RotVelocity = Vector3.new(FLING_ROT, FLING_ROT, FLING_ROT) end)
		end
		local function SFBasePart(BasePart, vehicle)
			local TimeToWait = burstTime or 2.35
			if vehicle and TimeToWait >= 2 then TimeToWait = math.max(TimeToWait, 3.2) end
			local Time = tick()
			local step = 0
			local swingStart = tick()
			local VERTS, OUTER, INNER, yBase =
				20, vehicle and 3.4 or 2.4, vehicle and 1.6 or 1.1, vehicle and 2.2 or 1.2
			repeat
				if not S.active then break end
				if RootPart.Position.Y < floorY - 25 then break end
				if RootPart and RootPart.Parent and BasePart and BasePart.Parent then
					local moveDir = Vector3.new()
					if THumanoid and THumanoid.Parent then moveDir = THumanoid.MoveDirection end
					local vel = BasePart.AssemblyLinearVelocity or Vector3.new()
					local worldOff = moveDir * math.clamp(vel.Magnitude * 0.12, 0, 6)
					if RootPart.Position.Y < floorY then
						RootPart.Position = Vector3.new(RootPart.Position.X, floorY + 1, RootPart.Position.Z)
					end
					step = step + 1
					local ang = math.rad(step * (360 / VERTS))
					local starRadius = (step % 2 == 0) and OUTER or INNER
					local t = tick() - swingStart
					local tilt = math.sin(t * 5) * 0.45
					local x = math.cos(ang) * starRadius
					local z = math.sin(ang) * starRadius
					local y = yBase + math.sin(ang * 3) * 0.7
					local px = x * math.cos(tilt) - y * math.sin(tilt) * 0.4
					local py = y + x * math.sin(tilt) * 0.4
					if py < 0.4 then py = 0.4 end
					if step % 10 == 0 then
						px, py, z = 0, 0.6, 0
					end
					local sweepAng = CFrame.Angles(math.rad(step * 36), 0, math.rad(step * 18))
					FPos(BasePart, CFrame.new(px, py, z), sweepAng, worldOff)
					RunService.Heartbeat:Wait()
				else
					RunService.Heartbeat:Wait()
				end
			until Time + TimeToWait < tick() or not S.active
		end
		pcall(function() Workspace.FallenPartsDestroyHeight = -1e9 end)
		local BV = Instance.new("BodyVelocity")
		BV.Parent = RootPart
		BV.Velocity = Vector3.new(0, 0, 0)
		BV.MaxForce = Vector3.new(MAX_FORCE, MAX_FORCE, MAX_FORCE)
		pcall(function() Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false) end)
		local mass = FlingPart.AssemblyMass or 1
		if mass <= 0 then mass = 1 end
		mass = math.clamp(mass, 1, 10000)
		pcall(function() FlingPart:ApplyImpulse(Vector3.new(0, IMPULSE_MULT * mass, 0)) end)
		SFBasePart(FlingPart, isVehicle)
		BV:Destroy()
		ReSolidify()
		pcall(function() Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
		pcall(function() Workspace.CurrentCamera.CameraSubject = Humanoid end)
		if getgenv().OldPos then
			local returnStart = tick()
			repeat
				if not RootPart or not RootPart.Parent then break end
				RootPart.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)
				pcall(function() Character:PivotTo(getgenv().OldPos * CFrame.new(0, 0.5, 0)) end)
				pcall(function() Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
				for _, part in ipairs(Character:GetChildren()) do
					if part:IsA("BasePart") then
						part.AssemblyLinearVelocity = Vector3.new()
						part.AssemblyAngularVelocity = Vector3.new()
						pcall(function()
							part.Velocity = Vector3.new()
							part.RotVelocity = Vector3.new()
						end)
					end
				end
				RunService.Heartbeat:Wait()
			until (RootPart.Position - getgenv().OldPos.Position).Magnitude < 25
				or not RootPart.Parent
				or tick() > returnStart + 5
			pcall(function() Workspace.FallenPartsDestroyHeight = getgenv().FPDH end)
		end
		G.stats.flings = G.stats.flings + 1
	end
	function F.start()
		if S.active then return end
		S.active = true
		if S.ring and S.ringLock then
			local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
			if root then S.lockCenter = root.CFrame end
		end
		trackThread(task.spawn(function()
			while S.active do
				local jobs = {}
				for name, targetPlayer in pairs(S.targets) do
					if targetPlayer and targetPlayer.Parent and targetPlayer.Character then
						jobs[#jobs + 1] = { player = targetPlayer, part = nil }
					elseif not (targetPlayer and targetPlayer.Parent) then
						S.targets[name] = nil
					end
				end
				if G.selTarget.type ~= "None" then
					for _, part in ipairs(G.getAllTargetMainBodies(G.targetOwnTeam)) do
						jobs[#jobs + 1] = { player = nil, part = part }
					end
				end
				if #jobs == 0 then
					ReSolidify()
					task.wait(0.25)
				else
					local burst = S.burst
					if #jobs > 1 then burst = math.clamp(S.burst / #jobs, 0.7, S.burst) end
					for _, job in ipairs(jobs) do
						if not S.active then break end
						if job.player then
							local part, isVeh = FlingPartForPlayer(job.player)
							local THumanoid = job.player.Character
								and job.player.Character:FindFirstChildOfClass("Humanoid")
							if part then RunFlingOnPart(part, isVeh, burst, THumanoid) end
						else
							if job.part and job.part.Parent then RunFlingOnPart(job.part, true, burst, nil) end
						end
						ReSolidify()
						task.wait(0.03)
					end
					task.wait(0.12)
				end
			end
			S.active = false
			S.lockCenter = nil
			ReSolidify()
		end))
	end
	function F.stop()
		if not S.active then return end
		S.active = false
		S.lockCenter = nil
		ReSolidify()
	end
end

do
	local B = G.BMB
	local S = G.BMBSTATE
	local LARGE_BOMBER_NAME = "Large Bomber"
	local WATER_FOLDER_NAME = "OTASE_WaterGrid"
	local LARGE_ANCHORS = { Japan = Vector3.new(250, 100.6, -10246.3), USA = Vector3.new(250, 100.6, 10246.3) }
	local function isFiniteNumber(n) return typeof(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge end
	local function isFiniteVector3(v)
		return typeof(v) == "Vector3" and isFiniteNumber(v.X) and isFiniteNumber(v.Y) and isFiniteNumber(v.Z)
	end
	local function clampNumber(v, a, b)
		if v < a then return a end
		if v > b then return b end
		return v
	end
	local function getOwnDock()
		local t = G.getPlayerTeam()
		if t == "Japan" then return Workspace:FindFirstChild("JapanDock") end
		if t == "USA" then return Workspace:FindFirstChild("USDock") end
		return nil
	end
	local function getHarbourAnchorPosition()
		local exact = LARGE_ANCHORS[G.getPlayerTeam()]
		if exact then return exact end
		local dock = getOwnDock()
		if dock then return dock:GetPivot().Position + Vector3.new(-70, 50, 0) end
		return nil
	end
	local function setCharacterNoclip(enabled)
		local character = Player.Character
		if not character then return end
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				if enabled then
					if part:GetAttribute("OTASE_OrigCollide") == nil then
						part:SetAttribute("OTASE_OrigCollide", part.CanCollide)
					end
					part.CanCollide = false
					part.CanQuery = false
					part.CanTouch = false
				else
					part.CanCollide = part:GetAttribute("OTASE_OrigCollide") == true
					part.CanQuery = true
					part.CanTouch = true
					part:SetAttribute("OTASE_OrigCollide", nil)
				end
			end
		end
	end
	local function freezePlaneModel(model)
		if not model or not model.Parent then return false end
		for _, part in ipairs(model:GetDescendants()) do
			if part:IsA("BasePart") then
				part.Anchored = true
				part.CanCollide = false
				part.CanQuery = false
				part.CanTouch = false
				part.Velocity = Vector3.zero
				part.RotVelocity = Vector3.zero
				part.AssemblyLinearVelocity = Vector3.zero
				part.AssemblyAngularVelocity = Vector3.zero
				for _, child in ipairs(part:GetChildren()) do
					if child:IsA("BodyMover") or child:IsA("Constraint") then child:Destroy() end
				end
			end
		end
		S.frozen = model
		setCharacterNoclip(true)
		return true
	end
	local function unfreezePlane()
		if S.frozen and S.frozen.Parent then
			for _, part in ipairs(S.frozen:GetDescendants()) do
				if part:IsA("BasePart") then
					part.Anchored = false
					part.CanCollide = true
					part.CanQuery = true
					part.CanTouch = true
				end
			end
		end
		setCharacterNoclip(false)
		S.frozen = nil
	end
	B.unfreezePlane = unfreezePlane

	local function ownsVehicleModel(model)
		local owner = model:FindFirstChild("Owner", true)
		if not owner then return false end
		local v = owner.Value
		return v == Player.Name or v == Player or v == Player.DisplayName
	end
	local function findOwnedModel(modelName)
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("Model") and obj.Name == modelName and ownsVehicleModel(obj) then return obj end
		end
		return nil
	end
	local function waitForOwnedModel(modelName, timeout)
		local deadline = tick() + timeout
		while tick() < deadline do
			local owned = findOwnedModel(modelName)
			if owned then return owned end
			task.wait(0.1)
		end
		return findOwnedModel(modelName)
	end
	local function getModelSeat(model)
		if not model then return nil end
		local direct = model:FindFirstChild("Seat")
		if direct and direct:IsA("BasePart") then return direct end
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("VehicleSeat") or d:IsA("Seat") then return d end
		end
		return nil
	end
	local function waitForModelSeat(model, timeout)
		local deadline = tick() + timeout
		while tick() < deadline do
			if not model or not model.Parent then return nil end
			local seat = getModelSeat(model)
			if seat and seat.Parent then return seat end
			task.wait(0.1)
		end
		return nil
	end
	local function getAirports(dock)
		local vehicleSP = dock and dock:FindFirstChild("VehicleSP")
		if not vehicleSP then return {} end
		local airports = {}
		for _, child in ipairs(vehicleSP:GetChildren()) do
			if child.Name == "Airport" then table.insert(airports, child) end
		end
		return airports
	end
	local function fireVSpawn(pad, vehicleName, extra)
		if not G.GameEvent then return false end
		local teamName = G.getPlayerTeam()
		local payloads = {
			{ pad, vehicleName, extra },
			{ pad, vehicleName },
			{ pad.Name, vehicleName, extra },
			{ pad, vehicleName, teamName },
		}
		for _, payload in ipairs(payloads) do
			local ok = pcall(function() G.GameEvent:FireServer("VSpawn", payload) end)
			if ok then
				if waitForOwnedModel(vehicleName, 1.2) then return true end
			end
		end
		return false
	end
	local function spawnOwnedModel(vehicleName, extra, attempts, attemptDelay)
		if findOwnedModel(vehicleName) then return true end
		if not G.GameEvent then return false end
		local dock = getOwnDock()
		local airports = getAirports(dock)
		if #airports == 0 then return false end
		for _ = 1, (attempts or 8) do
			for _, airport in ipairs(airports) do
				if fireVSpawn(airport, vehicleName, extra) then return true end
			end
			task.wait(attemptDelay or 0.35)
		end
		return waitForOwnedModel(vehicleName, 2) ~= nil
	end
	local function sitInModel(model)
		for _ = 1, 12 do
			if not model or not model.Parent then return false end
			local seat = getModelSeat(model)
			if not seat or not seat.Parent then seat = waitForModelSeat(model, 1.5) end
			if seat and seat.Parent then
				if G.sitInSeat(seat, 3) then return seat end
			end
			task.wait(0.18)
		end
		return nil
	end
	local function getSeatedLargeBomber()
		local character = Player.Character
		if not character then return nil end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then return nil end
		local seat = humanoid.SeatPart
		if not seat then return nil end
		local model = seat:FindFirstAncestorOfClass("Model")
		if model and model.Name == LARGE_BOMBER_NAME and ownsVehicleModel(model) then
			S.lbBomber = model
			S.lbSeat = seat
			return model
		end
		return nil
	end
	local function stopHarbourFloat()
		if S.hConn then
			S.hConn:Disconnect()
			S.hConn = nil
		end
		if S.hBP then
			S.hBP:Destroy()
			S.hBP = nil
		end
	end
	local function startHarbourFloat()
		stopHarbourFloat()
		local character = Player.Character
		if not character then return false end
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end
		local target = getHarbourAnchorPosition()
		if not target then return false end
		S.hBP = Instance.new("BodyPosition")
		S.hBP.MaxForce = Vector3.new(1e8, 1e8, 1e8)
		S.hBP.P = 10000
		S.hBP.D = 750
		S.hBP.Position = target
		S.hBP.Parent = hrp
		S.hConn = trackConn(RunService.Heartbeat:Connect(function()
			if not hrp or not hrp.Parent then
				stopHarbourFloat()
				return
			end
			local current = getHarbourAnchorPosition()
			if current and S.hBP then S.hBP.Position = current end
		end))
		return true
	end
	local function isNearHarbour()
		local character = Player.Character
		if not character then return false end
		local hrp = character and character:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end
		local target = getHarbourAnchorPosition()
		if not target then return false end
		return (hrp.Position - target).Magnitude < 25
	end

	local function runAutoSequence(seq)
		stopHarbourFloat()
		local plane = getSeatedLargeBomber()
		if not plane then
			if not spawnOwnedModel(LARGE_BOMBER_NAME, 5, 8, 0.35) then return false end
			task.wait(0.35)
			local seat = sitInModel(findOwnedModel(LARGE_BOMBER_NAME))
			if not seat then return false end
			task.wait(0.25)
			plane = seat:FindFirstAncestorOfClass("Model")
			if plane and plane.Name == LARGE_BOMBER_NAME then
				S.lbBomber = plane
				S.lbSeat = seat
			end
		end
		if not plane or not plane.Parent then return false end
		if not startHarbourFloat() then return false end
		for _ = 1, 100 do
			if isNearHarbour() then break end
			task.wait(0.05)
		end

		if seq ~= S.seq then
			stopHarbourFloat()
			return false
		end
		if freezePlaneModel(plane) then
			S.freeze = true
			if S.freezeLabelFn then S.freezeLabelFn() end
			task.wait(0.15)
			stopHarbourFloat()
			return true
		end
		stopHarbourFloat()
		return false
	end

	function B.autoFreeze()
		if S.freeze then
			stopHarbourFloat()
			unfreezePlane()
			S.freeze = false
			if S.freezeLabelFn then S.freezeLabelFn() end
			return
		end
		if S.busy then return end
		S.busy = true
		S.seq = (S.seq or 0) + 1
		local seq = S.seq
		trackThread(task.spawn(function()
			for _ = 1, 5 do
				if runAutoSequence(seq) then break end
				if seq ~= S.seq then break end
				task.wait(1.5)
			end
			S.busy = false
		end))
	end
	local function arcParabola(startPos, finishPos, arc_height, t)
		local mid = (startPos + finishPos) / 2
		local apex = Vector3.new(mid.X, math.max(startPos.Y, finishPos.Y) + arc_height, mid.Z)
		local function lerp(a, b, x) return a + (b - a) * x end
		return lerp(lerp(startPos, apex, t), lerp(apex, finishPos, t), t)
	end
	local function predictIntercept(bombPos, bombSpeed, targetPos, targetVel)
		local rel = targetPos - bombPos
		local a = targetVel:Dot(targetVel) - bombSpeed * bombSpeed
		local b = 2 * rel:Dot(targetVel)
		local c = rel:Dot(rel)
		local t = 0
		if math.abs(a) < 1e-6 then
			if math.abs(b) > 1e-6 then
				local tl = -c / b
				if tl > 0 then t = tl end
			end
		else
			local disc = b * b - 4 * a * c
			if disc > 0 then
				local sq = math.sqrt(disc)
				local t1 = (-b + sq) / (2 * a)
				local t2 = (-b - sq) / (2 * a)
				t = (t1 > 0 and t1) or (t2 > 0 and t2) or 0
			end
		end
		if t <= 0 then
			local d = rel.Magnitude
			if bombSpeed > 0 then t = d / bombSpeed end
		end
		for _ = 1, 2 do
			local predicted = targetPos + targetVel * t
			local d = (predicted - bombPos).Magnitude
			if d > 0 and bombSpeed > 0 then t = d / bombSpeed end
		end
		local final = targetPos + targetVel * t
		if not isFiniteVector3(final) then return targetPos, 0 end
		return final, t
	end
	local IGNORED_CLASS = { ["Terrain"] = true, ["Water"] = true }
	local function isObstacle(obj)
		if not obj or not obj.Parent then return false end
		if IGNORED_CLASS[obj.ClassName] then return false end
		if S.waterFolder and obj:IsDescendantOf(S.waterFolder) then return false end
		if obj.Name == "Bomb" then return false end
		if obj:IsA("BasePart") then
			local lower = obj.Name:lower()
			if lower:find("antiair") or lower:find("aa") or lower:find("obstacle") then return true end
			if Player.Character and obj:IsDescendantOf(Player.Character) then return false end
		end
		return obj:IsA("BasePart")
	end
	local sharedRaycastParams = RaycastParams.new()
	sharedRaycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local function resolveMovementDirection(projectile, bomb, finalTarget)
		local offset = finalTarget - bomb.Position
		local dist = offset.Magnitude
		if dist < 0.001 then return Vector3.zero end
		local direct = offset.Unit
		local now = tick()
		if (now - projectile.LastPathTime) >= 0.15 or (projectile.PathIsObstacle and not projectile.PathDirection) then
			projectile.FilterTable[1] = bomb
			sharedRaycastParams.FilterDescendantsInstances = projectile.FilterTable
			local result = Workspace:Raycast(bomb.Position, direct * dist, sharedRaycastParams)
			local blocked = false
			if result then
				local inst = result.Instance
				local isTarget = (projectile.TargetPart and inst == projectile.TargetPart)
					or (projectile.TargetModel and inst:IsDescendantOf(projectile.TargetModel))
				if not isTarget and isObstacle(inst) then
					blocked = true
					local above = result.Position + Vector3.new(0, 30, 0)
					local adjusted = above - bomb.Position
					if adjusted.Magnitude > 0.001 then
						projectile.PathDirection = adjusted.Unit
					else
						projectile.PathDirection = direct
					end
				end
			end
			if not blocked then
				projectile.PathDirection = direct
				projectile.PathIsObstacle = false
			else
				projectile.PathIsObstacle = true
			end
			projectile.LastPathTime = now
		end
		if projectile.PathIsObstacle and projectile.PathDirection then return projectile.PathDirection end
		return direct
	end
	local function shouldControlBomb() return S.master or (tick() - S.lastFire) <= 2 end
	local function cleanupAssignments()
		local now = tick()
		for bomb, a in pairs(S.assignments) do
			if not bomb or not bomb.Parent or (now - a.time) > 0.5 then S.assignments[bomb] = nil end
		end
	end
	local function ensureMovementController(bomb)
		if not bomb or not bomb.Parent then return nil end
		local controller = bomb:FindFirstChildOfClass("BodyVelocity")
		if not controller then
			controller = Instance.new("BodyVelocity")
			controller.MaxForce = Vector3.new(1e6, 1e6, 1e6)
			controller.Velocity = Vector3.zero
			controller.Parent = bomb
		end
		controller.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		return controller
	end
	local function assignTargetForBomb(bomb)
		local parts = G.getAllTargetMainBodies(G.targetOwnTeam)
		if #parts == 0 then return nil end
		if G.selTarget.type == "Vehicle" or G.selTarget.type == "Aim" then
			for _, p in ipairs(parts) do
				if p and p.Parent then return p end
			end
			return nil
		end
		if S.group then
			cleanupAssignments()
			local used = {}
			for _, a in pairs(S.assignments) do
				used[a.target] = true
			end
			local best, bestDist = nil, math.huge
			for _, p in ipairs(parts) do
				if p and p.Parent and not used[p] then
					local d = (p.Position - bomb.Position).Magnitude
					if d < bestDist then
						bestDist = d
						best = p
					end
				end
			end
			if not best then
				for _, p in ipairs(parts) do
					if p and p.Parent then
						local d = (p.Position - bomb.Position).Magnitude
						if d < bestDist then
							bestDist = d
							best = p
						end
					end
				end
			end
			if best then S.assignments[bomb] = { target = best, time = tick() } end
			return best
		end
		local best, bestDist = nil, math.huge
		for _, p in ipairs(parts) do
			if p and p.Parent then
				local d = (p.Position - bomb.Position).Magnitude
				if d < bestDist then
					bestDist = d
					best = p
				end
			end
		end
		return best
	end
	local function removeProjectile(projectile, reason, completed)
		if not projectile then return end
		if projectile.Bomb and S.projectiles[projectile.Bomb] then S.projectiles[projectile.Bomb] = nil end
		if projectile.Controller and projectile.Controller.Parent then
			projectile.Controller.Velocity = Vector3.zero
			projectile.Controller:Destroy()
		end
		if projectile.Bomb and projectile.Bomb.Parent then projectile.Bomb.Anchored = true end
		projectile.State = completed and "COMPLETED" or "INVALID"
		projectile.Reason = reason or ""
		if completed then G.stats.bombsHit = G.stats.bombsHit + 1 end
		if G.DIAG.enabled then
			G.DIAG.lastState = projectile.State
			G.DIAG.lastReason = projectile.Reason
		end
	end
	function B.terminate(reason)
		local list = {}
		for _, p in pairs(S.projectiles) do
			table.insert(list, p)
		end
		for _, p in ipairs(list) do
			removeProjectile(p, reason, false)
		end
	end
	local initializeProjectile
	local updateProjectile
	initializeProjectile = function(bomb, source)
		if not bomb or not bomb.Parent or not bomb:IsA("BasePart") or bomb.Name ~= "Bomb" then return end
		if S.projectiles[bomb] then return end
		if not shouldControlBomb() then return end
		bomb.Anchored = false
		bomb.CanCollide = true
		local controller = ensureMovementController(bomb)
		if not controller then return end
		local targetPart = assignTargetForBomb(bomb)
		S.pid = S.pid + 1
		local projectile = {
			Id = S.pid,
			Bomb = bomb,
			Controller = controller,
			TargetPart = targetPart,
			TargetModel = nil,
			TargetName = "None",
			LastValidPosition = targetPart and targetPart.Position or nil,
			State = targetPart and "TRACKING" or "WAITING",
			Reason = source or "",
			Created = tick(),
			InitialDistance = nil,
			PathDirection = nil,
			PathIsObstacle = false,
			LastPathTime = 0,
			FilterTable = { bomb },
			NextAcquireTime = 0,
			PredictionTime = 0,
			FailureReported = false,
		}
		if targetPart then
			if targetPart.Parent and targetPart.Parent:IsA("Model") then projectile.TargetModel = targetPart.Parent end
			projectile.TargetName = targetPart.Parent and targetPart.Parent.Name or targetPart.Name
		end
		S.projectiles[bomb] = projectile
	end
	updateProjectile = function(projectile)
		local bomb = projectile.Bomb
		if not bomb or not bomb.Parent then
			removeProjectile(projectile, "BOMB_REMOVED", true)
			return
		end
		local controller = projectile.Controller
		if not controller or not controller.Parent then
			controller = ensureMovementController(bomb)
			projectile.Controller = controller
			if not controller then
				removeProjectile(projectile, "NO_MOVEMENT_CONTROLLER", false)
				return
			end
		end
		bomb.Anchored = false
		bomb.CanCollide = true
		local targetPart = projectile.TargetPart
		if targetPart and not targetPart.Parent then
			projectile.TargetPart = nil
			targetPart = nil
		end
		if not targetPart and projectile.TargetModel and projectile.TargetModel.Parent then
			local resolved = G.resolveMainPart(projectile.TargetModel)
			if resolved and resolved.Parent then
				targetPart = resolved
				projectile.TargetPart = resolved
				projectile.LastValidPosition = resolved.Position
			end
		end
		if not targetPart and not projectile.LastValidPosition then
			local age = tick() - projectile.Created
			if age < 0.75 then
				if not projectile.NextAcquireTime or tick() >= projectile.NextAcquireTime then
					projectile.NextAcquireTime = tick() + 0.1
					local acquired = assignTargetForBomb(bomb)
					if acquired and acquired.Parent then
						targetPart = acquired
						projectile.TargetPart = acquired
						if acquired.Parent and acquired.Parent:IsA("Model") then
							projectile.TargetModel = acquired.Parent
						end
						projectile.TargetName = acquired.Parent and acquired.Parent.Name or acquired.Name
						projectile.LastValidPosition = acquired.Position
						projectile.State = "TRACKING"
					end
				end
			end
			if not targetPart then
				controller.Velocity = Vector3.zero
				projectile.State = "WAITING"
				if age >= 0.75 then removeProjectile(projectile, "NO_TARGET", false) end
				return
			end
		end
		local destination
		if targetPart and targetPart.Parent then
			projectile.LastValidPosition = targetPart.Position
			local predicted, predictTime = predictIntercept(
				bomb.Position,
				S.speed,
				targetPart.Position,
				targetPart.AssemblyLinearVelocity or Vector3.zero
			)
			destination = predicted
			projectile.PredictionTime = predictTime
			projectile.State = "TRACKING"
			if G.DIAG.enabled then
				G.DIAG.lastTarget = projectile.TargetName
				G.DIAG.lastIntercept = predictTime
				G.DIAG.lastState = projectile.State
				local pos = targetPart.Position
				G.DIAG.lastReason = string.format("%.0f,%.0f,%.0f", pos.X, pos.Y, pos.Z)
			end
		else
			destination = projectile.LastValidPosition
			projectile.State = "TRACKING_LAST"
		end
		if not isFiniteVector3(destination) then
			controller.Velocity = Vector3.zero
			return
		end
		local finalTarget = destination
		if S.arc then
			local currentDistance = (destination - bomb.Position).Magnitude
			if not projectile.InitialDistance then projectile.InitialDistance = math.max(currentDistance, 1) end
			local progress = 1 - clampNumber(currentDistance / projectile.InitialDistance, 0, 1)
			local arced = arcParabola(bomb.Position, destination, S.arcH, progress)
			if isFiniteVector3(arced) then finalTarget = arced end
		end
		local direction = resolveMovementDirection(projectile, bomb, finalTarget)
		if direction.Magnitude == 0 then
			controller.Velocity = Vector3.zero
			return
		end
		local distance = (finalTarget - bomb.Position).Magnitude
		if distance <= S.homingDist then
			bomb.Position = finalTarget + Vector3.new(0, 0.1, 0)
			controller.Velocity = Vector3.zero
			removeProjectile(projectile, "TARGET_REACHED", true)
			return
		end
		local finalSpeed = S.speed
		if distance <= 5 then finalSpeed = S.speed * (distance / 5) end
		controller.Velocity = direction * finalSpeed
	end
	function B.reconcile()
		if not S.master then return end
		for _, child in ipairs(Workspace:GetChildren()) do
			if child.Name == "Bomb" and child:IsA("BasePart") and not S.projectiles[child] then
				initializeProjectile(child, "Reconcile")
			end
		end
	end
	trackConn(Workspace.ChildAdded:Connect(function(child)
		if child.Name == "Bomb" and child:IsA("BasePart") then initializeProjectile(child, "ChildAdded") end
	end))
	trackConn(RunService.Heartbeat:Connect(function()
		local active = 0
		local hits = 0
		local startT = os.clock()
		for bomb, projectile in pairs(S.projectiles) do
			local ok, err = pcall(updateProjectile, projectile)
			if not ok then
				if projectile and not projectile.FailureReported then
					projectile.FailureReported = true
					projectile.Reason = "UPDATE_ERROR"
					if G.DIAG.enabled then G.DIAG.lastReason = "UPDATE_ERROR: " .. tostring(err) end
				end
				if projectile and projectile.Controller and projectile.Controller.Parent then
					pcall(function() projectile.Controller.Velocity = Vector3.zero end)
				end
			end
			if projectile.State == "TRACKING" or projectile.State == "TRACKING_LAST" then active = active + 1 end
			if projectile.State == "COMPLETED" then hits = hits + 1 end
		end
		if G.DIAG.enabled then
			G.DIAG.bombCount = active
			G.DIAG.hitCount = hits
			G.DIAG.frameTime = os.clock() - startT
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if S.master then
				local event = ReplicatedStorage:WaitForChild("Event", 0.5)
				if event then
					local validTargets = 0
					for _, p in ipairs(G.getAllTargetMainBodies(G.targetOwnTeam)) do
						if p and p.Parent then validTargets = validTargets + 1 end
					end
					if validTargets > 0 then
						S.lastFire = tick()
						if S.group then
							local count = math.min(validTargets, 10)
							for _ = 1, count do
								pcall(function() event:FireServer("bomb") end)
								task.wait(0.05)
							end
						else
							pcall(function() event:FireServer("bomb") end)
						end
					end
				end
			end
			task.wait(S.interval)
		end
	end))

	local WATER_CORNERS = {
		Vector3.new(-5114, 1, -8188),
		Vector3.new(-5118, 0, 8188),
		Vector3.new(5119, 2, 8190),
		Vector3.new(5126, 6, -8199),
	}
	local WATER_TILE_SIZE = 2048
	local waterMinX = math.min(WATER_CORNERS[1].X, WATER_CORNERS[2].X, WATER_CORNERS[3].X, WATER_CORNERS[4].X)
	local waterMinZ = math.min(WATER_CORNERS[1].Z, WATER_CORNERS[2].Z, WATER_CORNERS[3].Z, WATER_CORNERS[4].Z)
	local waterMaxX = math.max(WATER_CORNERS[1].X, WATER_CORNERS[2].X, WATER_CORNERS[3].X, WATER_CORNERS[4].X)
	local waterMaxZ = math.max(WATER_CORNERS[1].Z, WATER_CORNERS[2].Z, WATER_CORNERS[3].Z, WATER_CORNERS[4].Z)
	local OCEAN_NAME_HINTS = { "watercollider", "ocean", "water", "sea" }
	local OCEAN_DETECTION_ATTEMPTS = 20
	S.oceanBounds = nil
	S.oceanAttempts = 0
	local function isOceanName(lower)
		for _, hint in ipairs(OCEAN_NAME_HINTS) do
			if lower:find(hint, 1, true) then return true end
		end
		return false
	end
	local function expandOceanBounds(bb, cf, sz)
		local hx, hy, hz = sz.X / 2, sz.Y / 2, sz.Z / 2
		for dx = -1, 1, 2 do
			for dy = -1, 1, 2 do
				for dz = -1, 1, 2 do
					local corner = cf:PointToWorldSpace(Vector3.new(dx * hx, dy * hy, dz * hz))
					if corner.X < bb.minX then bb.minX = corner.X end
					if corner.X > bb.maxX then bb.maxX = corner.X end
					if corner.Z < bb.minZ then bb.minZ = corner.Z end
					if corner.Z > bb.maxZ then bb.maxZ = corner.Z end
				end
			end
		end
	end

	local function detectOceanBounds()
		local bb = { minX = math.huge, minZ = math.huge, maxX = -math.huge, maxZ = -math.huge, found = false }
		local ownFloor = WATER_FOLDER_NAME:lower()
		local ok = pcall(function()
			for _, inst in ipairs(Workspace:GetDescendants()) do
				local lower = inst.Name:lower()

				if lower ~= ownFloor and isOceanName(lower) then
					if inst:IsA("BasePart") then
						local sz = inst.Size
						if sz.X >= 512 and sz.Z >= 512 then
							expandOceanBounds(bb, inst.CFrame, sz)
							bb.found = true
						end
					elseif inst:IsA("Model") or inst:IsA("Folder") then
						local bigParts = 0
						for _, d in ipairs(inst:GetDescendants()) do
							if d:IsA("BasePart") then
								local dsz = d.Size
								if dsz.X >= 64 and dsz.Z >= 64 then
									expandOceanBounds(bb, d.CFrame, dsz)
									bigParts = bigParts + 1
								end
							end
						end
						if bigParts >= 4 and (bb.maxX - bb.minX) >= 1024 and (bb.maxZ - bb.minZ) >= 1024 then
							bb.found = true
						end
					end
				end
			end
		end)
		if not ok or not bb.found then return nil end
		return bb
	end

	local function growOceanBounds(detected)
		local cur = S.oceanBounds or { minX = waterMinX, minZ = waterMinZ, maxX = waterMaxX, maxZ = waterMaxZ }
		if detected then
			S.oceanBounds = {
				minX = math.min(cur.minX, detected.minX),
				minZ = math.min(cur.minZ, detected.minZ),
				maxX = math.max(cur.maxX, detected.maxX),
				maxZ = math.max(cur.maxZ, detected.maxZ),
			}
		end
		return S.oceanBounds or cur
	end
	local function buildWaterFloor()
		local bb = growOceanBounds(nil)
		local xTiles = math.ceil((bb.maxX - bb.minX) / WATER_TILE_SIZE)
		local zTiles = math.ceil((bb.maxZ - bb.minZ) / WATER_TILE_SIZE)
		local existing = Workspace:FindFirstChild(WATER_FOLDER_NAME)
		if existing and #existing:GetChildren() >= xTiles * zTiles then
			S.waterFolder = existing
			return existing
		end
		if existing then existing:Destroy() end
		local folder = Instance.new("Folder")
		folder.Name = WATER_FOLDER_NAME
		folder.Parent = Workspace
		for x = 1, xTiles do
			for z = 1, zTiles do
				local part = Instance.new("Part")
				part.Name = "Baseplate"
				part.Anchored = true
				part.CanCollide = true
				part.CanQuery = false
				part.CanTouch = false
				part.Size = Vector3.new(WATER_TILE_SIZE, 1, WATER_TILE_SIZE)
				part.BrickColor = BrickColor.new(Color3.fromRGB(43, 43, 43))
				part.Material = Enum.Material.Granite
				part.CFrame =
					CFrame.new(bb.minX + (x - 0.5) * WATER_TILE_SIZE, 0, bb.minZ + (z - 0.5) * WATER_TILE_SIZE)
				part.Parent = folder
			end
		end
		S.waterFolder = folder
		return folder
	end
	function B.scanPads()
		local result = { plane = {}, ship = {}, capital = {}, all = {} }
		local teamName = G.getPlayerTeam()
		local dockName = teamName == "Japan" and "JapanDock" or "USDock"
		local dock = Workspace:FindFirstChild(dockName)
		local vehicleSP = dock and dock:FindFirstChild("VehicleSP")
		if not vehicleSP and dock then
			for _, child in ipairs(dock:GetChildren()) do
				if child.Name:match("SP$") then
					vehicleSP = child
					break
				end
			end
		end
		if vehicleSP then
			for _, child in ipairs(vehicleSP:GetChildren()) do
				local lower = child.Name:lower()
				local isPad = child:IsA("BasePart") or child:IsA("Model") or child:IsA("Folder")
				if isPad then
					table.insert(result.all, child)
					if lower:find("air") or lower:find("plane") or lower:find("runway") then
						table.insert(result.plane, child)
					elseif
						lower:find("carrier")
						or lower:find("battleship")
						or lower:find("capital")
						or lower:find("big")
					then
						table.insert(result.capital, child)
					else
						table.insert(result.ship, child)
					end
				end
			end
		end
		return result
	end
	trackThread(task.spawn(function()
		while true do
			if S.oceanAttempts < OCEAN_DETECTION_ATTEMPTS then
				S.oceanAttempts = S.oceanAttempts + 1
				local detected = detectOceanBounds()
				if detected then growOceanBounds(detected) end
			end
			pcall(buildWaterFloor)
			if S.waterFolder and S.waterFolder.Parent then
				task.wait(5)
			else
				task.wait(1)
			end
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if S.freeze and S.frozen and S.frozen.Parent then
				for _, part in ipairs(S.frozen:GetDescendants()) do
					if part:IsA("BasePart") then
						part.CanCollide = false
						part.CanQuery = false
						part.CanTouch = false
					end
				end
			end
			if S.freeze then setCharacterNoclip(true) end
			task.wait(0.1)
		end
	end))
	trackConn(Player.CharacterAdded:Connect(function()
		stopHarbourFloat()
		G.stopSpectate()
		S.lbBomber = nil
		S.lbSeat = nil
		if S.freeze then
			S.freeze = false
			unfreezePlane()
			if S.freezeLabelFn then S.freezeLabelFn() end
		end
	end))
	function B.start() S.master = true end
	function B.stop()
		S.master = false
		S.lastFire = 0
		B.terminate("Module switched")
		stopHarbourFloat()

		S.seq = (S.seq or 0) + 1
	end
end

do
	local D = G.DEF
	local S = G.DEFSTATE
	local CFG = {
		SKY_XZ = Vector3.new(0, 0, 0),
		HARBOUR_TP_INTERVAL = 8,
		HARBOUR_RECOVERY_WINDOW = 0.45,
		FLOAT_HEIGHT = 200,
		VERT_SPEED = 90,
		TARGET_NAME = "Missile",
		REMOTE_DESTROY_INTERVAL = 0.18,
		TOUCH_INTERVAL = 0.08,
		CLEANUP_INTERVAL = 120,
	}
	local function refreshRoot()
		local char = Player.Character
		S.root = char and char:FindFirstChild("HumanoidRootPart")
	end
	local function refreshHarbour()
		fireRemote("Teleport", { "Harbour", "" })
		S.nextTP = tick() + CFG.HARBOUR_TP_INTERVAL
		S.lastTP = tick()
	end
	local function applyNoclip()
		local char = Player.Character
		if not char then return end
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then pcall(function() part.CanCollide = false end) end
		end
	end
	local function maintainMovement()
		if not S.master then return end
		if not S.root or not S.root.Parent then refreshRoot() end
		if not S.root then return end
		if S.sky then
			local rotation = S.root.CFrame - S.root.CFrame.Position
			pcall(function()
				S.root.CFrame = CFrame.new(CFG.SKY_XZ.X, S.skyHeight, CFG.SKY_XZ.Z) * rotation
				S.root.AssemblyLinearVelocity = Vector3.zero
				S.root.AssemblyAngularVelocity = Vector3.zero
			end)
			applyNoclip()
			return
		end
		if S.glide then
			local char = Player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum then
				pcall(function()
					if hum:GetState() ~= Enum.HumanoidStateType.Physics then
						hum:ChangeState(Enum.HumanoidStateType.Physics)
					end
					hum.AutoRotate = false
					hum.Sit = false
				end)
			end
			if
				S.harbour
				and tick() - S.lastTP <= CFG.HARBOUR_RECOVERY_WINDOW
				and S.root.Position.Y < CFG.FLOAT_HEIGHT
			then
				local rotation = S.root.CFrame - S.root.CFrame.Position
				pcall(
					function()
						S.root.CFrame = CFrame.new(S.root.Position.X, CFG.FLOAT_HEIGHT, S.root.Position.Z) * rotation
					end
				)
			end
			local cam = Workspace.CurrentCamera
			local camCF = cam and cam.CFrame or CFrame.new()
			local moveDir = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camCF.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camCF.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camCF.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camCF.RightVector end
			local yVel = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				yVel = CFG.VERT_SPEED
			elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				yVel = -CFG.VERT_SPEED
			elseif S.root.Position.Y < CFG.FLOAT_HEIGHT then
				yVel = CFG.VERT_SPEED
			end
			local flatDir = Vector3.new(moveDir.X, 0, moveDir.Z)
			local flatMove = Vector3.zero
			if flatDir.Magnitude > 0 then flatMove = flatDir.Unit * S.flySpeed end
			local finalVelocity = flatMove + Vector3.new(0, yVel, 0)
			pcall(function() S.root.AssemblyLinearVelocity = finalVelocity end)
		end
		applyNoclip()
	end
	local function cleanupTables()
		for obj in pairs(S.remoteLast) do
			pcall(function()
				if not obj.Parent then S.remoteLast[obj] = nil end
			end)
		end
		for obj in pairs(S.touchLast) do
			pcall(function()
				if not obj.Parent then S.touchLast[obj] = nil end
			end)
		end
	end
	local function blockMissile(child, root)
		if child.Name ~= CFG.TARGET_NAME or not child:IsA("BasePart") then return end
		local targetPos = root.Position
		pcall(function()
			child.Transparency = 1
			child.CanTouch = true
			child.CanCollide = true
			child.CFrame = CFrame.new(targetPos)
			child.AssemblyLinearVelocity = Vector3.zero
			child.AssemblyAngularVelocity = Vector3.zero
		end)
		local now = tick()
		if not S.touchLast[child] or now - S.touchLast[child] >= CFG.TOUCH_INTERVAL then
			pcall(function()
				firetouchinterest(child, root, 0)
				firetouchinterest(child, root, 1)
			end)
			S.touchLast[child] = now
		end
		if not S.remoteLast[child] or now - S.remoteLast[child] >= CFG.REMOTE_DESTROY_INTERVAL then
			fireRemote("destroy", { child })
			G.stats.blocked = G.stats.blocked + 1
			S.remoteLast[child] = now
		end
	end
	local function scanRpg()
		if not S.master or not S.block then return end
		if not S.root or not S.root.Parent then refreshRoot() end
		if not S.root then return end
		for _, child in ipairs(Workspace:GetChildren()) do
			blockMissile(child, S.root)
		end
		S.scan = S.scan + 1
		if S.scan >= CFG.CLEANUP_INTERVAL then
			cleanupTables()
			S.scan = 0
		end
	end
	trackConn(RunService.Heartbeat:Connect(maintainMovement))
	trackConn(RunService.Stepped:Connect(scanRpg))
	trackConn(RunService.Heartbeat:Connect(function()
		if S.master and S.harbour and tick() >= S.nextTP then refreshHarbour() end
	end))
	trackConn(Workspace.ChildAdded:Connect(function(child)
		if S.master and S.block and S.root then blockMissile(child, S.root) end
	end))
	trackConn(Player.CharacterAdded:Connect(function(char)
		S.root = char:WaitForChild("HumanoidRootPart", 5)
		S.remoteLast = {}
		S.touchLast = {}
		if S.master and S.harbour then
			task.wait(0.3)
			refreshHarbour()
		end
	end))
	refreshRoot()
	function D.setMaster(on)
		S.master = on
		if on then
			refreshRoot()
			if S.harbour then refreshHarbour() end
		else
			S.nextTP = 0
			S.lastTP = 0
		end
	end
end

do
	local K = G.AAK
	local S = G.AAKSTATE
	local AA_RANGE = 2400
	local MIN_ALT = -5
	local aakGun = nil
	local function changeGun(id)
		if aakGun == id then return end
		aakGun = id
		fireRemote("ChangeGun", { [1] = id })
	end
	local function findAndSeat()
		if S.seat and S.seat.Parent and not S.seat.Occupant then
			if G.sitInSeat(S.seat, 1.5) then
				S.seated = true
				return true
			end
		end
		S.seat = G.findNearestAATurret(AA_RANGE)
		if S.seat then
			if G.sitInSeat(S.seat, 3) then
				S.seated = true
				return true
			end
		end
		S.seated = false
		return false
	end
	local function bringEnemyPlayer(player, localRoot, dist)
		if not player or player == Player then return end
		if player.Team == Player.Team then return end
		local char = player.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		pcall(function() root.CFrame = localRoot.CFrame * CFrame.new(0, 0, -(dist or 10)) end)
	end
	function K.start()
		if S.active then return end
		S.active = true
		S.lastSeat = 0
		S.scanLoop = trackThread(task.spawn(function()
			while S.active do
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health <= 0 then
					task.wait(0.5)
				else
					if not humanoid.SeatPart or not G.isAATurretSeat(humanoid.SeatPart) then
						if tick() - S.lastSeat > 1.5 then
							S.lastSeat = tick()
							findAndSeat()
						end
					else
						S.seat = humanoid.SeatPart
						S.seated = true
					end
				end
				task.wait(0.5)
			end
		end))
		S.fireLoop = trackThread(task.spawn(function()
			while S.active do
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local isSeated = humanoid and humanoid.SeatPart and G.isAATurretSeat(humanoid.SeatPart)
				if isSeated then
					local localRoot = G.getLocalRoot()
					if localRoot then
						for _, p in ipairs(Players:GetPlayers()) do
							if p ~= Player and p.Team ~= Player.Team then bringEnemyPlayer(p, localRoot, 10) end
						end
						changeGun(1)
						local closest, closestDist = nil, math.huge
						for _, p in ipairs(Players:GetPlayers()) do
							if p ~= Player and p.Team ~= Player.Team and p.Character then
								local root = p.Character:FindFirstChild("HumanoidRootPart")
								local hum = p.Character:FindFirstChildOfClass("Humanoid")
								if root and hum and hum.Health > 0 and root.Position.Y >= MIN_ALT then
									local d = (root.Position - localRoot.Position).Magnitude
									if d < closestDist and d < AA_RANGE then
										closestDist = d
										closest = p
									end
								end
							end
						end
						local aimPos = nil
						if closest then
							local predicted = G.predictPlayerPosition(closest, 500, 50)
							if not predicted then
								predicted = closest.Character
									and closest.Character:FindFirstChild("HumanoidRootPart")
									and closest.Character.HumanoidRootPart.Position
							end
							aimPos = predicted
						else
							aimPos = localRoot.Position + localRoot.CFrame.LookVector * 100
						end
						if aimPos then
							G.aimSeatedTurret(aimPos)
							fireRemote("aim", { aimPos })
							fireRemote("shoot", { [1] = true })
							fireRemote("bomb", { [1] = true })
							G.stats.engaged = G.stats.engaged + 1
						end
					end
				end
				task.wait(0.05)
			end
		end))
	end
	function K.stop()
		if S.active then G.stopGunnerFire() end
		S.active = false
		S.seated = false
		aakGun = nil
		if S.fireLoop then
			pcall(function() task.cancel(S.fireLoop) end)
			S.fireLoop = nil
		end
		if S.scanLoop then
			pcall(function() task.cancel(S.scanLoop) end)
			S.scanLoop = nil
		end
	end
end

do
	local D = G.DPL
	local S = G.DPLSTATE
	local function bringEnemyPlanes(localRoot)
		if not localRoot then return end
		local my = G.getPlayerTeam():lower()
		local original = localRoot.CFrame
		local bringPos = original * CFrame.new(0, 0, 5)
		for _, obj in ipairs(Workspace:GetChildren()) do
			if obj:IsA("Model") and G.PLANE[obj.Name] then
				local tv = obj:FindFirstChild("Team")
				if tv and tostring(tv.Value):lower() ~= my then
					local mp = obj:FindFirstChild("MainBody", true) or obj.PrimaryPart or G.resolveMainPart(obj)
					if mp and mp.Parent and not mp.Anchored then
						pcall(function()
							if not obj.PrimaryPart then obj.PrimaryPart = mp end
							obj:PivotTo(bringPos)
						end)
					end
				end
			end
		end
	end
	local function ensureDestroyer()
		if S.destroyer and S.destroyer.Parent then
			local character = Player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.SeatPart then
				local model = humanoid.SeatPart:FindFirstAncestorOfClass("Model")
				if model and model.Name == "Destroyer" then
					S.destroyer = model
					S.seat = humanoid.SeatPart
					S.seated = true
					return true
				end
			end
		end
		local def = G.VEH.getDef and G.VEH.getDef("Destroyer") or nil
		if def then
			local ok = G.VEH.spawnAndSit(def)
			if ok then
				S.destroyer = G.VEH.lastModel
				S.lastSpawn = tick()
				task.wait(0.5)
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.SeatPart then
					S.seat = humanoid.SeatPart
					S.seated = true
					return true
				end
				local aaSeat = S.destroyer and G.findAATurretOnModel(S.destroyer)
				if aaSeat then
					if G.sitInSeat(aaSeat, 3) then
						S.seat = aaSeat
						S.seated = true
						return true
					end
				end
				local anySeat = S.destroyer and G.findAnySeatOnModel(S.destroyer)
				if anySeat then
					if G.sitInSeat(anySeat, 3) then
						S.seat = anySeat
						S.seated = true
						return true
					end
				end
			end
		end
		return false
	end
	function D.start()
		if S.active then return end
		S.active = true
		S.lastSpawn = 0
		S.scanLoop = trackThread(task.spawn(function()
			while S.active do
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if not humanoid or humanoid.Health <= 0 then
					task.wait(0.5)
				else
					if not humanoid.SeatPart then
						if tick() - S.lastSpawn > 3 then
							S.lastSpawn = tick()
							ensureDestroyer()
						end
					else
						local model = humanoid.SeatPart:FindFirstAncestorOfClass("Model")
						if model and model.Name == "Destroyer" then
							S.destroyer = model
							S.seat = humanoid.SeatPart
							S.seated = true
						else
							if tick() - S.lastSpawn > 3 then
								S.lastSpawn = tick()
								ensureDestroyer()
							end
						end
					end
				end
				task.wait(0.5)
			end
		end))
		S.bringLoop = trackThread(task.spawn(function()
			while S.active do
				if S.seated then
					local localRoot = G.getLocalRoot()
					bringEnemyPlanes(localRoot)
				end
				task.wait(0.5)
			end
		end))
	end
	function D.stop()
		S.active = false
		S.seated = false
		if S.bringLoop then
			pcall(function() task.cancel(S.bringLoop) end)
			S.bringLoop = nil
		end
		if S.scanLoop then
			pcall(function() task.cancel(S.scanLoop) end)
			S.scanLoop = nil
		end
	end
end

local MODULE_IDS = { "rpg", "fling", "bombrain", "defense", "aak", "dpl" }

local function moduleStart(name)
	if name == "rpg" then
		G.RPG.start()
	elseif name == "fling" then
		G.FLG.start()
	elseif name == "bombrain" then
		G.BMB.start()
	elseif name == "defense" then
		G.DEF.setMaster(true)
	elseif name == "aak" then
		G.AAK.start()
	elseif name == "dpl" then
		G.DPL.start()
	end
end
local function moduleStop(name)
	if name == "rpg" then
		G.RPG.stop()
	elseif name == "fling" then
		G.FLG.stop()
		G.FLGSTATE.ring = false

		pcall(function()
			if G.FLG.releaseRingParts then G.FLG.releaseRingParts() end
		end)
		if G.ringToggle then
			G.moduleSync = true
			G.ringToggle:SetValue(false)
			G.moduleSync = false
		end
	elseif name == "bombrain" then
		G.BMB.stop()
	elseif name == "defense" then
		G.DEF.setMaster(false)
	elseif name == "aak" then
		G.AAK.stop()
	elseif name == "dpl" then
		G.DPL.stop()
	end
end

function G.stopModule(name) moduleStop(name) end
function G.startModule(name) moduleStart(name) end

function G.setActive(name, on)
	if on then
		for _, m in ipairs(MODULE_IDS) do
			if m ~= name and G.activeModule == m then
				moduleStop(m)
				local t = G.moduleToggles[m]
				if t then
					G.moduleSync = true
					t:SetValue(false)
					G.moduleSync = false
				end
			end
		end
		G.activeModule = name
	else
		if G.activeModule == name then G.activeModule = nil end
	end
end

function G.stopAllModules()
	for _, name in ipairs(MODULE_IDS) do
		G.setActive(name, false)
		moduleStop(name)
	end
	G.VLY.stop()

	if G.BMBSTATE.freeze or G.BMBSTATE.frozen then
		pcall(function() G.BMB.unfreezePlane() end)
		G.BMBSTATE.freeze = false
		if G.BMBSTATE.freezeLabelFn then G.BMBSTATE.freezeLabelFn() end
	end

	if G.turToggles then
		for _, t in pairs(G.turToggles) do
			pcall(function() t:SetValue(false) end)
		end
	end
	if G.TUR.stop then G.TUR.stop() end
end

function G.unloadHub()
	G.stopAllModules()
	G.setAntiAfk(false)
	G.stopSpectate()
	pcall(function() Workspace.FallenPartsDestroyHeight = getgenv().FPDH end)
	if G.BMBSTATE.frozen or G.BMBSTATE.freeze then
		pcall(function() G.BMB.unfreezePlane() end)
		G.BMBSTATE.freeze = false
	end
	if G.BMBSTATE.waterFolder then
		pcall(function() G.BMBSTATE.waterFolder:Destroy() end)
		G.BMBSTATE.waterFolder = nil
	end
	if G.DIAG.gui then
		pcall(function() G.DIAG.gui:Destroy() end)
		G.DIAG.gui = nil
		G.DIAG.label = nil
	end
	if G.aimPart then
		pcall(function() G.aimPart:Destroy() end)
		G.aimPart = nil
	end
	if espHighlightFolder then
		for _, hl in pairs(G.ESP.highs) do
			pcall(function() hl:Destroy() end)
		end
		G.ESP.highs = {}
		pcall(function() espHighlightFolder:Destroy() end)
	end
	for _, entry in pairs(G.ESP.draws) do
		for _, d in pairs(entry) do
			pcall(function() d:Remove() end)
		end
	end
	G.ESP.draws = {}
	for _, c in ipairs(Cleanup.conns) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(Cleanup.conns)
	for _, t in ipairs(Cleanup.threads) do
		pcall(function() task.cancel(t) end)
	end
	table.clear(Cleanup.threads)
	pcall(function() Library:Unload() end)
end

do
	local V = G.VEH
	local DEFS = {
		{ name = "Bomber", cost = 2, class = "plane" },
		{ name = "Torpedo Bomber", cost = 3, class = "plane" },
		{ name = "Large Bomber", cost = 5, class = "plane" },
		{ name = "Submarine", cost = 5, class = "ship" },
		{ name = "Destroyer", cost = 4, class = "ship" },
		{ name = "Cruiser", cost = 5, class = "ship" },
		{ name = "Heavy Cruiser", cost = 7, class = "ship" },
		{ name = "Battleship", cost = 16, class = "capital" },
		{ name = "Carrier", cost = 16, class = "capital" },
	}
	V.DEFS = DEFS
	function V.getDef(name)
		for _, def in ipairs(DEFS) do
			if def.name == name then return def end
		end
		return nil
	end
	local function ownsVehicleModel(model)
		local owner = model:FindFirstChild("Owner", true)
		if not owner then return false end
		local v = owner.Value
		return v == Player.Name or v == Player or v == Player.DisplayName
	end
	local function findOwnedVehicle(vehicleName)
		for _, obj in ipairs(Workspace:GetDescendants()) do
			if obj:IsA("Model") and obj.Name == vehicleName and ownsVehicleModel(obj) then return obj end
		end
		return nil
	end
	local function waitForOwnedVehicle(vehicleName, timeout)
		local deadline = tick() + timeout
		while tick() < deadline do
			local owned = findOwnedVehicle(vehicleName)
			if owned then return owned end
			task.wait(0.1)
		end
		return findOwnedVehicle(vehicleName)
	end
	local function getVehicleSeat(model)
		if not model then return nil end
		local direct = model:FindFirstChild("Seat")
		if direct and direct:IsA("BasePart") then return direct end
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("VehicleSeat") or d:IsA("Seat") then return d end
		end
		return nil
	end
	local function fireVSpawn(pad, vehicleName, cost)
		if not G.GameEvent then return false end
		local teamName = G.getPlayerTeam()
		local payloads = {
			{ pad, vehicleName, cost },
			{ pad, vehicleName },
			{ pad.Name, vehicleName, cost },
			{ pad, vehicleName, teamName },
		}
		for _, payload in ipairs(payloads) do
			local ok = pcall(function() G.GameEvent:FireServer("VSpawn", payload) end)
			if ok then
				if waitForOwnedVehicle(vehicleName, 0.9) then return true end
			end
		end
		return false
	end
	local function spawnVehicle(def)
		local seated = (function()
			local character = Player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.SeatPart then
				local model = humanoid.SeatPart:FindFirstAncestorOfClass("Model")
				if model and model.Name == def.name and ownsVehicleModel(model) then return model end
			end
			return nil
		end)()
		if seated then return seated, "already seated" end
		local owned = findOwnedVehicle(def.name)
		if owned then return owned, "already owned" end
		local pads = G.BMB.scanPads()
		local order = {}
		local seen = {}
		local function addList(list)
			for _, p in ipairs(list) do
				if not seen[p] then
					seen[p] = true
					table.insert(order, p)
				end
			end
		end
		if def.class == "plane" then
			addList(pads.plane)
			addList(pads.all)
		elseif def.class == "capital" then
			addList(pads.capital)
			addList(pads.ship)
			addList(pads.all)
		else
			addList(pads.ship)
			addList(pads.all)
		end
		if #order == 0 then return nil, "no pads found" end
		for _ = 1, 2 do
			for _, pad in ipairs(order) do
				if fireVSpawn(pad, def.name, def.cost) then return waitForOwnedVehicle(def.name, 1.5), "spawned" end
			end
			task.wait(0.35)
		end
		local late = waitForOwnedVehicle(def.name, 1.5)
		if late then return late, "spawned (late)" end
		return nil, "spawn failed"
	end
	local function waitForVehicleSeat(model, timeout)
		local deadline = tick() + timeout
		while tick() < deadline do
			if not model or not model.Parent then return nil end
			local seat = getVehicleSeat(model)
			if seat and seat.Parent then return seat end
			task.wait(0.1)
		end
		return nil
	end
	function V.spawnAndSit(def)
		local model, reason = spawnVehicle(def)
		if not model then return false, reason end
		V.lastModel = model
		V.lastDef = def
		G.stats.spawned = G.stats.spawned + 1
		local seat = getVehicleSeat(model)
		if not seat or not seat.Parent then seat = waitForVehicleSeat(model, 1.5) end
		if seat and G.sitInSeat(seat, 3) then return true, "seated" end
		return false, "seating failed"
	end
	function V.reSit()
		local model = V.lastModel
		if not model or not model.Parent then model = findOwnedVehicle(V.lastDef and V.lastDef.name or "") end
		if not model then return false end
		V.lastModel = model
		local seat = getVehicleSeat(model)
		if not seat or not seat.Parent then seat = waitForVehicleSeat(model, 1.5) end
		if seat then return G.sitInSeat(seat, 3) end
		return false
	end
	trackThread(task.spawn(function()
		local armed = true
		local lastFire = 0
		while true do
			if V.autoBuy and V.autoDef then
				local leaderstats = Player:FindFirstChild("leaderstats")
				local coin = leaderstats and leaderstats:FindFirstChild("Coin")
				local coins = coin and coin.Value or 0
				local now = tick()
				if not armed then
					if coins < V.autoDef.cost or (now - lastFire) > 6 then armed = true end
				else
					if coins >= V.autoDef.cost then
						lastFire = now
						armed = false
						V.spawnAndSit(V.autoDef)
					end
				end
			end
			task.wait(0.4)
		end
	end))
end

do
	local U = G.UTL
	local function getIslandModel(code)
		for _, child in ipairs(Workspace:GetChildren()) do
			if child.Name == "Island" and child:IsA("Model") then
				local c = child:FindFirstChild("IslandCode")
				if c and c.Value == code then return child end
			end
		end
		return nil
	end
	local function getFlagPart(island, partName)
		local flag = island and island:FindFirstChild("Flag")
		local part = flag and flag:FindFirstChild(partName)
		if part and part:IsA("BasePart") then return part end
		return nil
	end
	U.getIslandModel = getIslandModel
	U.getFlagPart = getFlagPart
	local function isIslandNeutral(island)
		local tv = island:FindFirstChild("Team")
		local owner = tv and tostring(tv.Value) or nil
		return owner == nil or owner == "" or owner == "Neutral" or owner == "None"
	end
	local function teleportToCaptureIsland(island, force)
		local character = Player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root or humanoid.Health <= 0 then return false end
		if not force and not isIslandNeutral(island) then return false end
		local targetPart = getFlagPart(island, "FlagPad") or getFlagPart(island, "Post")
		if not targetPart then return false end
		root.CFrame = targetPart.CFrame + Vector3.new(0, 3, 0)
		return true
	end
	local function waitUntilCaptured(island, generation)
		local capturedTimer, leftPadTimer = 0, 0
		while U.capture and generation == U.gen do
			if not isIslandNeutral(island) then
				capturedTimer = capturedTimer + 0.2
				if capturedTimer >= 1.25 then
					U.captured = U.captured + 1
					G.stats.captures = G.stats.captures + 1
					return true
				end
			end
			local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
			if not root then return false end
			local pad = getFlagPart(island, "FlagPad")
			if pad then
				local flatRoot = Vector3.new(root.Position.X, 0, root.Position.Z)
				local flatPad = Vector3.new(pad.Position.X, 0, pad.Position.Z)
				if (flatRoot - flatPad).Magnitude > 10 then
					leftPadTimer = leftPadTimer + 0.2
					pcall(function() teleportToCaptureIsland(island, true) end)
					if leftPadTimer >= 1 then return false end
				end
			end
			task.wait(0.2)
		end
		return false
	end
	trackThread(task.spawn(function()
		while true do
			if U.capture then
				local generation = U.gen
				for _, code in ipairs({ "A", "B", "C" }) do
					if not U.capture or generation ~= U.gen then break end
					local island = getIslandModel(code)
					if island and isIslandNeutral(island) then
						if teleportToCaptureIsland(island, false) then
							task.wait(0.25)
							waitUntilCaptured(island, generation)
						end
						task.wait(0.35)
					end
				end
				task.wait(1.5)
			end
			task.wait(0.5)
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if U.god then
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if humanoid and not humanoid.SeatPart then
					local original = character:GetPrimaryPartCFrame()
					if original then
						fireRemote("Teleport", { "Harbour", "" })
						task.wait(0.1)
						if character.PrimaryPart then character:SetPrimaryPartCFrame(original) end
						task.wait(0.3)
						if character.PrimaryPart then character:SetPrimaryPartCFrame(original) end
					end
				end
			end
			task.wait(0.2)
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if U.bringPlayers or U.bringPlanes then
				local character = Player.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if root then
					local targetPos = root.Position + root.CFrame.LookVector * 15 + Vector3.new(0, 5, 0)
					if U.bringPlayers then
						for _, p in ipairs(Players:GetPlayers()) do
							if p ~= Player and p.Team ~= Player.Team and p.Character then
								local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
								if pRoot and pRoot.Parent then
									pcall(
										function()
											pRoot.CFrame = CFrame.new(
												targetPos + Vector3.new(math.random(-3, 3), 0, math.random(-3, 3))
											)
										end
									)
								end
							end
						end
					end
					if U.bringPlanes then
						local my = G.getPlayerTeam():lower()
						for _, obj in ipairs(Workspace:GetChildren()) do
							if obj:IsA("Model") and G.PLANE[obj.Name] then
								local tv = obj:FindFirstChild("Team")
								if tv and tostring(tv.Value):lower() ~= my then
									local mp = G.resolveMainPart(obj)
									if mp and mp.Parent and not mp.Anchored then
										pcall(
											function()
												mp.CFrame = CFrame.new(
													targetPos + Vector3.new(math.random(-5, 5), 10, math.random(-5, 5))
												)
											end
										)
									end
								end
							end
						end
					end
				end
			end
			task.wait(0.5)
		end
	end))
	local function watchDeath(character)
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then return end
		trackConn(
			humanoid.Died:Connect(
				function() U.deathCF = character.PrimaryPart and character.PrimaryPart.CFrame or nil end
			)
		)
	end
	if Player.Character then watchDeath(Player.Character) end
	trackConn(Player.CharacterAdded:Connect(function(character)
		if U.respawn and U.deathCF then
			task.wait(4)
			local newCharacter = Player.Character
			if U.respawn and newCharacter and newCharacter.PrimaryPart and U.deathCF then
				newCharacter:SetPrimaryPartCFrame(U.deathCF)
			end
		end
		watchDeath(character)
	end))
end

do
	local V = G.VLY
	local function getSupportedPlaneFromSeat(seat)
		local cur = seat
		while cur do
			if cur:IsA("Model") and G.PLANE[cur.Name] then return cur, cur.Name end
			cur = cur.Parent
		end
		return nil, nil
	end
	local function getPlaneAmmoCounts(planeModel, planeType)
		local bombs = planeModel:FindFirstChild("BombC") and planeModel.BombC.Value or 0
		local bullets = 0
		if planeType == "Large Bomber" then
			bullets = planeModel:FindFirstChild("BulletC1") and planeModel.BulletC1.Value or 0
		else
			bullets = planeModel:FindFirstChild("BulletC") and planeModel.BulletC.Value or 0
		end
		local fuel = planeModel:FindFirstChild("Fuel") and planeModel.Fuel.Value or 0
		local hp = planeModel:FindFirstChild("HP") and planeModel.HP.Value or 0
		return bombs, bullets, fuel, hp
	end
	local TEAM_BASE = { Japan = Vector3.new(29, 59, -8133), USA = Vector3.new(11, 92, 8137) }
	local function stopVFly()
		if V.conn then
			V.conn:Disconnect()
			V.conn = nil
		end
		if V.bv then
			V.bv:Destroy()
			V.bv = nil
		end
		if V.bg then
			V.bg:Destroy()
			V.bg = nil
		end
		V.part = nil
	end
	local function startVFly(seat)
		stopVFly()
		if not V.on then return end
		local model = getSupportedPlaneFromSeat(seat)
		if not model then return end
		local targetPart = model.PrimaryPart or seat
		if not targetPart or not targetPart:IsA("BasePart") then return end
		V.part = targetPart
		pcall(function() targetPart:SetNetworkOwner(Player) end)
		V.bv = Instance.new("BodyVelocity")
		V.bv.MaxForce = Vector3.new(1, 1, 1) * 1000000
		V.bv.Velocity = Vector3.zero
		V.bv.Parent = targetPart
		V.bg = Instance.new("BodyGyro")
		V.bg.MaxTorque = Vector3.new(1, 1, 1) * 1000000
		V.bg.P = 10000
		V.bg.D = 500
		V.bg.CFrame = Workspace.CurrentCamera.CFrame
		V.bg.Parent = targetPart
		V.conn = trackConn(RunService.Heartbeat:Connect(function()
			if not V.on then
				stopVFly()
				return
			end
			if not V.part or not V.part.Parent then
				stopVFly()
				return
			end
			V.bg.CFrame = Workspace.CurrentCamera.CFrame
			local moveVector = Vector3.zero

			if V.joyVec.Magnitude > 0.05 then
				moveVector = V.joyVec
			else
				if UserInputService:IsKeyDown(Enum.KeyCode.W) then
					moveVector = moveVector + Workspace.CurrentCamera.CFrame.LookVector
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.S) then
					moveVector = moveVector - Workspace.CurrentCamera.CFrame.LookVector
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then
					moveVector = moveVector - Workspace.CurrentCamera.CFrame.RightVector
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then
					moveVector = moveVector + Workspace.CurrentCamera.CFrame.RightVector
				end
			end
			local yComponent = moveVector.Y
			if V.joyY ~= 0 then yComponent = V.joyY end
			if moveVector.Magnitude > 0 then
				V.bv.Velocity = Vector3.new(moveVector.X, yComponent, moveVector.Z).Unit * V.speed
			else
				V.bv.Velocity = Vector3.zero
			end
		end))
	end

	local joy = { gui = nil, base = nil, knob = nil, upBtn = nil, downBtn = nil, dragging = false, active = false }

	local function joySetKnob(offsetX, offsetY)
		if not (joy.knob and joy.base) then return end
		local maxR = 42
		local len = math.sqrt(offsetX * offsetX + offsetY * offsetY)
		if len > maxR then
			offsetX, offsetY = offsetX / len * maxR, offsetY / len * maxR
		end
		joy.knob.Position = UDim2.new(0.5, offsetX, 0.5, offsetY)
		V.joyVec = Vector3.new(offsetX / maxR, 0, offsetY / maxR)
	end
	local function joyReset()
		if not joy.active then return end
		joy.dragging = false
		V.joyVec = Vector3.zero
		if joy.knob then joy.knob.Position = UDim2.new(0.5, 0, 0.5, 0) end
	end
	local function joyDestroy()
		joy.active = false
		joy.dragging = false
		V.joyVec = Vector3.zero
		V.joyY = 0
		if joy.gui then pcall(function() joy.gui:Destroy() end) end
		joy.gui, joy.base, joy.knob, joy.upBtn, joy.downBtn = nil, nil, nil, nil, nil
	end
	G.VLY_JOY = { destroy = joyDestroy }

	local function joyCreate()
		if joy.active then return end
		local sg = Instance.new("ScreenGui")
		sg.Name = "OTASE_FlightStick"
		sg.ResetOnSpawn = false
		sg.IgnoreGuiInset = true
		sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local parent = (gethui and gethui()) or game:GetService("CoreGui")
		pcall(function() sg.Parent = parent end)
		if not sg.Parent then sg.Parent = Player:WaitForChild("PlayerGui") end
		local base = Instance.new("Frame")
		base.Name = "Stick"
		base.Size = UDim2.new(0, 120, 0, 120)
		base.Position = UDim2.new(0, 20, 1, -148)
		base.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		base.BackgroundTransparency = 0.25
		base.BorderSizePixel = 0
		base.Active = true
		base.Parent = sg
		local bc = Instance.new("UICorner")
		bc.CornerRadius = UDim.new(1, 0)
		bc.Parent = base
		local bs = Instance.new("UIStroke")
		bs.Color = Color3.fromRGB(82, 82, 82)
		bs.Thickness = 1
		bs.Transparency = 0.2
		bs.Parent = base
		local knob = Instance.new("Frame")
		knob.Name = "Knob"
		knob.Size = UDim2.new(0, 46, 0, 46)
		knob.AnchorPoint = Vector2.new(0.5, 0.5)
		knob.Position = UDim2.new(0.5, 0, 0.5, 0)
		knob.BackgroundColor3 = Color3.fromRGB(228, 228, 228)
		knob.BorderSizePixel = 0
		knob.Parent = base
		local kc = Instance.new("UICorner")
		kc.CornerRadius = UDim.new(1, 0)
		kc.Parent = knob

		local upBtn = Instance.new("TextButton")
		upBtn.Name = "Ascend"
		upBtn.Size = UDim2.new(0, 54, 0, 54)
		upBtn.Position = UDim2.new(0, 152, 1, -120)
		upBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		upBtn.BackgroundTransparency = 0.25
		upBtn.BorderSizePixel = 0
		upBtn.AutoButtonColor = false
		upBtn.Text = "+"
		upBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
		upBtn.TextSize = 22
		upBtn.Font = Enum.Font.GothamBold
		upBtn.Parent = sg
		local uc = Instance.new("UICorner")
		uc.CornerRadius = UDim.new(0, 14)
		uc.Parent = upBtn
		local us = Instance.new("UIStroke")
		us.Color = Color3.fromRGB(82, 82, 82)
		us.Thickness = 1
		us.Transparency = 0.2
		us.Parent = upBtn
		local downBtn = Instance.new("TextButton")
		downBtn.Name = "Descend"
		downBtn.Size = UDim2.new(0, 54, 0, 54)
		downBtn.Position = UDim2.new(0, 152, 1, -58)
		downBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		downBtn.BackgroundTransparency = 0.25
		downBtn.BorderSizePixel = 0
		downBtn.AutoButtonColor = false
		downBtn.Text = "−"
		downBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
		downBtn.TextSize = 22
		downBtn.Font = Enum.Font.GothamBold
		downBtn.Parent = sg
		local dc = Instance.new("UICorner")
		dc.CornerRadius = UDim.new(0, 14)
		dc.Parent = downBtn
		local ds = Instance.new("UIStroke")
		ds.Color = Color3.fromRGB(82, 82, 82)
		ds.Thickness = 1
		ds.Transparency = 0.2
		ds.Parent = downBtn
		joy.gui, joy.base, joy.knob, joy.upBtn, joy.downBtn = sg, base, knob, upBtn, downBtn
		joy.active = true
		trackConn(base.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				joy.dragging = true
			end
		end))
		trackConn(base.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				joyReset()
			end
		end))
		trackConn(upBtn.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				V.joyY = 1
			end
		end))
		trackConn(upBtn.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				V.joyY = 0
			end
		end))
		trackConn(downBtn.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				V.joyY = -1
			end
		end))
		trackConn(downBtn.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				V.joyY = 0
			end
		end))
		trackConn(UserInputService.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.Touch
				or input.UserInputType == Enum.UserInputType.MouseButton1
			then
				V.joyY = 0
				joyReset()
			end
		end))
	end
	local function joyUpdate(input)
		if not (joy.active and joy.dragging and joy.base) then return end
		if
			input.UserInputType ~= Enum.UserInputType.Touch
			and input.UserInputType ~= Enum.UserInputType.MouseMovement
		then
			return
		end
		local pos = input.Position
		if typeof(pos) ~= "Vector3" then return end
		local ap = joy.base.AbsolutePosition
		local as = joy.base.AbsoluteSize
		local cx, cy = ap.X + as.X / 2, ap.Y + as.Y / 2
		joySetKnob(pos.X - cx, pos.Y - cy)
	end

	if UserInputService.InputChanged then trackConn(UserInputService.InputChanged:Connect(joyUpdate)) end

	local function watchCharacter(character)
		local humanoid = character:WaitForChild("Humanoid", 5)
		if not humanoid then return end
		trackConn(humanoid.Seated:Connect(function(isSeated, seat)
			if not V.on then return end
			if isSeated and seat then
				startVFly(seat)
			else
				stopVFly()
			end
		end))
		if V.on and humanoid.SeatPart then
			local model = getSupportedPlaneFromSeat(humanoid.SeatPart)
			if model then startVFly(humanoid.SeatPart) end
		end
	end
	if Player.Character then trackThread(task.spawn(function() watchCharacter(Player.Character) end)) end
	trackConn(Player.CharacterAdded:Connect(function(character)
		stopVFly()
		trackThread(task.spawn(function() watchCharacter(character) end))
	end))
	trackThread(task.spawn(function()
		while true do
			if V.reload then
				local character = Player.Character
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				local planeModel, planeType = nil, nil
				if humanoid and humanoid.SeatPart then
					planeModel, planeType = getSupportedPlaneFromSeat(humanoid.SeatPart)
				end
				if humanoid and planeModel then
					local bombs, bullets, fuel, hp = getPlaneAmmoCounts(planeModel, planeType)
					local needs = bombs <= 0 or bullets <= 0 or fuel <= 10 or hp < 100
					if needs then
						local teamName = G.getPlayerTeam()
						local base = TEAM_BASE[teamName]
						if base then
							local returnCFrame = humanoid.SeatPart
									and planeModel.PrimaryPart
									and planeModel.PrimaryPart.CFrame
								or character:GetPrimaryPartCFrame()
							local root = character:FindFirstChild("HumanoidRootPart")
							local carrier = humanoid.SeatPart:FindFirstAncestorOfClass("Model")
							if carrier and carrier.PrimaryPart then
								carrier:SetPrimaryPartCFrame(CFrame.new(base))
							elseif root then
								root.CFrame = CFrame.new(base)
							end
							local timeout = 0
							repeat
								task.wait(1)
								timeout = timeout + 1

								if not V.reload then break end
								if not planeModel.Parent then break end
								local b2, u2, f2, h2 = getPlaneAmmoCounts(planeModel, planeType)
								if b2 > 0 and u2 > 0 and f2 > 10 and h2 >= 100 then break end
							until timeout >= 30
							if returnCFrame then
								if carrier and carrier.Parent and carrier.PrimaryPart then
									carrier:SetPrimaryPartCFrame(returnCFrame)
								elseif root and root.Parent then
									root.CFrame = returnCFrame
								end
							end
						end
					end
				end
			end
			task.wait(1)
		end
	end))
	function V.start()
		V.on = true
		if IS_MOBILE then joyCreate() end
		if Player.Character then trackThread(task.spawn(function() watchCharacter(Player.Character) end)) end
	end
	function V.stop()
		V.on = false
		joyDestroy()
		stopVFly()
	end
end

do
	local function fireRifleAt(head, humanoid)
		if G.GameEvent then
			pcall(function() G.GameEvent:FireServer("shootRifle", "", { head }) end)
			pcall(function() G.GameEvent:FireServer("shootRifle", "hit", { humanoid }) end)
		end
	end
	local function clearPrevHighlight()
		if G.AIM.prev and G.AIM.prev.Character then
			local old = G.AIM.prev.Character:FindFirstChildOfClass("Highlight")
			if old then old:Destroy() end
		end
	end
	local function closestEnemy(maxDist, minAlt, requireAlive)
		local localRoot = G.getLocalRoot()
		if not localRoot then return nil end
		local closest, closestDist = nil, maxDist
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= Player and p.Team ~= Player.Team and p.Character then
				local root = p.Character:FindFirstChild("HumanoidRootPart")
				if root then
					local alive = true
					if requireAlive then
						local hum = p.Character:FindFirstChildOfClass("Humanoid")
						alive = hum ~= nil and hum.Health > 0
					end
					local altOk = (not minAlt) or root.Position.Y >= minAlt
					if alive and altOk then
						local d = (root.Position - localRoot.Position).Magnitude
						if d < closestDist then
							closestDist = d
							closest = p
						end
					end
				end
			end
		end
		return closest
	end
	trackThread(task.spawn(function()
		while true do
			if G.AIM.rifleAura and G.GameEvent then
				for _, p in ipairs(Players:GetPlayers()) do
					if p ~= Player and p.Team ~= Player.Team and p.Character then
						local head = p.Character:FindFirstChild("Head")
						local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
						if head and humanoid and humanoid.Health > 0 then fireRifleAt(head, humanoid) end
					end
				end
			end
			task.wait(0.3)
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if G.AIM.rpgAura and G.GameEvent then
				local localRoot = G.getLocalRoot()
				if localRoot then
					local closest = closestEnemy(math.huge, -5, false)
					if closest and closest.Character then
						local root = closest.Character:FindFirstChild("HumanoidRootPart")
						if root then fireRemote("fireRPG", { root.Position }) end
					end
				end
			end
			task.wait(0.5)
		end
	end))
	trackThread(task.spawn(function()
		while true do
			if G.AIM.loopKill and G.GameEvent then
				local closest = closestEnemy(1500, nil, true)
				if closest and closest.Character then
					local head = closest.Character:FindFirstChild("Head")
					local humanoid = closest.Character:FindFirstChildOfClass("Humanoid")
					if head and humanoid then fireRifleAt(head, humanoid) end
				end
			end
			task.wait(0.3)
		end
	end))

	function G.handleSilentAimClick()
		if not G.AIM.silent then return end
		local closest = closestEnemy(G.AIM.radius, nil, false)
		clearPrevHighlight()
		if closest and closest.Character then
			local hl = Instance.new("Highlight")
			hl.Adornee = closest.Character
			hl.FillColor = Color3.fromRGB(226, 226, 226)
			hl.FillTransparency = 0.65
			hl.OutlineColor = Color3.fromRGB(255, 255, 255)
			hl.OutlineTransparency = 0.2
			hl.Parent = closest.Character
			local head = closest.Character:FindFirstChild("Head")
			local humanoid = closest.Character:FindFirstChildOfClass("Humanoid")
			if head and humanoid and G.GameEvent then fireRifleAt(head, humanoid) end
		end
		G.AIM.prev = closest
	end
end

do
	local fireAimPos = function(p) fireRemote("aim", { p }) end
	local fireShoot = function(on) fireRemote("shoot", { [1] = on }) end
	local fireBomb = function(on) fireRemote("bomb", { [1] = on }) end
	local function changeGun(id)
		if G.TUR.gun == id then return end
		G.TUR.gun = id
		fireRemote("ChangeGun", { [1] = id })
	end
	local function closestEnemyPlayer(maxDistance, minAlt)
		local localRoot = G.getLocalRoot()
		if not localRoot then return nil end
		local closest, closestDist = nil, maxDistance
		for _, p in ipairs(Players:GetPlayers()) do
			if p.Team ~= Player.Team and p.Character then
				local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					local root = p.Character:FindFirstChild("HumanoidRootPart")
					if root then
						local distance = (root.Position - localRoot.Position).Magnitude
						local altitude = root.Position.Y
						if distance < closestDist and altitude >= minAlt then
							closest = p
							closestDist = distance
						end
					end
				end
			end
		end
		return closest
	end
	local function nearestEnemyShip(localPosition)
		local enemyTeam = G.getEnemyTeam()
		local best, bestPos, bestDist = nil, nil, math.huge
		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Model") and (G.DCS[child.Name] or G.BC[child.Name]) then
				local tv = child:FindFirstChild("Team")
				if tv and tostring(tv.Value) == enemyTeam then
					local hp = child:FindFirstChild("HP")
					if not hp or hp.Value > 0 then
						local primary = child.PrimaryPart or G.resolveMainPart(child)
						if primary then
							local d = (localPosition - primary.Position).Magnitude
							if d <= 1900 and d < bestDist then
								bestDist = d
								best = child
								bestPos = primary.Position
							end
						end
					end
				end
			end
		end
		return best, bestPos
	end
	local function nearestHarborOrIsland(localPosition)
		local enemyTeam = G.getEnemyTeam()
		local dockName = enemyTeam ~= "USA" and "JapanDock" or "USDock"
		local dock = Workspace:FindFirstChild(dockName)
		local best, bestPos, bestDist = nil, nil, math.huge
		if dock then
			local dockPos = dock:GetPivot().Position
			local d = (localPosition - dockPos).Magnitude
			if d <= 1600 then
				best = dock
				bestPos = dockPos
				bestDist = d
			end
		end
		for _, child in ipairs(Workspace:GetChildren()) do
			if child.Name == "Island" and child:IsA("Model") then
				local tv = child:FindFirstChild("Team")
				if tv and tostring(tv.Value) == enemyTeam then
					local d = (child:GetPivot().Position - localPosition).Magnitude
					if d <= 1600 and d < bestDist then
						bestDist = d
						best = child
						bestPos = child:GetPivot().Position
					end
				end
			end
		end
		return best, bestPos
	end
	local activeHeld = false
	G.TUR.fireLoop = trackThread(task.spawn(function()
		while true do
			local active = G.TUR.full or G.TUR.airShoot or G.TUR.airAim or G.TUR.ships or G.TUR.islands
			if active then
				activeHeld = true
				local localRoot = G.getLocalRoot()
				if localRoot then
					local localPosition = localRoot.Position
					local airPlayer = closestEnemyPlayer(2400, 20)
					local airPos = airPlayer and G.predictPlayerPosition(airPlayer, 500, 50) or nil
					local _surfTarget, surfPos = nearestEnemyShip(localPosition)
					local _harbTarget, harbPos = nearestHarborOrIsland(localPosition)
					local hasAir = airPos ~= nil and airPos.Y >= 20
					local hasSurf = surfPos ~= nil
					local chooseAir = false
					if G.TUR.full then
						if G.TUR.priority == "Ships First" then
							chooseAir = not hasSurf and hasAir
						elseif G.TUR.priority == "Closest" then
							local surfDist = hasSurf and (surfPos - localPosition).Magnitude or math.huge
							local airDist = hasAir and (airPos - localPosition).Magnitude or math.huge
							chooseAir = hasAir and (not hasSurf or surfDist <= airDist)
						else
							local surfDist = hasSurf and (surfPos - localPosition).Magnitude or math.huge
							local airDist = hasAir and (airPos - localPosition).Magnitude or math.huge
							chooseAir = hasAir and (not hasSurf or surfDist <= airDist + 180)
						end
					elseif G.TUR.airShoot or G.TUR.airAim then
						chooseAir = hasAir
					elseif G.TUR.ships then
						chooseAir = false
					end
					if chooseAir and hasAir then
						changeGun(1)

						G.aimSeatedTurret(airPos)
						fireAimPos(airPos)
						if G.TUR.full or G.TUR.airShoot then
							fireShoot(true)
							fireBomb(true)
						end
						G.TUR.engaged = G.TUR.engaged + 1
					elseif hasSurf and (G.TUR.full or G.TUR.ships) then
						changeGun(0)
						G.aimSeatedTurret(surfPos)
						fireAimPos(surfPos)
						fireShoot(false)
						fireBomb(false)
						G.TUR.engaged = G.TUR.engaged + 1
					elseif harbPos and (G.TUR.islands or G.TUR.full) then
						changeGun(0)
						G.aimSeatedTurret(harbPos)
						fireAimPos(harbPos)
						fireShoot(false)
						fireBomb(false)
						G.TUR.engaged = G.TUR.engaged + 1
					end
				end
			else
				if activeHeld then
					fireShoot(false)
					fireBomb(false)
					activeHeld = false
				end
			end
			task.wait(0.05)
		end
	end))
	G.TUR.stop = function()
		if activeHeld then
			fireShoot(false)
			fireBomb(false)
			activeHeld = false
		end
		G.TUR.gun = nil
	end
end

espHighlightFolder = Instance.new("Folder")
espHighlightFolder.Name = "OTASE_ESPHighlights"
espHighlightFolder.Parent = Workspace

local function getOrCreateDraw(key)
	if not G.ESP.draws[key] then
		G.ESP.draws[key] = {
			Box = Drawing.new("Square"),
			NameTag = Drawing.new("Text"),
			HealthText = Drawing.new("Text"),
			DistanceTag = Drawing.new("Text"),
			Tracer = Drawing.new("Line"),
		}
		local entry = G.ESP.draws[key]
		entry.Box.Thickness = 2
		entry.Box.Transparency = 1
		entry.Box.Filled = false
		entry.NameTag.Size = 20
		entry.NameTag.Center = true
		entry.NameTag.Outline = true
		entry.HealthText.Size = 18
		entry.HealthText.Center = true
		entry.HealthText.Outline = true
		entry.DistanceTag.Size = 18
		entry.DistanceTag.Center = true
		entry.DistanceTag.Outline = true
		entry.Tracer.Thickness = 2
		entry.Tracer.Transparency = 1
	end
	return G.ESP.draws[key]
end

trackConn(RunService.RenderStepped:Connect(function()
	if not G.ESP.players or not Drawing or not Drawing.new then return end
	local camera = Workspace.CurrentCamera
	if not camera then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Player then
			local character = p.Character
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if root then
				local entry = getOrCreateDraw(p)
				local sp, vis = camera:WorldToViewportPoint(root.Position)
				if vis and sp.Z > 0 then
					local distance = (camera.CFrame.Position - root.Position).Magnitude

					local isEnemy = p.Team ~= Player.Team
					local showAlly = (not G.ESP.teamOnly) or isEnemy
					if not showAlly then
						for _, d in pairs(entry) do
							d.Visible = false
						end
					else
						local color = isEnemy and Color3.fromRGB(236, 236, 236) or Color3.fromRGB(140, 140, 140)
						local white = Color3.fromRGB(255, 255, 255)
						local boxHalf = 0
						if G.ESP.boxes then
							entry.Box.Size = Vector2.new(2000 / sp.Z, 3000 / sp.Z)
							entry.Box.Position = Vector2.new(sp.X - entry.Box.Size.X / 2, sp.Y - entry.Box.Size.Y / 2)
							entry.Box.Color = color
							entry.Box.Visible = true
							boxHalf = entry.Box.Size.Y / 2
						else
							entry.Box.Visible = false
						end
						if G.ESP.names then
							entry.NameTag.Text = (isEnemy and "" or "[ally] ") .. p.Name
							entry.NameTag.Position = Vector2.new(sp.X, sp.Y - boxHalf - 20)
							entry.NameTag.Color = isEnemy and white or color
							entry.NameTag.Visible = true
						else
							entry.NameTag.Visible = false
						end
						if G.ESP.health and character:FindFirstChildOfClass("Humanoid") then
							entry.HealthText.Text = "HP: "
								.. math.floor(character:FindFirstChildOfClass("Humanoid").Health)
							entry.HealthText.Position = Vector2.new(sp.X, sp.Y - boxHalf - 35)
							entry.HealthText.Color = Color3.fromRGB(203, 203, 203)
							entry.HealthText.Visible = true
						else
							entry.HealthText.Visible = false
						end
						if G.ESP.dist then
							entry.DistanceTag.Text = math.floor(distance) .. " studs"
							entry.DistanceTag.Position = Vector2.new(sp.X, sp.Y + boxHalf + 5)
							entry.DistanceTag.Color = white
							entry.DistanceTag.Visible = true
						else
							entry.DistanceTag.Visible = false
						end
						if G.ESP.tracers then
							entry.Tracer.From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
							entry.Tracer.To = Vector2.new(sp.X, sp.Y)
							entry.Tracer.Color = color
							entry.Tracer.Visible = true
						else
							entry.Tracer.Visible = false
						end
					end
				else
					for _, d in pairs(entry) do
						d.Visible = false
					end
				end
			else
				if G.ESP.draws[p] then
					for _, d in pairs(G.ESP.draws[p]) do
						d.Visible = false
					end
				end
			end
		end
	end
end))

trackThread(task.spawn(function()
	while true do
		if G.ESP.vehicles then
			local seen = {}
			for _, child in ipairs(Workspace:GetChildren()) do
				local isPlane = G.PLANE[child.Name]
				local isShip = G.DCS[child.Name] or G.BC[child.Name]
				local isSub = child.Name == "Submarine"
				local wanted = (isPlane and G.ESP.vPlanes)
					or ((isShip and not isSub) and G.ESP.vShips)
					or (isSub and G.ESP.vSubs)
				local tv = child:FindFirstChild("Team")
				local enemy = tv and tostring(tv.Value) ~= G.getPlayerTeam()
				if wanted and enemy and child:IsA("Model") then
					seen[child] = true
					if not G.ESP.highs[child] then
						local hl = Instance.new("Highlight")
						hl.Adornee = child
						hl.FillColor = isPlane and Color3.fromRGB(226, 226, 226) or Color3.fromRGB(186, 186, 186)
						hl.FillTransparency = 0.65
						hl.OutlineColor = Color3.fromRGB(255, 255, 255)
						hl.OutlineTransparency = 0.2
						hl.Parent = espHighlightFolder
						G.ESP.highs[child] = hl
					end
				end
			end
			for model, hl in pairs(G.ESP.highs) do
				if not seen[model] or not model.Parent then
					pcall(function() hl:Destroy() end)
					G.ESP.highs[model] = nil
				end
			end
		else
			for model, hl in pairs(G.ESP.highs) do
				pcall(function() hl:Destroy() end)
				G.ESP.highs[model] = nil
			end
		end
		task.wait(0.5)
	end
end))

trackConn(Players.PlayerRemoving:Connect(function(p)
	if G.ESP.draws[p] then
		for _, d in pairs(G.ESP.draws[p]) do
			pcall(function() d:Remove() end)
		end
		G.ESP.draws[p] = nil
	end
end))

local ConfigManager = Library:ConfigManager({ RootDirectory = "OTASE", Config = "Configs", AutoLoad = true })
Window:Update({
	Username = Player.DisplayName,
	ExpireDate = "Lifetime",
	WindowName = "OTASE",
	UserProfile = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=150&h=150", Player.UserId),
})

local Watermark
pcall(function() Watermark = Window:Watermark() end)

do
	pcall(function()
		local cam = Workspace.CurrentCamera
		if cam then
			for _, c in ipairs(cam:GetChildren()) do
				if c:IsA("BasePart") and c.Reflectance >= 0.9 and c.Size.Magnitude <= 0.02 and c.Transparency < 1 then
					c.Transparency = 1
				end
			end
		end
		for _, e in ipairs(game:GetService("Lighting"):GetChildren()) do
			if e:IsA("DepthOfFieldEffect") or e:IsA("BlurEffect") then e.Enabled = false end
		end
	end)
end

task.spawn(function()
	pcall(function()
		for _, d in ipairs(Window.Root:GetChildren()) do
			if
				d:IsA("Frame")
				and d.AnchorPoint
				and d.AnchorPoint.X == 1
				and d.AnchorPoint.Y == 0
				and d.Position
				and d.Position.X
				and d.Position.X.Scale == 1
				and d.Position.X.Offset == -10
				and d.Position.Y
				and d.Position.Y.Scale == 0
				and d.Position.Y.Offset == 10
				and d:FindFirstChildWhichIsA("UIListLayout", true)
			then
				d.Position = UDim2.new(1, -10, 0, 43)
				break
			end
		end
	end)
end)
local wmStub = { SetText = function() end }
local _wmUser, wmFps, wmPing, wmMod, wmTime = wmStub, wmStub, wmStub, wmStub, wmStub
if Watermark then
	pcall(function()
		_wmUser = Watermark:AddText({ Icon = "lucide-user", Text = Player.Name })
		wmFps = Watermark:AddText({ Icon = "lucide-activity", Text = "0 fps" })
		wmPing = Watermark:AddText({ Icon = "lucide-wifi", Text = "0 ms" })
		wmMod = Watermark:AddText({ Icon = "lucide-box", Text = "idle" })
		wmTime = Watermark:AddText({ Icon = "lucide-clock", Text = "00:00:00" })
	end)
end

local TARGET_CLASS_OPTIONS =
	{ "None", "All", "Planes", "DCS", "BattleshipsCarriers", "AllEnemyHealParts", "Dock", "Islands", "Aim" }

local function buildTargetSection(tab, pos, opts)
	opts = opts or {}
	local section = tab:DrawSection({ Name = opts.name or "Target", Position = pos })
	local classDrop = section:AddDropdown({
		Name = "Target Class",
		Default = G.selTarget.type,
		Values = TARGET_CLASS_OPTIONS,
		Multi = false,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_Class") or nil,
		Callback = function(v)
			if G.tSync then return end
			G.selTarget.type = v
			if v ~= "Vehicle" then
				G.selTarget.model = nil
				G.selTarget.mainPart = nil
				G.selTarget.name = nil
				G.selTarget.island = nil
			end
			G.broadcastTarget()
		end,
	})
	local vehicleDrop = section:AddDropdown({
		Name = "Vehicle Target",
		Default = nil,
		Values = {},
		Multi = false,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_Vehicle") or nil,
		Callback = function(label)
			if G.tSync then return end
			local rec = G.VEHICLE_LABELS[label]
			if rec then
				G.selTarget.type = "Vehicle"
				G.selTarget.model = rec.model
				G.selTarget.mainPart = rec.mainPart
				G.selTarget.name = rec.name
				G.selTarget.island = rec.island
				if G.linkSpectate then G.startSpectate(rec) end
				G.broadcastTarget()
			end
		end,
	})
	local spectateDrop = section:AddDropdown({
		Name = "Spectate",
		Default = "None",
		Values = { "None" },
		Multi = false,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_Spec") or nil,
		Callback = function(label)
			if G.tSync then return end
			if label == "None" then
				G.stopSpectate()
			else
				local vRec = G.VEHICLE_LABELS[label]
				local pRec = G.PLAYER_LABELS[label]
				if vRec then
					G.startSpectate(vRec)
					if G.linkSpectate then
						G.selTarget.type = "Vehicle"
						G.selTarget.model = vRec.model
						G.selTarget.mainPart = vRec.mainPart
						G.selTarget.name = vRec.name
						G.selTarget.island = vRec.island
					end
				elseif pRec then
					local character = pRec.player.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					if root then
						G.startSpectate({ model = character, mainPart = root, name = pRec.player.Name, island = nil })
						if G.linkSpectate then
							G.selTarget.type = "Aim"
							G.selTarget.model = character
							G.selTarget.mainPart = root
							G.selTarget.name = pRec.player.Name
							G.selTarget.island = nil
						end
					end
				end
			end
			G.broadcastTarget()
		end,
	})
	section:AddButton({
		Name = "Set Aim At Cursor",
		BackgroundColor3 = BTN_BG,
		TextColor3 = BTN_TX,
		Callback = function() G.setAimTarget() end,
	})
	local ownTeamToggle = section:AddToggle({
		Name = "Include Own Team",
		Default = G.targetOwnTeam,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_OwnTeam") or nil,
		Callback = function(v)
			if G.tSync then return end
			G.targetOwnTeam = v
			G.broadcastTarget()
		end,
	})
	local linkToggle = section:AddToggle({
		Name = "Link Spectate To Target",
		Default = G.linkSpectate,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_LinkSpec") or nil,
		Callback = function(v)
			if G.tSync then return end
			G.linkSpectate = v
			G.broadcastTarget()
		end,
	})
	local islandDrop = section:AddDropdown({
		Name = "Island Filter",
		Default = {},
		Values = {},
		Multi = true,
		Flag = opts.flagPrefix and (opts.flagPrefix .. "_Islands") or nil,
		Callback = function(vals)
			if G.tSync then return end
			G.selIslands = {}
			if type(vals) == "table" then
				for k, vv in pairs(vals) do
					local code = nil
					if vv == true then
						code = tostring(k):gsub("Island ", "")
					elseif type(vv) == "string" then
						code = vv:gsub("Island ", "")
					end
					if code then table.insert(G.selIslands, code) end
				end
			end
			G.broadcastTarget()
		end,
	})
	local countLabel = section:AddLabel({ Text = rtKey("scan", "…"), TextSize = 12 })
	local function sync()
		G.tSync = true
		pcall(function() classDrop:SetValue(G.selTarget.type) end)
		pcall(function() ownTeamToggle:SetValue(G.targetOwnTeam) end)
		pcall(function() linkToggle:SetValue(G.linkSpectate) end)
		pcall(function()
			local islands = G.getIslands()
			local islandLabels = {}
			for _, island in ipairs(islands) do
				table.insert(islandLabels, "Island " .. tostring(island.code))
			end
			islandDrop:SetValues(islandLabels)
			local sel = {}
			for _, code in ipairs(G.selIslands) do
				table.insert(sel, "Island " .. tostring(code))
			end
			islandDrop:SetValue(sel)
		end)
		G.tSync = false
	end
	local registry = {
		section = section,
		sync = sync,
		vehicleDrop = vehicleDrop,
		spectateDrop = spectateDrop,
		countLabel = countLabel,
	}
	table.insert(G.targetSections, registry)
	return registry
end

task.wait()
Window:DrawCategory({ Name = "Combat" })

local RpgTab = Window:DrawTab({ Name = "RPG", Icon = "lucide-rocket", Type = TAB_TYPE })
local RpgLeft = RpgTab:DrawSection({ Name = "Operation", Position = "left" })
local RpgRight = RpgTab:DrawSection({ Name = "Overview", Position = "right" })
G.moduleToggles.rpg = RpgLeft:AddToggle({
	Name = "RPG Assault",
	Default = false,
	Flag = "Module_RPG",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("rpg", true)
			moduleStart("rpg")
		else
			G.setActive("rpg", false)
			moduleStop("rpg")
		end
	end,
})
RpgLeft:AddSlider({
	Name = "Float Height",
	Min = 20,
	Max = 200,
	Default = 40,
	Round = 0,
	Flag = "RPG_Height",
	Callback = function(v) G.RPGSTATE.height = v end,
})
RpgLeft:AddSlider({
	Name = "Fire Interval",
	Min = 0.01,
	Max = 0.5,
	Default = 0.03,
	Round = 2,
	Flag = "RPG_Rate",
	Callback = function(v) G.RPGSTATE.rate = v end,
})
RpgLeft:AddSlider({
	Name = "Rockets Per Salvo",
	Min = 1,
	Max = 25,
	Default = 10,
	Round = 0,
	Flag = "RPG_Batch",
	Callback = function(v) G.RPGSTATE.batch = v end,
})
G.statusRpg = RpgLeft:AddLabel({ Text = rtKey("state", "idle", false), TextSize = 12 })
RpgRight:AddParagraph({
	Title = "RPG Assault",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Hovers out of reach and salvo-fires",
		"homing rockets at the enemy dock.",
	},
})
buildTargetSection(RpgTab, "right", { name = "Target", flagPrefix = "RPG_TGT" })

task.wait()
local FlingTab = Window:DrawTab({ Name = "Fling", Icon = "lucide-tornado", Type = TAB_TYPE })
local FlingLeft = FlingTab:DrawSection({ Name = "Operation", Position = "left" })
local FlingRight = FlingTab:DrawSection({ Name = "Players", Position = "right" })
G.moduleToggles.fling = FlingLeft:AddToggle({
	Name = "Enable Fling",
	Default = false,
	Flag = "Module_Fling",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("fling", true)
			moduleStart("fling")
		else
			G.setActive("fling", false)
			moduleStop("fling")
		end
	end,
})
G.ringToggle = FlingLeft:AddToggle({
	Name = "Debris Ring",
	Default = false,
	Flag = "Fling_Ring",
	Callback = function(v)
		if G.moduleSync then return end
		G.FLGSTATE.ring = v
		if not v then
			trackThread(task.spawn(function()
				for _, obj in ipairs(Workspace:GetDescendants()) do
					if obj:IsA("BasePart") and not obj.Anchored and not obj:IsA("Terrain") then
						local chr = Player.Character
						if not chr or not obj:IsDescendantOf(chr) then pcall(function() obj.CanCollide = true end) end
					end
				end
			end))
		end
	end,
})
FlingLeft:AddToggle({
	Name = "Lock Ring During Fling",
	Default = true,
	Flag = "Fling_RingLock",
	Callback = function(v) G.FLGSTATE.ringLock = v end,
})
FlingLeft:AddSlider({
	Name = "Burst Duration",
	Min = 0.7,
	Max = 4,
	Default = 2.35,
	Round = 2,
	Flag = "FLG_Burst",
	Callback = function(v) G.FLGSTATE.burst = v end,
})
G.statusFling = FlingLeft:AddLabel({ Text = rtKey("state", "idle", false), TextSize = 12 })
local FlingPlayersDrop = FlingRight:AddDropdown({
	Name = "Fling Targets",
	Default = {},
	Values = {},
	Multi = true,
	Flag = "Fling_Players",
	Callback = function(vals)
		G.FLGSTATE.targets = {}
		if type(vals) == "table" then
			for k, vv in pairs(vals) do
				local name = nil
				if vv == true then
					name = tostring(k)
				elseif type(vv) == "string" then
					name = vv
				end
				if name then
					local p = Players:FindFirstChild(name)
					if p then G.FLGSTATE.targets[name] = p end
				end
			end
		end
	end,
})
local function refreshFlingPlayers()
	local options = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Player then table.insert(options, p.Name) end
	end
	table.sort(options)
	FlingPlayersDrop:SetValues(options)
end
refreshFlingPlayers()
trackConn(Players.PlayerAdded:Connect(refreshFlingPlayers))
trackConn(Players.PlayerRemoving:Connect(function(p)
	G.FLGSTATE.targets[p.Name] = nil
	refreshFlingPlayers()
end))
FlingRight:AddParagraph({
	Title = "Fling",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Flings the players and vehicles you",
		"pick. Your position is restored after",
		"every burst.",
	},
})
buildTargetSection(FlingTab, "left", { name = "Targets", flagPrefix = "FLG_TGT" })

task.wait()
local BombTab = Window:DrawTab({ Name = "Bombrain", Icon = "lucide-bomb", Type = TAB_TYPE })
local BombLeft = BombTab:DrawSection({ Name = "Operation", Position = "left" })
local BombRight = BombTab:DrawSection({ Name = "Ballistics", Position = "right" })
G.moduleToggles.bombrain = BombLeft:AddToggle({
	Name = "Enable Bombrain",
	Default = false,
	Flag = "Module_Bombrain",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("bombrain", true)
			moduleStart("bombrain")
		else
			G.setActive("bombrain", false)
			moduleStop("bombrain")
		end
	end,
})
G.autoFreezeToggle = BombLeft:AddToggle({
	Name = "Auto Spawn + Freeze",
	Default = false,
	Flag = "Bomb_Freeze",
	Callback = function()
		if G.moduleSync then return end
		G.BMB.autoFreeze()
	end,
})
G.BMBSTATE.freezeLabelFn = function()
	if G.autoFreezeToggle then
		G.autoFreezeToggle:SetText(G.BMBSTATE.freeze and "Release Freeze" or "Auto Spawn + Freeze")
	end
end
BombLeft:AddToggle({
	Name = "Arc Trajectory",
	Default = false,
	Flag = "Bomb_Arc",
	Callback = function(v) G.BMBSTATE.arc = v end,
})
BombLeft:AddToggle({
	Name = "Spread Across Targets",
	Default = true,
	Flag = "Bomb_Group",
	Callback = function(v) G.BMBSTATE.group = v end,
})
BombLeft:AddSlider({
	Name = "Bomb Speed",
	Min = 500,
	Max = 8000,
	Default = 4600,
	Round = 0,
	Flag = "Bomb_Speed",
	Callback = function(v) G.BMBSTATE.speed = v end,
})
BombLeft:AddSlider({
	Name = "Fire Interval",
	Min = 0.1,
	Max = 2,
	Default = 0.6,
	Round = 2,
	Flag = "Bomb_Interval",
	Callback = function(v) G.BMBSTATE.interval = v end,
})
G.statusBomb = BombLeft:AddLabel({ Text = rtKey("state", "idle", false), TextSize = 12 })
BombRight:AddSlider({
	Name = "Arc Height",
	Min = 50,
	Max = 600,
	Default = 250,
	Round = 0,
	Flag = "BMB_ArcHeight",
	Callback = function(v) G.BMBSTATE.arcH = v end,
})
BombRight:AddParagraph({
	Title = "Bombrain",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Steers every bomb you drop onto the",
		"selected targets.",
	},
})
buildTargetSection(BombTab, "right", { name = "Targets", flagPrefix = "BMB_TGT" })

task.wait()
local DefTab = Window:DrawTab({ Name = "Defense", Icon = "lucide-shield", Type = TAB_TYPE })
local DefLeft = DefTab:DrawSection({ Name = "Operation", Position = "left" })
local DefRight = DefTab:DrawSection({ Name = "Parameters", Position = "right" })
G.moduleToggles.defense = DefLeft:AddToggle({
	Name = "Enable Defense",
	Default = false,
	Flag = "Module_Defense",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("defense", true)
			moduleStart("defense")
		else
			G.setActive("defense", false)
			moduleStop("defense")
		end
	end,
})
DefLeft:AddToggle({
	Name = "Sky Lock",
	Default = true,
	Flag = "Def_Sky",
	Callback = function(v) G.DEFSTATE.sky = v end,
})
DefLeft:AddToggle({
	Name = "Harbor Teleport",
	Default = true,
	Flag = "Def_Harbour",
	Callback = function(v)
		G.DEFSTATE.harbour = v
		if v and G.DEFSTATE.master then G.DEF.setMaster(true) end
	end,
})
DefLeft:AddToggle({
	Name = "Glide / Float",
	Default = true,
	Flag = "Def_Glide",
	Callback = function(v) G.DEFSTATE.glide = v end,
})
DefLeft:AddToggle({
	Name = "Block Rockets",
	Default = true,
	Flag = "Def_Block",
	Callback = function(v)
		G.DEFSTATE.block = v
		if not v then
			G.DEFSTATE.remoteLast = {}
			G.DEFSTATE.touchLast = {}
		end
	end,
})
DefLeft:AddKeybind({
	Name = "Defense Hotkey",
	Default = Enum.KeyCode.V,
	Callback = function(v) G.DEFSTATE.hotkey = normKey(v) end,
})
G.statusDef = DefLeft:AddLabel({ Text = rtKey("master", "off", false), TextSize = 12 })
DefRight:AddSlider({
	Name = "Sky Lock Altitude",
	Min = 500,
	Max = 20000,
	Default = 10000,
	Round = 0,
	Flag = "DEF_SkyHeight",
	Callback = function(v) G.DEFSTATE.skyHeight = v end,
})
DefRight:AddSlider({
	Name = "Glide Speed",
	Min = 20,
	Max = 200,
	Default = 85,
	Round = 0,
	Flag = "DEF_FlySpeed",
	Callback = function(v) G.DEFSTATE.flySpeed = v end,
})
DefRight:AddParagraph({
	Title = "Defense",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Holds you high in the sky and blocks",
		"incoming rockets.",
	},
})
buildTargetSection(DefTab, "right", { name = "RPG Source", flagPrefix = "DEF_TGT" })

task.wait()
Window:DrawCategory({ Name = "Arsenal" })

task.wait()
local AimTab = Window:DrawTab({ Name = "Aimbot", Icon = "lucide-crosshair", Type = TAB_TYPE })
local AimLeft = AimTab:DrawSection({ Name = "Silent Aim", Position = "left" })
local AimRight = AimTab:DrawSection({ Name = "Auras", Position = "right" })
AimLeft:AddToggle({
	Name = "Silent Aim",
	Default = false,
	Flag = "AIM_Silent",
	Callback = function(v)
		G.AIM.silent = v
		if not v then
			if G.AIM.prev and G.AIM.prev.Character then
				local old = G.AIM.prev.Character:FindFirstChildOfClass("Highlight")
				if old then old:Destroy() end
			end
			G.AIM.prev = nil
		end
	end,
})
AimLeft:AddSlider({
	Name = "Silent Aim Radius",
	Min = 20,
	Max = 400,
	Default = 130,
	Round = 0,
	Flag = "AIM_Radius",
	Callback = function(v) G.AIM.radius = v end,
})
AimRight:AddToggle({
	Name = "Rifle Kill Aura",
	Default = false,
	Flag = "AIM_RifleAura",
	Callback = function(v) G.AIM.rifleAura = v end,
})
AimRight:AddToggle({
	Name = "RPG Kill Aura",
	Default = false,
	Flag = "AIM_RpgAura",
	Callback = function(v) G.AIM.rpgAura = v end,
})
AimRight:AddToggle({
	Name = "Loop Kill Target",
	Default = false,
	Flag = "AIM_LoopKill",
	Callback = function(v) G.AIM.loopKill = v end,
})
local AimKill = AimTab:DrawSection({ Name = "Kill Enemy Team", Position = "left" })
G.moduleToggles.aak = AimKill:AddToggle({
	Name = "Kill Enemy Team",
	Default = false,
	Flag = "Module_KillTeam",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("aak", true)
			moduleStart("aak")
		else
			G.setActive("aak", false)
			moduleStop("aak")
		end
	end,
})
G.statusAak = AimKill:AddLabel({ Text = rtKey("state", "idle", false), TextSize = 12 })
AimKill:AddParagraph({
	Title = "Kill Enemy Team",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Takes the nearest AA turret and",
		"removes enemy players automatically.",
	},
})
buildTargetSection(AimTab, "right", { name = "Targets", flagPrefix = "AIM_TGT" })

task.wait()
local TurTab = Window:DrawTab({ Name = "Turret", Icon = "lucide-target", Type = TAB_TYPE })
local TurLeft = TurTab:DrawSection({ Name = "Auto Defense", Position = "left" })
local TurRight = TurTab:DrawSection({ Name = "Priority", Position = "right" })
TurLeft:AddDropdown({
	Name = "Target Priority",
	Default = "Closest",
	Values = { "Closest", "Planes First", "Ships First" },
	Multi = false,
	Flag = "TUR_Priority",
	Callback = function(v) G.TUR.priority = v end,
})
G.turToggles = {
	full = TurLeft:AddToggle({
		Name = "Full Auto Defense",
		Default = false,
		Flag = "TUR_Full",
		Callback = function(v) G.TUR.full = v end,
	}),
	airShoot = TurLeft:AddToggle({
		Name = "Auto Aim + Shoot Planes",
		Default = false,
		Flag = "TUR_AirShoot",
		Callback = function(v) G.TUR.airShoot = v end,
	}),
	airAim = TurLeft:AddToggle({
		Name = "Auto Aim Planes",
		Default = false,
		Flag = "TUR_AirAim",
		Callback = function(v) G.TUR.airAim = v end,
	}),
	ships = TurLeft:AddToggle({
		Name = "Auto Shoot Ships",
		Default = false,
		Flag = "TUR_Ships",
		Callback = function(v) G.TUR.ships = v end,
	}),
	islands = TurLeft:AddToggle({
		Name = "Auto Shoot Land Targets",
		Default = false,
		Flag = "TUR_Islands",
		Callback = function(v) G.TUR.islands = v end,
	}),
}
G.statusTur = TurLeft:AddLabel({ Text = rtKey("engaged", "0", false), TextSize = 12 })
TurRight:AddParagraph({
	Title = "Turret",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Auto aims and fires the seat you are",
		"sitting in. Works on planes, ships and",
		"land targets.",
	},
})
buildTargetSection(TurTab, "right", { name = "Targets", flagPrefix = "TUR_TGT" })

task.wait()
Window:DrawCategory({ Name = "Air" })

task.wait()
local PlaneTab = Window:DrawTab({ Name = "Plane", Icon = "lucide-plane", Type = TAB_TYPE })
local PlaneLeft = PlaneTab:DrawSection({ Name = "Flight", Position = "left" })
local PlaneRight = PlaneTab:DrawSection({ Name = "Ammunition", Position = "right" })
PlaneLeft:AddToggle({
	Name = "Fly Plane",
	Default = false,
	Flag = "VLY_On",
	Callback = function(v)
		if v then
			G.VLY.start()
		else
			G.VLY.stop()
		end
	end,
})
PlaneLeft:AddSlider({
	Name = "Fly Speed",
	Min = 25,
	Max = 500,
	Default = 150,
	Round = 0,
	Flag = "VLY_Speed",
	Callback = function(v) G.VLY.speed = v end,
})
PlaneLeft:AddToggle({
	Name = "Auto Reload",
	Default = false,
	Flag = "VLY_Reload",
	Callback = function(v) G.VLY.reload = v end,
})
G.statusVly = PlaneLeft:AddLabel({ Text = rtKey("flight", "off", false), TextSize = 12 })
PlaneRight:AddParagraph({
	Title = "Ordnance",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Bombs, bullets, fuel and hull for the",
		"plane you are in. Auto Reload",
		"resupplies when they run dry.",
	},
})
G.vlyAmmo = {
	bombs = PlaneRight:AddLabel({ Text = rtKey("bombs", "0", false), TextSize = 12 }),
	bullets = PlaneRight:AddLabel({ Text = rtKey("bullets", "0", false), TextSize = 12 }),
	fuel = PlaneRight:AddLabel({ Text = rtKey("fuel", "0", false), TextSize = 12 }),
	hp = PlaneRight:AddLabel({ Text = rtKey("hull", "0", false), TextSize = 12 }),
}
PlaneRight:AddParagraph({
	Title = "Plane",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Fly any plane you are seated in toward",
		"the camera. On touch devices a flight",
		"stick replaces the keyboard.",
	},
})
local PlaneDestroy = PlaneTab:DrawSection({ Name = "Bring Enemy Planes", Position = "left" })
G.moduleToggles.dpl = PlaneDestroy:AddToggle({
	Name = "Bring Enemy Planes",
	Default = false,
	Flag = "Module_DestroyPlanes",
	Risky = true,
	Callback = function(s)
		if G.moduleSync then return end
		if s then
			G.setActive("dpl", true)
			moduleStart("dpl")
		else
			G.setActive("dpl", false)
			moduleStop("dpl")
		end
	end,
})
G.statusDpl = PlaneDestroy:AddLabel({ Text = rtKey("state", "idle", false), TextSize = 12 })
PlaneDestroy:AddParagraph({
	Title = "Bring Enemy Planes",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Spawns a destroyer and pulls enemy",
		"planes in front of it. It never fires",
		"— the trigger stays yours.",
	},
})

task.wait()
Window:DrawCategory({ Name = "Fleet" })

task.wait()
local VehTab = Window:DrawTab({ Name = "Vehicles", Icon = "lucide-sailboat", Type = "Single" })
local VehSpawn = VehTab:DrawSection({ Name = "Spawn + Sit", Position = "left" })
for _, def in ipairs(G.VEH.DEFS) do
	VehSpawn:AddButton({
		Name = def.name .. "  ·  " .. def.cost .. " coins",
		BackgroundColor3 = BTN_BG,
		TextColor3 = BTN_TX,
		Callback = function()
			trackThread(task.spawn(function()
				local ok, reason = G.VEH.spawnAndSit(def)
				if not ok then notify("Fleet", def.name .. ": " .. tostring(reason) .. ".", 4, "lucide-sailboat") end
			end))
		end,
	})
end
local VehAuto = VehTab:DrawSection({ Name = "Automation", Position = "left" })
local autoDefNames = {}
for _, def in ipairs(G.VEH.DEFS) do
	table.insert(autoDefNames, def.name)
end
VehAuto:AddDropdown({
	Name = "Auto Buy Vehicle",
	Default = "Destroyer",
	Values = autoDefNames,
	Multi = false,
	Flag = "VEH_AutoDef",
	Callback = function(name) G.VEH.autoDef = G.VEH.getDef(name) end,
})
G.VEH.autoDef = G.VEH.getDef("Destroyer")
VehAuto:AddToggle({
	Name = "Auto Buy",
	Default = false,
	Flag = "VEH_AutoBuy",
	Callback = function(v) G.VEH.autoBuy = v end,
})
VehAuto:AddButton({
	Name = "Re-enter Last Vehicle",
	BackgroundColor3 = BTN_BG,
	TextColor3 = BTN_TX,
	Callback = function() G.VEH.reSit() end,
})
local VehStatus = VehTab:DrawSection({ Name = "Status", Position = "left" })
G.statusVeh = VehStatus:AddLabel({ Text = rtKey("coins", "0", false), TextSize = 12 })
G.vehLast = VehStatus:AddLabel({ Text = rtKey("last", "none", false), TextSize = 12 })

task.wait()
Window:DrawCategory({ Name = "Recon" })

task.wait()
local EspTab = Window:DrawTab({ Name = "ESP", Icon = "lucide-eye", Type = TAB_TYPE })
local EspLeft = EspTab:DrawSection({ Name = "Player ESP", Position = "left" })
local EspRight = EspTab:DrawSection({ Name = "Vehicle ESP", Position = "right" })
EspLeft:AddToggle({
	Name = "Player ESP",
	Default = false,
	Flag = "ESP_Players",
	Callback = function(v)
		G.ESP.players = v
		if not v then
			for _, entry in pairs(G.ESP.draws) do
				for _, d in pairs(entry) do
					d.Visible = false
				end
			end
		end
	end,
})
EspLeft:AddToggle({ Name = "Boxes", Default = false, Flag = "ESP_Boxes", Callback = function(v) G.ESP.boxes = v end })
EspLeft:AddToggle({
	Name = "Name Tags",
	Default = true,
	Flag = "ESP_Names",
	Callback = function(v) G.ESP.names = v end,
})
EspLeft:AddToggle({
	Name = "Health Text",
	Default = false,
	Flag = "ESP_Health",
	Callback = function(v) G.ESP.health = v end,
})
EspLeft:AddToggle({ Name = "Distance", Default = true, Flag = "ESP_Dist", Callback = function(v) G.ESP.dist = v end })
EspLeft:AddToggle({
	Name = "Tracers",
	Default = false,
	Flag = "ESP_Tracers",
	Callback = function(v) G.ESP.tracers = v end,
})
EspLeft:AddToggle({
	Name = "Enemies Only",
	Default = false,
	Flag = "ESP_TeamOnly",
	Callback = function(v) G.ESP.teamOnly = v end,
})
EspRight:AddToggle({
	Name = "Vehicle ESP",
	Default = false,
	Flag = "ESP_Vehicles",
	Callback = function(v) G.ESP.vehicles = v end,
})
EspRight:AddToggle({
	Name = "Planes",
	Default = true,
	Flag = "ESP_Planes",
	Callback = function(v) G.ESP.vPlanes = v end,
})
EspRight:AddToggle({ Name = "Ships", Default = true, Flag = "ESP_Ships", Callback = function(v) G.ESP.vShips = v end })
EspRight:AddToggle({
	Name = "Submarines",
	Default = false,
	Flag = "ESP_Subs",
	Callback = function(v) G.ESP.vSubs = v end,
})
EspRight:AddParagraph({
	Title = "ESP",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"See players and vehicles through walls.",
		"Enemies show brighter than friendlies.",
	},
})

task.wait()
local TargetTab = Window:DrawTab({ Name = "Targets", Icon = "lucide-locate-fixed", Type = TAB_TYPE })
local _TargetLeft = TargetTab:DrawSection({ Name = "Target Select", Position = "left" })
local _TargetRight = TargetTab:DrawSection({ Name = "Filters + Spectate", Position = "right" })
local TargetInfo = TargetTab:DrawSection({ Name = "Target Info", Position = "right" })
G.targetInfoLabels.name = TargetInfo:AddLabel({ Text = rtKey("target", "none", false), TextSize = 12 })
G.targetInfoLabels.team = TargetInfo:AddLabel({ Text = rtKey("team", "-", false), TextSize = 12 })
G.targetInfoLabels.class = TargetInfo:AddLabel({ Text = rtKey("class", "-", false), TextSize = 12 })
G.targetInfoLabels.island = TargetInfo:AddLabel({ Text = rtKey("island", "-", false), TextSize = 12 })
G.targetInfoLabels.distance = TargetInfo:AddLabel({ Text = rtKey("distance", "-", false), TextSize = 12 })
G.targetInfoLabels.coins = TargetInfo:AddLabel({ Text = rtKey("coins", "-", false), TextSize = 12 })
G.targetInfoLabels.wins = TargetInfo:AddLabel({ Text = rtKey("wins", "-", false), TextSize = 12 })
G.targetInfoLabels.score = TargetInfo:AddLabel({ Text = rtKey("score", "-", false), TextSize = 12 })
buildTargetSection(TargetTab, "left", { name = "Master Target", flagPrefix = "TGT" })

task.wait()
Window:DrawCategory({ Name = "Utility" })

task.wait()
local UtlTab = Window:DrawTab({ Name = "Utility", Icon = "lucide-wrench", Type = TAB_TYPE })
local UtlLeft = UtlTab:DrawSection({ Name = "Teleports", Position = "left" })
local UtlRight = UtlTab:DrawSection({ Name = "Automation", Position = "right" })
UtlLeft:AddButtonRow({
	Buttons = {
		{
			Name = "Island A",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function()
				local island = G.UTL.getIslandModel("A")
				local post = island and G.UTL.getFlagPart(island, "Post")
				if post and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
					Player.Character.HumanoidRootPart.CFrame = post.CFrame
				end
			end,
		},
		{
			Name = "Island B",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function()
				local island = G.UTL.getIslandModel("B")
				local post = island and G.UTL.getFlagPart(island, "Post")
				if post and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
					Player.Character.HumanoidRootPart.CFrame = post.CFrame
				end
			end,
		},
		{
			Name = "Island C",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function()
				local island = G.UTL.getIslandModel("C")
				local post = island and G.UTL.getFlagPart(island, "Post")
				if post and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
					Player.Character.HumanoidRootPart.CFrame = post.CFrame
				end
			end,
		},
	},
})
UtlLeft:AddButtonRow({
	Buttons = {
		{
			Name = "Team Harbor",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function() fireRemote("Teleport", { "Harbour", "" }) end,
		},
		{
			Name = "Enemy Harbor",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function()
				local character = Player.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if not root then return end
				local teamName = G.getPlayerTeam()
				local height = 23
				if teamName == "USA" then
					root.CFrame = CFrame.new(0, height, -8163)
				else
					root.CFrame = CFrame.new(0, height, 8163)
				end
			end,
		},
	},
})
UtlRight:AddToggle({
	Name = "Auto Capture Islands",
	Default = false,
	Flag = "UTL_Capture",
	Callback = function(v)
		G.UTL.capture = v
		if v then G.UTL.gen = G.UTL.gen + 1 end
	end,
})
UtlRight:AddToggle({ Name = "God Mode", Default = false, Flag = "UTL_God", Callback = function(v) G.UTL.god = v end })
UtlRight:AddToggle({
	Name = "Respawn Where Died",
	Default = false,
	Flag = "UTL_Respawn",
	Callback = function(v) G.UTL.respawn = v end,
})
UtlRight:AddToggle({
	Name = "Anti-AFK",
	Default = true,
	Flag = "UTL_AntiAfk",
	Callback = function(v)
		G.UTL.antiAfk = v
		G.setAntiAfk(v)
	end,
})
UtlRight:AddToggle({
	Name = "Bring Players",
	Default = false,
	Flag = "UTL_BringPlayers",
	Callback = function(v) G.UTL.bringPlayers = v end,
})
UtlRight:AddToggle({
	Name = "Bring Planes",
	Default = false,
	Flag = "UTL_BringPlanes",
	Callback = function(v) G.UTL.bringPlanes = v end,
})
G.statusUtl = UtlRight:AddLabel({ Text = rtKey("captures", "0", false), TextSize = 12 })

task.wait()
Window:DrawCategory({ Name = "System" })

task.wait()
local InfoTab = Window:DrawTab({ Name = "Information", Icon = "lucide-info", Type = "Single" })
local InfoAbout = InfoTab:DrawSection({ Name = "About", Position = "left" })
InfoAbout:AddParagraph({
	Title = "OTASE",
	TitleSize = 16,
	ContentSize = 12,
	Spacing = 3,
	Content = {
		"Naval warfare suite · v" .. OTASE_VERSION,
		"Developed by Hunter.",
		"",
		"Configs are saved under OTASE/Configs.",
	},
})
local InfoCommunity = InfoTab:DrawSection({ Name = "Community", Position = "left" })
InfoCommunity:AddParagraph({
	Title = "Discord",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Invite  ·  dsc.gg/o-tase",
		"Updates, support and build notes.",
	},
})
InfoCommunity:AddButton({
	Name = "Copy Discord invite",
	BackgroundColor3 = BTN_BG,
	TextColor3 = BTN_TX,
	Callback = function()
		local link = "https://dsc.gg/o-tase"
		local copied = false
		pcall(function()
			if type(setclipboard) == "function" then
				setclipboard(link)
				copied = true
			end
		end)
		notify("OTASE", copied and ("Discord invite copied  ·  " .. link) or ("Join  ·  " .. link), 4, "lucide-users")
	end,
})
local InfoSession = InfoTab:DrawSection({ Name = "Session", Position = "left" })
G.uptimeLabel = InfoSession:AddLabel({ Text = rtKey("uptime", "0m 0s", false), TextSize = 12 })
G.moduleLabel = InfoSession:AddLabel({ Text = rtKey("module", "none", false), TextSize = 12 })
G.statLabel = InfoSession:AddLabel({ Text = rtKey("telemetry", "—", false), TextSize = 12 })
local InfoTips = InfoTab:DrawSection({ Name = "Controls", Position = "left" })
InfoTips:AddParagraph({
	Title = "Controls",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"RightShift  ·  toggle menu",
		"V           ·  toggle defense",
		"P           ·  lock UI position",
		"End         ·  stop all",
		"",
		"Hotkeys can be rebound in Settings.",
	},
})

task.wait()
local SetTab = Window:DrawTab({ Name = "Settings", Icon = "lucide-settings", Type = TAB_TYPE })
local SetLeft = SetTab:DrawSection({ Name = "Menu", Position = "left" })
local SetRight = SetTab:DrawSection({ Name = "Session Tools", Position = "right" })
SetLeft:AddKeybind({
	Name = "Menu Key",
	Default = Enum.KeyCode.RightShift,
	Callback = function(v) Window:SetMenuKey(v) end,
})
G.uiLockKey = "P"
SetLeft:AddKeybind({
	Name = "Lock UI Hotkey",
	Default = Enum.KeyCode.P,
	Callback = function(v)
		G.uiLockKey = normKey(v)
	end,
})
SetLeft:AddKeybind({
	Name = "Panic Hotkey",
	Default = Enum.KeyCode.End,
	Callback = function(v) G.PANIC.hotkey = normKey(v) end,
})
SetLeft:AddToggle({
	Name = "Lock UI Position",
	Default = false,
	Flag = "SET_Lock",
	Callback = function(v)
		if G.setUILock then G.setUILock(v) end
	end,
})
SetLeft:AddToggle({
	Name = "Performance Mode",
	Default = false,
	Flag = "SET_Perf",
	Callback = function(v) Library:OptimizeMode(v) end,
})
SetLeft:AddToggle({
	Name = "Diagnostics Overlay",
	Default = false,
	Flag = "SET_Diag",
	Callback = function(v)
		G.DIAG.enabled = v
		if v then
			if not G.DIAG.gui then
				local sg = Instance.new("ScreenGui")
				sg.Name = "OTASE_Diagnostics"
				sg.ResetOnSpawn = false
				sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				sg.IgnoreGuiInset = true
				local parent = (gethui and gethui()) or game:GetService("CoreGui")
				pcall(function() sg.Parent = parent end)
				if not sg.Parent then sg.Parent = Player:WaitForChild("PlayerGui") end
				local frame = Instance.new("Frame")
				frame.Size = UDim2.new(0, 240, 0, 130)
				frame.Position = UDim2.new(1, -260, 0, 16)
				frame.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
				frame.BackgroundTransparency = 0.08
				frame.BorderSizePixel = 0
				frame.Parent = sg
				local corner = Instance.new("UICorner")
				corner.CornerRadius = UDim.new(0, 6)
				corner.Parent = frame
				local stroke = Instance.new("UIStroke")
				stroke.Color = Color3.fromRGB(80, 80, 80)
				stroke.Thickness = 1
				stroke.Transparency = 0.1
				stroke.Parent = frame
				local title = Instance.new("TextLabel")
				title.Size = UDim2.new(1, -16, 0, 22)
				title.Position = UDim2.new(0, 8, 0, 4)
				title.BackgroundTransparency = 1
				title.Font = Enum.Font.GothamBold
				title.TextColor3 = Color3.fromRGB(245, 245, 245)
				title.TextSize = 13
				title.TextXAlignment = Enum.TextXAlignment.Left
				title.Text = "OTASE · DIAGNOSTICS"
				title.Parent = frame
				local label = Instance.new("TextLabel")
				label.Size = UDim2.new(1, -16, 1, -30)
				label.Position = UDim2.new(0, 8, 0, 28)
				label.BackgroundTransparency = 1
				label.Font = Enum.Font.Code
				label.TextColor3 = Color3.fromRGB(226, 226, 226)
				label.TextSize = 11
				label.TextXAlignment = Enum.TextXAlignment.Left
				label.TextYAlignment = Enum.TextYAlignment.Top
				label.Text = ""
				label.Parent = frame
				G.DIAG.gui = sg
				G.DIAG.label = label
			end
			G.DIAG.gui.Enabled = true
		else
			if G.DIAG.gui then G.DIAG.gui.Enabled = false end
		end
	end,
})

local ThemeSection = SetTab:DrawSection({ Name = "Theme", Position = "left" })
ThemeSection:AddParagraph({
	Title = "Appearance",
	TitleSize = 13,
	ContentSize = 11,
	Spacing = 4,
	Content = {
		"Pick a preset or set a custom accent.",
	},
})

local function applyTheme(name)
	local palette = THEMES[name]
	if not palette then return false end
	Library.Colors = table.clone(palette)
	Library:RefreshCurrentColor()
	G.THEME.current = name
	return true
end

local themeDrop = ThemeSection:AddDropdown({
	Name = "Preset Theme",
	Default = "Premium Mono",
	Values = { "Premium Mono", "Obsidian", "Dark", "Light", "Purple", "Red", "Blue" },
	Multi = false,
	Flag = "SET_Theme",
	Callback = function(name) applyTheme(name) end,
})
ThemeSection:AddColorPicker({
	Name = "Custom Accent",
	Default = Color3.fromRGB(245, 245, 245),
	Flag = "SET_Accent",
	Callback = function(color)
		G.THEME.accent = color
		pcall(function() Library:ChangeHighlightColor(color) end)
	end,
})
ThemeSection:AddButton({
	Name = "Restore Premium Mono",
	BackgroundColor3 = BTN_BG,
	TextColor3 = BTN_TX,
	Callback = function()
		applyTheme("Premium Mono")
		G.THEME.accent = Color3.fromRGB(245, 245, 245)
		pcall(function() themeDrop:SetValue("Premium Mono") end)
		notify("Theme", "Premium Mono restored.", 3, "lucide-gem")
	end,
})

SetRight:AddButtonRow({
	Buttons = {
		{
			Name = "Rejoin",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function() G.rejoinSameServer() end,
		},
		{
			Name = "Server Hop",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function() G.serverHop() end,
		},
	},
})
SetRight:AddButtonRow({
	Buttons = {
		{
			Name = "Stop All Modules",
			TextColor3 = BTN_TX,
			BackgroundColor3 = BTN_BG,
			TextSize = 13,
			Callback = function()
				G.stopAllModules()
				notify("Panic", "All modules stopped.", 3, "lucide-shield-alert")
			end,
		},
		{
			Name = "Unload Hub",
			TextColor3 = BTN_RISKY_TX,
			BackgroundColor3 = BTN_RISKY_BG,
			TextSize = 13,
			Callback = function() G.unloadHub() end,
		},
	},
})
SetRight:AddParagraph({
	Title = "Session",
	TitleSize = 14,
	ContentSize = 12,
	Spacing = 2,
	Content = {
		"Rejoin returns to this server, hop",
		"finds a fresh one. Unload removes",
		"the script completely.",
	},
})

local ConfigTab = Window:DrawConfig({ Name = "Configs", Icon = "lucide-folder", Config = ConfigManager })
ConfigTab:Init()

do
	for _, d in ipairs(Window.Root:GetDescendants()) do
		if d:IsA("Frame") and d.Rotation == 45 then
			d.Rotation = 0
			for _, c in ipairs(d:GetChildren()) do
				if c:IsA("UICorner") then c.CornerRadius = UDim.new(1, 0) end
			end
			local row = d.Parent and d.Parent.Parent
			if row then
				for _, c in ipairs(row:GetChildren()) do
					if c:IsA("TextLabel") and c.TextXAlignment == Enum.TextXAlignment.Left then
						c.TextTransparency = 0.3
					end
				end
			end
		end
	end
end

local fpsFrames = 0
trackConn(RunService.Heartbeat:Connect(function() fpsFrames = fpsFrames + 1 end))
local sessionStart = os.clock()

local function setStatusLabel(label, text, active)
	if not label then return end
	pcall(function() label:SetText(text) end)
	pcall(function() label:SetColor(active and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(148, 148, 148)) end)
end

local function updateVlyAmmo()
	if not G.vlyAmmo then return end
	local character = Player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local seat = humanoid and humanoid.SeatPart
	local plane = seat and G.findVehicleModelFromSeat and G.findVehicleModelFromSeat(seat)
	if plane and G.PLANE[plane.Name] then
		local bombs = plane:FindFirstChild("BombC") and plane.BombC.Value or 0
		local bullets = (plane.Name == "Large Bomber")
				and ((plane:FindFirstChild("BulletC1") and plane.BulletC1.Value) or 0)
			or ((plane:FindFirstChild("BulletC") and plane.BulletC.Value) or 0)
		local fuel = plane:FindFirstChild("Fuel") and plane.Fuel.Value or 0
		local hp = plane:FindFirstChild("HP") and plane.HP.Value or 0
		pcall(function()
			G.vlyAmmo.bombs:SetText(rtKey("bombs", tostring(math.floor(bombs)), false))
			G.vlyAmmo.bullets:SetText(rtKey("bullets", tostring(math.floor(bullets)), false))
			G.vlyAmmo.fuel:SetText(rtKey("fuel", string.format("%.0f", fuel), fuel <= 10))
			G.vlyAmmo.hp:SetText(rtKey("hull", string.format("%.0f", hp), hp < 100))
		end)
	else
		pcall(function()
			G.vlyAmmo.bombs:SetText(rtKey("bombs", "—", false))
			G.vlyAmmo.bullets:SetText(rtKey("bullets", "—", false))
			G.vlyAmmo.fuel:SetText(rtKey("fuel", "—", false))
			G.vlyAmmo.hp:SetText(rtKey("hull", "—", false))
		end)
	end
end

trackThread(task.spawn(function()
	local slowCounter, lastVehSig, lastSpecSig, lastScanText = 0, nil, nil, nil
	while true do
		task.wait(1)
		pruneCleanup()
		if wmFps then wmFps:SetText(string.format("%3d fps", math.min(fpsFrames, 999))) end
		fpsFrames = 0
		if wmPing then
			local ms = 0
			pcall(function()
				local ping = Player:GetNetworkPing()
				if ping and ping > 0 then ms = math.floor(ping * 1000) end
			end)
			wmPing:SetText(string.format("%3d ms", math.min(ms, 999)))
		end
		if wmMod then wmMod:SetText(G.activeModule or "idle") end
		if wmTime then wmTime:SetText(os.date("%H:%M:%S")) end
		if G.uptimeLabel then
			local up = os.clock() - sessionStart
			G.uptimeLabel:SetText(rtKey("uptime", math.floor(up / 60) .. "m " .. math.floor(up % 60) .. "s", false))
		end
		if G.moduleLabel then
			G.moduleLabel:SetText(rtKey("module", G.activeModule or "none", G.activeModule ~= nil))
		end
		if G.statLabel then
			local st = G.stats
			G.statLabel:SetText(
				rtKey(
					"session",
					string.format(
						"%d rkt · %d hits · %d flng · %d blk",
						st.rockets,
						st.bombsHit,
						st.flings,
						st.blocked
					),
					false
				)
			)
		end

		slowCounter = slowCounter + 1
		local doSlow = slowCounter >= 3
		if doSlow then
			slowCounter = 0
			local planes = G.filterIslands(G.scanModels(G.PLANE, G.targetOwnTeam))
			local dcs = G.filterIslands(G.scanModels(G.DCS, G.targetOwnTeam))
			local bc = G.filterIslands(G.scanModels(G.BC, G.targetOwnTeam))
			local heals = G.filterIslands(G.scanHealParts(G.targetOwnTeam))
			local islands = G.getIslands()
			G.VEHICLE_LABELS = {}
			G.VEHICLE_RECORDS = {}
			local records = {}
			local function append(list)
				for _, info in ipairs(list) do
					table.insert(records, info)
				end
			end
			append(planes)
			append(dcs)
			append(bc)
			table.sort(records, function(a, b)
				if a.name == b.name then return tostring(a.island or "?") < tostring(b.island or "?") end
				return a.name < b.name
			end)
			local labels = {}
			local labelCounts = {}
			for _, rec in ipairs(records) do
				local base = rec.name .. "  ·  " .. tostring(rec.island or "?")
				labelCounts[base] = (labelCounts[base] or 0) + 1
				local label = base
				if labelCounts[base] > 1 then label = base .. "  #" .. labelCounts[base] end
				rec.label = label
				G.VEHICLE_LABELS[label] = rec
				table.insert(G.VEHICLE_RECORDS, rec)
				table.insert(labels, label)
			end
			G.PLAYER_LABELS = {}
			local playerLabels = {}
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
					local hum = p.Character:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local label = "Player: " .. p.Name
						G.PLAYER_LABELS[label] = { player = p }
						table.insert(playerLabels, label)
					end
				end
			end
			table.sort(playerLabels)
			local specLabels = { "None" }
			for _, l in ipairs(playerLabels) do
				table.insert(specLabels, l)
			end
			for _, l in ipairs(labels) do
				table.insert(specLabels, l)
			end
			local scanText = rtKey(
				"scan",
				string.format(
					"%d air · %d sfc · %d cap · %d heal · %d isl · %d ply",
					#planes,
					#dcs,
					#bc,
					#heals,
					#islands,
					#playerLabels
				),
				false
			)
			local vehSig = table.concat(labels, "\1")
			local specSig = table.concat(specLabels, "\1")
			local labelsChanged = vehSig ~= lastVehSig
			local specChanged = specSig ~= lastSpecSig
			for _, section in ipairs(G.targetSections) do
				if labelsChanged then pcall(function() section.vehicleDrop:SetValues(labels) end) end
				if specChanged then pcall(function() section.spectateDrop:SetValues(specLabels) end) end
				if scanText ~= lastScanText then pcall(function() section.countLabel:SetText(scanText) end) end
			end
			lastVehSig = vehSig
			lastSpecSig = specSig
			lastScanText = scanText
			G.BMB.reconcile()
		end
		if G.statusVeh then
			local leaderstats = Player:FindFirstChild("leaderstats")
			local coin = leaderstats and leaderstats:FindFirstChild("Coin")
			G.statusVeh:SetText(rtKey("coins", tostring(coin and coin.Value or 0), false))
		end
		if G.vehLast then
			local lastName = (G.VEH.lastModel and G.VEH.lastModel.Parent) and G.VEH.lastModel.Name or "none"
			G.vehLast:SetText(rtKey("last", lastName, lastName ~= "none"))
		end
		updateVlyAmmo()
		if G.statusVly then
			local flying = G.VLY.on and G.VLY.part ~= nil
			G.statusVly:SetText(
				rtKey(
					"flight",
					flying and ("on  ·  " .. tostring(G.VLY.speed) .. " spd") or (G.VLY.on and "standby" or "off"),
					flying
				)
			)
		end
		if G.statusUtl then G.statusUtl:SetText(rtKey("captures", tostring(G.stats.captures), G.UTL.capture)) end

		if G.statusRpg then
			local rpgActive = G.RPGSTATE.active
			setStatusLabel(
				G.statusRpg,
				rtKey("state", rpgActive and "engaged  ·  enemy dock" or "idle", rpgActive)
					.. "  \u{b7}  "
					.. rtKey("salvo", G.stats.rockets, rpgActive),
				rpgActive
			)
		end
		if G.statusFling then
			local pc = 0
			for _ in pairs(G.FLGSTATE.targets) do
				pc = pc + 1
			end
			local flgActive = G.FLGSTATE.active
			setStatusLabel(
				G.statusFling,
				rtKey("state", flgActive and "active" or "idle", flgActive)
					.. "  \u{b7}  "
					.. rtKey("ring", G.FLGSTATE.ring and "on" or "off", G.FLGSTATE.ring)
					.. "  \u{b7}  "
					.. rtKey("targets", pc, flgActive),
				flgActive
			)
		end
		if G.statusBomb then
			local ac = 0
			for _ in pairs(G.BMBSTATE.projectiles) do
				ac = ac + 1
			end
			local bombActive = G.BMBSTATE.master
			setStatusLabel(
				G.statusBomb,
				rtKey("state", bombActive and "active" or "idle", bombActive)
					.. "  \u{b7}  "
					.. rtKey("bombs", ac, bombActive)
					.. "  \u{b7}  "
					.. rtKey("hits", G.stats.bombsHit, bombActive),
				bombActive
			)
		end
		if G.statusDef then
			local defOn = G.DEFSTATE.master
			setStatusLabel(
				G.statusDef,
				rtKey("master", defOn and "on" or "off", defOn)
					.. "  \u{b7}  "
					.. rtKey("blocked", G.stats.blocked, defOn),
				defOn
			)
		end
		if G.statusAak then
			local aakActive = G.AAKSTATE.active
			setStatusLabel(
				G.statusAak,
				rtKey("state", aakActive and "active" or "idle", aakActive)
					.. "  \u{b7}  "
					.. rtKey("seat", G.AAKSTATE.seated and "ok" or "none", G.AAKSTATE.seated),
				aakActive
			)
		end
		if G.statusDpl then
			local dplActive = G.DPLSTATE.active
			setStatusLabel(
				G.statusDpl,
				rtKey("state", dplActive and "active" or "idle", dplActive)
					.. "  \u{b7}  "
					.. rtKey("destroyer", G.DPLSTATE.seated and "ok" or "none", G.DPLSTATE.seated),
				dplActive
			)
		end
		if G.statusTur then
			local turActive = G.TUR.full or G.TUR.airShoot or G.TUR.airAim or G.TUR.ships or G.TUR.islands
			setStatusLabel(
				G.statusTur,
				rtKey("state", turActive and "active" or "idle", turActive)
					.. "  \u{b7}  "
					.. rtKey("engaged", G.TUR.engaged, turActive),
				turActive
			)
		end
		if G.spectating then
			local isPlayerChar = G.spectating.model
				and G.spectating.model:IsA("Model")
				and G.spectating.model.Parent
				and G.spectating.model:FindFirstChildOfClass("Humanoid") ~= nil
			if not isPlayerChar and not G.isRecordValid(G.spectating) then G.stopSpectate() end
		end
		if G.BMBSTATE.freeze and (not G.BMBSTATE.frozen or not G.BMBSTATE.frozen.Parent) then
			G.BMBSTATE.freeze = false
			if G.BMBSTATE.freezeLabelFn then G.BMBSTATE.freezeLabelFn() end
		end
		if G.targetInfoLabels.name then
			local selType = G.selTarget.type
			if selType == "None" then
				pcall(function()
					G.targetInfoLabels.name:SetText(rtKey("target", "none", false))
					G.targetInfoLabels.team:SetText(rtKey("team", "-", false))
				end)
				pcall(function() G.targetInfoLabels.class:SetText(rtKey("class", "-", false)) end)
				pcall(function() G.targetInfoLabels.island:SetText(rtKey("island", "-", false)) end)
				pcall(function() G.targetInfoLabels.distance:SetText(rtKey("distance", "-", false)) end)
				pcall(function() G.targetInfoLabels.coins:SetText(rtKey("coins", "-", false)) end)
				pcall(function() G.targetInfoLabels.wins:SetText(rtKey("wins", "-", false)) end)
				pcall(function() G.targetInfoLabels.score:SetText(rtKey("score", "-", false)) end)
			else
				local name = G.selTarget.name or selType
				local team = "-"
				local classLabel = "-"
				local islandLabel = "-"
				local distanceLabel = "-"
				if G.selTarget.mainPart and G.selTarget.mainPart.Parent then
					local localRoot = G.getLocalRoot()
					if localRoot then
						distanceLabel =
							string.format("%.0f studs", (G.selTarget.mainPart.Position - localRoot.Position).Magnitude)
					end
					if G.selTarget.model and G.selTarget.model.Parent then
						local tv = G.selTarget.model:FindFirstChild("Team")
						if tv then team = tostring(tv.Value) end
					end
					if G.PLANE[G.selTarget.name or ""] then
						classLabel = "Plane"
					elseif G.DCS[G.selTarget.name or ""] then
						classLabel = "Surface"
					elseif G.BC[G.selTarget.name or ""] then
						classLabel = "Capital"
					else
						classLabel = selType
					end
				end
				islandLabel = tostring(G.selTarget.island or "-")
				pcall(function()
					G.targetInfoLabels.name:SetText(rtKey("target", tostring(name), true))
					G.targetInfoLabels.team:SetText(rtKey("team", team, false))
					G.targetInfoLabels.class:SetText(rtKey("class", classLabel, false))
				end)
				pcall(function() G.targetInfoLabels.island:SetText(rtKey("island", islandLabel, false)) end)
				pcall(function() G.targetInfoLabels.distance:SetText(rtKey("distance", distanceLabel, false)) end)
				local leaderstats = Player:FindFirstChild("leaderstats")
				local coin = leaderstats and leaderstats:FindFirstChild("Coin")
				local wins = leaderstats and leaderstats:FindFirstChild("Wins")
				local score = leaderstats and leaderstats:FindFirstChild("Score")
				pcall(
					function()
						G.targetInfoLabels.coins:SetText(rtKey("coins", tostring(coin and coin.Value or "-"), false))
					end
				)
				pcall(
					function()
						G.targetInfoLabels.wins:SetText(rtKey("wins", tostring(wins and wins.Value or "-"), false))
					end
				)
				pcall(
					function()
						G.targetInfoLabels.score:SetText(rtKey("score", tostring(score and score.Value or "-"), false))
					end
				)
			end
		end
		if G.DIAG.enabled and G.DIAG.label then
			local ft = G.DIAG.frameTime or 0
			local ftMs = ft * 1000
			G.DIAG.label.Text = string.format(
				"frame       %.2f ms\nactive bombs %d\nhits        %d\nlast target %s\nintercept   %.2fs\nstate       %s\nreason      %s",
				ftMs,
				G.DIAG.bombCount or 0,
				G.DIAG.hitCount or 0,
				tostring(G.DIAG.lastTarget or "none"),
				G.DIAG.lastIntercept or 0,
				tostring(G.DIAG.lastState or "idle"),
				tostring(G.DIAG.lastReason or "")
			)
		end
	end
end))

trackConn(UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		G.handleSilentAimClick()
		return
	end

	local keyCode = input.KeyCode
	local keyName = nil
	if keyCode ~= nil and keyCode ~= (Enum.KeyCode :: any).Unknown then
		keyName = (typeof(keyCode) == "EnumItem") and keyCode.Name or tostring(keyCode)
	end
	if not keyName then return end

	if keyName == normKey(G.DEFSTATE.hotkey) then
		local on = not G.DEFSTATE.master
		if on then
			G.setActive("defense", true)
			moduleStart("defense")
		else
			G.setActive("defense", false)
			moduleStop("defense")
		end
		local t = G.moduleToggles.defense
		if t then
			G.moduleSync = true
			t:SetValue(on)
			G.moduleSync = false
		end
		return
	end

	if keyName == normKey(G.PANIC.hotkey) then
		G.stopAllModules()
		notify("Panic", "All modules stopped.", 3, "lucide-shield-alert")
		return
	end

	if keyName == normKey(G.uiLockKey) then
		if G.setUILock then
			G.setUILock(not G.uiLocked)
		else
			G.uiLocked = not G.uiLocked
		end
		notify("UI Lock", G.uiLocked and "UI locked" or "UI unlocked", 2, "lucide-lock")
		return
	end
end))

trackConn(Players.PlayerAdded:Connect(function(p)
	trackConn(p.CharacterAdded:Connect(function()
		if G.AAKSTATE.active and p.Team ~= Player.Team then
			local localRoot = G.getLocalRoot()
			if localRoot then
				local char = p.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if root then pcall(function() root.CFrame = localRoot.CFrame * CFrame.new(0, 0, -10) end) end
			end
		end
	end))
end))

notify("OTASE", "v" .. OTASE_VERSION .. " loaded.", 4, "lucide-anchor")
