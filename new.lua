local Services = {
	Players = game:GetService("Players"),
	Workspace = game:GetService("Workspace"),
	UserInputService = game:GetService("UserInputService"),
	RunService = game:GetService("RunService"),
	TweenService = game:GetService("TweenService"),
	CoreGui = game:GetService("CoreGui"),
	GuiService = game:GetService("GuiService"),
	HttpService = game:GetService("HttpService"),
	TextService = game:GetService("TextService"),
	Lighting = game:GetService("Lighting"),
}

local Theme = {
	Name = "Default",
	WindowBase = Color3.fromHex("141028"),
	HeaderTop = Color3.fromHex("242047"),
	HeaderBottom = Color3.fromHex("191533"),
	SubTabBg = Color3.fromHex("16122E"),
	GroupboxBg = Color3.fromHex("191533"),
	GroupboxTitleBg = Color3.fromHex("191533"),
	GroupboxBorder = Color3.fromHex("2F2A57"),
	RecessedBg = Color3.fromHex("141029"),
	RecessedBorder = Color3.fromHex("322C5C"),
	RecessedBorderHover = Color3.fromHex("6B63AB"),
	HoverBorder = Color3.fromHex("8F194B"),
	Accent = Color3.fromHex("EB055A"),
	AccentTop = Color3.fromHex("F5186B"),
	AccentBottom = Color3.fromHex("B50747"),
	AccentHighlight = Color3.fromHex("FF78AB"),
	TextInactive = Color3.fromHex("7C769E"),
	TextRegular = Color3.fromHex("B8B3D4"),
	TextActive = Color3.fromHex("FFFFFF"),
	GlitchCyan = Color3.fromHex("00F0FF"),
	PopupShadow = Color3.fromHex("0B0818"),
	KeybindBg = Color3.fromHex("1A1536"),
	KeybindHoverBg = Color3.fromHex("0C091C"),
	CheckerA = Color3.fromRGB(52, 46, 92),
	CheckerB = Color3.fromRGB(28, 23, 54),
	DropdownBarClosed = Color3.fromRGB(12, 10, 20),
	WeaponHoverText = Color3.fromHex("D4CEF0"),
	HolidayRed = Color3.fromHex("EB055A"),
	WindowAlpha = 0,
	HeaderAlpha = 0,
	SubTabAlpha = 0,
	GroupboxAlpha = 0,
	GroupboxTitleAlpha = 0,
	RecessedAlpha = 0,
	PopupAlpha = 0,
	PreviewAlpha = 0,
	ListboxActiveAlpha = 0.78,
	WinterFX = false,
	FontRegular = Enum.Font.Gotham,
	FontSemibold = Enum.Font.GothamSemibold,
	FontBold = Enum.Font.GothamBold,
	WindowWidth = 780,
	WindowHeight = 620,
	BorderThickness = 3,
	HeaderHeight = 56,
	SubTabHeight = 28,
	LogoTextSize = 21,
	TabTextSize = 14,
	OuterPadding = 14,
	ColumnGap = 16,
	Col1Width = 238,
	Col2Width = 238,
	Col3Width = 244,
	ConfigHeight = 112,
	WeaponBarHeight = 42,
}

local ThemePresets = {
	Default = {
		Name = "Default",
		WindowBase = Color3.fromHex("141028"),
		HeaderTop = Color3.fromHex("242047"),
		HeaderBottom = Color3.fromHex("191533"),
		SubTabBg = Color3.fromHex("16122E"),
		GroupboxBg = Color3.fromHex("191533"),
		GroupboxTitleBg = Color3.fromHex("191533"),
		GroupboxBorder = Color3.fromHex("2F2A57"),
		RecessedBg = Color3.fromHex("141029"),
		RecessedBorder = Color3.fromHex("322C5C"),
		RecessedBorderHover = Color3.fromHex("6B63AB"),
		HoverBorder = Color3.fromHex("8F194B"),
		Accent = Color3.fromHex("EB055A"),
		AccentTop = Color3.fromHex("F5186B"),
		AccentBottom = Color3.fromHex("B50747"),
		AccentHighlight = Color3.fromHex("FF78AB"),
		TextInactive = Color3.fromHex("7C769E"),
		TextRegular = Color3.fromHex("B8B3D4"),
		TextActive = Color3.fromHex("FFFFFF"),
		GlitchCyan = Color3.fromHex("00F0FF"),
		PopupShadow = Color3.fromHex("0B0818"),
		KeybindBg = Color3.fromHex("1A1536"),
		KeybindHoverBg = Color3.fromHex("0C091C"),
		CheckerA = Color3.fromRGB(52, 46, 92),
		CheckerB = Color3.fromRGB(28, 23, 54),
		DropdownBarClosed = Color3.fromRGB(12, 10, 20),
		WeaponHoverText = Color3.fromHex("D4CEF0"),
		HolidayRed = Color3.fromHex("EB055A"),
		WindowAlpha = 0,
		HeaderAlpha = 0,
		SubTabAlpha = 0,
		GroupboxAlpha = 0,
		GroupboxTitleAlpha = 0,
		RecessedAlpha = 0,
		PopupAlpha = 0,
		PreviewAlpha = 0,
		ListboxActiveAlpha = 0.78,
		BorderThickness = 3,
		WinterFX = false,
		DarkGrayscaleFX = false,
	},
	Winter = {
		Name = "Winter",
		WindowBase = Color3.fromHex("0F2545"),
		HeaderTop = Color3.fromHex("14385C"),
		HeaderBottom = Color3.fromHex("0F2545"),
		SubTabBg = Color3.fromHex("14385C"),
		GroupboxBg = Color3.fromHex("14385C"),
		GroupboxTitleBg = Color3.fromHex("112E50"),
		GroupboxBorder = Color3.fromHex("48CAE4"),
		RecessedBg = Color3.fromHex("0B1E38"),
		RecessedBorder = Color3.fromHex("2E6F95"),
		RecessedBorderHover = Color3.fromHex("90E0EF"),
		HoverBorder = Color3.fromHex("90E0EF"),
		Accent = Color3.fromHex("00E5FF"),
		AccentTop = Color3.fromHex("48CAE4"),
		AccentBottom = Color3.fromHex("00B4D8"),
		AccentHighlight = Color3.fromHex("E0F7FA"),
		TextInactive = Color3.fromHex("90E0EF"),
		TextRegular = Color3.fromHex("E0F7FA"),
		TextActive = Color3.fromHex("FFFFFF"),
		GlitchCyan = Color3.fromHex("00E5FF"),
		PopupShadow = Color3.fromHex("061326"),
		KeybindBg = Color3.fromHex("0D2442"),
		KeybindHoverBg = Color3.fromHex("07172C"),
		CheckerA = Color3.fromHex("1A4670"),
		CheckerB = Color3.fromHex("0E2642"),
		DropdownBarClosed = Color3.fromHex("08192E"),
		WeaponHoverText = Color3.fromHex("FFFFFF"),
		HolidayRed = Color3.fromHex("D90429"),
		WindowAlpha = 0.15,
		HeaderAlpha = 0.15,
		SubTabAlpha = 0.25,
		GroupboxAlpha = 0.30,
		GroupboxTitleAlpha = 0.12,
		RecessedAlpha = 0.28,
		PopupAlpha = 0.12,
		PreviewAlpha = 0.30,
		ListboxActiveAlpha = 0.10,
		BorderThickness = 3,
		WinterFX = true,
		DarkGrayscaleFX = false,
	},
	["Dark Grayscale"] = {
		Name = "Dark Grayscale",
		WindowBase = Color3.fromHex("141414"),
		HeaderTop = Color3.fromHex("222222"),
		HeaderBottom = Color3.fromHex("141414"),
		SubTabBg = Color3.fromHex("181818"),
		GroupboxBg = Color3.fromHex("181818"),
		GroupboxTitleBg = Color3.fromHex("181818"),
		GroupboxBorder = Color3.fromHex("424242"),
		RecessedBg = Color3.fromHex("121212"),
		RecessedBorder = Color3.fromHex("3A3A3A"),
		RecessedBorderHover = Color3.fromHex("7A7A7A"),
		HoverBorder = Color3.fromHex("9A9A9A"),
		Accent = Color3.fromHex("D4D4D4"),
		AccentTop = Color3.fromHex("E6E6E6"),
		AccentBottom = Color3.fromHex("8C8C8C"),
		AccentHighlight = Color3.fromHex("FFFFFF"),
		TextInactive = Color3.fromHex("8E8E8E"),
		TextRegular = Color3.fromHex("CCCCCC"),
		TextActive = Color3.fromHex("FFFFFF"),
		GlitchCyan = Color3.fromHex("D8D8D8"),
		PopupShadow = Color3.fromHex("0A0A0A"),
		KeybindBg = Color3.fromHex("1C1C1C"),
		KeybindHoverBg = Color3.fromHex("101010"),
		CheckerA = Color3.fromRGB(58, 58, 58),
		CheckerB = Color3.fromRGB(28, 28, 28),
		DropdownBarClosed = Color3.fromRGB(18, 18, 18),
		WeaponHoverText = Color3.fromHex("E5E5E5"),
		HolidayRed = Color3.fromHex("D4D4D4"),
		WindowAlpha = 0.10,
		HeaderAlpha = 0.18,
		SubTabAlpha = 0.25,
		GroupboxAlpha = 0.28,
		GroupboxTitleAlpha = 0.15,
		RecessedAlpha = 0.20,
		PopupAlpha = 0.08,
		PreviewAlpha = 0.25,
		ListboxActiveAlpha = 0.22,
		BorderThickness = 3,
		WinterFX = false,
		DarkGrayscaleFX = true,
	},
}

local State = {
	Flags = {},
	Configs = {},
	Connections = {},
	ThemeListeners = {},
	ActiveTheme = "Default",
	ActiveDropdown = nil,
	ActiveColorPicker = nil,
	ActiveKeybindMenu = nil,
	KeybindMenuPopup = nil,
	Keybinds = {},
	Swatches = {},
	ColorClipboard = nil,
	ListeningKeybind = nil,
	ActiveSlider = nil,
	ActivePickerDrag = nil,
	DraggingWindow = false,
	DragStartInput = nil,
	DragStartPos = nil,
	ScreenGui = nil,
	OverlayLayer = nil,
	ToastHolder = nil,
	Visible = true,
	ToggleKey = Enum.KeyCode.Insert,
	WeaponFont = nil,
	WeaponFontAttempted = false,
}

local Utilities = {}

function Utilities.Track(conn)
	table.insert(State.Connections, conn)
	return conn
end

function Utilities.Create(className, props, children)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" and k ~= "Name" then
				inst[k] = v
			end
		end
	end
	inst.Name = ""
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	if props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

function Utilities.Tween(obj, duration, props, style, direction)
	local info = TweenInfo.new(
		duration or 0.14,
		style or Enum.EasingStyle.Quad,
		direction or Enum.EasingDirection.Out
	)
	local tw = Services.TweenService:Create(obj, info, props)
	tw:Play()
	return tw
end

function Utilities.OnThemeChanged(fn)
	table.insert(State.ThemeListeners, fn)
	return fn
end

function Utilities.ApplyThemePreset(themeName)
	local picked = ThemePresets.Default
	local key = string.lower(tostring(themeName or "Default"))
	if key == "winter" then
		picked = ThemePresets.Winter
	elseif key == "dark grayscale" or key == "dark_grayscale" or key == "darkgrayscale" then
		picked = ThemePresets["Dark Grayscale"]
	end
	State.ActiveTheme = picked.Name
	for k, v in pairs(picked) do
		Theme[k] = v
	end
	for _, fn in ipairs(State.ThemeListeners) do
		pcall(fn)
	end
end

function Utilities.ApplyBorder(parent, color, thickness)
	return Utilities.Create("UIStroke", {
		Parent = parent,
		Color = color or Theme.GroupboxBorder,
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		LineJoinMode = Enum.LineJoinMode.Miter,
	})
end

function Utilities.ApplyPinkGradient(parent, addHighlight)
	parent.BackgroundColor3 = Color3.new(1, 1, 1)
	local grad = Utilities.Create("UIGradient", {
		Parent = parent,
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.AccentTop),
			ColorSequenceKeypoint.new(1, Theme.AccentBottom),
		}),
	})
	local highlight = nil
	if addHighlight then
		highlight = Utilities.Create("Frame", {
			Parent = parent,
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Theme.AccentHighlight,
			BackgroundTransparency = 0.55,
			BorderSizePixel = 0,
			ZIndex = parent.ZIndex + 1,
		})
	end
	Utilities.OnThemeChanged(function()
		if grad and grad.Parent then
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end
		if highlight and highlight.Parent then
			highlight.BackgroundColor3 = Theme.AccentHighlight
		end
	end)
	return grad, highlight
end

function Utilities.ColorToHex(color)
	local r = math.clamp(math.round(color.R * 255), 0, 255)
	local g = math.clamp(math.round(color.G * 255), 0, 255)
	local b = math.clamp(math.round(color.B * 255), 0, 255)
	return string.format("#%02X%02X%02X", r, g, b)
end

function Utilities.HexToColor(hex)
	local cleaned = string.gsub(tostring(hex or ""), "#", "")
	if #cleaned ~= 6 then
		return nil
	end
	local r = tonumber(string.sub(cleaned, 1, 2), 16)
	local g = tonumber(string.sub(cleaned, 3, 4), 16)
	local b = tonumber(string.sub(cleaned, 5, 6), 16)
	if not r or not g or not b then
		return nil
	end
	return Color3.fromRGB(r, g, b)
end

function Utilities.InputToString(input)
	if input == nil or input == "None" then
		return "None"
	end
	if typeof(input) == "EnumItem" then
		if input.EnumType == Enum.UserInputType then
			local map = {
				[Enum.UserInputType.MouseButton1] = "M1",
				[Enum.UserInputType.MouseButton2] = "M2",
				[Enum.UserInputType.MouseButton3] = "M3",
			}
			return map[input] or input.Name
		elseif input.EnumType == Enum.KeyCode then
			local shortNames = {
				LeftShift = "LShift",
				RightShift = "RShift",
				LeftControl = "LCtrl",
				RightControl = "RCtrl",
				LeftAlt = "LAlt",
				RightAlt = "RAlt",
				CapsLock = "Caps",
				Backspace = "Back",
				Escape = "Esc",
				Insert = "Ins",
				Delete = "Del",
				PageUp = "PgUp",
				PageDown = "PgDn",
				Unknown = "None",
			}
			return shortNames[input.Name] or input.Name
		end
	end
	return tostring(input)
end

function Utilities.StringToInput(str)
	if not str or str == "" or str == "None" then
		return nil
	end
	local mouseMap = {
		M1 = Enum.UserInputType.MouseButton1,
		M2 = Enum.UserInputType.MouseButton2,
		M3 = Enum.UserInputType.MouseButton3,
		MouseButton1 = Enum.UserInputType.MouseButton1,
		MouseButton2 = Enum.UserInputType.MouseButton2,
		MouseButton3 = Enum.UserInputType.MouseButton3,
	}
	if mouseMap[str] then
		return mouseMap[str]
	end
	local reverseKey = {
		LShift = "LeftShift",
		RShift = "RightShift",
		LCtrl = "LeftControl",
		RCtrl = "RightControl",
		LAlt = "LeftAlt",
		RAlt = "RightAlt",
		Caps = "CapsLock",
		Back = "Backspace",
		Esc = "Escape",
		Ins = "Insert",
		Del = "Delete",
		PgUp = "PageUp",
		PgDn = "PageDown",
	}
	local enumName = reverseKey[str] or str
	local ok, kc = pcall(function()
		return Enum.KeyCode[enumName]
	end)
	if ok and kc then
		return kc
	end
	return nil
end

function Utilities.RoundStep(value, step, minVal, maxVal)
	local s = step or 1
	local snapped = math.round((value - minVal) / s) * s + minVal
	local clamped = math.clamp(snapped, minVal, maxVal)
	local inv = 1 / s
	if s < 1 then
		return math.round(clamped * 1000) / 1000
	end
	return math.round(clamped * inv) / inv
end

function Utilities.UpdateScrollCanvas(scrollFrame, layout, extra)
	local function recalc()
		scrollFrame.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + (extra or 8))
	end
	Utilities.Track(layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(recalc))
	recalc()
end

function Utilities.GetGuiParent()
	return Services.CoreGui
end

function Utilities.RegisterFlag(flag, entry)
	if flag and flag ~= "" then
		State.Flags[flag] = entry
	end
end

function Utilities.IsValidAsset(icon)
	return type(icon) == "string" and icon ~= "" and icon ~= "rbxassetid://0"
end

function Utilities.LoadWeaponFont()
	if State.WeaponFontAttempted then
		return State.WeaponFont
	end
	State.WeaponFontAttempted = true
	local ok, loadedFont = pcall(function()
		local getAsset = getcustomasset or getsynasset
		if not getAsset or not writefile then
			return nil
		end
		local ttfPath = "fatality_undefeated.ttf"
		local jsonPath = "fatality_undefeated.json"
		if not isfile or not isfile(ttfPath) then
			local raw = game:HttpGet("https://raw.githubusercontent.com/AJWOLF321/Misc/main/Assets/undefeated.ttf")
			if type(raw) == "string" and #raw > 100 then
				writefile(ttfPath, raw)
			end
		end
		local ttfUri = getAsset(ttfPath)
		if type(ttfUri) ~= "string" or ttfUri == "" then
			return nil
		end
		local payload = Services.HttpService:JSONEncode({
			name = "Undefeated",
			faces = {
				{
					name = "Regular",
					weight = 400,
					style = "normal",
					assetId = ttfUri,
				},
			},
		})
		writefile(jsonPath, payload)
		local jsonUri = getAsset(jsonPath)
		return Font.new(jsonUri, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	end)
	if ok and loadedFont then
		State.WeaponFont = loadedFont
	end
	return State.WeaponFont
end

function Utilities.LoadRemoteImage(source, cacheName)
	if type(source) ~= "string" or source == "" or source == "rbxassetid://0" then
		return nil
	end
	if string.sub(source, 1, 13) == "rbxassetid://" then
		return source
	end
	local ok, assetUri = pcall(function()
		local getAsset = getcustomasset or getsynasset
		if not getAsset or not writefile then
			return nil
		end
		local filePath = cacheName or "fatality_remote_image.png"
		if not isfile or not isfile(filePath) then
			local raw = game:HttpGet(source)
			if type(raw) == "string" and #raw > 64 then
				writefile(filePath, raw)
			end
		end
		local uri = getAsset(filePath)
		if type(uri) == "string" and uri ~= "" then
			return uri
		end
		return nil
	end)
	if ok and assetUri then
		return assetUri
	end
	return nil
end

function Utilities.ApplySubtleBottomGlow(frame)
	frame.BackgroundColor3 = Theme.Accent
	frame.BackgroundTransparency = 1
	local grad = Utilities.Create("UIGradient", {
		Parent = frame,
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 1.00),
			NumberSequenceKeypoint.new(0.35, 0.94),
			NumberSequenceKeypoint.new(1.00, 0.72),
		}),
	})
	Utilities.OnThemeChanged(function()
		if frame and frame.Parent then
			frame.BackgroundColor3 = Theme.Accent
		end
	end)
	return grad
end

function Utilities.IsInsideGui(guiObject, pos)
	if not guiObject or not guiObject.Visible then
		return false
	end
	local absPos = guiObject.AbsolutePosition
	local absSize = guiObject.AbsoluteSize
	return pos.X >= absPos.X and pos.X <= absPos.X + absSize.X and pos.Y >= absPos.Y and pos.Y <= absPos.Y + absSize.Y
end

local Widgets = {}

function Widgets.ClosePopups()
	if State.ActiveDropdown then
		State.ActiveDropdown.Close()
		State.ActiveDropdown = nil
	end
	if State.ActiveColorPicker then
		State.ActiveColorPicker.Close()
		State.ActiveColorPicker = nil
	end
	if State.ActiveKeybindMenu then
		State.ActiveKeybindMenu.Close()
		State.ActiveKeybindMenu = nil
	end
end

function Widgets.CreateKeybindMenuPopup()
	local modes = { "ALWAYS ON", "HOLD", "TOGGLE", "FORCE OFF" }
	local popup = Utilities.Create("Frame", {
		Parent = State.OverlayLayer,
		Size = UDim2.fromOffset(92, 0),
		BackgroundColor3 = Theme.GroupboxBg,
		BackgroundTransparency = Theme.PopupAlpha,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 115,
	})
	local popupStroke = Utilities.ApplyBorder(popup, Theme.GroupboxBorder, 1)

	Utilities.Create("UIListLayout", {
		Parent = popup,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local currentOwner = nil
	local modeButtons = {}

	local function refreshModes(activeMode)
		for modeName, btn in pairs(modeButtons) do
			local active = modeName == activeMode
			btn.TextColor3 = active and Theme.Accent or Theme.TextRegular
			btn.Font = active and Theme.FontSemibold or Theme.FontRegular
			btn.BackgroundTransparency = 1
		end
	end

	local controller = {}
	controller.Frame = popup

	function controller.GetOwner()
		return currentOwner
	end

	function controller.Close()
		popup.Visible = false
		currentOwner = nil
	end

	for idx, modeName in ipairs(modes) do
		local btn = Utilities.Create("TextButton", {
			Parent = popup,
			Size = UDim2.new(1, 0, 0, 20),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Theme.FontRegular,
			TextSize = 11,
			TextColor3 = Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = "  " .. modeName,
			LayoutOrder = idx,
			ZIndex = 116,
		})
		modeButtons[modeName] = btn

		Utilities.OnThemeChanged(function()
			if btn and btn.Parent then
				btn.BackgroundColor3 = Theme.RecessedBg
				outerStroke.Color = Theme.RecessedBorder
				btnLabel.TextColor3 = Theme.TextActive
			end
		end)

		Utilities.Track(btn.MouseEnter:Connect(function()
			local isActive = currentOwner and currentOwner.GetMode() == modeName
			if not isActive then
				Utilities.Tween(btn, 0.08, { TextColor3 = Theme.TextActive })
			end
		end))

		Utilities.Track(btn.MouseLeave:Connect(function()
			local isActive = currentOwner and currentOwner.GetMode() == modeName
			if not isActive then
				Utilities.Tween(btn, 0.08, { TextColor3 = Theme.TextRegular })
			end
		end))

		Utilities.Track(btn.MouseButton1Click:Connect(function()
			if currentOwner then
				currentOwner.SetMode(modeName)
			end
			controller.Close()
			State.ActiveKeybindMenu = nil
		end))
	end

	function controller.Open(owner, anchorObj, activeMode, holdOnly)
		if State.ActiveDropdown then
			State.ActiveDropdown.Close()
			State.ActiveDropdown = nil
		end
		if State.ActiveColorPicker then
			State.ActiveColorPicker.Close()
			State.ActiveColorPicker = nil
		end
		if currentOwner == owner and popup.Visible then
			controller.Close()
			State.ActiveKeybindMenu = nil
			return
		end
		currentOwner = owner
		local visCount = 0
		for modeName, btn in pairs(modeButtons) do
			local allow = (not holdOnly) or (modeName == "HOLD")
			btn.Visible = allow
			if allow then
				visCount = visCount + 1
			end
		end
		refreshModes(holdOnly and "HOLD" or (activeMode or "TOGGLE"))

		local overlayPos = State.OverlayLayer.AbsolutePosition
		local aPos = anchorObj.AbsolutePosition
		local aSize = anchorObj.AbsoluteSize
		local popX = aPos.X - overlayPos.X
		local popY = (aPos.Y - overlayPos.Y) + aSize.Y + 2
		local targetH = math.max(20, visCount * 20)

		popup.Position = UDim2.fromOffset(popX, popY)
		popup.Size = UDim2.fromOffset(92, targetH)
		popup.Visible = true
		State.ActiveKeybindMenu = controller
	end

	Utilities.OnThemeChanged(function()
		if popup and popup.Parent then
			popup.BackgroundColor3 = Theme.GroupboxBg
			popup.BackgroundTransparency = Theme.PopupAlpha
			popupStroke.Color = Theme.GroupboxBorder
			refreshModes(currentOwner and currentOwner.GetMode() or "TOGGLE")
		end
	end)

	return controller
end

function Widgets.CreateColorPickerPopup()
	local popup = Utilities.Create("Frame", {
		Parent = State.OverlayLayer,
		Size = UDim2.fromOffset(216, 276),
		BackgroundColor3 = Theme.GroupboxBg,
		BackgroundTransparency = Theme.PopupAlpha,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 120,
	})
	local popupStroke = Utilities.ApplyBorder(popup, Theme.GroupboxBorder, 1)

	local shadow = Utilities.Create("Frame", {
		Parent = popup,
		Size = UDim2.new(1, 4, 1, 4),
		Position = UDim2.fromOffset(-2, -2),
		BackgroundColor3 = Theme.PopupShadow,
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		ZIndex = 119,
	})

	local svBox = Utilities.Create("TextButton", {
		Parent = popup,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(196, 170),
		Position = UDim2.fromOffset(10, 10),
		BackgroundColor3 = Color3.fromHSV(0, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 121,
	})
	local svStroke = Utilities.ApplyBorder(svBox, Theme.RecessedBorder, 1)

	local satOverlay = Utilities.Create("Frame", {
		Parent = svBox,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 122,
	})
	Utilities.Create("UIGradient", {
		Parent = satOverlay,
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 1, 1)),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})

	local valOverlay = Utilities.Create("Frame", {
		Parent = svBox,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 123,
	})
	Utilities.Create("UIGradient", {
		Parent = valOverlay,
		Rotation = 90,
		Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.new(0, 0, 0)),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
	})

	local svCursor = Utilities.Create("Frame", {
		Parent = svBox,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(6, 6),
		Position = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 125,
	})
	local svCursorStroke = Utilities.ApplyBorder(svCursor, Theme.TextActive, 1)

	local hueBar = Utilities.Create("TextButton", {
		Parent = popup,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(196, 12),
		Position = UDim2.fromOffset(10, 188),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 121,
	})
	local hueBarStroke = Utilities.ApplyBorder(hueBar, Theme.RecessedBorder, 1)
	Utilities.Create("UIGradient", {
		Parent = hueBar,
		Rotation = 0,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
			ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
			ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
			ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
		}),
	})

	local hueCursor = Utilities.Create("Frame", {
		Parent = hueBar,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(4, 16),
		Position = UDim2.new(0, 0, 0.5, 0),
		BackgroundColor3 = Theme.AccentTop,
		BorderSizePixel = 0,
		ZIndex = 125,
	})
	local hueCursorStroke = Utilities.ApplyBorder(hueCursor, Theme.WindowBase, 1)

	local alphaBar = Utilities.Create("TextButton", {
		Parent = popup,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(196, 12),
		Position = UDim2.fromOffset(10, 208),
		BackgroundColor3 = Theme.RecessedBg,
		BorderSizePixel = 0,
		ZIndex = 121,
	})
	local alphaBarStroke = Utilities.ApplyBorder(alphaBar, Theme.RecessedBorder, 1)

	local checkerContainer = Utilities.Create("Frame", {
		Parent = alphaBar,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.CheckerA,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 121,
	})
	local checkerCells = {}
	for cx = 0, 32 do
		for cy = 0, 1 do
			if (cx + cy) % 2 == 0 then
				table.insert(checkerCells, Utilities.Create("Frame", {
					Parent = checkerContainer,
					Position = UDim2.fromOffset(cx * 6, cy * 6),
					Size = UDim2.fromOffset(6, 6),
					BackgroundColor3 = Theme.CheckerB,
					BorderSizePixel = 0,
					ZIndex = 121,
				}))
			end
		end
	end

	local alphaFill = Utilities.Create("Frame", {
		Parent = alphaBar,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 122,
	})
	local alphaGrad = Utilities.Create("UIGradient", {
		Parent = alphaFill,
		Color = ColorSequence.new(Theme.Accent, Theme.Accent),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
	})

	local alphaCursor = Utilities.Create("Frame", {
		Parent = alphaBar,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(4, 16),
		Position = UDim2.new(1, 0, 0.5, 0),
		BackgroundColor3 = Theme.AccentTop,
		BorderSizePixel = 0,
		ZIndex = 125,
	})
	local alphaCursorStroke = Utilities.ApplyBorder(alphaCursor, Theme.WindowBase, 1)

	local rainbowEnabled = false
	local currentRainbowSpeed = 25
	local actionButtons = {}

	local rainbowRow = Utilities.Create("TextButton", {
		Parent = popup,
		Text = "",
		AutoButtonColor = false,
		Position = UDim2.fromOffset(10, 227),
		Size = UDim2.fromOffset(196, 16),
		BackgroundTransparency = 1,
		ZIndex = 121,
	})
	local rainbowBox = Utilities.Create("Frame", {
		Parent = rainbowRow,
		Position = UDim2.fromOffset(0, 2),
		Size = UDim2.fromOffset(12, 12),
		BackgroundColor3 = Theme.RecessedBg,
		BorderSizePixel = 0,
		ZIndex = 121,
	})
	local rainbowStroke = Utilities.ApplyBorder(rainbowBox, Theme.RecessedBorder, 1)
	local rainbowFill = Utilities.Create("Frame", {
		Parent = rainbowBox,
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 122,
	})
	Utilities.ApplyPinkGradient(rainbowFill, true)
	local rainbowLabel = Utilities.Create("TextLabel", {
		Parent = rainbowRow,
		Position = UDim2.fromOffset(19, 0),
		Size = UDim2.new(1, -19, 1, 0),
		BackgroundTransparency = 1,
		Font = Theme.FontRegular,
		TextSize = 12,
		TextColor3 = Theme.TextRegular,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "Rainbow",
		ZIndex = 121,
	})

	local speedRow = Utilities.Create("Frame", {
		Parent = popup,
		Position = UDim2.fromOffset(10, 246),
		Size = UDim2.fromOffset(196, 15),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 121,
	})
	local speedLabel = Utilities.Create("TextLabel", {
		Parent = speedRow,
		Size = UDim2.fromOffset(74, 15),
		BackgroundTransparency = 1,
		Font = Theme.FontRegular,
		TextSize = 11,
		TextColor3 = Theme.TextRegular,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = "Speed",
		ZIndex = 121,
	})
	local speedTrack = Utilities.Create("TextButton", {
		Parent = speedRow,
		Text = "",
		AutoButtonColor = false,
		Position = UDim2.fromOffset(80, 1),
		Size = UDim2.fromOffset(116, 13),
		BackgroundColor3 = Theme.RecessedBg,
		BackgroundTransparency = Theme.RecessedAlpha,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 121,
	})
	local speedStroke = Utilities.ApplyBorder(speedTrack, Theme.RecessedBorder, 1)
	local speedFill = Utilities.Create("Frame", {
		Parent = speedTrack,
		Size = UDim2.fromScale(0.1, 1),
		BorderSizePixel = 0,
		ZIndex = 122,
	})
	Utilities.ApplyPinkGradient(speedFill, true)
	local speedValText = Utilities.Create("TextLabel", {
		Parent = speedTrack,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Font = Theme.FontSemibold,
		TextSize = 10,
		TextColor3 = Theme.TextActive,
		Text = "25%",
		ZIndex = 124,
	})

	local hexInput = Utilities.Create("TextBox", {
		Parent = popup,
		Size = UDim2.fromOffset(76, 20),
		Position = UDim2.fromOffset(130, 248),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Font = Theme.FontSemibold,
		TextSize = 11,
		TextColor3 = Theme.TextRegular,
		TextXAlignment = Enum.TextXAlignment.Right,
		Text = "#EB055A",
		ClearTextOnFocus = false,
		ZIndex = 121,
	})

	local rainbowHovered = false
	local function updateRainbowVisual()
		rainbowFill.Visible = rainbowEnabled
		rainbowLabel.TextColor3 = (rainbowEnabled or rainbowHovered) and Theme.TextActive or Theme.TextRegular
		rainbowStroke.Color = rainbowHovered and Theme.Accent or Theme.RecessedBorder
		speedRow.Visible = rainbowEnabled
		local actY = rainbowEnabled and 266 or 248
		popup.Size = UDim2.fromOffset(216, rainbowEnabled and 294 or 276)
		hexInput.Position = UDim2.fromOffset(130, actY)
		for _, ab in ipairs(actionButtons) do
			ab.Position = UDim2.fromOffset(ab.Position.X.Offset, actY)
		end
		local pct = math.clamp((currentRainbowSpeed - 5) / 195, 0, 1)
		speedFill.Size = UDim2.fromScale(pct, 1)
		speedFill.Visible = pct > 0
		speedValText.Text = tostring(currentRainbowSpeed) .. "%"
	end

	Utilities.Track(rainbowRow.MouseEnter:Connect(function()
		rainbowHovered = true
		updateRainbowVisual()
	end))

	Utilities.Track(rainbowRow.MouseLeave:Connect(function()
		rainbowHovered = false
		updateRainbowVisual()
	end))

	Utilities.Track(speedTrack.MouseEnter:Connect(function()
		Utilities.Tween(speedStroke, 0.1, { Color = Theme.HoverBorder })
	end))

	Utilities.Track(speedTrack.MouseLeave:Connect(function()
		if State.ActivePickerDrag ~= "RainbowSpeed" then
			Utilities.Tween(speedStroke, 0.1, { Color = Theme.RecessedBorder })
		end
	end))

	local function createPickerAction(xPos, btnText, onClick)
		local actBtn = Utilities.Create("TextButton", {
			Parent = popup,
			Position = UDim2.fromOffset(xPos, 248),
			Size = UDim2.fromOffset(56, 20),
			BackgroundColor3 = Theme.RecessedBg,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 121,
		})
		table.insert(actionButtons, actBtn)
		local actStroke = Utilities.ApplyBorder(actBtn, Theme.RecessedBorder, 1)
		local actFill = Utilities.Create("Frame", {
			Parent = actBtn,
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
			ZIndex = 122,
		})
		local grad = Utilities.ApplyPinkGradient(actFill, true)
		local actLbl = Utilities.Create("TextLabel", {
			Parent = actBtn,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 11,
			TextColor3 = Theme.TextActive,
			Text = btnText,
			ZIndex = 124,
		})
		Utilities.OnThemeChanged(function()
			if actBtn and actBtn.Parent then
				actBtn.BackgroundColor3 = Theme.RecessedBg
				actStroke.Color = Theme.RecessedBorder
				actLbl.TextColor3 = Theme.TextActive
			end
		end)
		Utilities.Track(actBtn.MouseEnter:Connect(function()
			Utilities.Tween(actStroke, 0.1, { Color = Theme.RecessedBorderHover })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentHighlight),
				ColorSequenceKeypoint.new(1, Theme.Accent),
			})
		end))
		Utilities.Track(actBtn.MouseLeave:Connect(function()
			Utilities.Tween(actStroke, 0.1, { Color = Theme.RecessedBorder })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end))
		Utilities.Track(actBtn.MouseButton1Click:Connect(onClick))
	end

	Utilities.OnThemeChanged(function()
		if popup and popup.Parent then
			popup.BackgroundColor3 = Theme.GroupboxBg
			popup.BackgroundTransparency = Theme.PopupAlpha
			popupStroke.Color = Theme.GroupboxBorder
			shadow.BackgroundColor3 = Theme.PopupShadow
			svStroke.Color = Theme.RecessedBorder
			svCursorStroke.Color = Theme.TextActive
			hueBarStroke.Color = Theme.RecessedBorder
			hueCursor.BackgroundColor3 = Theme.AccentTop
			hueCursorStroke.Color = Theme.WindowBase
			alphaBar.BackgroundColor3 = Theme.RecessedBg
			alphaBarStroke.Color = Theme.RecessedBorder
			checkerContainer.BackgroundColor3 = Theme.CheckerA
			for _, cell in ipairs(checkerCells) do
				cell.BackgroundColor3 = Theme.CheckerB
			end
			alphaCursor.BackgroundColor3 = Theme.AccentTop
			alphaCursorStroke.Color = Theme.WindowBase
			rainbowBox.BackgroundColor3 = Theme.RecessedBg
			speedLabel.TextColor3 = Theme.TextRegular
			speedTrack.BackgroundColor3 = Theme.RecessedBg
			speedTrack.BackgroundTransparency = Theme.RecessedAlpha
			speedStroke.Color = Theme.RecessedBorder
			speedValText.TextColor3 = Theme.TextActive
			updateRainbowVisual()
			hexInput.TextColor3 = Theme.TextRegular
		end
	end)

	local currentH, currentS, currentV = 0.94, 0.97, 0.92
	local currentAlpha = 1
	local currentOwner = nil

	local function refreshVisuals(skipHexUpdate, skipOwnerPush)
		local col = Color3.fromHSV(currentH, currentS, currentV)
		svBox.BackgroundColor3 = Color3.fromHSV(currentH, 1, 1)
		svCursor.Position = UDim2.fromScale(currentS, 1 - currentV)
		hueCursor.Position = UDim2.new(currentH, 0, 0.5, 0)
		alphaCursor.Position = UDim2.new(currentAlpha, 0, 0.5, 0)
		alphaGrad.Color = ColorSequence.new(col, col)
		local pct = math.clamp((currentRainbowSpeed - 5) / 195, 0, 1)
		speedFill.Size = UDim2.fromScale(pct, 1)
		speedFill.Visible = pct > 0
		speedValText.Text = tostring(currentRainbowSpeed) .. "%"
		if not skipHexUpdate then
			hexInput.Text = Utilities.ColorToHex(col)
		end
		if not skipOwnerPush and currentOwner then
			currentOwner.ApplyFromPicker(col, currentAlpha, rainbowEnabled, currentRainbowSpeed)
		end
	end

	local function updateFromInput(mode, inputPos)
		if mode == "SV" then
			local relX = math.clamp((inputPos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
			local relY = math.clamp((inputPos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
			currentS = relX
			currentV = 1 - relY
			refreshVisuals(false, false)
		elseif mode == "Hue" then
			local relX = math.clamp((inputPos.X - hueBar.AbsolutePosition.X) / math.max(hueBar.AbsoluteSize.X, 1), 0, 1)
			currentH = relX
			refreshVisuals(false, false)
		elseif mode == "Alpha" then
			local relX = math.clamp((inputPos.X - alphaBar.AbsolutePosition.X) / math.max(alphaBar.AbsoluteSize.X, 1), 0, 1)
			currentAlpha = relX
			refreshVisuals(false, false)
		elseif mode == "RainbowSpeed" then
			local relX = math.clamp((inputPos.X - speedTrack.AbsolutePosition.X) / math.max(speedTrack.AbsoluteSize.X, 1), 0, 1)
			currentRainbowSpeed = Utilities.RoundStep(5 + relX * 195, 5, 5, 200)
			refreshVisuals(false, false)
		end
	end

	Utilities.Track(svBox.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.ActivePickerDrag = "SV"
			updateFromInput("SV", input.Position)
		end
	end))

	Utilities.Track(hueBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.ActivePickerDrag = "Hue"
			updateFromInput("Hue", input.Position)
		end
	end))

	Utilities.Track(alphaBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.ActivePickerDrag = "Alpha"
			updateFromInput("Alpha", input.Position)
		end
	end))

	Utilities.Track(speedTrack.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.ActivePickerDrag = "RainbowSpeed"
			Utilities.Tween(speedStroke, 0.1, { Color = Theme.Accent })
			updateFromInput("RainbowSpeed", input.Position)
		end
	end))

	Utilities.Track(Services.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 and State.ActivePickerDrag == "RainbowSpeed" then
			Utilities.Tween(speedStroke, 0.1, { Color = Theme.RecessedBorder })
		end
	end))

	Utilities.Track(rainbowRow.MouseButton1Click:Connect(function()
		rainbowEnabled = not rainbowEnabled
		updateRainbowVisual()
		refreshVisuals(false, false)
	end))

	createPickerAction(10, "Copy", function()
		local col = Color3.fromHSV(currentH, currentS, currentV)
		State.ColorClipboard = {
			Color = col,
			Alpha = currentAlpha,
			Rainbow = rainbowEnabled,
			RainbowSpeed = currentRainbowSpeed,
		}
		pcall(function()
			if setclipboard then
				setclipboard(Utilities.ColorToHex(col))
			end
		end)
	end)

	createPickerAction(70, "Paste", function()
		if State.ColorClipboard then
			currentH, currentS, currentV = State.ColorClipboard.Color:ToHSV()
			currentAlpha = State.ColorClipboard.Alpha or 1
			rainbowEnabled = State.ColorClipboard.Rainbow == true
			currentRainbowSpeed = Utilities.RoundStep(State.ColorClipboard.RainbowSpeed or 25, 5, 5, 200)
			updateRainbowVisual()
			refreshVisuals(false, false)
		end
	end)

	Utilities.Track(hexInput.FocusLost:Connect(function()
		local parsed = Utilities.HexToColor(hexInput.Text)
		if parsed then
			currentH, currentS, currentV = parsed:ToHSV()
			refreshVisuals(false, false)
		else
			hexInput.Text = Utilities.ColorToHex(Color3.fromHSV(currentH, currentS, currentV))
		end
	end))

	local controller = {}
	controller.Frame = popup

	function controller.GetOwner()
		return currentOwner
	end

	function controller.UpdateDrag(pos)
		if State.ActivePickerDrag then
			updateFromInput(State.ActivePickerDrag, pos)
		end
	end

	function controller.SyncRainbow(owner, col)
		if popup.Visible and currentOwner == owner then
			currentH, currentS, currentV = col:ToHSV()
			refreshVisuals(false, true)
		end
	end

	function controller.Open(owner, anchorObj, color, alpha, isRainbow, rainbowSpeed)
		if State.ActiveDropdown then
			State.ActiveDropdown.Close()
			State.ActiveDropdown = nil
		end
		if State.ActiveKeybindMenu then
			State.ActiveKeybindMenu.Close()
			State.ActiveKeybindMenu = nil
		end
		if currentOwner == owner and popup.Visible then
			controller.Close()
			State.ActiveColorPicker = nil
			return
		end
		currentOwner = owner
		currentH, currentS, currentV = color:ToHSV()
		currentAlpha = alpha or 1
		rainbowEnabled = isRainbow == true
		currentRainbowSpeed = Utilities.RoundStep(rainbowSpeed or 25, 5, 5, 200)
		updateRainbowVisual()

		local guiSize = State.OverlayLayer.AbsoluteSize
		local overlayPos = State.OverlayLayer.AbsolutePosition
		local aPos = anchorObj.AbsolutePosition
		local aSize = anchorObj.AbsoluteSize
		local relX = aPos.X - overlayPos.X
		local relY = aPos.Y - overlayPos.Y
		local targetX = math.clamp(relX + aSize.X + 8, 8, math.max(8, guiSize.X - popup.Size.X.Offset - 8))
		if targetX + popup.Size.X.Offset > guiSize.X - 8 then
			targetX = math.max(8, relX - popup.Size.X.Offset - 8)
		end
		local targetY = math.clamp(relY, 8, math.max(8, guiSize.Y - popup.Size.Y.Offset - 8))
		popup.Position = UDim2.fromOffset(targetX, targetY)
		popup.Visible = true
		shadow.Visible = true
		refreshVisuals(false, false)
		State.ActiveColorPicker = controller
	end

	function controller.Close()
		popup.Visible = false
		currentOwner = nil
		State.ActivePickerDrag = nil
	end

	return controller
end

function Widgets.CreateColorSwatch(parent, defaultColor, defaultAlpha, callback, zBase)
	local currentColor = defaultColor or Theme.Accent
	local currentAlpha = defaultAlpha or 1
	local rainbowActive = false
	local rainbowSpeed = 25
	local rainbowH, rainbowS, rainbowV = currentColor:ToHSV()

	local swatch = Utilities.Create("TextButton", {
		Parent = parent,
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(32, 13),
		BackgroundColor3 = Theme.CheckerA,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = zBase or 4,
	})
	local swatchStroke = Utilities.ApplyBorder(swatch, Theme.RecessedBorder, 1)

	local swatchCells = {}
	for cx = 0, 7 do
		for cy = 0, 2 do
			if (cx + cy) % 2 == 0 then
				table.insert(swatchCells, Utilities.Create("Frame", {
					Parent = swatch,
					Position = UDim2.fromOffset(cx * 4, cy * 4),
					Size = UDim2.fromOffset(4, 4),
					BackgroundColor3 = Theme.CheckerB,
					BorderSizePixel = 0,
					ZIndex = zBase or 4,
				}))
			end
		end
	end

	Utilities.OnThemeChanged(function()
		if swatch and swatch.Parent then
			swatch.BackgroundColor3 = Theme.CheckerA
			swatchStroke.Color = Theme.RecessedBorder
			for _, cell in ipairs(swatchCells) do
				cell.BackgroundColor3 = Theme.CheckerB
			end
		end
	end)

	local colorFill = Utilities.Create("Frame", {
		Parent = swatch,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = currentColor,
		BackgroundTransparency = 1 - currentAlpha,
		BorderSizePixel = 0,
		ZIndex = (zBase or 4) + 1,
	})

	Utilities.Create("UIGradient", {
		Parent = colorFill,
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(175, 175, 175)),
		}),
	})

	local obj = {}
	obj.Button = swatch

	function obj.ApplyFromPicker(col, alpha, isRainbow, speed)
		currentColor = col
		currentAlpha = alpha or 1
		rainbowActive = isRainbow == true
		if speed ~= nil then
			rainbowSpeed = Utilities.RoundStep(speed, 5, 5, 200)
		end
		rainbowH, rainbowS, rainbowV = currentColor:ToHSV()
		colorFill.BackgroundColor3 = currentColor
		colorFill.BackgroundTransparency = 1 - currentAlpha
		if callback then
			callback(currentColor, currentAlpha)
		end
	end

	function obj.Set(col, alpha, isRainbow, speed)
		if typeof(col) == "Color3" then
			currentColor = col
			currentAlpha = alpha or currentAlpha
			if isRainbow ~= nil then
				rainbowActive = isRainbow == true
			end
			if speed ~= nil then
				rainbowSpeed = Utilities.RoundStep(speed, 5, 5, 200)
			end
			rainbowH, rainbowS, rainbowV = currentColor:ToHSV()
			colorFill.BackgroundColor3 = currentColor
			colorFill.BackgroundTransparency = 1 - currentAlpha
			if callback then
				callback(currentColor, currentAlpha)
			end
		end
	end

	function obj.Get()
		return currentColor, currentAlpha
	end

	function obj.GetRainbow()
		return rainbowActive
	end

	function obj.GetRainbowSpeed()
		return rainbowSpeed
	end

	function obj.StepRainbow(dt)
		if not rainbowActive then
			return
		end
		rainbowH = (rainbowH + dt * ((rainbowSpeed or 25) / 100)) % 1
		currentColor = Color3.fromHSV(rainbowH, math.max(rainbowS, 0.75), math.max(rainbowV, 0.85))
		colorFill.BackgroundColor3 = currentColor
		if State.ColorPickerPopup then
			State.ColorPickerPopup.SyncRainbow(obj, currentColor)
		end
		if callback then
			callback(currentColor, currentAlpha)
		end
	end

	table.insert(State.Swatches, obj)

	Utilities.Track(swatch.MouseEnter:Connect(function()
		Utilities.Tween(swatchStroke, 0.1, { Color = Theme.HoverBorder })
	end))

	Utilities.Track(swatch.MouseLeave:Connect(function()
		Utilities.Tween(swatchStroke, 0.1, { Color = Theme.RecessedBorder })
	end))

	Utilities.Track(swatch.MouseButton1Click:Connect(function()
		if State.ColorPickerPopup then
			State.ColorPickerPopup.Open(obj, swatch, currentColor, currentAlpha, rainbowActive, rainbowSpeed)
		end
	end))

	return obj
end

function Widgets.CreateKeybindBadge(parent, defaultKey, callback, zBase, defaultMode, stateCallback, holdOnly)
	local currentKey = defaultKey
	local currentMode = holdOnly and "HOLD" or string.upper(tostring(defaultMode or "TOGGLE"))
	local listening = false
	local held = false
	local toggled = false
	local suppressRightMenu = false
	local badgeHovered = false
	local lastReportedActive = nil
	local stateListeners = {}
	if stateCallback then
		table.insert(stateListeners, stateCallback)
	end

	local badge = Utilities.Create("TextButton", {
		Parent = parent,
		AutoButtonColor = false,
		Size = UDim2.fromOffset(34, 14),
		BackgroundColor3 = Theme.KeybindBg,
		BorderSizePixel = 0,
		Font = Theme.FontSemibold,
		TextSize = 10,
		TextColor3 = Theme.TextActive,
		Text = "",
		ZIndex = zBase or 4,
	})
	local stroke = Utilities.ApplyBorder(badge, Theme.RecessedBorder, 1)

	local function resizeBadge()
		local display = ""
		if listening then
			display = "..."
		elseif currentKey ~= nil then
			local keyText = Utilities.InputToString(currentKey)
			if keyText ~= "None" then
				display = keyText
			end
		end
		badge.Text = display
		if display == "" then
			badge.Size = UDim2.fromOffset(34, 14)
		else
			local bounds = Services.TextService:GetTextSize(display, 10, Theme.FontSemibold, Vector2.new(200, 20))
			badge.Size = UDim2.fromOffset(math.max(34, bounds.X + 12), 14)
		end
	end
	resizeBadge()

	local function updateBadgeAppearance()
		if listening then
			badge.TextColor3 = Theme.Accent
			badge.BackgroundColor3 = Theme.KeybindHoverBg
			stroke.Color = Theme.Accent
		elseif badgeHovered then
			badge.TextColor3 = Theme.TextActive
			Utilities.Tween(badge, 0.1, { BackgroundColor3 = Theme.KeybindBg })
			Utilities.Tween(stroke, 0.1, { Color = Theme.Accent })
		else
			badge.TextColor3 = Theme.TextActive
			Utilities.Tween(badge, 0.1, { BackgroundColor3 = Theme.KeybindBg })
			Utilities.Tween(stroke, 0.1, { Color = Theme.RecessedBorder })
		end
	end

	Utilities.OnThemeChanged(function()
		if badge and badge.Parent then
			updateBadgeAppearance()
		end
	end)

	local obj = {}
	obj.Button = badge

	local function notifyActiveState()
		local isNow = obj.IsActive()
		if lastReportedActive ~= isNow then
			lastReportedActive = isNow
			for _, fn in ipairs(stateListeners) do
				fn(isNow, currentKey, currentMode)
			end
		end
	end

	function obj.OnStateChanged(fn)
		table.insert(stateListeners, fn)
	end

	function obj.SetListening(flag)
		listening = flag
		updateBadgeAppearance()
		resizeBadge()
	end

	function obj.CaptureInput(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
				currentKey = nil
			else
				currentKey = input.KeyCode
			end
		elseif input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.MouseButton2
			or input.UserInputType == Enum.UserInputType.MouseButton3 then
			currentKey = input.UserInputType
			if input.UserInputType == Enum.UserInputType.MouseButton2 then
				suppressRightMenu = true
				task.defer(function()
					suppressRightMenu = false
				end)
			end
		end
		held = false
		toggled = false
		obj.SetListening(false)
		if callback then
			callback(currentKey, currentMode)
		end
		notifyActiveState()
	end

	function obj.Set(keyInput, modeInput)
		if type(keyInput) == "table" then
			currentKey = type(keyInput.Key) == "string" and Utilities.StringToInput(keyInput.Key) or keyInput.Key
			if keyInput.Mode then
				currentMode = string.upper(tostring(keyInput.Mode))
			end
		elseif typeof(keyInput) == "string" then
			currentKey = Utilities.StringToInput(keyInput)
		else
			currentKey = keyInput
		end
		if modeInput then
			currentMode = holdOnly and "HOLD" or string.upper(tostring(modeInput))
		end
		obj.SetListening(false)
		if callback then
			callback(currentKey, currentMode)
		end
		notifyActiveState()
	end

	function obj.Get()
		return currentKey
	end

	function obj.GetMode()
		return currentMode
	end

	function obj.SetMode(mode)
		currentMode = holdOnly and "HOLD" or string.upper(tostring(mode or "TOGGLE"))
		if currentMode == "FORCE OFF" then
			toggled = false
			held = false
		end
		if callback then
			callback(currentKey, currentMode)
		end
		notifyActiveState()
	end

	function obj.IsActive()
		if currentMode == "ALWAYS ON" then
			return true
		elseif currentMode == "FORCE OFF" then
			return false
		elseif currentMode == "HOLD" then
			return held
		elseif currentMode == "TOGGLE" then
			return toggled
		end
		return false
	end

	function obj.HandleInputBegan(input)
		if not currentKey then
			return
		end
		local matched = (input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == currentKey)
			or (input.UserInputType == currentKey)
		if matched then
			held = true
			if currentMode == "TOGGLE" then
				toggled = not toggled
			end
			notifyActiveState()
		end
	end

	function obj.HandleInputEnded(input)
		if not currentKey then
			return
		end
		local matched = (input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == currentKey)
			or (input.UserInputType == currentKey)
		if matched then
			held = false
			notifyActiveState()
		end
	end

	table.insert(State.Keybinds, obj)

	Utilities.Track(badge.MouseEnter:Connect(function()
		badgeHovered = true
		updateBadgeAppearance()
	end))

	Utilities.Track(badge.MouseLeave:Connect(function()
		badgeHovered = false
		updateBadgeAppearance()
	end))

	Utilities.Track(badge.MouseButton1Click:Connect(function()
		if State.ActiveKeybindMenu then
			State.ActiveKeybindMenu.Close()
			State.ActiveKeybindMenu = nil
		end
		if State.ListeningKeybind and State.ListeningKeybind ~= obj then
			State.ListeningKeybind.SetListening(false)
		end
		if listening then
			obj.SetListening(false)
			State.ListeningKeybind = nil
		else
			obj.SetListening(true)
			State.ListeningKeybind = obj
		end
	end))

	Utilities.Track(badge.MouseButton2Click:Connect(function()
		if suppressRightMenu then
			suppressRightMenu = false
			return
		end
		if listening then
			obj.SetListening(false)
			State.ListeningKeybind = nil
		end
		if State.KeybindMenuPopup then
			State.KeybindMenuPopup.Open(obj, badge, currentMode, holdOnly)
		end
	end))

	return obj
end

function Widgets.BuildGroupbox(parentColumn, title, options)
	options = options or {}
	local fixedHeight = options.Height

	local wrapper = Utilities.Create("Frame", {
		Parent = parentColumn,
		Size = UDim2.new(1, 0, 0, fixedHeight or 40),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = false,
		LayoutOrder = options.LayoutOrder or 0,
		ZIndex = 2,
	})

	local bodyFrame = Utilities.Create("Frame", {
		Parent = wrapper,
		Size = UDim2.new(1, 0, 1, -6),
		Position = UDim2.fromOffset(0, 6),
		BackgroundColor3 = Theme.GroupboxBg,
		BackgroundTransparency = Theme.GroupboxAlpha,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 2,
	})

	local leftBorder = Utilities.Create("Frame", {
		Parent = wrapper,
		Position = UDim2.fromOffset(0, 6),
		Size = UDim2.new(0, 1, 1, -6),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	local rightBorder = Utilities.Create("Frame", {
		Parent = wrapper,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 6),
		Size = UDim2.new(0, 1, 1, -6),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	local bottomBorder = Utilities.Create("Frame", {
		Parent = wrapper,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	local topLeftBorder = Utilities.Create("Frame", {
		Parent = wrapper,
		Position = UDim2.fromOffset(0, 6),
		Size = UDim2.fromOffset(9, 1),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	local topRightBorder = Utilities.Create("Frame", {
		Parent = wrapper,
		Position = UDim2.fromOffset(60, 6),
		Size = UDim2.new(1, -60, 0, 1),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 3,
	})

	local titleCutout = Utilities.Create("TextLabel", {
		Parent = wrapper,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 14),
		Position = UDim2.fromOffset(10, -1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Font = Theme.FontSemibold,
		TextSize = 13,
		TextColor3 = Theme.TextActive,
		Text = title,
		TextXAlignment = Enum.TextXAlignment.Center,
		ZIndex = 4,
	})
	Utilities.Create("UIPadding", {
		Parent = titleCutout,
		PaddingLeft = UDim.new(0, 4),
		PaddingRight = UDim.new(0, 4),
	})
	local function updateTopBorderGap()
		local bounds = Services.TextService:GetTextSize(titleCutout.Text, 13, Theme.FontSemibold, Vector2.new(300, 20))
		local titleW = math.max(titleCutout.AbsoluteSize.X, bounds.X + 8)
		local gapEnd = 10 + titleW + 2
		topRightBorder.Position = UDim2.fromOffset(gapEnd, 6)
		topRightBorder.Size = UDim2.new(1, -gapEnd, 0, 1)
	end
	updateTopBorderGap()
	Utilities.Track(titleCutout:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateTopBorderGap))
	Utilities.Track(titleCutout:GetPropertyChangedSignal("Text"):Connect(updateTopBorderGap))
	Utilities.OnThemeChanged(function()
		if bodyFrame and bodyFrame.Parent then
			bodyFrame.BackgroundColor3 = Theme.GroupboxBg
			bodyFrame.BackgroundTransparency = Theme.GroupboxAlpha
			leftBorder.BackgroundColor3 = Theme.GroupboxBorder
			rightBorder.BackgroundColor3 = Theme.GroupboxBorder
			bottomBorder.BackgroundColor3 = Theme.GroupboxBorder
			topLeftBorder.BackgroundColor3 = Theme.GroupboxBorder
			topRightBorder.BackgroundColor3 = Theme.GroupboxBorder
			titleCutout.TextColor3 = Theme.TextActive
		end
	end)

	local container = Utilities.Create("Frame", {
		Parent = bodyFrame,
		Size = UDim2.new(1, -20, 1, -18),
		Position = UDim2.fromOffset(10, 12),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 3,
	})

	local listLayout = Utilities.Create("UIListLayout", {
		Parent = container,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, options.ItemPadding or 7),
	})

	local function refreshHeight()
		if not fixedHeight then
			local targetH = listLayout.AbsoluteContentSize.Y + 28
			wrapper.Size = UDim2.new(1, 0, 0, math.max(36, targetH))
		end
	end
	if not fixedHeight then
		Utilities.Track(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refreshHeight))
	end

	local groupbox = {}
	groupbox.Frame = wrapper
	groupbox.Body = bodyFrame
	groupbox.Container = container
	groupbox.TitleLabel = titleCutout

	local function bindDependency(widgetObj, uiFrame, dependsOpt)
		widgetObj.Frame = uiFrame
		function widgetObj:SetVisible(state)
			uiFrame.Visible = (state == true)
			refreshHeight()
		end
		if not dependsOpt then
			return
		end
		local function evaluate()
			if type(dependsOpt) == "function" then
				return dependsOpt() == true
			elseif type(dependsOpt) == "table" then
				if dependsOpt.Get then
					return dependsOpt:Get() == true
				end
				local ctrl = dependsOpt.Control
				if ctrl and ctrl.Get then
					local val = ctrl:Get()
					if dependsOpt.Predicate then
						return dependsOpt.Predicate(val) == true
					elseif dependsOpt.NotValue ~= nil then
						return val ~= dependsOpt.NotValue
					elseif type(dependsOpt.Value) == "table" then
						if type(val) == "table" then
							for _, candidate in ipairs(dependsOpt.Value) do
								if table.find(val, candidate) then
									return true
								end
							end
							return false
						end
						return table.find(dependsOpt.Value, val) ~= nil
					elseif dependsOpt.Value ~= nil then
						if type(val) == "table" then
							return table.find(val, dependsOpt.Value) ~= nil
						end
						return val == dependsOpt.Value
					end
					return val == true
				end
			end
			return true
		end
		local function syncVisibility()
			widgetObj:SetVisible(evaluate())
		end
		if type(dependsOpt) == "table" then
			if dependsOpt.OnChanged then
				dependsOpt:OnChanged(syncVisibility)
			elseif dependsOpt.Control and dependsOpt.Control.OnChanged then
				dependsOpt.Control:OnChanged(syncVisibility)
			end
		end
		syncVisibility()
	end

	function groupbox:SetTitle(newTitle)
		titleCutout.Text = tostring(newTitle)
	end

	function groupbox:AddMultiDropdown(opts)
		opts = opts or {}
		opts.Multi = true
		return groupbox:AddDropdown(opts)
	end

	function groupbox:AddDependency(control, condition)
		local depSpec = control
		if condition ~= nil then
			if type(condition) == "function" then
				depSpec = { Control = control, Predicate = condition }
			else
				depSpec = { Control = control, Value = condition }
			end
		end
		local proxy = {}
		function proxy:AddToggle(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddToggle(subOpts)
		end
		function proxy:AddSlider(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddSlider(subOpts)
		end
		function proxy:AddDropdown(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddDropdown(subOpts)
		end
		function proxy:AddMultiDropdown(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			subOpts.Multi = true
			return groupbox:AddDropdown(subOpts)
		end
		function proxy:AddButton(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddButton(subOpts)
		end
		function proxy:AddTextBox(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddTextBox(subOpts)
		end
		function proxy:AddColorPicker(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddColorPicker(subOpts)
		end
		function proxy:AddKeybind(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddKeybind(subOpts)
		end
		function proxy:AddLabel(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = depSpec
			return groupbox:AddLabel(subOpts)
		end
		return proxy
	end

	function groupbox:AddToggle(opts)
		opts = opts or {}
		local enabled = opts.Default == true
		local callback = opts.Callback
		local flag = opts.Flag

		local row = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local clickArea = Utilities.Create("TextButton", {
			Parent = row,
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local box = Utilities.Create("Frame", {
			Parent = row,
			Size = UDim2.fromOffset(12, 12),
			Position = UDim2.fromOffset(0, 2),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.RecessedAlpha,
			BorderSizePixel = 0,
			ZIndex = 3,
		})
		local boxStroke = Utilities.ApplyBorder(box, Theme.RecessedBorder, 1)

		local fill = Utilities.Create("Frame", {
			Parent = box,
			Size = UDim2.new(1, -2, 1, -2),
			Position = UDim2.fromOffset(1, 1),
			BorderSizePixel = 0,
			Visible = enabled,
			ZIndex = 4,
		})
		Utilities.ApplyPinkGradient(fill, true)

		local label = Utilities.Create("TextLabel", {
			Parent = row,
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.fromOffset(19, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = enabled and Theme.TextActive or Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = opts.Text or "Toggle",
			ZIndex = 3,
		})

		local rightTray = Utilities.Create("Frame", {
			Parent = row,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.fromOffset(0, 14),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 4,
		})
		Utilities.Create("UIListLayout", {
			Parent = rightTray,
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 5),
		})

		Utilities.Track(rightTray:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			local padRight = rightTray.AbsoluteSize.X > 0 and (rightTray.AbsoluteSize.X + 24) or 20
			label.Size = UDim2.new(1, -padRight, 1, 0)
			local clickTrim = rightTray.AbsoluteSize.X > 0 and (rightTray.AbsoluteSize.X + 4) or 0
			clickArea.Size = UDim2.new(1, -clickTrim, 1, 0)
		end))

		local hovered = false
		local function updateVisual()
			fill.Visible = enabled
			local targetColor = enabled and Theme.TextActive or (hovered and Theme.TextActive or Theme.TextRegular)
			local targetBorder = (enabled or hovered) and Theme.Accent or Theme.RecessedBorder
			Utilities.Tween(label, 0.1, { TextColor3 = targetColor })
			Utilities.Tween(boxStroke, 0.1, { Color = targetBorder })
		end

		Utilities.OnThemeChanged(function()
			if row and row.Parent then
				box.BackgroundColor3 = Theme.RecessedBg
				box.BackgroundTransparency = Theme.RecessedAlpha
				updateVisual()
			end
		end)

		Utilities.Track(clickArea.MouseEnter:Connect(function()
			hovered = true
			updateVisual()
		end))

		Utilities.Track(clickArea.MouseLeave:Connect(function()
			hovered = false
			updateVisual()
		end))

		local toggle = {}
		toggle.Row = row
		toggle.ColorPickers = {}
		toggle.Keybind = nil
		local changeListeners = {}

		function toggle:OnChanged(fn)
			table.insert(changeListeners, fn)
		end

		function toggle:Set(val)
			enabled = val == true
			updateVisual()
			for _, fn in ipairs(changeListeners) do
				fn(enabled)
			end
			if callback then
				callback(enabled)
			end
		end

		function toggle:Get()
			return enabled
		end

		function toggle:AddToggle(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddToggle(subOpts)
		end

		function toggle:AddSlider(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddSlider(subOpts)
		end

		function toggle:AddDropdown(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddDropdown(subOpts)
		end

		function toggle:AddMultiDropdown(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			subOpts.Multi = true
			return groupbox:AddDropdown(subOpts)
		end

		function toggle:AddTextBox(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddTextBox(subOpts)
		end

		function toggle:AddButton(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddButton(subOpts)
		end

		function toggle:AddColorPickerRow(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddColorPicker(subOpts)
		end

		function toggle:AddKeybindRow(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddKeybind(subOpts)
		end

		function toggle:AddLabel(subOpts)
			subOpts = subOpts or {}
			subOpts.DependsOn = toggle
			return groupbox:AddLabel(subOpts)
		end

		function toggle:AddColorPicker(cpOpts)
			cpOpts = cpOpts or {}
			local cp = Widgets.CreateColorSwatch(
				rightTray,
				cpOpts.Default or Theme.Accent,
				cpOpts.Alpha or 1,
				cpOpts.Callback,
				5
			)
			table.insert(toggle.ColorPickers, cp)
			if cpOpts.Flag then
				Utilities.RegisterFlag(cpOpts.Flag, {
					Type = "Color",
					Get = function()
						local c, a = cp.Get()
						return { Hex = Utilities.ColorToHex(c), Alpha = a, Rainbow = cp.GetRainbow(), RainbowSpeed = cp.GetRainbowSpeed() }
					end,
					Set = function(data)
						if type(data) == "table" and data.Hex then
							local col = Utilities.HexToColor(data.Hex)
							if col then
								cp.Set(col, data.Alpha or 1, data.Rainbow, data.RainbowSpeed)
							end
						elseif typeof(data) == "Color3" then
							cp.Set(data, 1)
						end
					end,
				})
			end
			return cp
		end

		function toggle:AddKeybind(kbOpts)
			kbOpts = kbOpts or {}
			local kb = Widgets.CreateKeybindBadge(
				rightTray,
				kbOpts.Default,
				kbOpts.Callback,
				5,
				kbOpts.Mode,
				kbOpts.StateCallback,
				kbOpts.HoldOnly
			)
			toggle.Keybind = kb
			if kbOpts.Flag then
				Utilities.RegisterFlag(kbOpts.Flag, {
					Type = "Keybind",
					Get = function()
						return {
							Key = Utilities.InputToString(kb.Get()),
							Mode = kb.GetMode(),
						}
					end,
					Set = function(val)
						kb.Set(val)
					end,
				})
			end
			return kb
		end

		Utilities.Track(clickArea.MouseButton1Click:Connect(function()
			toggle:Set(not enabled)
		end))

		if opts.Keybind then
			toggle:AddKeybind(type(opts.Keybind) == "table" and opts.Keybind or { Default = opts.Keybind })
		end

		if opts.Colors then
			for _, cOpt in ipairs(opts.Colors) do
				toggle:AddColorPicker(type(cOpt) == "table" and cOpt or { Default = cOpt })
			end
		end

		if flag then
			Utilities.RegisterFlag(flag, {
				Type = "Toggle",
				Get = function()
					return toggle:Get()
				end,
				Set = function(val)
					toggle:Set(val)
				end,
			})
		end

		bindDependency(toggle, row, opts.DependsOn)

		return toggle
	end

	function groupbox:AddSlider(opts)
		opts = opts or {}
		local minVal = opts.Min or 0
		local maxVal = opts.Max or 100
		local step = opts.Step or 1
		local prefix = opts.Prefix or ""
		local suffix = opts.Suffix or ""
		local decimals = opts.Decimals
		local zeroText = opts.ZeroText
		local specialValues = opts.SpecialValues or opts.ValueText
		local customFormat = opts.Format
		local callback = opts.Callback
		local flag = opts.Flag
		local value = Utilities.RoundStep(opts.Default or minVal, step, minVal, maxVal)

		local holder = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local label = Utilities.Create("TextLabel", {
			Parent = holder,
			Size = UDim2.new(1, -36, 0, 14),
			Position = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = opts.Text or "Slider",
			ZIndex = 3,
		})

		local minusBtn = Utilities.Create("TextButton", {
			Parent = holder,
			AnchorPoint = Vector2.new(1, 0),
			Size = UDim2.fromOffset(13, 13),
			Position = UDim2.new(1, -15, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Theme.FontBold,
			TextSize = 12,
			TextColor3 = Theme.TextRegular,
			Text = "-",
			ZIndex = 4,
		})

		local plusBtn = Utilities.Create("TextButton", {
			Parent = holder,
			AnchorPoint = Vector2.new(1, 0),
			Size = UDim2.fromOffset(13, 13),
			Position = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Theme.FontBold,
			TextSize = 12,
			TextColor3 = Theme.TextRegular,
			Text = "+",
			ZIndex = 4,
		})

		local track = Utilities.Create("TextButton", {
			Parent = holder,
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.new(1, 0, 0, 14),
			Position = UDim2.fromOffset(0, 17),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.RecessedAlpha,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 3,
		})
		local trackStroke = Utilities.ApplyBorder(track, Theme.RecessedBorder, 1)

		local fill = Utilities.Create("Frame", {
			Parent = track,
			Size = UDim2.fromScale(0, 1),
			BorderSizePixel = 0,
			ZIndex = 4,
		})
		Utilities.ApplyPinkGradient(fill, true)

		local valText = Utilities.Create("TextLabel", {
			Parent = track,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 11,
			TextColor3 = Theme.TextActive,
			Text = "",
			ZIndex = 5,
		})

		Utilities.OnThemeChanged(function()
			if holder and holder.Parent then
				label.TextColor3 = Theme.TextRegular
				minusBtn.TextColor3 = Theme.TextRegular
				plusBtn.TextColor3 = Theme.TextRegular
				track.BackgroundColor3 = Theme.RecessedBg
				track.BackgroundTransparency = Theme.RecessedAlpha
				trackStroke.Color = Theme.RecessedBorder
				valText.TextColor3 = Theme.TextActive
			end
		end)

		local function formatValue(v)
			if type(customFormat) == "function" then
				return tostring(customFormat(v))
			end
			if type(specialValues) == "table" and specialValues[v] ~= nil then
				return tostring(specialValues[v])
			end
			if zeroText ~= nil and v == 0 then
				return tostring(zeroText)
			end
			local numStr
			if decimals ~= nil then
				numStr = string.format("%." .. tostring(decimals) .. "f", v)
			elseif step < 1 then
				numStr = string.format("%.2f", v)
			else
				numStr = tostring(v)
			end
			return prefix .. numStr .. suffix
		end

		local function renderValue()
			local pct = 0
			if maxVal > minVal then
				pct = math.clamp((value - minVal) / (maxVal - minVal), 0, 1)
			end
			fill.Size = UDim2.fromScale(pct, 1)
			fill.Visible = pct > 0
			valText.Text = formatValue(value)
		end

		local slider = {}
		slider.Frame = holder
		local changeListeners = {}

		function slider:OnChanged(fn)
			table.insert(changeListeners, fn)
		end

		function slider:Set(newVal)
			value = Utilities.RoundStep(newVal, step, minVal, maxVal)
			renderValue()
			for _, fn in ipairs(changeListeners) do
				fn(value)
			end
			if callback then
				callback(value)
			end
		end

		function slider:Get()
			return value
		end

		function slider:SetPrefix(newPrefix)
			prefix = tostring(newPrefix or "")
			renderValue()
		end

		function slider:SetSuffix(newSuffix)
			suffix = tostring(newSuffix or "")
			renderValue()
		end

		function slider:SetMinMax(newMin, newMax)
			minVal = newMin
			maxVal = newMax
			slider:Set(value)
		end

		function slider:UpdateFromPosition(posX)
			local rel = math.clamp((posX - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local raw = minVal + (maxVal - minVal) * rel
			slider:Set(raw)
		end

		Utilities.Track(track.MouseEnter:Connect(function()
			Utilities.Tween(trackStroke, 0.1, { Color = Theme.HoverBorder })
		end))

		Utilities.Track(track.MouseLeave:Connect(function()
			if State.ActiveSlider ~= slider then
				Utilities.Tween(trackStroke, 0.1, { Color = Theme.RecessedBorder })
			end
		end))

		Utilities.Track(track.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				State.ActiveSlider = slider
				Utilities.Tween(trackStroke, 0.1, { Color = Theme.Accent })
				slider:UpdateFromPosition(input.Position.X)
			end
		end))

		Utilities.Track(Services.UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 and State.ActiveSlider == slider then
				Utilities.Tween(trackStroke, 0.1, { Color = Theme.RecessedBorder })
			end
		end))

		Utilities.Track(minusBtn.MouseButton1Click:Connect(function()
			slider:Set(value - step)
		end))

		Utilities.Track(plusBtn.MouseButton1Click:Connect(function()
			slider:Set(value + step)
		end))

		for _, btn in ipairs({ minusBtn, plusBtn }) do
			Utilities.Track(btn.MouseEnter:Connect(function()
				Utilities.Tween(btn, 0.08, { TextColor3 = Theme.TextActive })
			end))
			Utilities.Track(btn.MouseLeave:Connect(function()
				Utilities.Tween(btn, 0.08, { TextColor3 = Theme.TextRegular })
			end))
		end

		renderValue()

		if flag then
			Utilities.RegisterFlag(flag, {
				Type = "Slider",
				Get = function()
					return slider:Get()
				end,
				Set = function(val)
					slider:Set(tonumber(val) or minVal)
				end,
			})
		end

		bindDependency(slider, holder, opts.DependsOn)

		return slider
	end

	function groupbox:AddDropdown(opts)
		opts = opts or {}
		local items = opts.Items or {}
		local multi = opts.Multi == true
		local callback = opts.Callback
		local flag = opts.Flag
		local hasLabel = opts.Text ~= nil and opts.Text ~= ""
		local selected = {}

		if multi then
			if type(opts.Default) == "table" then
				for _, item in ipairs(opts.Default) do
					selected[item] = true
				end
			end
		else
			selected = opts.Default or items[1] or "None"
		end

		local ddHeight = opts.Height or 20
		local holder = Utilities.Create("Frame", {
			Parent = container,
			Size = opts.Width and UDim2.fromOffset(opts.Width, hasLabel and (16 + ddHeight + 1) or (ddHeight + 1)) or UDim2.new(1, 0, 0, hasLabel and (16 + ddHeight + 1) or (ddHeight + 1)),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local ddLabel = nil
		if hasLabel then
			ddLabel = Utilities.Create("TextLabel", {
				Parent = holder,
				Size = UDim2.new(1, 0, 0, 14),
				Position = UDim2.fromOffset(0, 0),
				BackgroundTransparency = 1,
				Font = Theme.FontRegular,
				TextSize = 12,
				TextColor3 = Theme.TextRegular,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = opts.Text,
				ZIndex = 3,
			})
		end

		local boxRow = Utilities.Create("TextButton", {
			Parent = holder,
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.new(1, 0, 0, ddHeight),
			Position = UDim2.fromOffset(0, hasLabel and 16 or 0),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.RecessedAlpha,
			BorderSizePixel = 0,
			ZIndex = 4,
		})
		local boxStroke = Utilities.ApplyBorder(boxRow, Theme.RecessedBorder, 1)

		local valueLabel = Utilities.Create("TextLabel", {
			Parent = boxRow,
			Size = UDim2.new(1, -(ddHeight + 8), 1, 0),
			Position = UDim2.fromOffset(8, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = Theme.TextActive,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Text = "",
			ZIndex = 5,
		})

		local arrowBtn = Utilities.Create("Frame", {
			Parent = boxRow,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.fromOffset(ddHeight, ddHeight),
			BorderSizePixel = 0,
			ZIndex = 5,
		})
		Utilities.ApplyPinkGradient(arrowBtn, true)

		local arrowBars = {}
		local barStartY = math.floor((ddHeight - 7) / 2)
		for barIndex = 0, 2 do
			local bar = Utilities.Create("Frame", {
				Parent = arrowBtn,
				AnchorPoint = Vector2.new(0.5, 0),
				Size = UDim2.fromOffset(10, 1),
				Position = UDim2.new(0.5, 0, 0, barStartY + barIndex * 3),
				BackgroundColor3 = Theme.DropdownBarClosed,
				BorderSizePixel = 0,
				ZIndex = 7,
			})
			table.insert(arrowBars, bar)
		end

		local boxHovered = false
		local isOpen = false
		local function syncDropdownStateVisual()
			local barColor = isOpen and Theme.TextActive or Theme.DropdownBarClosed
			for _, bar in ipairs(arrowBars) do
				bar.BackgroundColor3 = barColor
			end
			local strokeColor = isOpen and Theme.Accent or (boxHovered and Theme.HoverBorder or Theme.RecessedBorder)
			Utilities.Tween(boxStroke, 0.1, { Color = strokeColor })
		end

		Utilities.Track(boxRow.MouseEnter:Connect(function()
			boxHovered = true
			syncDropdownStateVisual()
		end))

		Utilities.Track(boxRow.MouseLeave:Connect(function()
			boxHovered = false
			syncDropdownStateVisual()
		end))

		local popup = Utilities.Create("Frame", {
			Parent = State.OverlayLayer,
			Size = UDim2.fromOffset(180, 0),
			BackgroundColor3 = Theme.GroupboxBg,
			BackgroundTransparency = Theme.PopupAlpha,
			BorderSizePixel = 0,
			Visible = false,
			ClipsDescendants = true,
			ZIndex = 110,
		})
		local ddPopupStroke = Utilities.ApplyBorder(popup, Theme.GroupboxBorder, 1)

		local listScroll = Utilities.Create("ScrollingFrame", {
			Parent = popup,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Theme.Accent,
			CanvasSize = UDim2.fromOffset(0, 0),
			ZIndex = 111,
		})

		local listLayout = Utilities.Create("UIListLayout", {
			Parent = listScroll,
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		local rowButtons = {}

		local function updateDisplayText()
			if multi then
				local active = {}
				for _, item in ipairs(items) do
					if selected[item] then
						table.insert(active, item)
					end
				end
				if #active == 0 then
					valueLabel.Text = "None"
					valueLabel.TextColor3 = Theme.TextRegular
				else
					valueLabel.Text = table.concat(active, ", ")
					valueLabel.TextColor3 = Theme.TextActive
				end
			else
				valueLabel.Text = tostring(selected or "None")
				valueLabel.TextColor3 = Theme.TextActive
			end
		end

		local function refreshOptionStates()
			for item, btn in pairs(rowButtons) do
				local active = multi and (selected[item] == true) or (selected == item)
				btn.TextColor3 = active and Theme.Accent or Theme.TextRegular
				btn.Font = active and Theme.FontSemibold or Theme.FontRegular
				btn.BackgroundColor3 = Theme.GroupboxBg
			end
		end

		Utilities.OnThemeChanged(function()
			if holder and holder.Parent then
				if ddLabel then
					ddLabel.TextColor3 = Theme.TextRegular
				end
				boxRow.BackgroundColor3 = Theme.RecessedBg
				boxRow.BackgroundTransparency = Theme.RecessedAlpha
				popup.BackgroundColor3 = Theme.GroupboxBg
				popup.BackgroundTransparency = Theme.PopupAlpha
				ddPopupStroke.Color = Theme.GroupboxBorder
				listScroll.ScrollBarImageColor3 = Theme.Accent
				syncDropdownStateVisual()
				updateDisplayText()
				refreshOptionStates()
			end
		end)

		local dropdown = {}
		dropdown.Frame = holder
		dropdown.Trigger = boxRow
		dropdown.Popup = popup
		local changeListeners = {}

		function dropdown:OnChanged(fn)
			table.insert(changeListeners, fn)
		end

		function dropdown.Close()
			isOpen = false
			popup.Visible = false
			syncDropdownStateVisual()
		end

		local function rebuildOptions()
			for _, btn in pairs(rowButtons) do
				btn:Destroy()
			end
			table.clear(rowButtons)

			for idx, item in ipairs(items) do
				local optBtn = Utilities.Create("TextButton", {
					Parent = listScroll,
					Size = UDim2.new(1, 0, 0, 20),
					BackgroundColor3 = Theme.GroupboxBg,
					BorderSizePixel = 0,
					AutoButtonColor = false,
					Font = Theme.FontRegular,
					TextSize = 12,
					TextColor3 = Theme.TextRegular,
					TextXAlignment = Enum.TextXAlignment.Left,
					Text = "  " .. tostring(item),
					LayoutOrder = idx,
					ZIndex = 112,
				})
				rowButtons[item] = optBtn

				Utilities.Track(optBtn.MouseEnter:Connect(function()
					local active = multi and (selected[item] == true) or (selected == item)
					if not active then
						Utilities.Tween(optBtn, 0.08, { TextColor3 = Theme.TextActive })
					end
				end))

				Utilities.Track(optBtn.MouseLeave:Connect(function()
					local active = multi and (selected[item] == true) or (selected == item)
					Utilities.Tween(optBtn, 0.08, { TextColor3 = active and Theme.Accent or Theme.TextRegular })
				end))

				Utilities.Track(optBtn.MouseButton1Click:Connect(function()
					if multi then
						selected[item] = not selected[item]
						updateDisplayText()
						refreshOptionStates()
						local currentVal = dropdown:Get()
						for _, fn in ipairs(changeListeners) do
							fn(currentVal)
						end
						if callback then
							callback(currentVal)
						end
					else
						selected = item
						updateDisplayText()
						refreshOptionStates()
						dropdown.Close()
						State.ActiveDropdown = nil
						for _, fn in ipairs(changeListeners) do
							fn(selected)
						end
						if callback then
							callback(selected)
						end
					end
				end))
			end

			listScroll.CanvasSize = UDim2.fromOffset(0, #items * 20)
			refreshOptionStates()
		end

		function dropdown:Set(val)
			if multi then
				table.clear(selected)
				if type(val) == "table" then
					for k, v in pairs(val) do
						if type(k) == "number" then
							selected[v] = true
						elseif v == true then
							selected[k] = true
						end
					end
				end
			else
				selected = val
			end
			updateDisplayText()
			refreshOptionStates()
			local currentVal = dropdown:Get()
			for _, fn in ipairs(changeListeners) do
				fn(currentVal)
			end
			if callback then
				callback(currentVal)
			end
		end

		function dropdown:Get()
			if multi then
				local out = {}
				for _, item in ipairs(items) do
					if selected[item] then
						table.insert(out, item)
					end
				end
				return out
			end
			return selected
		end

		function dropdown:Refresh(newItems, resetSelection)
			items = newItems or {}
			if resetSelection then
				if multi then
					table.clear(selected)
				else
					selected = items[1] or "None"
				end
			end
			rebuildOptions()
			updateDisplayText()
		end

		Utilities.Track(boxRow.MouseButton1Click:Connect(function()
			if State.ActiveColorPicker then
				State.ActiveColorPicker.Close()
				State.ActiveColorPicker = nil
			end
			if State.ActiveKeybindMenu then
				State.ActiveKeybindMenu.Close()
				State.ActiveKeybindMenu = nil
			end
			if isOpen then
				dropdown.Close()
				State.ActiveDropdown = nil
				return
			end
			if State.ActiveDropdown and State.ActiveDropdown ~= dropdown then
				State.ActiveDropdown.Close()
			end
			rebuildOptions()
			local bPos = boxRow.AbsolutePosition
			local bSize = boxRow.AbsoluteSize
			local overlayPos = State.OverlayLayer.AbsolutePosition
			local popH = math.min(#items * 20, 140)
			local popX = bPos.X - overlayPos.X
			local popY = (bPos.Y - overlayPos.Y) + bSize.Y + 2
			popup.Position = UDim2.fromOffset(popX, popY)
			popup.Size = UDim2.fromOffset(bSize.X, popH)
			popup.Visible = true
			isOpen = true
			syncDropdownStateVisual()
			State.ActiveDropdown = dropdown
		end))

		rebuildOptions()
		updateDisplayText()

		if flag then
			Utilities.RegisterFlag(flag, {
				Type = multi and "MultiDropdown" or "Dropdown",
				Get = function()
					return dropdown:Get()
				end,
				Set = function(val)
					dropdown:Set(val)
				end,
			})
		end

		bindDependency(dropdown, holder, opts.DependsOn)

		return dropdown
	end

	function groupbox:AddButton(opts)
		opts = opts or {}
		local callback = opts.Callback
		local btnHeight = opts.Height or 22

		local btn = Utilities.Create("TextButton", {
			Parent = container,
			Size = opts.Width and UDim2.fromOffset(opts.Width, btnHeight) or UDim2.new(1, 0, 0, btnHeight),
			BackgroundColor3 = Theme.RecessedBg,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 4,
		})
		local outerStroke = Utilities.ApplyBorder(btn, Theme.RecessedBorder, 1)

		local innerFill = Utilities.Create("Frame", {
			Parent = btn,
			Size = UDim2.new(1, -2, 1, -2),
			Position = UDim2.fromOffset(1, 1),
			BorderSizePixel = 0,
			ZIndex = 5,
		})
		local grad = Utilities.ApplyPinkGradient(innerFill, true)

		local btnLabel = Utilities.Create("TextLabel", {
			Parent = btn,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 11,
			TextColor3 = Theme.TextActive,
			Text = opts.Text or "Button",
			ZIndex = 7,
		})

		Utilities.OnThemeChanged(function()
			if btn and btn.Parent then
				btn.BackgroundColor3 = Theme.RecessedBg
				outerStroke.Color = Theme.RecessedBorder
				btnLabel.TextColor3 = Theme.TextActive
			end
		end)

		Utilities.Track(btn.MouseEnter:Connect(function()
			Utilities.Tween(outerStroke, 0.1, { Color = Theme.HoverBorder })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentHighlight),
				ColorSequenceKeypoint.new(1, Theme.Accent),
			})
		end))

		Utilities.Track(btn.MouseLeave:Connect(function()
			Utilities.Tween(outerStroke, 0.1, { Color = Theme.RecessedBorder })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end))

		Utilities.Track(btn.MouseButton1Down:Connect(function()
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentBottom),
				ColorSequenceKeypoint.new(1, Theme.AccentTop),
			})
		end))

		Utilities.Track(btn.MouseButton1Up:Connect(function()
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end))

		Utilities.Track(btn.MouseButton1Click:Connect(function()
			if callback then
				callback()
			end
		end))

		local buttonObj = {}
		buttonObj.Button = btn

		function buttonObj:SetText(txt)
			btnLabel.Text = tostring(txt)
		end

		function buttonObj:Fire()
			if callback then
				callback()
			end
		end

		bindDependency(buttonObj, btn, opts.DependsOn)

		return buttonObj
	end

	function groupbox:AddColorPicker(opts)
		opts = opts or {}
		local row = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local cpRowLbl = Utilities.Create("TextLabel", {
			Parent = row,
			Size = UDim2.new(1, -30, 1, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = opts.Text or "Color",
			ZIndex = 3,
		})

		Utilities.OnThemeChanged(function()
			if row and row.Parent then
				cpRowLbl.TextColor3 = Theme.TextRegular
			end
		end)

		local swatch = Widgets.CreateColorSwatch(
			row,
			opts.Default or Theme.Accent,
			opts.Alpha or 1,
			opts.Callback,
			5
		)
		swatch.Button.AnchorPoint = Vector2.new(1, 0.5)
		swatch.Button.Position = UDim2.new(1, 0, 0.5, 0)

		if opts.Flag then
			Utilities.RegisterFlag(opts.Flag, {
				Type = "Color",
				Get = function()
					local c, a = swatch.Get()
					return { Hex = Utilities.ColorToHex(c), Alpha = a, Rainbow = swatch.GetRainbow(), RainbowSpeed = swatch.GetRainbowSpeed() }
				end,
				Set = function(data)
					if type(data) == "table" and data.Hex then
						local col = Utilities.HexToColor(data.Hex)
						if col then
							swatch.Set(col, data.Alpha or 1, data.Rainbow, data.RainbowSpeed)
						end
					elseif typeof(data) == "Color3" then
						swatch.Set(data, 1)
					end
				end,
			})
		end

		bindDependency(swatch, row, opts.DependsOn)

		return swatch
	end

	function groupbox:AddKeybind(opts)
		opts = opts or {}
		local row = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local kbRowLbl = Utilities.Create("TextLabel", {
			Parent = row,
			Size = UDim2.new(1, -46, 1, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = opts.Text or "Keybind",
			ZIndex = 3,
		})

		Utilities.OnThemeChanged(function()
			if row and row.Parent then
				kbRowLbl.TextColor3 = Theme.TextRegular
			end
		end)

		local kb = Widgets.CreateKeybindBadge(row, opts.Default, opts.Callback, 5, opts.Mode, opts.StateCallback, opts.HoldOnly)
		kb.Button.AnchorPoint = Vector2.new(1, 0.5)
		kb.Button.Position = UDim2.new(1, 0, 0.5, 0)

		if opts.Flag then
			Utilities.RegisterFlag(opts.Flag, {
				Type = "Keybind",
				Get = function()
					return {
						Key = Utilities.InputToString(kb.Get()),
						Mode = kb.GetMode(),
					}
				end,
				Set = function(val)
					kb.Set(val)
				end,
			})
		end

		bindDependency(kb, row, opts.DependsOn)

		return kb
	end

	function groupbox:AddTextBox(opts)
		opts = opts or {}
		local hasLabel = opts.Text ~= nil and opts.Text ~= ""
		local callback = opts.Callback
		local flag = opts.Flag

		local holder = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, hasLabel and 37 or 20),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local tbLbl = nil
		if hasLabel then
			tbLbl = Utilities.Create("TextLabel", {
				Parent = holder,
				Size = UDim2.new(1, 0, 0, 14),
				BackgroundTransparency = 1,
				Font = Theme.FontRegular,
				TextSize = 12,
				TextColor3 = Theme.TextRegular,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = opts.Text,
				ZIndex = 3,
			})
		end

		local inputBox = Utilities.Create("TextBox", {
			Parent = holder,
			Size = UDim2.new(1, 0, 0, 20),
			Position = UDim2.fromOffset(0, hasLabel and 16 or 0),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.RecessedAlpha,
			BorderSizePixel = 0,
			Font = Theme.FontRegular,
			TextSize = 12,
			TextColor3 = Theme.TextActive,
			PlaceholderColor3 = Theme.TextInactive,
			PlaceholderText = opts.Placeholder or "",
			Text = opts.Default or "",
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ZIndex = 4,
		})
		local tbStroke = Utilities.ApplyBorder(inputBox, Theme.RecessedBorder, 1)

		Utilities.OnThemeChanged(function()
			if holder and holder.Parent then
				if tbLbl then
					tbLbl.TextColor3 = Theme.TextRegular
				end
				inputBox.BackgroundColor3 = Theme.RecessedBg
				inputBox.BackgroundTransparency = Theme.RecessedAlpha
				inputBox.TextColor3 = Theme.TextActive
				inputBox.PlaceholderColor3 = Theme.TextInactive
				tbStroke.Color = inputBox:IsFocused() and Theme.Accent or Theme.RecessedBorder
			end
		end)
		Utilities.Create("UIPadding", {
			Parent = inputBox,
			PaddingLeft = UDim.new(0, 7),
			PaddingRight = UDim.new(0, 7),
		})

		Utilities.Track(inputBox.MouseEnter:Connect(function()
			if not inputBox:IsFocused() then
				Utilities.Tween(tbStroke, 0.1, { Color = Theme.HoverBorder })
			end
		end))

		Utilities.Track(inputBox.MouseLeave:Connect(function()
			if not inputBox:IsFocused() then
				Utilities.Tween(tbStroke, 0.1, { Color = Theme.RecessedBorder })
			end
		end))

		Utilities.Track(inputBox.Focused:Connect(function()
			Utilities.Tween(tbStroke, 0.1, { Color = Theme.Accent })
		end))

		Utilities.Track(inputBox.FocusLost:Connect(function()
			Utilities.Tween(tbStroke, 0.1, { Color = Theme.RecessedBorder })
			if callback then
				callback(inputBox.Text)
			end
		end))

		local tbObj = {}
		tbObj.Box = inputBox

		function tbObj:Get()
			return inputBox.Text
		end

		function tbObj:Set(val)
			inputBox.Text = tostring(val or "")
			if callback then
				callback(inputBox.Text)
			end
		end

		if flag then
			Utilities.RegisterFlag(flag, {
				Type = "TextBox",
				Get = function()
					return tbObj:Get()
				end,
				Set = function(val)
					tbObj:Set(val)
				end,
			})
		end

		bindDependency(tbObj, holder, opts.DependsOn)

		return tbObj
	end

	function groupbox:AddLabel(opts)
		opts = opts or {}
		local lbl = Utilities.Create("TextLabel", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, 15),
			BackgroundTransparency = 1,
			Font = opts.Bold and Theme.FontSemibold or Theme.FontRegular,
			TextSize = 12,
			TextColor3 = opts.Color or Theme.TextRegular,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = opts.Text or "",
			ZIndex = 3,
		})
		if not opts.Color then
			Utilities.OnThemeChanged(function()
				if lbl and lbl.Parent then
					lbl.TextColor3 = Theme.TextRegular
				end
			end)
		end
		local obj = {}
		obj.Label = lbl
		function obj:SetText(txt)
			lbl.Text = tostring(txt or "")
		end
		bindDependency(obj, lbl, opts.DependsOn)
		return obj
	end

	function groupbox:AddListbox(opts)
		opts = opts or {}
		local searchable = opts.Searchable ~= false
		local height = opts.Height or 180
		local items = opts.Items or {}
		local callback = opts.Callback
		local flag = opts.Flag
		local selectedItem = opts.Default or nil
		local searchQuery = ""

		local holder = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, height),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		local listY = 0
		local searchBox = nil
		local searchStroke = nil
		if searchable then
			searchBox = Utilities.Create("TextBox", {
				Parent = holder,
				Size = UDim2.new(1, 0, 0, 20),
				Position = UDim2.fromOffset(0, 0),
				BackgroundColor3 = Theme.RecessedBg,
				BackgroundTransparency = Theme.RecessedAlpha,
				BorderSizePixel = 0,
				Font = Theme.FontRegular,
				TextSize = 11,
				TextColor3 = Theme.TextActive,
				PlaceholderColor3 = Theme.TextInactive,
				PlaceholderText = opts.Placeholder or "Search...",
				Text = "",
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				ZIndex = 4,
			})
			searchStroke = Utilities.ApplyBorder(searchBox, Theme.RecessedBorder, 1)
			Utilities.Create("UIPadding", {
				Parent = searchBox,
				PaddingLeft = UDim.new(0, 7),
				PaddingRight = UDim.new(0, 7),
			})
			Utilities.Track(searchBox.MouseEnter:Connect(function()
				if not searchBox:IsFocused() then
					Utilities.Tween(searchStroke, 0.1, { Color = Theme.HoverBorder })
				end
			end))
			Utilities.Track(searchBox.MouseLeave:Connect(function()
				if not searchBox:IsFocused() then
					Utilities.Tween(searchStroke, 0.1, { Color = Theme.RecessedBorder })
				end
			end))
			Utilities.Track(searchBox.Focused:Connect(function()
				Utilities.Tween(searchStroke, 0.1, { Color = Theme.Accent })
			end))
			Utilities.Track(searchBox.FocusLost:Connect(function()
				Utilities.Tween(searchStroke, 0.1, { Color = Theme.RecessedBorder })
			end))
			listY = 25
		end

		local listFrame = Utilities.Create("Frame", {
			Parent = holder,
			Size = UDim2.new(1, 0, 1, -listY),
			Position = UDim2.fromOffset(0, listY),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.RecessedAlpha,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 4,
		})
		local listStroke = Utilities.ApplyBorder(listFrame, Theme.RecessedBorder, 1)
		Utilities.Track(listFrame.MouseEnter:Connect(function()
			Utilities.Tween(listStroke, 0.1, { Color = Theme.HoverBorder })
		end))
		Utilities.Track(listFrame.MouseLeave:Connect(function()
			Utilities.Tween(listStroke, 0.1, { Color = Theme.RecessedBorder })
		end))

		local scroll = Utilities.Create("ScrollingFrame", {
			Parent = listFrame,
			Size = UDim2.new(1, -2, 1, -4),
			Position = UDim2.fromOffset(1, 2),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Theme.Accent,
			CanvasSize = UDim2.fromOffset(0, 0),
			ZIndex = 4,
		})

		local listLayout = Utilities.Create("UIListLayout", {
			Parent = scroll,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 1),
		})
		Utilities.UpdateScrollCanvas(scroll, listLayout, 4)

		local rowControls = {}

		local function getItemLabel(entry)
			if type(entry) == "table" then
				return tostring(entry.Text or entry.Name or "")
			end
			return tostring(entry)
		end

		local function getItemColor(entry)
			if type(entry) == "table" and entry.Color then
				return entry.Color
			end
			return Theme.TextRegular
		end

		local listbox = {}
		listbox.Frame = holder

		local function renderList()
			for _, child in ipairs(rowControls) do
				child:Destroy()
			end
			table.clear(rowControls)

			local q = string.lower(searchQuery)
			local order = 0
			for _, entry in ipairs(items) do
				local text = getItemLabel(entry)
				if q == "" or string.find(string.lower(text), q, 1, true) then
					order = order + 1
					local isSelected = selectedItem == text
					local baseColor = getItemColor(entry)

					local useWinterGrad = isSelected and Theme.WinterFX == true
					local btn = Utilities.Create("TextButton", {
						Parent = scroll,
						Size = UDim2.new(1, -4, 0, 18),
						BackgroundColor3 = useWinterGrad and Color3.new(1, 1, 1) or (isSelected and Theme.Accent or Theme.RecessedBg),
						BackgroundTransparency = isSelected and Theme.ListboxActiveAlpha or 1,
						BorderSizePixel = 0,
						AutoButtonColor = false,
						Font = isSelected and Theme.FontSemibold or Theme.FontRegular,
						TextSize = 11,
						TextColor3 = isSelected and Theme.TextActive or baseColor,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Text = "  " .. text,
						LayoutOrder = order,
						ZIndex = 5,
					})
					if useWinterGrad then
						Utilities.Create("UIGradient", {
							Parent = btn,
							Rotation = 0,
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0.00, Theme.AccentTop),
								ColorSequenceKeypoint.new(0.65, Theme.Accent),
								ColorSequenceKeypoint.new(1.00, Theme.AccentHighlight),
							}),
						})
					end
					table.insert(rowControls, btn)

					Utilities.OnThemeChanged(function()
			if btn and btn.Parent then
				btn.BackgroundColor3 = Theme.RecessedBg
				outerStroke.Color = Theme.RecessedBorder
				btnLabel.TextColor3 = Theme.TextActive
			end
		end)

		Utilities.Track(btn.MouseEnter:Connect(function()
						if selectedItem ~= text then
							btn.BackgroundColor3 = Theme.HeaderTop
							btn.BackgroundTransparency = 0.55
						end
					end))

					Utilities.Track(btn.MouseLeave:Connect(function()
						if selectedItem ~= text then
							btn.BackgroundTransparency = 1
						end
					end))

					Utilities.Track(btn.MouseButton1Click:Connect(function()
						selectedItem = text
						renderList()
						if callback then
							callback(selectedItem, entry)
						end
					end))
				end
			end
		end

		function listbox:SetItems(newItems)
			items = newItems or {}
			renderList()
		end

		Utilities.OnThemeChanged(function()
			if holder and holder.Parent then
				if searchBox then
					searchBox.BackgroundColor3 = Theme.RecessedBg
					searchBox.BackgroundTransparency = Theme.RecessedAlpha
					searchBox.TextColor3 = Theme.TextActive
					searchBox.PlaceholderColor3 = Theme.TextInactive
					if searchStroke then
						searchStroke.Color = searchBox:IsFocused() and Theme.Accent or Theme.RecessedBorder
					end
				end
				listFrame.BackgroundColor3 = Theme.RecessedBg
				listFrame.BackgroundTransparency = Theme.RecessedAlpha
				listStroke.Color = Theme.RecessedBorder
				scroll.ScrollBarImageColor3 = Theme.Accent
				renderList()
			end
		end)

		function listbox:AddItem(item)
			table.insert(items, item)
			renderList()
		end

		function listbox:RemoveItem(itemText)
			for i = #items, 1, -1 do
				if getItemLabel(items[i]) == itemText then
					table.remove(items, i)
				end
			end
			if selectedItem == itemText then
				selectedItem = nil
			end
			renderList()
		end

		function listbox:Get()
			return selectedItem
		end

		function listbox:Set(val)
			selectedItem = val
			renderList()
			if callback then
				callback(selectedItem)
			end
		end

		if searchBox then
			Utilities.Track(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
				searchQuery = searchBox.Text
				renderList()
			end))
		end

		renderList()

		if flag then
			Utilities.RegisterFlag(flag, {
				Type = "Listbox",
				Get = function()
					bindDependency(listbox, holder, opts.DependsOn)

		return listbox:Get()
				end,
				Set = function(val)
					listbox:Set(val)
				end,
			})
		end

		bindDependency(listbox, holder, opts.DependsOn)

		return listbox
	end

	function groupbox:AddPreviewCanvas(opts)
		opts = opts or {}
		local canvas = Utilities.Create("Frame", {
			Parent = container,
			Size = UDim2.new(1, 0, 0, opts.Height or 280),
			BackgroundColor3 = Theme.RecessedBg,
			BackgroundTransparency = Theme.PreviewAlpha,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 4,
		})
		local canvasStroke = Utilities.ApplyBorder(canvas, Theme.GroupboxBorder, 1)

		Utilities.OnThemeChanged(function()
			if canvas and canvas.Parent then
				canvas.BackgroundColor3 = Theme.RecessedBg
				canvas.BackgroundTransparency = Theme.PreviewAlpha
				canvasStroke.Color = Theme.GroupboxBorder
			end
		end)

		local viewport = Utilities.Create("ViewportFrame", {
			Parent = canvas,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = true,
			Ambient = opts.Ambient or Color3.fromRGB(170, 170, 200),
			LightColor = opts.LightColor or Color3.fromRGB(255, 255, 255),
			LightDirection = opts.LightDirection or Vector3.new(-1, -1, -1),
			ZIndex = 5,
		})

		local worldModel = Utilities.Create("WorldModel", {
			Parent = viewport,
		})

		local camera = Utilities.Create("Camera", {
			Parent = viewport,
			FieldOfView = opts.FOV or 40,
		})
		viewport.CurrentCamera = camera

		local espOverlay = Utilities.Create("Frame", {
			Parent = canvas,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 7,
		})

		local skelLines = {}
		for i = 1, 15 do
			skelLines[i] = Utilities.Create("Frame", {
				Parent = espOverlay,
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = 7,
			})
		end

		local boxFillFrame = Utilities.Create("Frame", {
			Parent = espOverlay,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 7,
		})
		local boxFillGrad = Utilities.Create("UIGradient", {
			Parent = boxFillFrame,
			Rotation = 90,
		})

		local function makeBoxEdge(z)
			return Utilities.Create("Frame", {
				Parent = espOverlay,
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = z,
			})
		end

		local boxOutEdges = {
			Top = makeBoxEdge(8),
			Bottom = makeBoxEdge(8),
			Left = makeBoxEdge(8),
			Right = makeBoxEdge(8),
		}
		local boxInEdges = {
			Top = makeBoxEdge(8),
			Bottom = makeBoxEdge(8),
			Left = makeBoxEdge(8),
			Right = makeBoxEdge(8),
		}
		local boxEdges = {
			Top = makeBoxEdge(9),
			Bottom = makeBoxEdge(9),
			Left = makeBoxEdge(9),
			Right = makeBoxEdge(9),
		}
		local boxLeftGrad = Utilities.Create("UIGradient", {
			Parent = boxEdges.Left,
			Rotation = 90,
		})
		local boxRightGrad = Utilities.Create("UIGradient", {
			Parent = boxEdges.Right,
			Rotation = 90,
		})

		local healthOutline = Utilities.Create("Frame", {
			Parent = espOverlay,
			BackgroundColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 9,
		})
		local healthFill = Utilities.Create("Frame", {
			Parent = healthOutline,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 1, 1, -1),
			Size = UDim2.new(1, -2, 1, -2),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 10,
		})
		local healthGrad = Utilities.Create("UIGradient", {
			Parent = healthFill,
			Rotation = 90,
		})
		local healthText = Utilities.Create("TextLabel", {
			Parent = espOverlay,
			Size = UDim2.fromOffset(28, 11),
			BackgroundTransparency = 1,
			Font = Theme.FontBold,
			TextSize = 9,
			TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Right,
			Text = "85",
			Visible = false,
			ZIndex = 11,
		})

		local nameLabel = Utilities.Create("TextLabel", {
			Parent = espOverlay,
			Size = UDim2.fromOffset(180, 13),
			AnchorPoint = Vector2.new(0.5, 1),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 11,
			TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Text = "Player",
			Visible = false,
			ZIndex = 10,
		})

		local weaponTextLabel = Utilities.Create("TextLabel", {
			Parent = espOverlay,
			Size = UDim2.fromOffset(180, 12),
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 10,
			TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Text = "AK-47",
			Visible = false,
			ZIndex = 10,
		})

		local weaponIconLabel = Utilities.Create("TextLabel", {
			Parent = espOverlay,
			Size = UDim2.fromOffset(180, 16),
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 14,
			TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0,
			TextStrokeColor3 = Color3.new(0, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			Text = "W",
			Visible = false,
			ZIndex = 10,
		})

		local flagLabels = {}
		for i = 1, 6 do
			flagLabels[i] = Utilities.Create("TextLabel", {
				Parent = espOverlay,
				Size = UDim2.fromOffset(70, 11),
				BackgroundTransparency = 1,
				Font = Theme.FontBold,
				TextSize = 9,
				TextColor3 = Color3.new(1, 1, 1),
				TextStrokeTransparency = 0,
				TextStrokeColor3 = Color3.new(0, 0, 0),
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = "",
				Visible = false,
				ZIndex = 10,
			})
		end

		local camSettings = {
			FOV = opts.FOV or 40,
			Zoom = opts.Zoom or 2.15,
			Yaw = opts.Yaw or 18,
			Pitch = opts.Pitch or 5,
			Offset = opts.Offset or Vector3.new(0, 0.05, 0),
			AutoRotate = opts.AutoRotate == true,
			AutoRotateSpeed = opts.AutoRotateSpeed or 26,
			DragRotate = opts.DragRotate ~= false,
			DefaultAnimationId = opts.DefaultAnimationId,
		}

		local espState = {
			Box = false,
			BoxTopColor = Color3.new(1, 1, 1),
			BoxTopTransparency = 0,
			BoxBottomColor = Color3.new(1, 1, 1),
			BoxBottomTransparency = 0,
			BoxOutlineColor = Color3.new(0, 0, 0),
			BoxOutlineTransparency = 0,
			BoxFill = false,
			BoxFillTopColor = Color3.new(1, 1, 1),
			BoxFillTopTransparency = 0.75,
			BoxFillBottomColor = Color3.new(1, 1, 1),
			BoxFillBottomTransparency = 0.75,
			HealthBar = false,
			Health = 85,
			HealthTopColor = Color3.fromRGB(0, 255, 0),
			HealthTopTransparency = 0,
			HealthBottomColor = Color3.fromRGB(255, 0, 0),
			HealthBottomTransparency = 0,
			Name = false,
			NameText = nil,
			NameColor = Color3.new(1, 1, 1),
			NameTransparency = 0,
			Weapon = false,
			WeaponText = "AK-47",
			WeaponIcon = "W",
			WeaponModes = { Text = true, Icons = false },
			WeaponColor = Color3.new(1, 1, 1),
			WeaponTransparency = 0,
			WeaponIconColor = Color3.new(1, 1, 1),
			WeaponIconTransparency = 0,
			Flags = false,
			FlagOptions = { Helmet = false, Kevlar = false, C4 = false, Money = false, Ping = false, Scoped = false, Mod = false },
			FlagsTransparency = 0,
			Skeleton = false,
			SkeletonColor = Color3.new(1, 1, 1),
			SkeletonTransparency = 0.2,
			Chams = false,
			ChamsColor = Color3.fromRGB(235, 5, 90),
			ChamsTransparency = 0,
			ChamsMaterial = "Glow",
		}

		local previewMatMap = {
			Glow = Enum.Material.Neon,
			Forcefield = Enum.Material.ForceField,
			Flat = Enum.Material.SmoothPlastic,
			Metallic = Enum.Material.Metal,
		}

		local limbCheckSet = {
			Head = true, FakeHead = true, UpperTorso = true, LowerTorso = true, Torso = true,
			LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
			RightUpperArm = true, RightLowerArm = true, RightHand = true,
			LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
			RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
			["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true,
		}

		local currentClone = nil
		local currentTrack = nil
		local currentAnimObj = nil
		local chamBackup = nil
		local chamProxies = {}
		local focusCenter = Vector3.new(0, 0, 0)
		local focusDistance = 6
		local draggingPreview = false
		local lastDragPos = nil
		local localConns = {}
		local loadToken = 0
		local overlayDirty = true
		local lastCanvasSize = Vector2.zero

		local function clearLocalBindings()
			for _, conn in ipairs(localConns) do
				if conn and conn.Connected then
					conn:Disconnect()
				end
			end
			table.clear(localConns)
		end

		local function clearChamProxies()
			for _, entry in ipairs(chamProxies) do
				if entry.Proxy and entry.Proxy.Parent then
					entry.Proxy:Destroy()
				end
			end
			table.clear(chamProxies)
		end

		local function resetChamBackup()
			clearChamProxies()
			chamBackup = nil
		end

		local function applyChamsState()
			if not currentClone then
				return
			end
			if not chamBackup then
				chamBackup = {
					Parts = {},
					Clothing = {},
					Decals = {},
					SpecialMeshes = {},
				}
				for _, desc in ipairs(currentClone:GetDescendants()) do
					if desc:IsA("BasePart") then
						local inAccessory = (desc:FindFirstAncestorOfClass("Accessory") ~= nil) or (desc:GetAttribute("IsPreviewAccessory") == true)
						local lowerN = string.lower(desc.Name)
						local isHiddenPart = lowerN == "humanoidrootpart" or string.find(lowerN, "hitbox", 1, true) ~= nil
						chamBackup.Parts[desc] = {
							Color = desc.Color,
							Material = desc.Material,
							Transparency = desc.Transparency,
							Reflectance = desc.Reflectance,
							InAccessory = inAccessory,
							IsHiddenPart = isHiddenPart,
							IsMeshWithTex = desc:IsA("MeshPart") and desc.TextureID ~= "",
						}
					elseif desc:IsA("Shirt") or desc:IsA("Pants") or desc:IsA("ShirtGraphic") or desc:IsA("SurfaceAppearance") then
						chamBackup.Clothing[desc] = desc.Parent
					elseif desc:IsA("Decal") or desc:IsA("Texture") then
						chamBackup.Decals[desc] = desc.Transparency
					elseif desc:IsA("SpecialMesh") then
						chamBackup.SpecialMeshes[desc] = desc.TextureId
					end
				end
			end

			clearChamProxies()

			if espState.Chams then
				local desiredMat = previewMatMap[espState.ChamsMaterial] or Enum.Material.Neon
				local desiredCol = espState.ChamsColor or Color3.fromRGB(255, 255, 255)
				local desiredTrans = math.clamp(espState.ChamsTransparency or 0, 0, 1)
				local desiredRefl = desiredMat == Enum.Material.Metal and 0.65 or 0

				for inst, _ in pairs(chamBackup.Clothing) do
					if inst then
						pcall(function()
							inst.Parent = nil
						end)
					end
				end
				for dec, _ in pairs(chamBackup.Decals) do
					if dec and dec.Parent then
						dec.Transparency = 1
					end
				end
				for sm, _ in pairs(chamBackup.SpecialMeshes) do
					if sm and sm.Parent then
						sm.TextureId = ""
					end
				end

				for part, orig in pairs(chamBackup.Parts) do
					if part and part.Parent then
						if orig.InAccessory or orig.IsHiddenPart or orig.Transparency >= 0.95 then
							part.Transparency = 1
						elseif orig.IsMeshWithTex then
							part.Transparency = 1
							local proxy = Instance.new("Part")
							proxy.Name = ""
							proxy.Anchored = true
							proxy.CanCollide = false
							proxy.CastShadow = false
							proxy.Material = desiredMat
							proxy.Color = desiredCol
							proxy.Transparency = desiredTrans
							proxy.Reflectance = desiredRefl
							if part.Name == "Head" then
								proxy.Shape = Enum.PartType.Cylinder
								local minXZ = math.min(part.Size.X, part.Size.Z)
								proxy.Size = Vector3.new(part.Size.Y, minXZ, minXZ)
							else
								proxy.Shape = Enum.PartType.Block
								proxy.Size = part.Size
							end
							proxy.CFrame = part.Name == "Head" and (part.CFrame * CFrame.Angles(0, 0, math.rad(90))) or part.CFrame
							proxy.Parent = worldModel
							table.insert(chamProxies, {
								Source = part,
								Proxy = proxy,
								IsHead = part.Name == "Head",
							})
						else
							part.Material = desiredMat
							part.Color = desiredCol
							part.Transparency = desiredTrans
							part.Reflectance = desiredRefl
						end
					end
				end
			else
				for inst, origParent in pairs(chamBackup.Clothing) do
					if inst and origParent and origParent.Parent then
						pcall(function()
							inst.Parent = origParent
						end)
					end
				end
				for dec, origTrans in pairs(chamBackup.Decals) do
					if dec and dec.Parent then
						dec.Transparency = origTrans
					end
				end
				for sm, origTex in pairs(chamBackup.SpecialMeshes) do
					if sm and sm.Parent then
						sm.TextureId = origTex
					end
				end
				for part, orig in pairs(chamBackup.Parts) do
					if part and part.Parent then
						part.Color = orig.Color
						part.Material = orig.Material
						part.Transparency = orig.Transparency
						part.Reflectance = orig.Reflectance
					end
				end
			end
		end

		local function hideESPOverlay()
			for _, ln in ipairs(skelLines) do
				ln.Visible = false
			end
			boxFillFrame.Visible = false
			for _, e in pairs(boxOutEdges) do e.Visible = false end
			for _, e in pairs(boxInEdges) do e.Visible = false end
			for _, e in pairs(boxEdges) do e.Visible = false end
			healthOutline.Visible = false
			healthText.Visible = false
			nameLabel.Visible = false
			weaponTextLabel.Visible = false
			weaponIconLabel.Visible = false
			for _, fl in ipairs(flagLabels) do
				fl.Visible = false
			end
		end

		local function projectWorldPoint(camCF, halfTan, aspect, vpSize, worldPos)
			local rel = camCF:PointToObjectSpace(worldPos)
			local depth = -rel.Z
			if depth <= 0.05 then
				return nil
			end
			local halfH = halfTan * depth
			local halfW = halfH * aspect
			local nx = 0.5 + (rel.X / (2 * halfW))
			local ny = 0.5 - (rel.Y / (2 * halfH))
			return nx * vpSize.X, ny * vpSize.Y
		end

		local r15Bones = {
			{ "Head", "UpperTorso" },
			{ "UpperTorso", "LowerTorso" },
			{ "UpperTorso", "LeftUpperArm" },
			{ "LeftUpperArm", "LeftLowerArm" },
			{ "LeftLowerArm", "LeftHand" },
			{ "UpperTorso", "RightUpperArm" },
			{ "RightUpperArm", "RightLowerArm" },
			{ "RightLowerArm", "RightHand" },
			{ "LowerTorso", "LeftUpperLeg" },
			{ "LeftUpperLeg", "LeftLowerLeg" },
			{ "LeftLowerLeg", "LeftFoot" },
			{ "LowerTorso", "RightUpperLeg" },
			{ "RightUpperLeg", "RightLowerLeg" },
			{ "RightLowerLeg", "RightFoot" },
		}
		local r6Bones = {
			{ "Head", "Torso" },
			{ "Torso", "Left Arm" },
			{ "Torso", "Right Arm" },
			{ "Torso", "Left Leg" },
			{ "Torso", "Right Leg" },
		}

		local function renderESPOverlay()
			if not currentClone then
				hideESPOverlay()
				return
			end
			local vpSize = canvas.AbsoluteSize
			if vpSize.X <= 4 or vpSize.Y <= 4 then
				hideESPOverlay()
				return
			end

			local needBounds = espState.Box or espState.BoxFill or espState.HealthBar or espState.Name or espState.Weapon or espState.Flags
			local needSkel = espState.Skeleton
			if not needBounds and not needSkel then
				hideESPOverlay()
				return
			end

			local camCF = camera.CFrame
			local halfTan = math.tan(math.rad(math.clamp(camera.FieldOfView, 10, 110) * 0.5))
			local aspect = vpSize.X / math.max(vpSize.Y, 1)

			if needSkel then
				local pairsList = currentClone:FindFirstChild("UpperTorso") and r15Bones or r6Bones
				local skCol = espState.SkeletonColor or Color3.new(1, 1, 1)
				local skTrans = math.clamp(espState.SkeletonTransparency or 0.2, 0, 1)
				local usedIdx = 0
				for _, pair in ipairs(pairsList) do
					local pA = currentClone:FindFirstChild(pair[1])
					local pB = currentClone:FindFirstChild(pair[2])
					if pA and pA:IsA("BasePart") and pB and pB:IsA("BasePart") then
						local x1, y1 = projectWorldPoint(camCF, halfTan, aspect, vpSize, pA.Position)
						local x2, y2 = projectWorldPoint(camCF, halfTan, aspect, vpSize, pB.Position)
						if x1 and x2 then
							usedIdx = usedIdx + 1
							local seg = skelLines[usedIdx]
							if seg then
								local dx = x2 - x1
								local dy = y2 - y1
								local dist = math.sqrt(dx * dx + dy * dy)
								seg.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
								seg.Size = UDim2.fromOffset(math.max(dist, 1), 1)
								seg.Rotation = math.deg(math.atan2(dy, dx))
								seg.BackgroundColor3 = skCol
								seg.BackgroundTransparency = skTrans
								seg.Visible = true
							end
						end
					end
				end
				for i = usedIdx + 1, #skelLines do
					skelLines[i].Visible = false
				end
			else
				for _, ln in ipairs(skelLines) do
					ln.Visible = false
				end
			end

			if not needBounds then
				boxFillFrame.Visible = false
				for _, e in pairs(boxOutEdges) do e.Visible = false end
				for _, e in pairs(boxInEdges) do e.Visible = false end
				for _, e in pairs(boxEdges) do e.Visible = false end
				healthOutline.Visible = false
				healthText.Visible = false
				nameLabel.Visible = false
				weaponTextLabel.Visible = false
				weaponIconLabel.Visible = false
				for _, fl in ipairs(flagLabels) do fl.Visible = false end
				return
			end

			local minX, maxX = math.huge, -math.huge
			local minY, maxY = math.huge, -math.huge
			local foundAny = false
			for _, part in ipairs(currentClone:GetDescendants()) do
				if part:IsA("BasePart") and limbCheckSet[part.Name] and part.Transparency < 0.99 then
					local hx, hy, hz = part.Size.X * 0.5, part.Size.Y * 0.5, part.Size.Z * 0.5
					local cf = part.CFrame
					for sx = -1, 1, 2 do
						for sy = -1, 1, 2 do
							for sz = -1, 1, 2 do
								local px, py = projectWorldPoint(camCF, halfTan, aspect, vpSize, cf:PointToWorldSpace(Vector3.new(sx * hx, sy * hy, sz * hz)))
								if px then
									foundAny = true
									if px < minX then minX = px end
									if px > maxX then maxX = px end
									if py < minY then minY = py end
									if py > maxY then maxY = py end
								end
							end
						end
					end
				end
			end

			if not foundAny then
				hideESPOverlay()
				return
			end

			local boxX = math.floor(minX)
			local boxY = math.floor(minY)
			local boxW = math.max(math.floor(maxX - minX), 16)
			local boxH = math.max(math.floor(maxY - minY), 32)

			if espState.Box then
				local topCol = espState.BoxTopColor or Color3.new(1, 1, 1)
				local botCol = espState.BoxBottomColor or Color3.new(1, 1, 1)
				local outCol = espState.BoxOutlineColor or Color3.new(0, 0, 0)
				local topTrans = math.clamp(espState.BoxTopTransparency or 0, 0, 1)
				local botTrans = math.clamp(espState.BoxBottomTransparency or 0, 0, 1)
				local outTrans = math.clamp(espState.BoxOutlineTransparency or 0, 0, 1)

				boxOutEdges.Top.Position = UDim2.fromOffset(boxX - 1, boxY - 1)
				boxOutEdges.Top.Size = UDim2.fromOffset(boxW + 2, 1)
				boxOutEdges.Bottom.Position = UDim2.fromOffset(boxX - 1, boxY + boxH)
				boxOutEdges.Bottom.Size = UDim2.fromOffset(boxW + 2, 1)
				boxOutEdges.Left.Position = UDim2.fromOffset(boxX - 1, boxY)
				boxOutEdges.Left.Size = UDim2.fromOffset(1, boxH)
				boxOutEdges.Right.Position = UDim2.fromOffset(boxX + boxW, boxY)
				boxOutEdges.Right.Size = UDim2.fromOffset(1, boxH)
				for _, e in pairs(boxOutEdges) do
					e.BackgroundColor3 = outCol
					e.BackgroundTransparency = outTrans
					e.Visible = true
				end

				boxInEdges.Top.Position = UDim2.fromOffset(boxX + 1, boxY + 1)
				boxInEdges.Top.Size = UDim2.fromOffset(math.max(boxW - 2, 1), 1)
				boxInEdges.Bottom.Position = UDim2.fromOffset(boxX + 1, boxY + boxH - 2)
				boxInEdges.Bottom.Size = UDim2.fromOffset(math.max(boxW - 2, 1), 1)
				boxInEdges.Left.Position = UDim2.fromOffset(boxX + 1, boxY + 2)
				boxInEdges.Left.Size = UDim2.fromOffset(1, math.max(boxH - 4, 1))
				boxInEdges.Right.Position = UDim2.fromOffset(boxX + boxW - 2, boxY + 2)
				boxInEdges.Right.Size = UDim2.fromOffset(1, math.max(boxH - 4, 1))
				for _, e in pairs(boxInEdges) do
					e.BackgroundColor3 = outCol
					e.BackgroundTransparency = outTrans
					e.Visible = true
				end

				boxEdges.Top.Position = UDim2.fromOffset(boxX, boxY)
				boxEdges.Top.Size = UDim2.fromOffset(boxW, 1)
				boxEdges.Top.BackgroundColor3 = topCol
				boxEdges.Top.BackgroundTransparency = topTrans
				boxEdges.Top.Visible = true

				boxEdges.Bottom.Position = UDim2.fromOffset(boxX, boxY + boxH - 1)
				boxEdges.Bottom.Size = UDim2.fromOffset(boxW, 1)
				boxEdges.Bottom.BackgroundColor3 = botCol
				boxEdges.Bottom.BackgroundTransparency = botTrans
				boxEdges.Bottom.Visible = true

				boxEdges.Left.Position = UDim2.fromOffset(boxX, boxY)
				boxEdges.Left.Size = UDim2.fromOffset(1, boxH)
				boxEdges.Left.BackgroundColor3 = Color3.new(1, 1, 1)
				boxEdges.Left.BackgroundTransparency = 0
				boxLeftGrad.Color = ColorSequence.new(topCol, botCol)
				boxLeftGrad.Transparency = NumberSequence.new(topTrans, botTrans)
				boxEdges.Left.Visible = true

				boxEdges.Right.Position = UDim2.fromOffset(boxX + boxW - 1, boxY)
				boxEdges.Right.Size = UDim2.fromOffset(1, boxH)
				boxEdges.Right.BackgroundColor3 = Color3.new(1, 1, 1)
				boxEdges.Right.BackgroundTransparency = 0
				boxRightGrad.Color = ColorSequence.new(topCol, botCol)
				boxRightGrad.Transparency = NumberSequence.new(topTrans, botTrans)
				boxEdges.Right.Visible = true

				if espState.BoxFill then
					boxFillFrame.Position = UDim2.fromOffset(boxX + 1, boxY + 1)
					boxFillFrame.Size = UDim2.fromOffset(math.max(boxW - 2, 1), math.max(boxH - 2, 1))
					boxFillGrad.Color = ColorSequence.new(espState.BoxFillTopColor or Color3.new(1, 1, 1), espState.BoxFillBottomColor or Color3.new(1, 1, 1))
					boxFillGrad.Transparency = NumberSequence.new(math.clamp(espState.BoxFillTopTransparency or 0.75, 0, 1), math.clamp(espState.BoxFillBottomTransparency or 0.75, 0, 1))
					boxFillFrame.Visible = true
				else
					boxFillFrame.Visible = false
				end
			else
				boxFillFrame.Visible = false
				for _, e in pairs(boxOutEdges) do e.Visible = false end
				for _, e in pairs(boxInEdges) do e.Visible = false end
				for _, e in pairs(boxEdges) do e.Visible = false end
			end

			if espState.HealthBar then
				local hp = math.clamp(tonumber(espState.Health) or 85, 0, 100)
				local frac = hp / 100
				local hTopTrans = math.clamp(espState.HealthTopTransparency or 0, 0, 1)
				local hBotTrans = math.clamp(espState.HealthBottomTransparency or 0, 0, 1)
				healthOutline.Position = UDim2.fromOffset(boxX - 7, boxY - 1)
				healthOutline.Size = UDim2.fromOffset(4, boxH + 2)
				healthOutline.BackgroundTransparency = hTopTrans
				healthOutline.Visible = true

				local fillH = math.max(math.floor(boxH * frac), 1)
				healthFill.Size = UDim2.fromOffset(2, fillH)
				healthGrad.Color = ColorSequence.new(espState.HealthTopColor or Color3.fromRGB(0, 255, 0), espState.HealthBottomColor or Color3.fromRGB(255, 0, 0))
				healthGrad.Transparency = NumberSequence.new(hTopTrans, hBotTrans)

				local hpTopY = math.clamp(boxY + (boxH - fillH) - 4, boxY - 2, boxY + boxH - 10)
				healthText.Text = tostring(math.floor(hp))
				healthText.TextTransparency = hTopTrans
				healthText.TextStrokeTransparency = hTopTrans
				healthText.Position = UDim2.fromOffset(boxX - 36, hpTopY)
				healthText.Visible = hp < 100
			else
				healthOutline.Visible = false
				healthText.Visible = false
			end

			if espState.Name then
				local lp = Services.Players.LocalPlayer
				local defName = lp and ((lp.DisplayName and #lp.DisplayName > 0) and lp.DisplayName or lp.Name) or "Player"
				local nTrans = math.clamp(espState.NameTransparency or 0, 0, 1)
				nameLabel.Text = espState.NameText or defName
				nameLabel.TextColor3 = espState.NameColor or Color3.new(1, 1, 1)
				nameLabel.TextTransparency = nTrans
				nameLabel.TextStrokeTransparency = nTrans
				nameLabel.Position = UDim2.fromOffset(boxX + math.floor(boxW * 0.5), boxY - 2)
				nameLabel.Visible = true
			else
				nameLabel.Visible = false
			end

			if espState.Weapon then
				local wModes = espState.WeaponModes
				local showText = (wModes == nil) or (wModes.Text == true)
				local showIcon = (wModes ~= nil) and (wModes.Icons == true)
				if (not showText) and (not showIcon) then
					showText = true
				end
				local curY = boxY + boxH + 3
				local centerX = boxX + math.floor(boxW * 0.5)
				if showText then
					local wTrans = math.clamp(espState.WeaponTransparency or 0, 0, 1)
					weaponTextLabel.Text = tostring(espState.WeaponText or "AK-47")
					weaponTextLabel.TextColor3 = espState.WeaponColor or Color3.new(1, 1, 1)
					weaponTextLabel.TextTransparency = wTrans
					weaponTextLabel.TextStrokeTransparency = wTrans
					weaponTextLabel.Position = UDim2.fromOffset(centerX, curY)
					weaponTextLabel.Visible = true
					curY = curY + 12
				else
					weaponTextLabel.Visible = false
				end
				if showIcon then
					local wFont = Utilities.LoadWeaponFont()
					if wFont then
						weaponIconLabel.FontFace = wFont
						weaponIconLabel.Text = tostring(espState.WeaponIcon or "W")
					else
						weaponIconLabel.Font = Theme.FontSemibold
						weaponIconLabel.Text = "[" .. tostring(espState.WeaponText or "AK-47") .. "]"
					end
					local iTrans = math.clamp(espState.WeaponIconTransparency or 0, 0, 1)
					weaponIconLabel.TextColor3 = espState.WeaponIconColor or espState.WeaponColor or Color3.new(1, 1, 1)
					weaponIconLabel.TextTransparency = iTrans
					weaponIconLabel.TextStrokeTransparency = iTrans
					weaponIconLabel.Position = UDim2.fromOffset(centerX, curY)
					weaponIconLabel.Visible = true
				else
					weaponIconLabel.Visible = false
				end
			else
				weaponTextLabel.Visible = false
				weaponIconLabel.Visible = false
			end

			if espState.Flags then
				local fOpt = espState.FlagOptions or {}
				local fTrans = math.clamp(espState.FlagsTransparency or 0, 0, 1)
				local activeFlags = {}
				if fOpt.Helmet and fOpt.Kevlar then
					table.insert(activeFlags, { Text = "HK", Color = Color3.fromRGB(255, 230, 70) })
				elseif fOpt.Helmet then
					table.insert(activeFlags, { Text = "H", Color = Color3.fromRGB(255, 230, 70) })
				elseif fOpt.Kevlar then
					table.insert(activeFlags, { Text = "K", Color = Color3.fromRGB(255, 230, 70) })
				end
				if fOpt.C4 then
					table.insert(activeFlags, { Text = "C4", Color = Color3.fromRGB(255, 50, 50) })
				end
				if fOpt.Money then
					table.insert(activeFlags, { Text = "$16000", Color = Color3.fromRGB(0, 255, 120) })
				end
				if fOpt.Ping then
					table.insert(activeFlags, { Text = "24ms", Color = Color3.fromRGB(80, 220, 255) })
				end
				if fOpt.Scoped then
					table.insert(activeFlags, { Text = "SCOPED", Color = Color3.fromRGB(70, 190, 255) })
				end
				if fOpt.Mod then
					table.insert(activeFlags, { Text = "Mod", Color = Color3.fromRGB(255, 50, 50) })
				end
				if #activeFlags == 0 then
					table.insert(activeFlags, { Text = "HK", Color = Color3.fromRGB(255, 230, 70) })
					table.insert(activeFlags, { Text = "C4", Color = Color3.fromRGB(255, 50, 50) })
					table.insert(activeFlags, { Text = "$16000", Color = Color3.fromRGB(0, 255, 120) })
				end
				local fX = math.min(boxX + boxW + 4, math.max(4, vpSize.X - 48))
				local fY = boxY
				for i = 1, #flagLabels do
					local entry = activeFlags[i]
					local fl = flagLabels[i]
					if entry then
						fl.Text = entry.Text
						fl.TextColor3 = entry.Color
						fl.TextTransparency = fTrans
						fl.TextStrokeTransparency = fTrans
						fl.Position = UDim2.fromOffset(fX, fY)
						fl.Visible = true
						fY = fY + 10
					else
						fl.Visible = false
					end
				end
			else
				for _, fl in ipairs(flagLabels) do
					fl.Visible = false
				end
			end
		end

		local function updateCamera()
			camera.FieldOfView = camSettings.FOV
			local rot = CFrame.Angles(0, math.rad(camSettings.Yaw), 0) * CFrame.Angles(math.rad(-camSettings.Pitch), 0, 0)
			local camPos = focusCenter + rot:VectorToWorldSpace(Vector3.new(0, 0, -focusDistance))
			camera.CFrame = CFrame.lookAt(camPos, focusCenter)
		end

		local function stopAnimation()
			if currentTrack then
				pcall(function()
					currentTrack:Stop(0)
					currentTrack:Destroy()
				end)
				currentTrack = nil
			end
			if currentAnimObj then
				currentAnimObj:Destroy()
				currentAnimObj = nil
			end
		end

		local function clearCurrentModel()
			stopAnimation()
			resetChamBackup()
			if currentClone then
				currentClone:Destroy()
				currentClone = nil
			end
		end

		local function findRootPart(model)
			local hrp = model:FindFirstChild("HumanoidRootPart")
			if hrp and hrp:IsA("BasePart") then
				return hrp
			end
			local lower = model:FindFirstChild("LowerTorso")
			if lower and lower:IsA("BasePart") then
				return lower
			end
			local torso = model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso")
			if torso and torso:IsA("BasePart") then
				return torso
			end
			if model.PrimaryPart then
				return model.PrimaryPart
			end
			return model:FindFirstChildWhichIsA("BasePart", true)
		end

		local function resolveAnimationId(sourceModel, clonedModel, modelOpts)
			if modelOpts and (modelOpts.StaticPose == true or modelOpts.AnimationId == false) then
				return nil
			end
			if modelOpts and type(modelOpts.AnimationId) == "string" and modelOpts.AnimationId ~= "" then
				return modelOpts.AnimationId
			end
			if type(camSettings.DefaultAnimationId) == "string" and camSettings.DefaultAnimationId ~= "" then
				return camSettings.DefaultAnimationId
			end
			if not (modelOpts and modelOpts.IdleOnly == true) then
				local animateScript = sourceModel:FindFirstChild("Animate")
				if animateScript then
					local idleFolder = animateScript:FindFirstChild("idle")
					if idleFolder then
						local anim = idleFolder:FindFirstChild("Animation1") or idleFolder:FindFirstChildWhichIsA("Animation")
						if anim and anim.AnimationId ~= "" then
							return anim.AnimationId
						end
					end
				end
				local srcCtrl = sourceModel:FindFirstChildOfClass("Humanoid") or sourceModel:FindFirstChildOfClass("AnimationController")
				if srcCtrl then
					local srcAnimator = srcCtrl:FindFirstChildOfClass("Animator")
					if srcAnimator then
						local okTracks, tracks = pcall(function()
							return srcAnimator:GetPlayingAnimationTracks()
						end)
						if okTracks and type(tracks) == "table" then
							for _, tr in ipairs(tracks) do
								if tr.Animation and tr.Animation.AnimationId ~= "" then
									return tr.Animation.AnimationId
								end
							end
						end
					end
				end
			end
			local cloneHum = clonedModel:FindFirstChildOfClass("Humanoid")
			if cloneHum then
				if cloneHum.RigType == Enum.HumanoidRigType.R6 then
					return "rbxassetid://180435571"
				end
				return "rbxassetid://507766388"
			end
			return nil
		end

		local preview = {}
		preview.Frame = canvas
		preview.Viewport = viewport
		preview.WorldModel = worldModel
		preview.Camera = camera

		preview.ESPState = espState

		function preview:UpdateESP(newState)
			if type(newState) == "table" then
				for k, v in pairs(newState) do
					espState[k] = v
				end
			end
			applyChamsState()
			overlayDirty = true
			renderESPOverlay()
		end

		function preview:GetESP()
			return espState
		end

		function preview:SetAnimation(animationId)
			stopAnimation()
			if not currentClone or type(animationId) ~= "string" or animationId == "" then
				return nil
			end
			local controller = currentClone:FindFirstChildOfClass("Humanoid") or currentClone:FindFirstChildOfClass("AnimationController")
			if not controller then
				return nil
			end
			local animator = controller:FindFirstChildOfClass("Animator")
			if not animator then
				animator = Utilities.Create("Animator", {
					Parent = controller,
				})
			end
			local animObj = Utilities.Create("Animation", {
				Parent = controller,
				AnimationId = animationId,
			})
			currentAnimObj = animObj
			local okLoad, track = pcall(function()
				return animator:LoadAnimation(animObj)
			end)
			if okLoad and track then
				track.Looped = true
				pcall(function()
					track:Play(0.1)
				end)
				currentTrack = track
				return track
			end
			return nil
		end

		function preview:Reframe()
			if not currentClone then
				return
			end
			local minV = Vector3.new(math.huge, math.huge, math.huge)
			local maxV = Vector3.new(-math.huge, -math.huge, -math.huge)
			local foundLimb = false
			for _, part in ipairs(currentClone:GetDescendants()) do
				if part:IsA("BasePart") and limbCheckSet[part.Name] and part.Transparency < 0.99 then
					foundLimb = true
					local hx, hy, hz = part.Size.X * 0.5, part.Size.Y * 0.5, part.Size.Z * 0.5
					local cf = part.CFrame
					for sx = -1, 1, 2 do
						for sy = -1, 1, 2 do
							for sz = -1, 1, 2 do
								local wp = cf:PointToWorldSpace(Vector3.new(sx * hx, sy * hy, sz * hz))
								minV = Vector3.new(math.min(minV.X, wp.X), math.min(minV.Y, wp.Y), math.min(minV.Z, wp.Z))
								maxV = Vector3.new(math.max(maxV.X, wp.X), math.max(maxV.Y, wp.Y), math.max(maxV.Z, wp.Z))
							end
						end
					end
				end
			end
			local boxPos, boxSize
			if foundLimb then
				boxPos = (minV + maxV) * 0.5
				boxSize = maxV - minV
			else
				local boxCF, bSz = currentClone:GetBoundingBox()
				boxPos = boxCF.Position
				boxSize = bSz
			end
			local halfFov = math.rad(math.clamp(camSettings.FOV, 10, 110) * 0.5)
			local tanHalf = math.tan(halfFov)
			local heightDist = (boxSize.Y * 0.5) / tanHalf
			local widthDist = (boxSize.X * 0.5) / tanHalf
			focusDistance = math.max(heightDist, widthDist, 2.5) * camSettings.Zoom
			focusCenter = boxPos + camSettings.Offset
			updateCamera()
			overlayDirty = true
		end

		function preview:SetCameraSettings(newSettings)
			if type(newSettings) ~= "table" then
				return
			end
			for k, v in pairs(newSettings) do
				camSettings[k] = v
			end
			if newSettings.Ambient then
				viewport.Ambient = newSettings.Ambient
			end
			if newSettings.LightColor then
				viewport.LightColor = newSettings.LightColor
			end
			if newSettings.LightDirection then
				viewport.LightDirection = newSettings.LightDirection
			end
			if currentClone then
				preview:Reframe()
			else
				updateCamera()
			end
		end

		function preview:GetModel()
			return currentClone
		end

		function preview:Clear()
			loadToken = loadToken + 1
			clearLocalBindings()
			clearCurrentModel()
		end

		function preview:SetModel(sourceModel, modelOpts)
			modelOpts = modelOpts or {}
			if not modelOpts.KeepLocalBinding then
				clearLocalBindings()
			end
			clearCurrentModel()
			if not sourceModel or not sourceModel:IsA("Model") then
				return nil
			end

			local prevArch = {}
			local function unlockArch(inst)
				prevArch[inst] = inst.Archivable
				inst.Archivable = true
			end
			unlockArch(sourceModel)
			for _, desc in ipairs(sourceModel:GetDescendants()) do
				unlockArch(desc)
			end
			local okClone, cloned = pcall(function()
				return sourceModel:Clone()
			end)
			for inst, oldVal in pairs(prevArch) do
				pcall(function()
					inst.Archivable = oldVal
				end)
			end
			if not okClone or not cloned then
				return nil
			end

			local weaponTokens = {
				"weapon", "equipped", "viewmodel", "gunvisual", "muzzle", "silencer", "suppressor", "magazine",
				"firepart", "shelleject", "aimpart", "serverweapon", "gunmodel", "weaponmodel",
				"ak47", "m4a4", "m4a1", "awp", "ssg08", "scout", "scar20", "g3sg1", "deagle", "glock",
				"usp", "p250", "p2000", "tec9", "cz75", "revolver", "r8", "beretta", "fiveseven", "p90",
				"mp5", "mp7", "mp9", "mac10", "ump45", "famas", "galil", "aug", "sg553", "ppbizon", "bizon",
				"nova", "xm1014", "mag7", "sawedoff", "m249", "negev", "knife", "karambit", "bayonet",
				"butterfly", "falchion", "huntsman", "stiletto", "grenade", "flashbang", "molotov",
				"incendiary", "decoy", "c4", "defusekit", "zeus", "taser",
			}
			local weaponExact = {
				gut = true, bomb = true, gun = true, primary = true, secondary = true, melee = true,
			}
			local function isWeaponLikeName(nameStr)
				local ln = string.lower(tostring(nameStr or ""))
				if weaponExact[ln] then
					return true
				end
				for _, tok in ipairs(weaponTokens) do
					if string.find(ln, tok, 1, true) then
						return true
					end
				end
				return false
			end
			local function isWeaponContainer(inst)
				if not (inst:IsA("Model") or inst:IsA("Folder") or inst:IsA("Tool")) then
					return false
				end
				if inst == cloned or inst:IsA("Accessory") then
					return false
				end
				if isWeaponLikeName(inst.Name) then
					return true
				end
				if inst:FindFirstChild("FirePart", true)
					or inst:FindFirstChild("FirePartSuppressed", true)
					or inst:FindFirstChild("GunVisual", true)
					or inst:FindFirstChild("ShellEject", true)
					or inst:FindFirstChild("AimPart", true)
					or inst:FindFirstChild("Muzzle", true) then
					return true
				end
				return false
			end

			local hideWeaponsNow = (modelOpts.HideWeapons == true or modelOpts.StaticPose == true)
			local hasFakeHead = (cloned:FindFirstChild("FakeHead", true) ~= nil)
			local sourceInWorkspace = sourceModel:IsDescendantOf(Services.Workspace)

			for _, desc in ipairs(cloned:GetDescendants()) do
				if not desc.Parent then
					continue
				end
				local lowerN = string.lower(desc.Name)
				if desc:IsA("LuaSourceContainer")
					or desc:IsA("Sound")
					or desc:IsA("ForceField")
					or desc:IsA("BillboardGui")
					or desc:IsA("SurfaceGui")
					or desc:IsA("Tool") then
					desc:Destroy()
				elseif (desc:IsA("Folder") or desc:IsA("Model")) and (string.find(lowerN, "hitbox", 1, true) ~= nil or string.find(lowerN, "collision", 1, true) ~= nil or string.find(lowerN, "ragdoll", 1, true) ~= nil or lowerN == "col") then
					desc:Destroy()
				elseif hideWeaponsNow and isWeaponContainer(desc) then
					desc:Destroy()
				elseif modelOpts.StaticPose == true and (desc:IsA("Animator") or desc:IsA("AnimationController") or desc:IsA("Animation")) then
					desc:Destroy()
				elseif hideWeaponsNow and isWeaponLikeName(desc.Name) and not limbCheckSet[desc.Name] and desc.Name ~= "HumanoidRootPart" then
					desc:Destroy()
				elseif desc:IsA("Motor6D") then
					if modelOpts.StaticPose == true then
						desc.Transform = CFrame.new()
					end
				elseif desc:IsA("BasePart") then
					local isLimb = (limbCheckSet[desc.Name] == true)
					local inAcc = (desc:FindFirstAncestorOfClass("Accessory") ~= nil) or (desc:GetAttribute("IsPreviewAccessory") == true)
					local hasHitboxAttr = (desc:GetAttribute("Hitbox") == true) and (not isLimb)
					local isHeadPlaceholder = (desc.Name == "Head" and hasFakeHead and desc.Transparency >= 0.95)
					local isHiddenUtil = hasHitboxAttr
						or lowerN == "humanoidrootpart"
						or ((not isLimb) and (lowerN == "col"
							or string.find(lowerN, "hitbox", 1, true) ~= nil
							or string.find(lowerN, "headhb", 1, true) ~= nil
							or string.sub(lowerN, -2) == "hb"
							or string.find(lowerN, "ragdoll", 1, true) ~= nil
							or string.find(lowerN, "ring", 1, true) ~= nil
							or string.find(lowerN, "circle", 1, true) ~= nil
							or string.find(lowerN, "indicator", 1, true) ~= nil
							or string.find(lowerN, "shadow", 1, true) ~= nil
							or desc.Name == "ClientProjectiles"
							or string.find(lowerN, "bullet", 1, true) ~= nil
							or desc.Name == "Flash"
							or desc.Name == "GunVisual"))
						or isHeadPlaceholder
						or (desc.Transparency >= 0.85 and (not inAcc) and (not isLimb))
					if hasHitboxAttr or ((not isLimb) and (string.find(lowerN, "hitbox", 1, true) ~= nil or string.find(lowerN, "headhb", 1, true) ~= nil or lowerN == "col")) or (desc.Transparency >= 0.85 and not isLimb and not inAcc and lowerN ~= "humanoidrootpart") then
						desc:Destroy()
					elseif isHiddenUtil then
						desc.Transparency = 1
						desc.LocalTransparencyModifier = 0
					elseif isLimb or inAcc then
						desc.Transparency = 0
						desc.LocalTransparencyModifier = 0
					else
						desc.LocalTransparencyModifier = 0
					end
					if desc.Parent then
						desc.Anchored = false
						desc.CanCollide = false
					end
				end
			end

			local rootPart = findRootPart(cloned)
			if not rootPart then
				cloned:Destroy()
				return nil
			end
			rootPart.Anchored = true
			cloned.PrimaryPart = rootPart

			local weldConstraintOffsets = {}
			if modelOpts.StaticPose == true or modelOpts.IdleOnly == true then
				for _, wc in ipairs(cloned:GetDescendants()) do
					if wc:IsA("WeldConstraint") and wc.Part0 and wc.Part1 and wc.Part0:IsA("BasePart") and wc.Part1:IsA("BasePart") then
						table.insert(weldConstraintOffsets, {
							P0 = wc.Part0,
							P1 = wc.Part1,
							Rel = wc.Part0.CFrame:ToObjectSpace(wc.Part1.CFrame),
						})
					end
				end
			end

			cloned:PivotTo(CFrame.new(0, 0, 0))

			local animHum = cloned:FindFirstChildOfClass("Humanoid")
			local isR15Rig = not animHum or animHum.RigType == Enum.HumanoidRigType.R15
			local pitchNeutralJoints = {
				Root = true,
				Waist = true,
				Neck = true,
			}
			if modelOpts.StaticPose == true or modelOpts.IdleOnly == true then
				local jointAdj = {}
				local function addAdj(p, edge)
					if not jointAdj[p] then jointAdj[p] = {} end
					table.insert(jointAdj[p], edge)
				end
				for _, m in ipairs(cloned:GetDescendants()) do
					if m:IsA("Motor6D") and m.Part0 and m.Part1 then
						m.Transform = CFrame.new()
						if sourceInWorkspace and isR15Rig and pitchNeutralJoints[m.Name] then
							m.C0 = CFrame.new(m.C0.Position)
							m.C1 = CFrame.new(m.C1.Position)
						end
						addAdj(m.Part0, { Motor = m, To = m.Part1, Forward = true })
						addAdj(m.Part1, { Motor = m, To = m.Part0, Forward = false })
					end
				end
				local queue = { rootPart }
				local visited = { [rootPart] = true }
				local qIdx = 1
				while qIdx <= #queue do
					local curP = queue[qIdx]
					qIdx = qIdx + 1
					local edges = jointAdj[curP]
					if edges then
						for _, e in ipairs(edges) do
							local nextP = e.To
							if nextP and not visited[nextP] then
								visited[nextP] = true
								if e.Forward then
									nextP.CFrame = curP.CFrame * e.Motor.C0 * e.Motor.C1:Inverse()
								else
									nextP.CFrame = curP.CFrame * e.Motor.C1 * e.Motor.C0:Inverse()
								end
								table.insert(queue, nextP)
							end
						end
					end
				end
				for _ = 1, 4 do
					local progressed = false
					for _, wcRec in ipairs(weldConstraintOffsets) do
						if wcRec.P0.Parent and wcRec.P1.Parent then
							if visited[wcRec.P0] and not visited[wcRec.P1] then
								visited[wcRec.P1] = true
								wcRec.P1.CFrame = wcRec.P0.CFrame * wcRec.Rel
								progressed = true
							elseif visited[wcRec.P1] and not visited[wcRec.P0] then
								visited[wcRec.P0] = true
								wcRec.P0.CFrame = wcRec.P1.CFrame * wcRec.Rel:Inverse()
								progressed = true
							end
						end
					end
					for _, w in ipairs(cloned:GetDescendants()) do
						if w:IsA("Weld") and w.Part0 and w.Part1 and w.Part0:IsA("BasePart") and w.Part1:IsA("BasePart") then
							if visited[w.Part0] and not visited[w.Part1] then
								visited[w.Part1] = true
								w.Part1.CFrame = w.Part0.CFrame * w.C0 * w.C1:Inverse()
								progressed = true
							elseif visited[w.Part1] and not visited[w.Part0] then
								visited[w.Part0] = true
								w.Part0.CFrame = w.Part1.CFrame * w.C1 * w.C0:Inverse()
								progressed = true
							end
						end
					end
					if not progressed then
						break
					end
				end
				if modelOpts.StaticPose == true then
					for _, p in ipairs(cloned:GetDescendants()) do
						if p:IsA("BasePart") then
							p.Anchored = true
							p.CanCollide = false
							p.Massless = true
						end
					end
				else
					rootPart.Anchored = true
				end
			end

			local srcRoot = findRootPart(sourceModel)
			local charAcc = Services.Workspace:FindFirstChild("CharacterAccessories")
			local accFolder = charAcc and charAcc:FindFirstChild(sourceModel.Name)
			if accFolder and srcRoot then
				local hasRightGlove = accFolder:FindFirstChild("RightGlove") ~= nil
				local hasLeftGlove = accFolder:FindFirstChild("LeftGlove") ~= nil
				if hasRightGlove then
					local rh = cloned:FindFirstChild("RightHand")
					if rh and rh:IsA("BasePart") then rh.Transparency = 1 end
				end
				if hasLeftGlove then
					local lh = cloned:FindFirstChild("LeftHand")
					if lh and lh:IsA("BasePart") then lh.Transparency = 1 end
				end
				local srcLimbs = {}
				for _, ch in ipairs(sourceModel:GetChildren()) do
					if ch:IsA("BasePart") and limbCheckSet[ch.Name] then
						table.insert(srcLimbs, ch)
					end
				end
				local function resolveAttachedLimb(srcAccPart)
					for _, ch in ipairs(srcAccPart:GetChildren()) do
						if ch:IsA("Weld") or ch:IsA("WeldConstraint") or ch:IsA("Motor6D") then
							local other = ch.Part0 == srcAccPart and ch.Part1 or (ch.Part1 == srcAccPart and ch.Part0 or nil)
							if other and other:IsA("BasePart") and other:IsDescendantOf(sourceModel) then
								return other
							end
						end
					end
					local an = string.lower(srcAccPart.Name)
					if string.find(an, "rightglove", 1, true) then
						local r = sourceModel:FindFirstChild("RightHand")
						if r then return r end
					elseif string.find(an, "leftglove", 1, true) then
						local l = sourceModel:FindFirstChild("LeftHand")
						if l then return l end
					elseif string.find(an, "head", 1, true) or string.find(an, "helmet", 1, true) or string.find(an, "mask", 1, true) or string.find(an, "hat", 1, true) or string.find(an, "balaclava", 1, true) or string.find(an, "goggles", 1, true) then
						local h = sourceModel:FindFirstChild("Head")
						if h then return h end
					elseif string.find(an, "vest", 1, true) or string.find(an, "torso", 1, true) or string.find(an, "chest", 1, true) or string.find(an, "armor", 1, true) or string.find(an, "kevlar", 1, true) then
						local u = sourceModel:FindFirstChild("UpperTorso") or sourceModel:FindFirstChild("Torso")
						if u then return u end
					end
					local bestLimb = srcRoot
					local bestDist = math.huge
					for _, sl in ipairs(srcLimbs) do
						local dist = (srcAccPart.Position - sl.Position).Magnitude
						if dist < bestDist then
							bestDist = dist
							bestLimb = sl
						end
					end
					return bestLimb
				end
				for _, accChild in ipairs(accFolder:GetChildren()) do
					if (modelOpts.HideWeapons == true or modelOpts.StaticPose == true) and isWeaponLikeName(accChild.Name) then
						continue
					end
					local okCopy, accClone = pcall(function()
						local prevA = accChild.Archivable
						accChild.Archivable = true
						local c = accChild:Clone()
						accChild.Archivable = prevA
						return c
					end)
					if okCopy and accClone then
						local srcPartMap = {}
						if accChild:IsA("BasePart") and accClone:IsA("BasePart") then
							srcPartMap[accClone] = accChild
						else
							local srcParts = {}
							for _, d in ipairs(accChild:GetDescendants()) do
								if d:IsA("BasePart") then table.insert(srcParts, d) end
							end
							local cIdx = 0
							for _, d in ipairs(accClone:GetDescendants()) do
								if d:IsA("BasePart") then
									cIdx = cIdx + 1
									srcPartMap[d] = srcParts[cIdx]
								end
							end
						end
						local anchorAccessory = modelOpts.StaticPose == true
						for _, d in ipairs(accClone:GetDescendants()) do
							if d:IsA("LuaSourceContainer") or d:IsA("Sound") then
								d:Destroy()
							elseif d:IsA("Weld") or d:IsA("WeldConstraint") or d:IsA("Motor6D") then
								local p0 = d.Part0
								local p1 = d.Part1
								if (p0 and not p0:IsDescendantOf(accClone) and p0 ~= accClone) or (p1 and not p1:IsDescendantOf(accClone) and p1 ~= accClone) then
									d:Destroy()
								end
							end
						end
						for _, d in ipairs(accClone:GetDescendants()) do
							if d:IsA("BasePart") then
								local ln = string.lower(d.Name)
								if string.find(ln, "hitbox", 1, true) or string.find(ln, "ring", 1, true) or string.find(ln, "shadow", 1, true) then
									d.Transparency = 1
								else
									d.Transparency = 0
								end
								d.LocalTransparencyModifier = 0
								d.Anchored = anchorAccessory
								d.CanCollide = false
								d.Massless = true
								d:SetAttribute("IsPreviewAccessory", true)
								local sOrig = srcPartMap[d]
								local sLimb = sOrig and resolveAttachedLimb(sOrig) or srcRoot
								local cLimb = (sLimb and cloned:FindFirstChild(sLimb.Name)) or rootPart
								if sOrig and sLimb and cLimb and cLimb:IsA("BasePart") then
									d.CFrame = cLimb.CFrame * sLimb.CFrame:ToObjectSpace(sOrig.CFrame)
								else
									d.CFrame = rootPart.CFrame * srcRoot.CFrame:ToObjectSpace(d.CFrame)
								end
								if not anchorAccessory and cLimb and cLimb:IsA("BasePart") then
									Utilities.Create("WeldConstraint", {
										Parent = d,
										Part0 = cLimb,
										Part1 = d,
									})
								end
							end
						end
						if accClone:IsA("BasePart") then
							accClone.Transparency = 0
							accClone.LocalTransparencyModifier = 0
							accClone.Anchored = anchorAccessory
							accClone.CanCollide = false
							accClone.Massless = true
							accClone:SetAttribute("IsPreviewAccessory", true)
							local sLimb = resolveAttachedLimb(accChild)
							local cLimb = (sLimb and cloned:FindFirstChild(sLimb.Name)) or rootPart
							if sLimb and cLimb and cLimb:IsA("BasePart") then
								accClone.CFrame = cLimb.CFrame * sLimb.CFrame:ToObjectSpace(accChild.CFrame)
							else
								accClone.CFrame = rootPart.CFrame * srcRoot.CFrame:ToObjectSpace(accClone.CFrame)
							end
							if not anchorAccessory and cLimb and cLimb:IsA("BasePart") then
								Utilities.Create("WeldConstraint", {
									Parent = accClone,
									Part0 = cLimb,
									Part1 = accClone,
								})
							end
						end
						accClone.Parent = cloned
					end
				end
			end

			local hum = cloned:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				hum.AutoRotate = false
				if modelOpts.StaticPose == true then
					hum.PlatformStand = true
					pcall(function()
						hum.EvaluateStateMachine = false
					end)
				end
			end

			cloned.Parent = worldModel
			currentClone = cloned
			resetChamBackup()

			if modelOpts.CameraSettings then
				preview:SetCameraSettings(modelOpts.CameraSettings)
			else
				preview:Reframe()
			end

			local animId = resolveAnimationId(sourceModel, cloned, modelOpts)
			if animId then
				preview:SetAnimation(animId)
			end

			applyChamsState()
			overlayDirty = true
			renderESPOverlay()

			return cloned
		end

		function preview:UseLocalPlayer(autoRespawn)
			clearLocalBindings()
			loadToken = loadToken + 1
			local myToken = loadToken
			local lp = Services.Players.LocalPlayer
			if not lp then
				return
			end
			local useStatic = (opts.StaticPose == true or opts.AnimationId == false)
			local useHideWeapons = (opts.HideWeapons == true or useStatic)

			local function applyFallbackUserModel()
				task.spawn(function()
					local okM, mdl = pcall(function()
						return Services.Players:CreateHumanoidModelFromUserId(lp.UserId)
					end)
					if myToken ~= loadToken then
						if okM and mdl then mdl:Destroy() end
						return
					end
					if okM and mdl and (not currentClone or not currentClone.Parent) then
						preview:SetModel(mdl, { KeepLocalBinding = true, StaticPose = true, HideWeapons = true, AnimationId = false })
						mdl:Destroy()
					elseif okM and mdl then
						mdl:Destroy()
					end
				end)
			end

			local function applyCharacter(char)
				if myToken ~= loadToken or not char then
					return
				end
				task.spawn(function()
					if not char:FindFirstChildOfClass("Humanoid") then
						char:WaitForChild("Humanoid", 5)
					end
					if not findRootPart(char) then
						char:WaitForChild("HumanoidRootPart", 3)
					end
					if myToken ~= loadToken or not char.Parent then
						return
					end
					local res = preview:SetModel(char, {
						KeepLocalBinding = true,
						StaticPose = useStatic,
						HideWeapons = useHideWeapons,
						AnimationId = opts.AnimationId,
						IdleOnly = not useStatic,
					})
					if not res then
						applyFallbackUserModel()
					end
				end)
			end

			if lp.Character then
				applyCharacter(lp.Character)
			else
				applyFallbackUserModel()
			end

			table.insert(localConns, lp.CharacterAppearanceLoaded:Connect(function(char)
				applyCharacter(char)
			end))

			if autoRespawn ~= false then
				table.insert(localConns, lp.CharacterAdded:Connect(function(char)
					applyCharacter(char)
				end))
			end
		end

		Utilities.Track(viewport.InputBegan:Connect(function(input)
			if camSettings.DragRotate and input.UserInputType == Enum.UserInputType.MouseButton1 then
				draggingPreview = true
				lastDragPos = input.Position
			end
		end))

		Utilities.Track(Services.UserInputService.InputChanged:Connect(function(input)
			if draggingPreview and input.UserInputType == Enum.UserInputType.MouseMovement and lastDragPos then
				local delta = input.Position - lastDragPos
				lastDragPos = input.Position
				camSettings.Yaw = (camSettings.Yaw - delta.X * 0.65) % 360
				camSettings.Pitch = math.clamp(camSettings.Pitch + delta.Y * 0.35, -35, 45)
				updateCamera()
				overlayDirty = true
			end
		end))

		Utilities.Track(Services.UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				draggingPreview = false
				lastDragPos = nil
			end
		end))

		local function isActuallyVisible(gui)
			local curr = gui
			while curr and curr:IsA("GuiObject") do
				if not curr.Visible then
					return false
				end
				curr = curr.Parent
			end
			return true
		end

		Utilities.Track(Services.RunService.RenderStepped:Connect(function(dt)
			if not State.Visible or not isActuallyVisible(canvas) or canvas.AbsoluteSize.X <= 0 then
				return
			end
			local curSize = canvas.AbsoluteSize
			if curSize ~= lastCanvasSize then
				lastCanvasSize = curSize
				overlayDirty = true
			end
			local isAnimating = false
			if currentClone and currentTrack then
				if not currentTrack.IsPlaying then
					pcall(function()
						currentTrack:Play(0.05)
					end)
				end
				isAnimating = true
				overlayDirty = true
			end
			if currentClone and camSettings.AutoRotate and not draggingPreview then
				camSettings.Yaw = (camSettings.Yaw + dt * camSettings.AutoRotateSpeed) % 360
				updateCamera()
				overlayDirty = true
			end
			for _, entry in ipairs(chamProxies) do
				if entry.Source and entry.Source.Parent and entry.Proxy and entry.Proxy.Parent then
					local srcCF = entry.Source.CFrame
					if isAnimating or entry.LastSourceCF ~= srcCF then
						entry.LastSourceCF = srcCF
						entry.Proxy.CFrame = entry.IsHead and (srcCF * CFrame.Angles(0, 0, math.rad(90))) or srcCF
					end
				end
			end
			if overlayDirty then
				overlayDirty = false
				renderESPOverlay()
			end
		end))

		Utilities.Track(canvas.Destroying:Connect(function()
			preview:Clear()
		end))

		if opts.Model then
			preview:SetModel(opts.Model, { StaticPose = opts.StaticPose, HideWeapons = opts.HideWeapons, AnimationId = opts.AnimationId })
		elseif opts.UseLocalPlayer then
			preview:UseLocalPlayer(opts.AutoRespawn)
		else
			updateCamera()
		end

		return preview
	end

	function groupbox:AddModelPreview(opts)
		return groupbox:AddPreviewCanvas(opts)
	end

	return groupbox
end

local WindowModule = {}

function WindowModule.Create(opts)
	opts = opts or {}
	local titleText = opts.Title or "FATALITY"
	local width = opts.Width or Theme.WindowWidth
	local height = opts.Height or Theme.WindowHeight
	State.ToggleKey = opts.ToggleKey ~= nil and opts.ToggleKey or Enum.KeyCode.Insert
	local onVisibleChanged = opts.OnVisibleChanged

	local screenGui = Utilities.Create("ScreenGui", {
		Parent = Utilities.GetGuiParent(),
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
	})
	State.ScreenGui = screenGui

	local snowBackdrop = Utilities.Create("Frame", {
		Parent = screenGui,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 0,
	})

	local snowParticles = {}
	local snowBuilt = false
	local function ensureSnowParticles()
		if snowBuilt then
			return
		end
		snowBuilt = true
		local rng = Random.new(20251225)
		for i = 1, 90 do
			local sz = rng:NextInteger(2, 6)
			local isFrost = (i % 3 == 0)
			local opacity = rng:NextNumber(0.35, 0.90)
			local pf = Utilities.Create("Frame", {
				Parent = snowBackdrop,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(rng:NextNumber(0, 1), rng:NextNumber(0, 1)),
				Size = UDim2.fromOffset(sz, sz),
				BackgroundColor3 = isFrost and Color3.fromHex("E0F7FA") or Color3.fromHex("FFFFFF"),
				BackgroundTransparency = 1 - opacity,
				BorderSizePixel = 0,
				ZIndex = 0,
			})
			Utilities.Create("UICorner", {
				Parent = pf,
				CornerRadius = UDim.new(1, 0),
			})
			local vy = rng:NextNumber(0.055, 0.165) * (0.6 + sz * 0.12)
			table.insert(snowParticles, {
				frame = pf,
				x = rng:NextNumber(0, 1),
				y = rng:NextNumber(0, 1),
				vx = vy * math.tan(math.rad(15)),
				vy = vy,
				phase = rng:NextNumber(0, math.pi * 2),
				amp = rng:NextNumber(0.004, 0.015),
				freq = rng:NextNumber(0.8, 2.0),
			})
		end
	end

	local managedBlur = nil
	local manageBlur = opts.ManageBlur ~= false
	local function syncStandaloneBlur()
		if not manageBlur then
			return
		end
		local wantBlur = State.Visible == true and Theme.WinterFX == true
		if wantBlur then
			if not managedBlur or not managedBlur.Parent then
				managedBlur = Utilities.Create("BlurEffect", {
					Parent = Services.Lighting,
					Size = 24,
					Enabled = true,
				})
			else
				managedBlur.Size = 24
				managedBlur.Enabled = true
			end
		elseif managedBlur and managedBlur.Parent then
			managedBlur.Enabled = false
		end
	end

	local overlayLayer = Utilities.Create("Frame", {
		Parent = screenGui,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 100,
	})
	State.OverlayLayer = overlayLayer

	State.ColorPickerPopup = Widgets.CreateColorPickerPopup()
	State.KeybindMenuPopup = Widgets.CreateKeybindMenuPopup()

	local okInset, topInset = pcall(function()
		local tl, _ = Services.GuiService:GetGuiInset()
		return tl.Y
	end)
	local toastTop = math.max(okInset and topInset or 0, 58) + 12

	local toastHolder = Utilities.Create("Frame", {
		Parent = overlayLayer,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, toastTop),
		Size = UDim2.fromOffset(260, 340),
		BackgroundTransparency = 1,
		ZIndex = 130,
	})
	Utilities.Create("UIListLayout", {
		Parent = toastHolder,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 6),
	})
	State.ToastHolder = toastHolder

	local borderPad = Theme.BorderThickness
	local borderFrame = Utilities.Create("Frame", {
		Parent = screenGui,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(width + borderPad * 2, height + borderPad * 2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 1,
	})

	local borderGradient = Utilities.Create("UIGradient", {
		Parent = borderFrame,
		Rotation = 0,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Theme.Accent),
			ColorSequenceKeypoint.new(0.25, Theme.GroupboxBorder),
			ColorSequenceKeypoint.new(0.50, Theme.WindowBase),
			ColorSequenceKeypoint.new(0.75, Theme.AccentTop),
			ColorSequenceKeypoint.new(1.00, Theme.Accent),
		}),
	})

	local mainWindow = Utilities.Create("Frame", {
		Parent = borderFrame,
		Position = UDim2.fromOffset(borderPad, borderPad),
		Size = UDim2.fromOffset(width, height),
		BackgroundColor3 = Theme.WindowBase,
		BackgroundTransparency = Theme.WindowAlpha,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 2,
	})

	local frostOverlay = Utilities.Create("Frame", {
		Parent = mainWindow,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.90,
		BorderSizePixel = 0,
		Visible = Theme.WinterFX == true,
		ZIndex = 1,
	})
	Utilities.Create("UIGradient", {
		Parent = frostOverlay,
		Rotation = 115,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromHex("E0F7FA")),
			ColorSequenceKeypoint.new(0.45, Color3.fromHex("48CAE4")),
			ColorSequenceKeypoint.new(1.00, Color3.fromHex("00E5FF")),
		}),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.25),
			NumberSequenceKeypoint.new(0.50, 0.72),
			NumberSequenceKeypoint.new(1.00, 0.40),
		}),
	})

	local headerBg = Utilities.Create("Frame", {
		Parent = mainWindow,
		Size = UDim2.new(1, 0, 0, Theme.HeaderHeight),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = Theme.HeaderAlpha,
		BorderSizePixel = 0,
		ZIndex = 1,
	})
	local headerGrad = Utilities.Create("UIGradient", {
		Parent = headerBg,
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.HeaderTop),
			ColorSequenceKeypoint.new(1, Theme.HeaderBottom),
		}),
	})

	local winterFrostImg = Utilities.Create("ImageLabel", {
		Parent = mainWindow,
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "",
		ScaleType = Enum.ScaleType.Stretch,
		ImageTransparency = 0.12,
		Visible = false,
		ZIndex = 2,
	})
	local winterFrostRequested = false
	local winterFrostLoaded = false
	local function ensureWinterFrostImage()
		if winterFrostLoaded then
			winterFrostImg.Visible = Theme.WinterFX == true
			return
		end
		if winterFrostRequested then
			return
		end
		winterFrostRequested = true
		task.spawn(function()
			local asset = Utilities.LoadRemoteImage(
				"https://raw.githubusercontent.com/Mrsims0/Ui/main/gig/Gemini_Generated_Image_8adc8c2c63d4f3f7.png",
				"fatality_winter_frost_v1.png"
			)
			if asset and winterFrostImg and winterFrostImg.Parent then
				winterFrostImg.Image = asset
				winterFrostLoaded = true
				winterFrostImg.Visible = Theme.WinterFX == true
			end
		end)
	end

	local darkGrayscaleImg = Utilities.Create("ImageLabel", {
		Parent = mainWindow,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1.13, 1.14),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "",
		ScaleType = Enum.ScaleType.Stretch,
		ImageTransparency = 0.08,
		Visible = false,
		ZIndex = 2,
	})
	local darkGrayscaleRequested = false
	local darkGrayscaleLoaded = false
	local function ensureDarkGrayscaleImage()
		if darkGrayscaleLoaded then
			darkGrayscaleImg.Visible = Theme.DarkGrayscaleFX == true
			return
		end
		if darkGrayscaleRequested then
			return
		end
		darkGrayscaleRequested = true
		task.spawn(function()
			local asset = Utilities.LoadRemoteImage(
				"https://raw.githubusercontent.com/Mrsims0/Ui/main/gig/Gemini_Generated_Image_26c1616f66157666.png",
				"fatality_dark_grayscale_v1.png"
			)
			if asset and darkGrayscaleImg and darkGrayscaleImg.Parent then
				darkGrayscaleImg.Image = asset
				darkGrayscaleLoaded = true
				darkGrayscaleImg.Visible = Theme.DarkGrayscaleFX == true
			end
		end)
	end

	local header = Utilities.Create("Frame", {
		Parent = mainWindow,
		Size = UDim2.new(1, 0, 0, Theme.HeaderHeight),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 4,
	})
	local headerDivider = Utilities.Create("Frame", {
		Parent = header,
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.new(0, 0, 1, -1),
		BackgroundColor3 = Theme.GroupboxBorder,
		BorderSizePixel = 0,
		ZIndex = 4,
	})

	local logoHolder = Utilities.Create("Frame", {
		Parent = header,
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(118, 34),
		Position = UDim2.new(0, 18, 0.5, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 4,
	})

	local logoGlowImg = nil
	local logoMainImg = nil
	local logoTextCyan, logoTextAccent, logoTextWhite = nil, nil, nil
	local logoAsset = Utilities.LoadRemoteImage(opts.LogoImage, "fatality_catalyst_logo.png")
	if logoAsset then
		logoGlowImg = Utilities.Create("ImageLabel", {
			Parent = logoHolder,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(128, 128),
			BackgroundTransparency = 1,
			Image = logoAsset,
			ImageColor3 = Theme.Accent,
			ImageTransparency = 0.62,
			ScaleType = Enum.ScaleType.Fit,
			Visible = Theme.WinterFX == true,
			ZIndex = 5,
		})
		logoMainImg = Utilities.Create("ImageLabel", {
			Parent = logoHolder,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(124, 124),
			BackgroundTransparency = 1,
			Image = logoAsset,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 6,
		})
	else
		local function createLogoLayer(color, offsetX, z)
			return Utilities.Create("TextLabel", {
				Parent = logoHolder,
				Size = UDim2.fromScale(1, 1),
				Position = UDim2.fromOffset(offsetX, 0),
				BackgroundTransparency = 1,
				Font = Theme.FontBold,
				TextSize = Theme.LogoTextSize,
				TextColor3 = color,
				Text = titleText,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = z,
			})
		end
		logoTextCyan = createLogoLayer(Theme.GlitchCyan, -2, 4)
		logoTextAccent = createLogoLayer(Theme.Accent, 2, 5)
		logoTextWhite = createLogoLayer(Theme.TextActive, 0, 6)
	end

	local tabContainer = Utilities.Create("Frame", {
		Parent = header,
		Size = UDim2.new(1, -170, 1, 0),
		Position = UDim2.fromOffset(156, 0),
		BackgroundTransparency = 1,
		ZIndex = 4,
	})
	Utilities.Create("UIListLayout", {
		Parent = tabContainer,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 14),
	})

	local contentArea = Utilities.Create("Frame", {
		Parent = mainWindow,
		Size = UDim2.new(1, 0, 1, -Theme.HeaderHeight),
		Position = UDim2.fromOffset(0, Theme.HeaderHeight),
		BackgroundTransparency = 1,
		ZIndex = 3,
	})

	local configHolder = Utilities.Create("Frame", {
		Parent = contentArea,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, Theme.OuterPadding + Theme.Col1Width + Theme.ColumnGap + Theme.Col2Width + Theme.ColumnGap, 1, -Theme.OuterPadding),
		Size = UDim2.fromOffset(Theme.Col3Width, Theme.ConfigHeight),
		BackgroundTransparency = 1,
		ZIndex = 6,
	})

	local windowObj = {}
	windowObj.ScreenGui = screenGui
	windowObj.BorderFrame = borderFrame
	windowObj.MainWindow = mainWindow
	windowObj.Tabs = {}
	windowObj.ActiveTab = nil

	local function buildColumnScroll(parent, xOffset, colWidth, topOffset, bottomReserve)
		local scroll = Utilities.Create("ScrollingFrame", {
			Parent = parent,
			Position = UDim2.fromOffset(xOffset, topOffset),
			Size = UDim2.new(0, colWidth, 1, -(topOffset + bottomReserve)),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			ScrollBarImageColor3 = Theme.Accent,
			CanvasSize = UDim2.fromOffset(0, 0),
			ClipsDescendants = true,
			ZIndex = 2,
		})
		Utilities.OnThemeChanged(function()
			if scroll and scroll.Parent then
				scroll.ScrollBarImageColor3 = Theme.Accent
			end
		end)
		local layout = Utilities.Create("UIListLayout", {
			Parent = scroll,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 12),
		})
		Utilities.UpdateScrollCanvas(scroll, layout, 8)
		return scroll
	end

	local function createColumnsSurface(parent, topPad)
		local col1 = buildColumnScroll(
			parent,
			Theme.OuterPadding,
			Theme.Col1Width,
			topPad,
			Theme.OuterPadding
		)
		local col2 = buildColumnScroll(
			parent,
			Theme.OuterPadding + Theme.Col1Width + Theme.ColumnGap,
			Theme.Col2Width,
			topPad,
			Theme.OuterPadding
		)
		local col3 = buildColumnScroll(
			parent,
			Theme.OuterPadding + Theme.Col1Width + Theme.ColumnGap + Theme.Col2Width + Theme.ColumnGap,
			Theme.Col3Width,
			topPad,
			Theme.OuterPadding + Theme.ConfigHeight + 12
		)
		return { col1, col2, col3 }
	end

	pcall(function()
		if isfile and readfile and isfile("fatality_configs.json") then
			local raw = readfile("fatality_configs.json")
			local decoded = Services.HttpService:JSONDecode(raw)
			if type(decoded) == "table" then
				for k, v in pairs(decoded) do
					State.Configs[k] = v
				end
			end
		end
	end)

	local configGroupbox = Widgets.BuildGroupbox(configHolder, "Configs", {
		Height = Theme.ConfigHeight,
		ItemPadding = 5,
	})
	configGroupbox.Container.Position = UDim2.fromOffset(10, 10)
	configGroupbox.Container.Size = UDim2.new(1, -20, 1, -14)
	local configSlot = configGroupbox:AddDropdown({
		Text = "Slot",
		Width = 115,
		Height = 18,
		Items = { "Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5" },
		Default = "Slot 1",
	})
	configSlot.Frame.LayoutOrder = 1

	local loadBtn = configGroupbox:AddButton({
		Text = "Load config",
		Width = 115,
		Height = 20,
		Callback = function()
			local slot = configSlot:Get()
			if opts.CustomConfigIO then
				if windowObj.OnConfigLoad then
					windowObj.OnConfigLoad(slot)
				end
				return
			end
			if windowObj.OnConfigLoad then
				windowObj.OnConfigLoad(slot)
			end
			if State.Configs[slot] then
				windowObj:ApplySerializedConfig(State.Configs[slot])
				windowObj:Notify("Configs", "Loaded " .. tostring(slot), 2.5)
			else
				windowObj:Notify("Configs", "No saved data in " .. tostring(slot), 2.5)
			end
		end,
	})
	loadBtn.Button.LayoutOrder = 2

	local saveBtn = nil
	local confirmRow = Utilities.Create("Frame", {
		Parent = configGroupbox.Container,
		Size = UDim2.fromOffset(115, 20),
		BackgroundColor3 = Theme.RecessedBg,
		BorderSizePixel = 0,
		Visible = false,
		LayoutOrder = 3,
		ZIndex = 4,
	})
	local confirmOuterStroke = Utilities.ApplyBorder(confirmRow, Theme.RecessedBorder, 1)

	local confirmDivider = Utilities.Create("Frame", {
		Parent = confirmRow,
		Position = UDim2.fromOffset(57, 0),
		Size = UDim2.fromOffset(1, 20),
		BackgroundColor3 = Theme.RecessedBorder,
		BorderSizePixel = 0,
		ZIndex = 6,
	})

	local function buildSplitAction(xPos, widthPx, textStr, onClick)
		local halfBtn = Utilities.Create("TextButton", {
			Parent = confirmRow,
			Position = UDim2.fromOffset(xPos, 1),
			Size = UDim2.fromOffset(widthPx, 18),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ZIndex = 5,
		})
		local halfFill = Utilities.Create("Frame", {
			Parent = halfBtn,
			Size = UDim2.fromScale(1, 1),
			BorderSizePixel = 0,
			ZIndex = 5,
		})
		local grad = Utilities.ApplyPinkGradient(halfFill, true)
		local halfLbl = Utilities.Create("TextLabel", {
			Parent = halfBtn,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 11,
			TextColor3 = Theme.TextActive,
			Text = textStr,
			ZIndex = 7,
		})
		Utilities.OnThemeChanged(function()
			if halfBtn and halfBtn.Parent then
				halfLbl.TextColor3 = Theme.TextActive
			end
		end)
		Utilities.Track(halfBtn.MouseEnter:Connect(function()
			Utilities.Tween(confirmOuterStroke, 0.1, { Color = Theme.RecessedBorderHover })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentHighlight),
				ColorSequenceKeypoint.new(1, Theme.Accent),
			})
		end))
		Utilities.Track(halfBtn.MouseLeave:Connect(function()
			Utilities.Tween(confirmOuterStroke, 0.1, { Color = Theme.RecessedBorder })
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end))
		Utilities.Track(halfBtn.MouseButton1Down:Connect(function()
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentBottom),
				ColorSequenceKeypoint.new(1, Theme.AccentTop),
			})
		end))
		Utilities.Track(halfBtn.MouseButton1Up:Connect(function()
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.AccentTop),
				ColorSequenceKeypoint.new(1, Theme.AccentBottom),
			})
		end))
		Utilities.Track(halfBtn.MouseButton1Click:Connect(onClick))
	end

	local function setConfirmState(pending)
		if saveBtn then
			saveBtn.Button.Visible = not pending
		end
		confirmRow.Visible = pending
	end

	saveBtn = configGroupbox:AddButton({
		Text = "Save config",
		Width = 115,
		Height = 20,
		Callback = function()
			setConfirmState(true)
		end,
	})
	saveBtn.Button.LayoutOrder = 3

	buildSplitAction(1, 55, "Confirm", function()
		local slot = configSlot:Get()
		if opts.CustomConfigIO then
			if windowObj.OnConfigSave then
				windowObj.OnConfigSave(slot)
			end
			setConfirmState(false)
			return
		end
		State.Configs[slot] = windowObj:ExportSerializedConfig()
		pcall(function()
			if writefile then
				writefile("fatality_configs.json", Services.HttpService:JSONEncode(State.Configs))
			end
		end)
		if windowObj.OnConfigSave then
			windowObj.OnConfigSave(slot)
		end
		setConfirmState(false)
		windowObj:Notify("Configs", "Saved " .. tostring(slot), 2.5)
	end)

	buildSplitAction(59, 55, "Cancel", function()
		setConfirmState(false)
	end)

	configSlot:OnChanged(function()
		if confirmRow.Visible then
			setConfirmState(false)
		end
	end)

	windowObj.ConfigGroupbox = configGroupbox
	windowObj.ConfigSlotDropdown = configSlot

	function windowObj:Notify(title, message, duration)
		local slotWrap = Utilities.Create("Frame", {
			Parent = toastHolder,
			Size = UDim2.new(1, 0, 0, 44),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = false,
			ZIndex = 131,
		})
		local card = Utilities.Create("Frame", {
			Parent = slotWrap,
			Position = UDim2.fromOffset(290, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.GroupboxBg,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 131,
		})
		local cardStroke = Utilities.ApplyBorder(card, Theme.GroupboxBorder, 1)
		cardStroke.Transparency = 1
		local accentBar = Utilities.Create("Frame", {
			Parent = card,
			Size = UDim2.new(0, 2, 1, 0),
			BackgroundColor3 = Theme.Accent,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 132,
		})
		local titleLbl = Utilities.Create("TextLabel", {
			Parent = card,
			Size = UDim2.new(1, -16, 0, 16),
			Position = UDim2.fromOffset(10, 5),
			BackgroundTransparency = 1,
			Font = Theme.FontSemibold,
			TextSize = 12,
			TextColor3 = Theme.TextActive,
			TextTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = tostring(title or "FATALITY"),
			ZIndex = 132,
		})
		local msgLbl = Utilities.Create("TextLabel", {
			Parent = card,
			Size = UDim2.new(1, -16, 0, 15),
			Position = UDim2.fromOffset(10, 22),
			BackgroundTransparency = 1,
			Font = Theme.FontRegular,
			TextSize = 11,
			TextColor3 = Theme.TextRegular,
			TextTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = tostring(message or ""),
			ZIndex = 132,
		})

		Utilities.OnThemeChanged(function()
			if slotWrap and slotWrap.Parent then
				card.BackgroundColor3 = Theme.GroupboxBg
				cardStroke.Color = Theme.GroupboxBorder
				accentBar.BackgroundColor3 = Theme.Accent
				titleLbl.TextColor3 = Theme.TextActive
				msgLbl.TextColor3 = Theme.TextRegular
			end
		end)

		Utilities.Tween(card, 0.24, { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = Theme.PopupAlpha }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		Utilities.Tween(cardStroke, 0.20, { Transparency = 0 })
		Utilities.Tween(accentBar, 0.20, { BackgroundTransparency = 0 })
		Utilities.Tween(titleLbl, 0.20, { TextTransparency = 0 })
		Utilities.Tween(msgLbl, 0.20, { TextTransparency = 0 })

		task.delay(duration or 3, function()
			if not (slotWrap and slotWrap.Parent) then
				return
			end
			Utilities.Tween(card, 0.22, { Position = UDim2.fromOffset(290, 0), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Utilities.Tween(cardStroke, 0.18, { Transparency = 1 })
			Utilities.Tween(accentBar, 0.18, { BackgroundTransparency = 1 })
			Utilities.Tween(titleLbl, 0.18, { TextTransparency = 1 })
			Utilities.Tween(msgLbl, 0.18, { TextTransparency = 1 })
			Utilities.Tween(slotWrap, 0.22, { Size = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			task.delay(0.24, function()
				if slotWrap and slotWrap.Parent then
					slotWrap:Destroy()
				end
			end)
		end)
	end

	function windowObj:ExportSerializedConfig()
		local payload = {}
		for flag, entry in pairs(State.Flags) do
			payload[flag] = entry.Get()
		end
		return Services.HttpService:JSONEncode(payload)
	end

	function windowObj:ApplySerializedConfig(jsonStr)
		local ok, data = pcall(function()
			return Services.HttpService:JSONDecode(jsonStr)
		end)
		if not ok or type(data) ~= "table" then
			return false
		end
		for flag, value in pairs(data) do
			local entry = State.Flags[flag]
			if entry then
				entry.Set(value)
			end
		end
		return true
	end

	function windowObj:AddTab(tabOpts)
		tabOpts = tabOpts or {}
		local tabName = string.upper(tostring(tabOpts.Name or "TAB"))
		local tabIcon = tabOpts.Icon
		local hasIconSlot = Utilities.IsValidAsset(tabIcon)

		local textBounds = Services.TextService:GetTextSize(tabName, Theme.TabTextSize, Theme.FontBold, Vector2.new(300, 30))
		local contentWidth = textBounds.X + (hasIconSlot and 20 or 0)
		local btnWidth = contentWidth + 6

		local tabBtn = Utilities.Create("TextButton", {
			Parent = tabContainer,
			Size = UDim2.fromOffset(btnWidth, Theme.HeaderHeight),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = #windowObj.Tabs + 1,
			ZIndex = 5,
		})

		local tabBg = Utilities.Create("Frame", {
			Parent = tabBtn,
			Size = UDim2.new(1, 10, 1, 0),
			Position = UDim2.fromOffset(-5, 0),
			BorderSizePixel = 0,
			ZIndex = 4,
		})
		Utilities.ApplySubtleBottomGlow(tabBg)

		local iconLabel = nil
		if hasIconSlot then
			iconLabel = Utilities.Create("ImageLabel", {
				Parent = tabBtn,
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 4, 0.5, 0),
				Size = UDim2.fromOffset(16, 16),
				BackgroundTransparency = 1,
				Image = tabIcon,
				ImageColor3 = Theme.TextInactive,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 5,
			})
		end

		local textLabel = Utilities.Create("TextLabel", {
			Parent = tabBtn,
			Size = hasIconSlot and UDim2.fromOffset(textBounds.X, Theme.HeaderHeight) or UDim2.fromScale(1, 1),
			Position = UDim2.fromOffset(hasIconSlot and 24 or 0, 0),
			BackgroundTransparency = 1,
			Font = Theme.FontBold,
			TextSize = Theme.TabTextSize,
			TextColor3 = Theme.TextInactive,
			Text = tabName,
			TextXAlignment = hasIconSlot and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
			ZIndex = 5,
		})

	local underline = Utilities.Create("Frame", {
			Parent = tabBtn,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0.5, 10),
			Size = UDim2.fromOffset(contentWidth + 2, 2),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 6,
		})

		local underlineGlow = Utilities.Create("Frame", {
			Parent = underline,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, 6, 0, 6),
			BackgroundColor3 = Theme.Accent,
			BackgroundTransparency = 0.72,
			BorderSizePixel = 0,
			Visible = Theme.WinterFX == true,
			ZIndex = 5,
		})

		local tabPage = Utilities.Create("Frame", {
			Parent = contentArea,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 2,
		})

		local subTabBar = Utilities.Create("Frame", {
			Parent = tabPage,
			Size = UDim2.new(1, 0, 0, Theme.SubTabHeight),
			BackgroundColor3 = Theme.SubTabBg,
			BackgroundTransparency = Theme.SubTabAlpha,
			BorderSizePixel = 0,
			Visible = true,
			ZIndex = 3,
		})
		local subTabDivider = Utilities.Create("Frame", {
			Parent = subTabBar,
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 1, -1),
			BackgroundColor3 = Theme.GroupboxBorder,
			BorderSizePixel = 0,
			ZIndex = 4,
		})

		local subTabList = Utilities.Create("Frame", {
			Parent = subTabBar,
			Size = UDim2.new(1, -28, 1, 0),
			Position = UDim2.fromOffset(14, 0),
			BackgroundTransparency = 1,
			ZIndex = 4,
		})
		Utilities.Create("UIListLayout", {
			Parent = subTabList,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 22),
		})

		local directColumns = nil
		local tabObj = {}
		tabObj.Name = tabName
		tabObj.Page = tabPage
		tabObj.SubTabs = {}
		tabObj.ActiveSubTab = nil
		tabObj.Hovered = false

		local function updateTabAppearance(active)
			local targetColor = active and Theme.TextActive or (tabObj.Hovered and Theme.Accent or Theme.TextInactive)
			local showGlow = (not active) and tabObj.Hovered
			local bgTrans = showGlow and 0.25 or 1
			Utilities.Tween(textLabel, 0.14, { TextColor3 = targetColor })
			if iconLabel then
				Utilities.Tween(iconLabel, 0.14, { ImageColor3 = targetColor })
			end
			if active then
				tabBg.Visible = false
				tabBg.BackgroundTransparency = 1
			else
				tabBg.Visible = true
				Utilities.Tween(tabBg, 0.14, { BackgroundTransparency = bgTrans })
			end
			underline.Visible = active
		end

		function tabObj:SetActive(active)
			tabPage.Visible = active
			updateTabAppearance(active)
		end

		Utilities.OnThemeChanged(function()
			if tabBtn and tabBtn.Parent then
				underline.BackgroundColor3 = Theme.Accent
				underlineGlow.BackgroundColor3 = Theme.Accent
				underlineGlow.Visible = Theme.WinterFX == true
				subTabBar.BackgroundColor3 = Theme.SubTabBg
				subTabBar.BackgroundTransparency = Theme.SubTabAlpha
				subTabDivider.BackgroundColor3 = Theme.GroupboxBorder
				updateTabAppearance(windowObj.ActiveTab == tabObj)
			end
		end)

		Utilities.Track(tabBtn.MouseEnter:Connect(function()
			tabObj.Hovered = true
			updateTabAppearance(windowObj.ActiveTab == tabObj)
		end))

		Utilities.Track(tabBtn.MouseLeave:Connect(function()
			tabObj.Hovered = false
			updateTabAppearance(windowObj.ActiveTab == tabObj)
		end))

		Utilities.Track(tabBtn.MouseButton1Click:Connect(function()
			Widgets.ClosePopups()
			windowObj:SelectTab(tabObj)
		end))

		local function attachWeaponBar(targetPage, targetColumns, weaponItems)
			weaponItems = weaponItems or {}
			local barWidth = Theme.Col1Width + Theme.ColumnGap + Theme.Col2Width
			local barFrame = Utilities.Create("Frame", {
				Parent = targetPage,
				Position = UDim2.fromOffset(Theme.OuterPadding, Theme.OuterPadding),
				Size = UDim2.fromOffset(barWidth, Theme.WeaponBarHeight),
				BackgroundColor3 = Theme.GroupboxBg,
				BackgroundTransparency = Theme.GroupboxAlpha,
				BorderSizePixel = 0,
				ZIndex = 4,
			})
			local barStroke = Utilities.ApplyBorder(barFrame, Theme.GroupboxBorder, 1)
			Utilities.OnThemeChanged(function()
				if barFrame and barFrame.Parent then
					barFrame.BackgroundColor3 = Theme.GroupboxBg
					barFrame.BackgroundTransparency = Theme.GroupboxAlpha
					barStroke.Color = Theme.GroupboxBorder
				end
			end)

			targetColumns[1].Visible = false
			targetColumns[2].Visible = false

			local slotCount = math.max(1, #weaponItems)
			local slotWidth = barWidth / slotCount
			local weaponTop = Theme.OuterPadding + Theme.WeaponBarHeight + 12

			local weaponBarObj = {}
			weaponBarObj.Slots = {}
			weaponBarObj.ActiveSlot = nil

			function weaponBarObj:SelectWeapon(targetSlot)
				for _, slot in ipairs(weaponBarObj.Slots) do
					local isSelected = slot == targetSlot
					slot.SetActive(isSelected)
				end
				weaponBarObj.ActiveSlot = targetSlot
				if weaponBarObj.OnChanged and targetSlot then
					weaponBarObj.OnChanged(targetSlot.Name)
				end
			end

			local weaponFont = Utilities.LoadWeaponFont()

			for idx, wInfo in ipairs(weaponItems) do
				local wName = type(wInfo) == "table" and (wInfo.Name or ("Weapon " .. idx)) or tostring(wInfo)
				local wShort = type(wInfo) == "table" and (wInfo.ShortName or wName) or wName
				local wIcon = type(wInfo) == "table" and (wInfo.Icon or "") or ""
				local wGlyph = type(wInfo) == "table" and (wInfo.Glyph or "") or ""
				local useGlyph = weaponFont ~= nil and wGlyph ~= ""
				local useImg = (not useGlyph) and Utilities.IsValidAsset(wIcon)

				local slotBtn = Utilities.Create("TextButton", {
					Parent = barFrame,
					Text = "",
					AutoButtonColor = false,
					Position = UDim2.fromOffset(math.round((idx - 1) * slotWidth), 0),
					Size = UDim2.fromOffset(math.round(slotWidth), Theme.WeaponBarHeight),
					BackgroundTransparency = 1,
					ZIndex = 5,
				})

				local slotBg = Utilities.Create("Frame", {
					Parent = slotBtn,
					Size = UDim2.fromScale(1, 1),
					BorderSizePixel = 0,
					ZIndex = 4,
				})
				Utilities.ApplySubtleBottomGlow(slotBg)

				local glyphLabel = nil
				if useGlyph then
					glyphLabel = Utilities.Create("TextLabel", {
						Parent = slotBtn,
						Size = UDim2.new(1, -6, 1, -4),
						Position = UDim2.fromOffset(3, 0),
						BackgroundTransparency = 1,
						FontFace = weaponFont,
						TextSize = 24,
						TextColor3 = Theme.TextInactive,
						Text = wGlyph,
						ZIndex = 6,
					})
				end

				local img = Utilities.Create("ImageLabel", {
					Parent = slotBtn,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.48),
					Size = UDim2.fromOffset(62, 28),
					BackgroundTransparency = 1,
					Image = wIcon,
					ImageColor3 = Theme.TextInactive,
					ScaleType = Enum.ScaleType.Fit,
					Visible = useImg,
					ZIndex = 6,
				})

				local fallbackLabel = Utilities.Create("TextLabel", {
					Parent = slotBtn,
					Size = UDim2.new(1, -6, 1, -4),
					Position = UDim2.fromOffset(3, 0),
					BackgroundTransparency = 1,
					Font = Theme.FontBold,
					TextSize = 10,
					TextColor3 = Theme.TextInactive,
					Text = string.upper(wShort),
					Visible = (not useGlyph) and (not useImg),
					ZIndex = 6,
				})

				local activeLine = Utilities.Create("Frame", {
					Parent = slotBtn,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UDim2.new(1, 0, 0, 2),
					BackgroundColor3 = Theme.Accent,
					BorderSizePixel = 0,
					Visible = false,
					ZIndex = 7,
				})

				local wCol1 = buildColumnScroll(
					targetPage,
					Theme.OuterPadding,
					Theme.Col1Width,
					weaponTop,
					Theme.OuterPadding
				)
				local wCol2 = buildColumnScroll(
					targetPage,
					Theme.OuterPadding + Theme.Col1Width + Theme.ColumnGap,
					Theme.Col2Width,
					weaponTop,
					Theme.OuterPadding
				)
				wCol1.Visible = false
				wCol2.Visible = false

				local slotObj = {}
				slotObj.Name = wName
				slotObj.Hovered = false

				local function updateSlotVisual(active)
					local col = active and Theme.TextActive or (slotObj.Hovered and Theme.WeaponHoverText or Theme.TextInactive)
					local showGlow = (not active) and slotObj.Hovered
					local bgTrans = showGlow and 0.25 or 1
					if glyphLabel then
						Utilities.Tween(glyphLabel, 0.12, { TextColor3 = col })
					end
					Utilities.Tween(img, 0.12, { ImageColor3 = col })
					Utilities.Tween(fallbackLabel, 0.12, { TextColor3 = col })
					if active then
						slotBg.Visible = false
						slotBg.BackgroundTransparency = 1
					else
						slotBg.Visible = true
						Utilities.Tween(slotBg, 0.12, { BackgroundTransparency = bgTrans })
					end
					activeLine.BackgroundColor3 = Theme.Accent
					activeLine.Visible = active
				end

				Utilities.OnThemeChanged(function()
					if slotBtn and slotBtn.Parent then
						updateSlotVisual(weaponBarObj.ActiveSlot == slotObj)
					end
				end)

				function slotObj.SetActive(active)
					wCol1.Visible = active
					wCol2.Visible = active
					updateSlotVisual(active)
				end

				function slotObj:AddGroupbox(gbOpts)
					gbOpts = gbOpts or {}
					local targetCol = gbOpts.Column == 2 and wCol2 or wCol1
					return Widgets.BuildGroupbox(targetCol, gbOpts.Title or wName, gbOpts)
				end

				Utilities.Track(slotBtn.MouseEnter:Connect(function()
					slotObj.Hovered = true
					updateSlotVisual(weaponBarObj.ActiveSlot == slotObj)
				end))

				Utilities.Track(slotBtn.MouseLeave:Connect(function()
					slotObj.Hovered = false
					updateSlotVisual(weaponBarObj.ActiveSlot == slotObj)
				end))

				Utilities.Track(slotBtn.MouseButton1Click:Connect(function()
					Widgets.ClosePopups()
					weaponBarObj:SelectWeapon(slotObj)
				end))

				table.insert(weaponBarObj.Slots, slotObj)
				weaponBarObj[wName] = slotObj
			end

			if #weaponBarObj.Slots > 0 then
				weaponBarObj:SelectWeapon(weaponBarObj.Slots[1])
			end

			return weaponBarObj
		end

		local directPage = nil
		local function ensureDirectSurface()
			if not directColumns then
				directPage = Utilities.Create("Frame", {
					Parent = tabPage,
					Position = UDim2.fromOffset(0, Theme.SubTabHeight),
					Size = UDim2.new(1, 0, 1, -Theme.SubTabHeight),
					BackgroundTransparency = 1,
					ZIndex = 2,
				})
				directColumns = createColumnsSurface(directPage, Theme.OuterPadding)
			end
		end

		function tabObj:AddGroupbox(gbOpts)
			gbOpts = gbOpts or {}
			ensureDirectSurface()
			local colIdx = math.clamp(gbOpts.Column or 1, 1, 3)
			return Widgets.BuildGroupbox(directColumns[colIdx], gbOpts.Title or "Section", gbOpts)
		end

		function tabObj:AddWeaponBar(weaponItems)
			ensureDirectSurface()
			return attachWeaponBar(directPage, directColumns, weaponItems)
		end

		function tabObj:AddSubTab(subOpts)
			subOpts = subOpts or {}
			local subName = string.upper(tostring(subOpts.Name or "SUBTAB"))
			subTabBar.Visible = true

			local subBounds = Services.TextService:GetTextSize(subName, 12, Theme.FontBold, Vector2.new(250, 24))
			local subBtn = Utilities.Create("TextButton", {
				Parent = subTabList,
				Size = UDim2.fromOffset(subBounds.X + 6, Theme.SubTabHeight),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Font = Theme.FontBold,
				TextSize = 12,
				TextColor3 = Theme.TextInactive,
				Text = subName,
				TextXAlignment = Enum.TextXAlignment.Center,
				LayoutOrder = #tabObj.SubTabs + 1,
				ZIndex = 5,
			})

			local subUnderline = Utilities.Create("Frame", {
				Parent = subBtn,
				AnchorPoint = Vector2.new(0.5, 1),
				Position = UDim2.new(0.5, 0, 1, 0),
				Size = UDim2.fromOffset(subBounds.X + 4, 2),
				BackgroundColor3 = Theme.Accent,
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = 6,
			})

			local subPage = Utilities.Create("Frame", {
				Parent = tabPage,
				Position = UDim2.fromOffset(0, Theme.SubTabHeight),
				Size = UDim2.new(1, 0, 1, -Theme.SubTabHeight),
				BackgroundTransparency = 1,
				Visible = false,
				ZIndex = 2,
			})

			local subColumns = createColumnsSurface(subPage, Theme.OuterPadding)

			local subObj = {}
			subObj.Name = subName
			subObj.Page = subPage
			subObj.Hovered = false
			subObj.WeaponBar = nil

			local function updateSubAppearance(active)
				local col = active and Theme.TextActive or (subObj.Hovered and Theme.Accent or Theme.TextInactive)
				Utilities.Tween(subBtn, 0.12, { TextColor3 = col })
				subUnderline.BackgroundColor3 = Theme.Accent
				subUnderline.Visible = active
			end

			Utilities.OnThemeChanged(function()
				if subBtn and subBtn.Parent then
					updateSubAppearance(tabObj.ActiveSubTab == subObj)
				end
			end)

			function subObj:SetActive(active)
				subPage.Visible = active
				updateSubAppearance(active)
			end

			Utilities.Track(subBtn.MouseEnter:Connect(function()
				subObj.Hovered = true
				if tabObj.ActiveSubTab ~= subObj then
					updateSubAppearance(false)
				end
			end))

			Utilities.Track(subBtn.MouseLeave:Connect(function()
				subObj.Hovered = false
				if tabObj.ActiveSubTab ~= subObj then
					updateSubAppearance(false)
				end
			end))

			Utilities.Track(subBtn.MouseButton1Click:Connect(function()
				Widgets.ClosePopups()
				tabObj:SelectSubTab(subObj)
			end))

			function subObj:AddGroupbox(gbOpts)
				gbOpts = gbOpts or {}
				local colIdx = math.clamp(gbOpts.Column or 1, 1, 3)
				return Widgets.BuildGroupbox(subColumns[colIdx], gbOpts.Title or "Section", gbOpts)
			end

			function subObj:AddWeaponBar(weaponItems)
				subObj.WeaponBar = attachWeaponBar(subPage, subColumns, weaponItems)
				return subObj.WeaponBar
			end

			table.insert(tabObj.SubTabs, subObj)
			if #tabObj.SubTabs == 1 then
				tabObj:SelectSubTab(subObj)
			end

			return subObj
		end

		function tabObj:SelectSubTab(targetSub)
			for _, st in ipairs(tabObj.SubTabs) do
				st:SetActive(st == targetSub)
			end
			tabObj.ActiveSubTab = targetSub
		end

		table.insert(windowObj.Tabs, tabObj)
		if #windowObj.Tabs == 1 then
			windowObj:SelectTab(tabObj)
		end

		return tabObj
	end

	function windowObj:SelectTab(targetTab)
		for _, t in ipairs(windowObj.Tabs) do
			t:SetActive(t == targetTab)
		end
		windowObj.ActiveTab = targetTab
	end

	local function applyWindowChromeTheme()
		local bp = Theme.BorderThickness
		borderFrame.Size = UDim2.fromOffset(width + bp * 2, height + bp * 2)
		mainWindow.Position = UDim2.fromOffset(bp, bp)
		mainWindow.BackgroundColor3 = Theme.WindowBase
		mainWindow.BackgroundTransparency = Theme.WindowAlpha
		headerBg.BackgroundTransparency = Theme.HeaderAlpha
		headerDivider.BackgroundColor3 = Theme.GroupboxBorder
		headerGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.HeaderTop),
			ColorSequenceKeypoint.new(1, Theme.HeaderBottom),
		})
		if Theme.WinterFX == true then
			borderGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Theme.Accent),
				ColorSequenceKeypoint.new(0.25, Theme.HeaderTop),
				ColorSequenceKeypoint.new(0.50, Theme.WindowBase),
				ColorSequenceKeypoint.new(0.75, Theme.AccentTop),
				ColorSequenceKeypoint.new(1.00, Theme.Accent),
			})
			ensureSnowParticles()
			ensureWinterFrostImage()
			darkGrayscaleImg.Visible = false
		elseif Theme.DarkGrayscaleFX == true then
			borderGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Theme.Accent),
				ColorSequenceKeypoint.new(0.25, Theme.GroupboxBorder),
				ColorSequenceKeypoint.new(0.50, Theme.WindowBase),
				ColorSequenceKeypoint.new(0.75, Theme.AccentTop),
				ColorSequenceKeypoint.new(1.00, Theme.Accent),
			})
			winterFrostImg.Visible = false
			ensureDarkGrayscaleImage()
		else
			borderGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Theme.Accent),
				ColorSequenceKeypoint.new(0.25, Theme.GroupboxBorder),
				ColorSequenceKeypoint.new(0.50, Theme.WindowBase),
				ColorSequenceKeypoint.new(0.75, Theme.AccentTop),
				ColorSequenceKeypoint.new(1.00, Theme.Accent),
			})
			winterFrostImg.Visible = false
			darkGrayscaleImg.Visible = false
		end
		frostOverlay.Visible = Theme.WinterFX == true
		snowBackdrop.Visible = Theme.WinterFX == true and State.Visible == true
		if logoGlowImg then
			logoGlowImg.ImageColor3 = Theme.Accent
			logoGlowImg.Visible = Theme.WinterFX == true
		end
		if logoTextCyan then
			logoTextCyan.TextColor3 = Theme.GlitchCyan
			logoTextAccent.TextColor3 = Theme.Accent
			logoTextWhite.TextColor3 = Theme.TextActive
		end
		confirmRow.BackgroundColor3 = Theme.RecessedBg
		confirmOuterStroke.Color = Theme.RecessedBorder
		confirmDivider.BackgroundColor3 = Theme.RecessedBorder
		syncStandaloneBlur()
	end

	Utilities.OnThemeChanged(applyWindowChromeTheme)

	function windowObj:SetTheme(themeName)
		Utilities.ApplyThemePreset(themeName)
	end

	function windowObj:GetTheme()
		return State.ActiveTheme
	end

	if opts.DefaultTheme and opts.DefaultTheme ~= "Default" then
		windowObj:SetTheme(opts.DefaultTheme)
	end

	function windowObj:SetVisible(state)
		State.Visible = state == true
		borderFrame.Visible = State.Visible
		snowBackdrop.Visible = State.Visible and Theme.WinterFX == true
		screenGui.Enabled = State.Visible
		syncStandaloneBlur()
		if not State.Visible then
			Widgets.ClosePopups()
		end
		if onVisibleChanged then
			onVisibleChanged(State.Visible)
		end
	end

	function windowObj:Destroy()
		for _, conn in ipairs(State.Connections) do
			if conn and conn.Connected then
				conn:Disconnect()
			end
		end
		table.clear(State.Connections)
		table.clear(State.Flags)
		table.clear(State.Keybinds)
		table.clear(State.Swatches)
		table.clear(State.ThemeListeners)
		if managedBlur and managedBlur.Parent then
			managedBlur:Destroy()
		end
		if screenGui then
			screenGui:Destroy()
		end
	end

	Utilities.Track(header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.DraggingWindow = true
			State.DragStartInput = input.Position
			State.DragStartPos = borderFrame.Position
		end
	end))

	Utilities.Track(Services.UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end
		if State.DraggingWindow and State.DragStartInput and State.DragStartPos then
			local delta = input.Position - State.DragStartInput
			borderFrame.Position = UDim2.new(
				State.DragStartPos.X.Scale,
				State.DragStartPos.X.Offset + delta.X,
				State.DragStartPos.Y.Scale,
				State.DragStartPos.Y.Offset + delta.Y
			)
		end
		if State.ActiveSlider then
			State.ActiveSlider:UpdateFromPosition(input.Position.X)
		end
		if State.ActivePickerDrag and State.ColorPickerPopup then
			State.ColorPickerPopup.UpdateDrag(input.Position)
		end
	end))

	Utilities.Track(Services.UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.DraggingWindow = false
			State.ActiveSlider = nil
			State.ActivePickerDrag = nil
		end
		for _, kb in ipairs(State.Keybinds) do
			kb.HandleInputEnded(input)
		end
	end))

	Utilities.Track(Services.UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if State.ListeningKeybind then
			if input.UserInputType == Enum.UserInputType.Keyboard
				or input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.MouseButton2
				or input.UserInputType == Enum.UserInputType.MouseButton3 then
				local target = State.ListeningKeybind
				State.ListeningKeybind = nil
				target.CaptureInput(input)
				return
			end
		end

		if not gameProcessed then
			for _, kb in ipairs(State.Keybinds) do
				kb.HandleInputBegan(input)
			end
		end

		if not gameProcessed and typeof(State.ToggleKey) == "EnumItem" and input.KeyCode == State.ToggleKey then
			windowObj:SetVisible(not State.Visible)
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
			local pos = Vector2.new(input.Position.X, input.Position.Y)
			local capturedDropdown = State.ActiveDropdown
			if capturedDropdown and capturedDropdown.Popup.Visible then
				if not Utilities.IsInsideGui(capturedDropdown.Popup, pos) and not Utilities.IsInsideGui(capturedDropdown.Trigger, pos) then
					task.defer(function()
						if State.ActiveDropdown == capturedDropdown and not Utilities.IsInsideGui(capturedDropdown.Popup, pos) then
							capturedDropdown.Close()
							State.ActiveDropdown = nil
						end
					end)
				end
			end
			local capturedPicker = State.ActiveColorPicker
			if capturedPicker and capturedPicker.Frame.Visible then
				local capturedOwner = capturedPicker.GetOwner()
				local insideOwner = capturedOwner and Utilities.IsInsideGui(capturedOwner.Button, pos)
				if not Utilities.IsInsideGui(capturedPicker.Frame, pos) and not insideOwner then
					task.defer(function()
						if State.ActiveColorPicker == capturedPicker and capturedPicker.GetOwner() == capturedOwner and not Utilities.IsInsideGui(capturedPicker.Frame, pos) then
							capturedPicker.Close()
							State.ActiveColorPicker = nil
						end
					end)
				end
			end
			local capturedKbMenu = State.ActiveKeybindMenu
			if capturedKbMenu and capturedKbMenu.Frame.Visible then
				local capturedKbOwner = capturedKbMenu.GetOwner()
				local insideKbOwner = capturedKbOwner and Utilities.IsInsideGui(capturedKbOwner.Button, pos)
				if not Utilities.IsInsideGui(capturedKbMenu.Frame, pos) and not insideKbOwner then
					task.defer(function()
						if State.ActiveKeybindMenu == capturedKbMenu and capturedKbMenu.GetOwner() == capturedKbOwner and not Utilities.IsInsideGui(capturedKbMenu.Frame, pos) then
							capturedKbMenu.Close()
							State.ActiveKeybindMenu = nil
						end
					end)
				end
			end
		end
	end))

	local snowElapsed = 0
	Utilities.Track(Services.RunService.RenderStepped:Connect(function(dt)
		if borderFrame.Visible then
			borderGradient.Rotation = (borderGradient.Rotation + dt * 55) % 360
		end
		if Theme.WinterFX == true and State.Visible == true and snowBackdrop.Visible then
			snowElapsed = snowElapsed + dt
			for i = 1, #snowParticles do
				local p = snowParticles[i]
				p.x = (p.x + p.vx * dt) % 1
				p.y = (p.y + p.vy * dt) % 1
				local drawX = (p.x + math.sin(snowElapsed * p.freq + p.phase) * p.amp) % 1
				p.frame.Position = UDim2.fromScale(drawX, p.y)
			end
		end
		for _, sw in ipairs(State.Swatches) do
			sw.StepRainbow(dt)
		end
	end))

	return windowObj
end

local API = {
	Theme = Theme,
	Themes = { "Default", "Winter", "Dark Grayscale" },
	Flags = State.Flags,
	Utilities = {
		Create = Utilities.Create,
		Tween = Utilities.Tween,
		LoadWeaponFont = Utilities.LoadWeaponFont,
		GetGuiParent = Utilities.GetGuiParent,
		ApplyBorder = Utilities.ApplyBorder,
		ApplyPinkGradient = Utilities.ApplyPinkGradient,
		OnThemeChanged = Utilities.OnThemeChanged,
	},
}

function API.SetTheme(themeName)
	Utilities.ApplyThemePreset(themeName)
end

function API.GetTheme()
	return State.ActiveTheme
end

function API.CreateWindow(opts)
	return WindowModule.Create(opts)
end

function API.GetFlag(flag)
	local entry = State.Flags[flag]
	if entry then
		return entry.Get()
	end
	return nil
end

function API.SetFlag(flag, value)
	local entry = State.Flags[flag]
	if entry then
		entry.Set(value)
	end
end

return API
