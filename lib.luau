local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer

local function getGuiParent()
    local success, core = pcall(function()
        return CoreGui
    end)
    if success and core then
        return core
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local Library = {
    Font = Enum.Font.SourceSans,
    FontBold = Enum.Font.SourceSansBold,
    Themes = {
        Default = {
            Scheme = Color3.fromRGB(202, 115, 132),
            Text = Color3.fromRGB(234, 234, 234),
            TextDim = Color3.fromRGB(160, 160, 160),
            TextDisabled = Color3.fromRGB(100, 100, 100),
            MainBg = Color3.fromRGB(14, 14, 14),
            ChildBg = Color3.fromRGB(17, 17, 17),
            TabBg = Color3.fromRGB(22, 22, 22),
            TabHover = Color3.fromRGB(30, 27, 29),
            WidgetBg = Color3.fromRGB(18, 18, 18),
            WidgetHover = Color3.fromRGB(27, 27, 27),
            Border = Color3.fromRGB(0, 0, 0),
            SubBorder = Color3.fromRGB(30, 30, 30),
            Separator = Color3.fromRGB(255, 255, 255),
            SeparatorTransparency = 0.96,
        },
        Emerald = {
            Scheme = Color3.fromRGB(46, 204, 113),
            Text = Color3.fromRGB(234, 234, 234),
            TextDim = Color3.fromRGB(160, 160, 160),
            TextDisabled = Color3.fromRGB(100, 100, 100),
            MainBg = Color3.fromRGB(14, 15, 14),
            ChildBg = Color3.fromRGB(16, 18, 16),
            TabBg = Color3.fromRGB(20, 24, 20),
            TabHover = Color3.fromRGB(24, 32, 24),
            WidgetBg = Color3.fromRGB(18, 20, 18),
            WidgetHover = Color3.fromRGB(25, 30, 25),
            Border = Color3.fromRGB(0, 0, 0),
            SubBorder = Color3.fromRGB(25, 35, 25),
            Separator = Color3.fromRGB(255, 255, 255),
            SeparatorTransparency = 0.96,
        },
        Amethyst = {
            Scheme = Color3.fromRGB(165, 94, 234),
            Text = Color3.fromRGB(234, 234, 234),
            TextDim = Color3.fromRGB(160, 160, 160),
            TextDisabled = Color3.fromRGB(100, 100, 100),
            MainBg = Color3.fromRGB(15, 14, 17),
            ChildBg = Color3.fromRGB(18, 16, 20),
            TabBg = Color3.fromRGB(23, 20, 26),
            TabHover = Color3.fromRGB(31, 26, 36),
            WidgetBg = Color3.fromRGB(20, 18, 22),
            WidgetHover = Color3.fromRGB(28, 25, 32),
            Border = Color3.fromRGB(0, 0, 0),
            SubBorder = Color3.fromRGB(35, 28, 40),
            Separator = Color3.fromRGB(255, 255, 255),
            SeparatorTransparency = 0.96,
        },
        Azure = {
            Scheme = Color3.fromRGB(59, 130, 246),
            Text = Color3.fromRGB(234, 234, 234),
            TextDim = Color3.fromRGB(160, 160, 160),
            TextDisabled = Color3.fromRGB(100, 100, 100),
            MainBg = Color3.fromRGB(13, 15, 18),
            ChildBg = Color3.fromRGB(15, 17, 21),
            TabBg = Color3.fromRGB(19, 22, 28),
            TabHover = Color3.fromRGB(24, 29, 38),
            WidgetBg = Color3.fromRGB(17, 20, 25),
            WidgetHover = Color3.fromRGB(24, 28, 36),
            Border = Color3.fromRGB(0, 0, 0),
            SubBorder = Color3.fromRGB(25, 32, 42),
            Separator = Color3.fromRGB(255, 255, 255),
            SeparatorTransparency = 0.96,
        },
    },
    CurrentTheme = nil,
    CurrentThemeName = "Default",
    ScreenGui = nil,
    Popups = nil,
    ThemeListeners = {},
}
Library.CurrentTheme = Library.Themes.Default

local function registerThemeListener(fn)
    table.insert(Library.ThemeListeners, fn)
end

local function cloneAndMergeTheme(themeTable)
    local merged = {}
    for k, v in pairs(Library.Themes.Default) do
        merged[k] = v
    end
    for k, v in pairs(themeTable) do
        merged[k] = v
    end
    return merged
end

function Library:AddTheme(themeName, themeTable)
    if type(themeName) ~= "string" or type(themeTable) ~= "table" then
        return
    end
    Library.Themes[themeName] = cloneAndMergeTheme(themeTable)
    return Library.Themes[themeName]
end

function Library:GetThemes()
    local names = {}
    for name in pairs(Library.Themes) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function Library:GetTheme()
    return Library.CurrentTheme, Library.CurrentThemeName
end

function Library:SetTheme(themeInput)
    local theme
    local themeName = Library.CurrentThemeName
    if type(themeInput) == "string" then
        theme = Library.Themes[themeInput]
        themeName = themeInput
    elseif type(themeInput) == "table" then
        theme = cloneAndMergeTheme(themeInput)
        themeName = "Custom"
    end
    if not theme then return end

    Library.CurrentTheme = theme
    Library.CurrentThemeName = themeName

    for i = #Library.ThemeListeners, 1, -1 do
        local ok = pcall(Library.ThemeListeners[i], theme)
        if not ok then
            table.remove(Library.ThemeListeners, i)
        end
    end
end

function Library:SetFont(regular, bold)
    Library.Font = regular or Library.Font
    Library.FontBold = bold or Library.FontBold
    if Library.ScreenGui then
        for _, desc in ipairs(Library.ScreenGui:GetDescendants()) do
            if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox") then
                if desc:GetAttribute("FontWeight") == "Bold" or desc.Font == Enum.Font.SourceSansBold or desc.Font == Library.FontBold then
                    desc.Font = Library.FontBold
                else
                    desc.Font = Library.Font
                end
            end
        end
    end
end

local KeyNames = {
    [Enum.UserInputType.MouseButton1] = "M1",
    [Enum.UserInputType.MouseButton2] = "M2",
    [Enum.UserInputType.MouseButton3] = "M3",
    [Enum.KeyCode.LeftShift] = "SHIFT",
    [Enum.KeyCode.RightShift] = "SHIFT",
    [Enum.KeyCode.LeftControl] = "CTRL",
    [Enum.KeyCode.RightControl] = "CTRL",
    [Enum.KeyCode.LeftAlt] = "ALT",
    [Enum.KeyCode.RightAlt] = "ALT",
    [Enum.KeyCode.CapsLock] = "CAPS",
    [Enum.KeyCode.Return] = "ENT",
    [Enum.KeyCode.Backspace] = "BACK",
    [Enum.KeyCode.Space] = "SPACE",
    [Enum.KeyCode.Tab] = "TAB",
}

local function formatKey(input)
    if not input then return "NONE" end
    if typeof(input) == "EnumItem" then
        if KeyNames[input] then return KeyNames[input] end
        local name = input.Name
        if #name > 5 then
            return string.sub(name, 1, 5):upper()
        end
        return name:upper()
    end
    return tostring(input):upper()
end

local function tween(object, info, properties)
    local tw = TweenService:Create(object, info, properties)
    tw:Play()
    return tw
end

local function isMouseOver(guiObj)
    if not guiObj or not guiObj.Visible then return false end
    local absPos = guiObj.AbsolutePosition
    local absSize = guiObj.AbsoluteSize
    local mousePos = UserInputService:GetMouseLocation()
    local inset = GuiService:GetGuiInset()
    local mx = mousePos.X - inset.X
    local my = mousePos.Y - inset.Y
    return mx >= absPos.X and mx <= absPos.X + absSize.X and my >= absPos.Y and my <= absPos.Y + absSize.Y
end

local function makeDraggable(topbar, main, canDragFn)
    local dragging = false
    local dragInput, dragStart, startPos

    topbar.InputBegan:Connect(function(input)
        if canDragFn and not canDragFn() then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    topbar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            if canDragFn and not canDragFn() then
                dragging = false
                return
            end
            local delta = input.Position - dragStart
            main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

local function ensureScreenGui()
    if Library.ScreenGui and Library.ScreenGui.Parent then
        return Library.ScreenGui
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Millionware_UI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = getGuiParent()
    Library.ScreenGui = ScreenGui

    local Popups = Instance.new("Frame")
    Popups.Name = "Popups"
    Popups.BackgroundTransparency = 1
    Popups.Size = UDim2.new(1, 0, 1, 0)
    Popups.ZIndex = 100
    Popups.Parent = ScreenGui
    Library.Popups = Popups

    return ScreenGui
end

local function resolveWatermarkPlacement(position, offset)
    if typeof(position) == "UDim2" then
        return Vector2.new(0, 0), position
    end

    local posName = string.lower(tostring(position or "TopRight")):gsub("%s+", "")
    local ox = offset and offset.X or 12
    local oy = offset and offset.Y or 12

    if posName == "topleft" then
        return Vector2.new(0, 0), UDim2.new(0, ox, 0, oy)
    elseif posName == "topcenter" or posName == "centertop" then
        return Vector2.new(0.5, 0), UDim2.new(0.5, offset and offset.X or 0, 0, oy)
    elseif posName == "topright" then
        return Vector2.new(1, 0), UDim2.new(1, -ox, 0, oy)
    elseif posName == "bottomleft" then
        return Vector2.new(0, 1), UDim2.new(0, ox, 1, -oy)
    elseif posName == "bottomcenter" or posName == "centerbottom" then
        return Vector2.new(0.5, 1), UDim2.new(0.5, offset and offset.X or 0, 1, -oy)
    elseif posName == "bottomright" then
        return Vector2.new(1, 1), UDim2.new(1, -ox, 1, -oy)
    elseif posName == "center" or posName == "middle" then
        return Vector2.new(0.5, 0.5), UDim2.new(0.5, offset and offset.X or 0, 0.5, offset and offset.Y or 0)
    elseif posName == "leftcenter" or posName == "centerleft" then
        return Vector2.new(0, 0.5), UDim2.new(0, ox, 0.5, offset and offset.Y or 0)
    elseif posName == "rightcenter" or posName == "centerright" then
        return Vector2.new(1, 0.5), UDim2.new(1, -ox, 0.5, offset and offset.Y or 0)
    end

    return Vector2.new(1, 0), UDim2.new(1, -ox, 0, oy)
end

function Library:CreateWatermark(cfg, titleProvider)
    cfg = cfg or {}
    local ScreenGui = ensureScreenGui()

    local currentText = cfg.Text or "millionware"
    local currentFormat = cfg.Format or currentText
    local autoSize = cfg.AutoSize ~= false
    local customSize = cfg.Size or Vector2.new(220, 24)
    local padding = cfg.Padding or 16
    local fontSize = cfg.FontSize or 13
    local draggable = cfg.Draggable ~= false
    local accentSide = cfg.AccentSide or "Top"
    local accentThickness = cfg.AccentThickness or 2
    local autoUpdate = cfg.AutoUpdate
    if autoUpdate == nil then
        autoUpdate = string.find(currentFormat, "{") ~= nil
    end
    local updateInterval = cfg.Interval or 0.5
    local currentPos = cfg.Position or "TopRight"
    local currentOffset = cfg.Offset

    local WatermarkFrame = Instance.new("Frame")
    WatermarkFrame.Name = "WatermarkWindow"
    WatermarkFrame.BackgroundColor3 = Library.CurrentTheme.MainBg
    WatermarkFrame.BorderSizePixel = 1
    WatermarkFrame.BorderColor3 = Library.CurrentTheme.Border
    WatermarkFrame.Active = true
    WatermarkFrame.Visible = cfg.Visible ~= false
    WatermarkFrame.ZIndex = 90
    WatermarkFrame.Parent = ScreenGui

    local InnerBg = Instance.new("Frame")
    InnerBg.Name = "InnerBg"
    InnerBg.Size = UDim2.new(1, -2, 1, -2)
    InnerBg.Position = UDim2.new(0, 1, 0, 1)
    InnerBg.BackgroundColor3 = Library.CurrentTheme.ChildBg
    InnerBg.BorderSizePixel = 0
    InnerBg.ZIndex = 91
    InnerBg.Parent = WatermarkFrame

    local TopShine = Instance.new("Frame")
    TopShine.Name = "TopShine"
    TopShine.Size = UDim2.new(1, 0, 1, 0)
    TopShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TopShine.BorderSizePixel = 0
    TopShine.ZIndex = 92
    TopShine.Parent = InnerBg

    local ShineGrad = Instance.new("UIGradient")
    ShineGrad.Rotation = 90
    ShineGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.96),
        NumberSequenceKeypoint.new(1, 1)
    })
    ShineGrad.Parent = TopShine

    local AccentBar = Instance.new("Frame")
    AccentBar.Name = "AccentBar"
    AccentBar.BackgroundColor3 = Library.CurrentTheme.Scheme
    AccentBar.BorderSizePixel = 0
    AccentBar.ZIndex = 94
    AccentBar.Parent = WatermarkFrame

    local WatermarkLabel = Instance.new("TextLabel")
    WatermarkLabel.Name = "Label"
    WatermarkLabel.Size = UDim2.new(1, -12, 1, 0)
    WatermarkLabel.Position = UDim2.new(0, 6, 0, 0)
    WatermarkLabel.BackgroundTransparency = 1
    WatermarkLabel.Font = Library.Font
    WatermarkLabel.TextSize = fontSize
    WatermarkLabel.TextColor3 = Library.CurrentTheme.Text
    WatermarkLabel.TextXAlignment = Enum.TextXAlignment.Center
    WatermarkLabel.Text = currentText
    WatermarkLabel.ZIndex = 93
    WatermarkLabel.Parent = InnerBg

    makeDraggable(WatermarkFrame, WatermarkFrame, function()
        return draggable
    end)

    local function applyAccentLayout()
        local side = string.lower(tostring(accentSide or "Top"))
        if side == "none" then
            AccentBar.Visible = false
            WatermarkLabel.Position = UDim2.new(0, 6, 0, 0)
            WatermarkLabel.Size = UDim2.new(1, -12, 1, 0)
        elseif side == "left" then
            AccentBar.Visible = true
            AccentBar.Size = UDim2.new(0, accentThickness, 1, 0)
            AccentBar.Position = UDim2.new(0, 0, 0, 0)
            WatermarkLabel.Position = UDim2.new(0, 6 + accentThickness, 0, 0)
            WatermarkLabel.Size = UDim2.new(1, -(12 + accentThickness), 1, 0)
        elseif side == "bottom" then
            AccentBar.Visible = true
            AccentBar.Size = UDim2.new(1, 0, 0, accentThickness)
            AccentBar.Position = UDim2.new(0, 0, 1, -accentThickness)
            WatermarkLabel.Position = UDim2.new(0, 6, 0, 0)
            WatermarkLabel.Size = UDim2.new(1, -12, 1, -accentThickness)
        else
            AccentBar.Visible = true
            AccentBar.Size = UDim2.new(1, 0, 0, accentThickness)
            AccentBar.Position = UDim2.new(0, 0, 0, 0)
            WatermarkLabel.Position = UDim2.new(0, 6, 0, accentThickness)
            WatermarkLabel.Size = UDim2.new(1, -12, 1, -accentThickness)
        end
    end

    local function applySizing()
        if autoSize then
            local bounds = TextService:GetTextSize(WatermarkLabel.Text, fontSize, WatermarkLabel.Font, Vector2.new(2000, 100))
            local w = math.max(60, math.ceil(bounds.X) + padding + (string.lower(tostring(accentSide)) == "left" and accentThickness or 0))
            local h = math.max(20, math.ceil(bounds.Y) + 10)
            WatermarkFrame.Size = UDim2.new(0, w, 0, h)
        else
            WatermarkFrame.Size = UDim2.new(0, customSize.X, 0, customSize.Y)
        end
    end

    local function applyPlacement()
        local anchor, udimPos = resolveWatermarkPlacement(currentPos, currentOffset)
        WatermarkFrame.AnchorPoint = anchor
        WatermarkFrame.Position = udimPos
    end

    applyAccentLayout()
    applySizing()
    applyPlacement()

    registerThemeListener(function(theme)
        if not WatermarkFrame or not WatermarkFrame.Parent then
            error("destroyed")
        end
        WatermarkFrame.BackgroundColor3 = theme.MainBg
        WatermarkFrame.BorderColor3 = theme.Border
        InnerBg.BackgroundColor3 = theme.ChildBg
        AccentBar.BackgroundColor3 = theme.Scheme
        WatermarkLabel.TextColor3 = theme.Text
    end)

    local lastFps = 60
    local frames = 0
    local accum = 0
    local destroyed = false

    local function formatWatermarkText(fmt)
        local titleStr = type(titleProvider) == "function" and titleProvider() or "millionware"
        local ping = 0
        pcall(function()
            ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        local timeStr = os.date("%H:%M:%S")
        local userStr = LocalPlayer and LocalPlayer.Name or "Player"
        local dispStr = LocalPlayer and LocalPlayer.DisplayName or "Player"

        local out = tostring(fmt)
        out = out:gsub("{title}", tostring(titleStr))
        out = out:gsub("{fps}", tostring(lastFps))
        out = out:gsub("{ping}", tostring(ping))
        out = out:gsub("{time}", tostring(timeStr))
        out = out:gsub("{user}", tostring(userStr))
        out = out:gsub("{displayname}", tostring(dispStr))
        return out
    end

    local renderConn
    renderConn = RunService.RenderStepped:Connect(function(dt)
        if destroyed or not WatermarkFrame.Parent then
            if renderConn then renderConn:Disconnect() end
            return
        end
        frames += 1
        accum += dt
        if accum >= updateInterval then
            lastFps = math.max(1, math.floor(frames / accum + 0.5))
            frames = 0
            accum = 0
            if autoUpdate and WatermarkFrame.Visible then
                local rendered = formatWatermarkText(currentFormat)
                currentText = rendered
                WatermarkLabel.Text = rendered
                applySizing()
            end
        end
    end)

    local WatermarkObj = {
        Frame = WatermarkFrame,
        Label = WatermarkLabel,
        AccentBar = AccentBar,
    }

    function WatermarkObj:SetText(text)
        currentText = tostring(text or "")
        currentFormat = currentText
        if autoUpdate and string.find(currentFormat, "{") then
            WatermarkLabel.Text = formatWatermarkText(currentFormat)
        else
            WatermarkLabel.Text = currentText
        end
        applySizing()
    end

    function WatermarkObj:GetText()
        return WatermarkLabel.Text
    end

    function WatermarkObj:SetFormat(fmt)
        currentFormat = tostring(fmt or "")
        if autoUpdate then
            WatermarkLabel.Text = formatWatermarkText(currentFormat)
        else
            WatermarkLabel.Text = currentFormat
        end
        applySizing()
    end

    function WatermarkObj:SetPosition(position, offset)
        currentPos = position or currentPos
        if offset ~= nil then
            currentOffset = offset
        elseif typeof(position) == "string" then
            currentOffset = nil
        end
        applyPlacement()
    end

    function WatermarkObj:GetPosition()
        return WatermarkFrame.Position, WatermarkFrame.AnchorPoint
    end

    function WatermarkObj:SetVisible(vis)
        WatermarkFrame.Visible = vis == true
    end

    function WatermarkObj:GetVisible()
        return WatermarkFrame.Visible
    end

    function WatermarkObj:SetSize(size)
        if typeof(size) == "Vector2" then
            customSize = size
            autoSize = false
            applySizing()
        end
    end

    function WatermarkObj:SetAutoSize(enabled)
        autoSize = enabled == true
        applySizing()
    end

    function WatermarkObj:SetPadding(pad)
        if type(pad) == "number" then
            padding = pad
            applySizing()
        end
    end

    function WatermarkObj:SetDraggable(enabled)
        draggable = enabled == true
    end

    function WatermarkObj:SetAccentSide(side, thickness)
        accentSide = side or accentSide
        if type(thickness) == "number" then
            accentThickness = thickness
        end
        applyAccentLayout()
        applySizing()
    end

    function WatermarkObj:SetFontSize(size)
        if type(size) == "number" then
            fontSize = size
            WatermarkLabel.TextSize = size
            applySizing()
        end
    end

    function WatermarkObj:SetAutoUpdate(enabled, fmt, interval)
        autoUpdate = enabled == true
        if fmt ~= nil then
            currentFormat = tostring(fmt)
        end
        if type(interval) == "number" and interval > 0.05 then
            updateInterval = interval
        end
        if autoUpdate then
            WatermarkLabel.Text = formatWatermarkText(currentFormat)
        else
            WatermarkLabel.Text = currentFormat
        end
        applySizing()
    end

    function WatermarkObj:Destroy()
        destroyed = true
        if renderConn then renderConn:Disconnect() end
        if WatermarkFrame then WatermarkFrame:Destroy() end
    end

    if autoUpdate then
        WatermarkLabel.Text = formatWatermarkText(currentFormat)
        applySizing()
    end

    return WatermarkObj
end

function Library:CreateWindow(config)
    config = config or {}
    local Title = config.Title or "millionware"
    local Logo = config.Logo or config.LogoId or ""
    local Size = config.Size or Vector2.new(740, 532)
    local ToggleKeys = config.ToggleKeys or (config.ToggleKey and { config.ToggleKey }) or { Enum.KeyCode.Insert, Enum.KeyCode.RightControl }

    if Library.ScreenGui then
        Library.ScreenGui:Destroy()
        Library.ScreenGui = nil
        Library.Popups = nil
    end

    table.clear(Library.ThemeListeners)

    local ScreenGui = ensureScreenGui()
    local Popups = Library.Popups

    local Main = Instance.new("Frame")
    Main.Name = "MainWindow"
    Main.Size = UDim2.new(0, Size.X, 0, Size.Y)
    Main.Position = config.Position or UDim2.new(0.5, -Size.X / 2, 0.5, -Size.Y / 2)
    Main.BackgroundColor3 = Library.CurrentTheme.MainBg
    Main.BorderSizePixel = 1
    Main.BorderColor3 = Library.CurrentTheme.Border
    Main.Active = true
    Main.ClipsDescendants = false
    Main.Visible = config.Visible ~= false
    Main.Parent = ScreenGui

    local WindowGradient = Instance.new("Frame")
    WindowGradient.Name = "TopShine"
    WindowGradient.Size = UDim2.new(1, 0, 0, 31)
    WindowGradient.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    WindowGradient.BorderSizePixel = 0
    WindowGradient.ZIndex = 2
    WindowGradient.Parent = Main

    local UIGrad = Instance.new("UIGradient")
    UIGrad.Rotation = 90
    UIGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.97),
        NumberSequenceKeypoint.new(1, 1)
    })
    UIGrad.Parent = WindowGradient

    local DragBar = Instance.new("Frame")
    DragBar.Name = "DragBar"
    DragBar.Size = UDim2.new(1, 0, 0, 31)
    DragBar.BackgroundTransparency = 1
    DragBar.ZIndex = 5
    DragBar.Parent = Main
    makeDraggable(DragBar, Main)

    local SearchWidth = config.SearchWidth or 170
    local SearchContainer = Instance.new("Frame")
    SearchContainer.Name = "SearchContainer"
    SearchContainer.Size = UDim2.new(0, SearchWidth, 0, 20)
    SearchContainer.Position = UDim2.new(1, -(SearchWidth + 10), 0, 5)
    SearchContainer.BackgroundColor3 = Library.CurrentTheme.WidgetBg
    SearchContainer.BorderSizePixel = 1
    SearchContainer.BorderColor3 = Library.CurrentTheme.Border
    SearchContainer.ZIndex = 6
    SearchContainer.Visible = config.ShowSearch ~= false
    SearchContainer.Parent = Main

    local SearchBox = Instance.new("TextBox")
    SearchBox.Name = "SearchBox"
    SearchBox.Size = UDim2.new(1, -12, 1, 0)
    SearchBox.Position = UDim2.new(0, 6, 0, 0)
    SearchBox.BackgroundTransparency = 1
    SearchBox.PlaceholderText = config.SearchPlaceholder or "Search features..."
    SearchBox.PlaceholderColor3 = Library.CurrentTheme.TextDisabled
    SearchBox.Text = ""
    SearchBox.TextColor3 = Library.CurrentTheme.Text
    SearchBox.Font = Library.Font
    SearchBox.TextSize = 12
    SearchBox.TextXAlignment = Enum.TextXAlignment.Left
    SearchBox.ClearTextOnFocus = false
    SearchBox.ZIndex = 7
    SearchBox.Parent = SearchContainer

    local SearchPopupWidth = math.max(290, SearchWidth + 100)
    local SearchResultsPopup = Instance.new("Frame")
    SearchResultsPopup.Name = "SearchResultsPopup"
    SearchResultsPopup.Size = UDim2.new(0, SearchPopupWidth, 0, 0)
    SearchResultsPopup.BackgroundColor3 = Library.CurrentTheme.ChildBg
    SearchResultsPopup.BorderSizePixel = 1
    SearchResultsPopup.BorderColor3 = Library.CurrentTheme.Border
    SearchResultsPopup.Visible = false
    SearchResultsPopup.ZIndex = 130
    SearchResultsPopup.Parent = Popups

    local SearchHeader = Instance.new("TextLabel")
    SearchHeader.Name = "SearchHeader"
    SearchHeader.Size = UDim2.new(1, -12, 0, 18)
    SearchHeader.Position = UDim2.new(0, 6, 0, 2)
    SearchHeader.BackgroundTransparency = 1
    SearchHeader.Text = "Search Results"
    SearchHeader.Font = Library.FontBold
    SearchHeader:SetAttribute("FontWeight", "Bold")
    SearchHeader.TextSize = 11
    SearchHeader.TextColor3 = Library.CurrentTheme.TextDim
    SearchHeader.TextXAlignment = Enum.TextXAlignment.Left
    SearchHeader.ZIndex = 131
    SearchHeader.Parent = SearchResultsPopup

    local SearchScroll = Instance.new("ScrollingFrame")
    SearchScroll.Name = "SearchScroll"
    SearchScroll.Size = UDim2.new(1, -8, 1, -24)
    SearchScroll.Position = UDim2.new(0, 4, 0, 20)
    SearchScroll.BackgroundTransparency = 1
    SearchScroll.BorderSizePixel = 0
    SearchScroll.ScrollBarThickness = 2
    SearchScroll.ScrollBarImageColor3 = Library.CurrentTheme.Scheme
    SearchScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    SearchScroll.ZIndex = 131
    SearchScroll.Parent = SearchResultsPopup

    local SearchLayout = Instance.new("UIListLayout")
    SearchLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SearchLayout.Padding = UDim.new(0, 2)
    SearchLayout.Parent = SearchScroll

    local allRegisteredWidgets = {}

    local ContentHolder = Instance.new("Frame")
    ContentHolder.Name = "ContentHolder"
    ContentHolder.Size = UDim2.new(0, Size.X - 20, 0, Size.Y - 41)
    ContentHolder.Position = UDim2.new(0, 10, 0, 31)
    ContentHolder.BackgroundTransparency = 1
    ContentHolder.Parent = Main

    local SidebarWidth = config.SidebarWidth or 140
    local SubtabsHeight = config.SubtabsHeight or 22
    local SubtabsOffset = config.SubtabsOffset or Vector2.new(0, 0)
    local MainAreaOffset = config.MainAreaOffset or Vector2.new(SidebarWidth + 3, 0)
    local LogoPosition = config.LogoPosition or UDim2.new(0, 18, 0, 8)
    local LogoRotation = config.LogoRotation or 0

    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(0, SidebarWidth, 1, 0)
    Sidebar.BackgroundColor3 = Library.CurrentTheme.MainBg
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = ContentHolder

    local LogoHolder = Instance.new("Frame")
    LogoHolder.Name = "LogoHolder"
    LogoHolder.Size = UDim2.new(1, 0, 0, 68)
    LogoHolder.BackgroundTransparency = 1
    LogoHolder.Parent = Sidebar

    local LogoImage = Instance.new("ImageLabel")
    LogoImage.Name = "Logo"
    LogoImage.Size = config.LogoSize or UDim2.new(0, 104, 0, 48)
    LogoImage.Position = LogoPosition
    LogoImage.Rotation = LogoRotation
    LogoImage.BackgroundTransparency = 1
    LogoImage.ScaleType = Enum.ScaleType.Fit
    LogoImage.Parent = LogoHolder

    local LogoTextMain = nil
    local LogoTextAccent = nil

    local function applyLogo(logoVal, mainText, accentText)
        for _, ch in ipairs(LogoImage:GetChildren()) do
            ch:Destroy()
        end
        LogoTextMain = nil
        LogoTextAccent = nil
        LogoImage.Image = ""

        if logoVal and logoVal ~= "" then
            local logoStr = tostring(logoVal)
            if typeof(getcustomasset) == "function" and (string.find(logoStr:lower(), "%.png$") or string.find(logoStr:lower(), "%.jpg$") or string.find(logoStr:lower(), "%.jpeg$")) then
                local customAsset
                pcall(function()
                    customAsset = getcustomasset(logoStr)
                end)
                LogoImage.Image = customAsset or logoStr
            elseif string.find(logoStr, "rbxasset") or string.find(logoStr, "http") or tonumber(logoStr) then
                LogoImage.Image = tonumber(logoStr) and ("rbxassetid://" .. logoStr) or logoStr
            else
                local LogoLabel = Instance.new("TextLabel")
                LogoLabel.Text = logoStr
                LogoLabel.Font = Library.FontBold
                LogoLabel:SetAttribute("FontWeight", "Bold")
                LogoLabel.TextSize = 22
                LogoLabel.TextColor3 = Library.CurrentTheme.Text
                LogoLabel.Size = UDim2.new(1, 0, 1, 0)
                LogoLabel.BackgroundTransparency = 1
                LogoLabel.TextXAlignment = Enum.TextXAlignment.Left
                LogoLabel.TextTruncate = Enum.TextTruncate.AtEnd
                LogoLabel.Parent = LogoImage
                LogoTextMain = LogoLabel
            end
        else
            local MWText = Instance.new("TextLabel")
            MWText.Text = mainText or "MW"
            MWText.Font = Library.FontBold
            MWText:SetAttribute("FontWeight", "Bold")
            MWText.TextSize = 34
            MWText.TextColor3 = Library.CurrentTheme.Text
            MWText.Position = UDim2.new(0, 4, 0, 4)
            MWText.Size = UDim2.new(0, 60, 0, 36)
            MWText.BackgroundTransparency = 1
            MWText.TextXAlignment = Enum.TextXAlignment.Left
            MWText.Parent = LogoImage
            LogoTextMain = MWText

            local Dollar = Instance.new("TextLabel")
            Dollar.Text = accentText or "$"
            Dollar.Font = Library.FontBold
            Dollar:SetAttribute("FontWeight", "Bold")
            Dollar.TextSize = 19
            Dollar.TextColor3 = Library.CurrentTheme.Scheme
            Dollar.Position = UDim2.new(0, 62, 0, 2)
            Dollar.Size = UDim2.new(0, 16, 0, 18)
            Dollar.BackgroundTransparency = 1
            Dollar.Parent = LogoImage
            LogoTextAccent = Dollar
        end
    end

    applyLogo(Logo, config.LogoMainText, config.LogoAccentText)

    local TabList = Instance.new("Frame")
    TabList.Name = "TabList"
    TabList.Size = UDim2.new(0, SidebarWidth - 6, 1, -74)
    TabList.Position = UDim2.new(0, 3, 0, 74)
    TabList.BackgroundTransparency = 1
    TabList.Parent = Sidebar

    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Padding = UDim.new(0, 3)
    TabListLayout.Parent = TabList

    local MainArea = Instance.new("Frame")
    MainArea.Name = "MainArea"
    MainArea.Size = UDim2.new(1, -SidebarWidth - 3, 1, 0)
    MainArea.Position = UDim2.new(0, MainAreaOffset.X, 0, MainAreaOffset.Y)
    MainArea.BackgroundTransparency = 1
    MainArea.ClipsDescendants = false
    MainArea.Parent = ContentHolder

    local WindowObj = {
        Title = Title,
        Tabs = {},
        CurrentTab = nil,
        Main = Main,
        ContentHolder = ContentHolder,
        Sidebar = Sidebar,
        MainArea = MainArea,
        Logo = LogoImage,
        Config = config,
        SubtabsOffset = SubtabsOffset,
        SubtabsHeight = SubtabsHeight,
        SearchBox = SearchBox,
        SearchResultsPopup = SearchResultsPopup,
        Widgets = allRegisteredWidgets,
    }

    registerThemeListener(function(theme)
        if not Main or not Main.Parent then
            error("destroyed")
        end
        Main.BackgroundColor3 = theme.MainBg
        Main.BorderColor3 = theme.Border
        Sidebar.BackgroundColor3 = theme.MainBg
        SearchContainer.BackgroundColor3 = theme.WidgetBg
        SearchContainer.BorderColor3 = theme.Border
        SearchBox.PlaceholderColor3 = theme.TextDisabled
        SearchBox.TextColor3 = theme.Text
        SearchResultsPopup.BackgroundColor3 = theme.ChildBg
        SearchResultsPopup.BorderColor3 = theme.Border
        SearchHeader.TextColor3 = theme.TextDim
        SearchScroll.ScrollBarImageColor3 = theme.Scheme
        if LogoTextMain then LogoTextMain.TextColor3 = theme.Text end
        if LogoTextAccent then LogoTextAccent.TextColor3 = theme.Scheme end
    end)

    function WindowObj:CloseSearch()
        SearchResultsPopup.Visible = false
    end

    function WindowObj:JumpToWidget(item)
        if not item then return end
        WindowObj:CloseSearch()
        SearchBox.Text = ""
        pcall(function() SearchBox:ReleaseFocus() end)

        if item.Tab and item.Tab.Activate then
            item.Tab:Activate()
        end
        if item.Subtab and item.Subtab.Activate then
            item.Subtab:Activate()
        end
        if item.Section and item.Section.SetVisible then
            item.Section:SetVisible(true)
        end

        task.spawn(function()
            RunService.Heartbeat:Wait()
            RunService.Heartbeat:Wait()

            if item.Column and item.Frame and item.Frame.Parent then
                local col = item.Column
                local target = item.Frame
                local relY = target.AbsolutePosition.Y - col.AbsolutePosition.Y + col.CanvasPosition.Y
                local viewH = col.AbsoluteSize.Y
                local maxCanvas = math.max(0, col.AbsoluteCanvasSize.Y - viewH)
                local targetScroll = math.clamp(relY - (viewH * 0.3), 0, maxCanvas)

                tween(col, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CanvasPosition = Vector2.new(0, targetScroll)
                })
            end

            if item.Frame and item.Frame.Parent then
                local oldStroke = item.Frame:FindFirstChild("SearchHighlightStroke")
                if oldStroke then oldStroke:Destroy() end

                local stroke = Instance.new("UIStroke")
                stroke.Name = "SearchHighlightStroke"
                stroke.Color = Library.CurrentTheme.Scheme
                stroke.Thickness = 1.5
                stroke.Transparency = 0
                stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                stroke.Parent = item.Frame

                task.delay(1.0, function()
                    if stroke and stroke.Parent then
                        local tw = tween(stroke, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        })
                        tw.Completed:Connect(function()
                            if stroke then stroke:Destroy() end
                        end)
                    end
                end)
            end
        end)
    end

    function WindowObj:Search(query)
        local trimmed = string.lower(string.gsub(query or "", "^%s*(.-)%s*$", "%1"))

        for _, child in ipairs(SearchScroll:GetChildren()) do
            if not child:IsA("UIListLayout") then
                child:Destroy()
            end
        end

        local matches = {}
        for _, w in ipairs(allRegisteredWidgets) do
            if w.Frame and w.Frame.Parent then
                local wName = string.lower(w.Name or "")
                local sName = string.lower(w.SectionTitle or "")
                local subName = string.lower(w.Subtab and w.Subtab.Name or "")
                local tabName = string.lower(w.Tab and w.Tab.Name or "")
                local wType = string.lower(w.Type or "")

                if trimmed == "" then
                    table.insert(matches, w)
                elseif string.find(wName, trimmed, 1, true)
                    or string.find(sName, trimmed, 1, true)
                    or string.find(subName, trimmed, 1, true)
                    or string.find(tabName, trimmed, 1, true)
                    or string.find(wType, trimmed, 1, true) then
                    table.insert(matches, w)
                end
            end
        end

        local absPos = SearchContainer.AbsolutePosition
        local absSize = SearchContainer.AbsoluteSize
        local popupX = math.max(6, absPos.X + absSize.X - SearchPopupWidth)
        local popupY = absPos.Y + absSize.Y + 4

        if #matches == 0 then
            SearchHeader.Text = "No matching controls"
            SearchResultsPopup.Position = UDim2.new(0, popupX, 0, popupY)
            SearchResultsPopup.Size = UDim2.new(0, SearchPopupWidth, 0, 48)
            SearchScroll.CanvasSize = UDim2.new(0, 0, 0, 0)

            local EmptyLbl = Instance.new("TextLabel")
            EmptyLbl.Size = UDim2.new(1, -8, 0, 22)
            EmptyLbl.BackgroundTransparency = 1
            EmptyLbl.Text = "No results for \"" .. tostring(query or "") .. "\""
            EmptyLbl.Font = Library.Font
            EmptyLbl.TextSize = 12
            EmptyLbl.TextColor3 = Library.CurrentTheme.TextDisabled
            EmptyLbl.ZIndex = 132
            EmptyLbl.Parent = SearchScroll

            SearchResultsPopup.Visible = true
            return matches
        end

        SearchHeader.Text = string.format("Search Results (%d)", #matches)

        local maxShown = math.min(#matches, 50)
        for i = 1, maxShown do
            local item = matches[i]
            local pathStr = string.format("%s > %s > %s", item.Tab.Name, item.Subtab.Name, item.SectionTitle)

            local RowBtn = Instance.new("TextButton")
            RowBtn.Name = "SearchResult_" .. tostring(i)
            RowBtn.Size = UDim2.new(1, -4, 0, 30)
            RowBtn.BackgroundColor3 = Library.CurrentTheme.WidgetBg
            RowBtn.BorderSizePixel = 1
            RowBtn.BorderColor3 = Library.CurrentTheme.SubBorder
            RowBtn.Text = ""
            RowBtn.AutoButtonColor = false
            RowBtn.ZIndex = 132
            RowBtn.Parent = SearchScroll

            local TitleLbl = Instance.new("TextLabel")
            TitleLbl.Size = UDim2.new(1, -64, 0, 15)
            TitleLbl.Position = UDim2.new(0, 6, 0, 1)
            TitleLbl.BackgroundTransparency = 1
            TitleLbl.Text = item.Name
            TitleLbl.Font = Library.FontBold
            TitleLbl:SetAttribute("FontWeight", "Bold")
            TitleLbl.TextSize = 12
            TitleLbl.TextColor3 = Library.CurrentTheme.Text
            TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
            TitleLbl.TextTruncate = Enum.TextTruncate.AtEnd
            TitleLbl.ZIndex = 133
            TitleLbl.Parent = RowBtn

            local PathLbl = Instance.new("TextLabel")
            PathLbl.Size = UDim2.new(1, -12, 0, 13)
            PathLbl.Position = UDim2.new(0, 6, 0, 15)
            PathLbl.BackgroundTransparency = 1
            PathLbl.Text = pathStr
            PathLbl.Font = Library.Font
            PathLbl.TextSize = 11
            PathLbl.TextColor3 = Library.CurrentTheme.TextDim
            PathLbl.TextXAlignment = Enum.TextXAlignment.Left
            PathLbl.TextTruncate = Enum.TextTruncate.AtEnd
            PathLbl.ZIndex = 133
            PathLbl.Parent = RowBtn

            local TypeBadge = Instance.new("TextLabel")
            TypeBadge.Size = UDim2.new(0, 56, 0, 14)
            TypeBadge.Position = UDim2.new(1, -60, 0, 2)
            TypeBadge.BackgroundTransparency = 1
            TypeBadge.Text = string.upper(item.Type or "ITEM")
            TypeBadge.Font = Library.FontBold
            TypeBadge:SetAttribute("FontWeight", "Bold")
            TypeBadge.TextSize = 10
            TypeBadge.TextColor3 = Library.CurrentTheme.Scheme
            TypeBadge.TextXAlignment = Enum.TextXAlignment.Right
            TypeBadge.ZIndex = 133
            TypeBadge.Parent = RowBtn

            RowBtn.MouseEnter:Connect(function()
                RowBtn.BackgroundColor3 = Library.CurrentTheme.WidgetHover
                RowBtn.BorderColor3 = Library.CurrentTheme.Scheme
            end)

            RowBtn.MouseLeave:Connect(function()
                RowBtn.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                RowBtn.BorderColor3 = Library.CurrentTheme.SubBorder
            end)

            RowBtn.MouseButton1Click:Connect(function()
                WindowObj:JumpToWidget(item)
            end)
        end

        local rowH = 32
        local listH = maxShown * rowH
        local popupH = math.min(listH + 26, 260)
        SearchScroll.CanvasSize = UDim2.new(0, 0, 0, listH)
        SearchResultsPopup.Position = UDim2.new(0, popupX, 0, popupY)
        SearchResultsPopup.Size = UDim2.new(0, SearchPopupWidth, 0, popupH)
        SearchResultsPopup.Visible = true
        return matches
    end

    SearchBox.Focused:Connect(function()
        WindowObj:Search(SearchBox.Text)
    end)

    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if SearchBox:IsFocused() or SearchBox.Text ~= "" then
            WindowObj:Search(SearchBox.Text)
        end
    end)

    UserInputService.InputBegan:Connect(function(input)
        if SearchResultsPopup.Visible then
            if input.KeyCode == Enum.KeyCode.Escape then
                WindowObj:CloseSearch()
                pcall(function() SearchBox:ReleaseFocus() end)
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                if not isMouseOver(SearchResultsPopup) and not isMouseOver(SearchContainer) then
                    WindowObj:CloseSearch()
                end
            end
        end
    end)

    function WindowObj:SetTitle(newTitle)
        Title = tostring(newTitle or "millionware")
        WindowObj.Title = Title
    end

    function WindowObj:GetTitle()
        return WindowObj.Title
    end

    function WindowObj:SetSize(newSize)
        Main.Size = UDim2.new(0, newSize.X, 0, newSize.Y)
        ContentHolder.Size = UDim2.new(0, newSize.X - 20, 0, newSize.Y - 41)
    end

    function WindowObj:GetSize()
        return Vector2.new(Main.Size.X.Offset, Main.Size.Y.Offset)
    end

    function WindowObj:SetPosition(newPos)
        Main.Position = newPos
    end

    function WindowObj:GetPosition()
        return Main.Position
    end

    function WindowObj:SetVisible(vis)
        Main.Visible = vis == true
        if WindowObj.Preview and WindowObj.Preview.SyncMenuVisibility then
            WindowObj.Preview:SyncMenuVisibility()
        elseif WindowObj.Preview then
            WindowObj.Preview:SetVisible(Main.Visible)
        end
        if not Main.Visible then
            for _, p in ipairs(Popups:GetChildren()) do
                p.Visible = false
            end
        end
    end

    function WindowObj:GetVisible()
        return Main.Visible
    end

    function WindowObj:Toggle()
        WindowObj:SetVisible(not Main.Visible)
    end

    function WindowObj:SetToggleKey(keyOrTable)
        if typeof(keyOrTable) == "EnumItem" then
            ToggleKeys = { keyOrTable }
        elseif type(keyOrTable) == "table" then
            ToggleKeys = keyOrTable
        end
    end

    function WindowObj:GetToggleKey()
        return ToggleKeys
    end

    function WindowObj:SetLogo(logoVal, newSize, newPos, newRot)
        applyLogo(logoVal, config.LogoMainText, config.LogoAccentText)
        if newSize then LogoImage.Size = newSize end
        if newPos then LogoImage.Position = newPos end
        if newRot ~= nil then LogoImage.Rotation = newRot end
    end

    function WindowObj:SetLogoText(mainText, accentText)
        config.LogoMainText = mainText
        config.LogoAccentText = accentText
        applyLogo("", mainText, accentText)
    end

    function WindowObj:SetLogoPosition(newPos, newRotation)
        LogoImage.Position = newPos
        if newRotation ~= nil then LogoImage.Rotation = newRotation end
    end

    function WindowObj:SetSearchPlaceholder(text)
        SearchBox.PlaceholderText = tostring(text or "")
    end

    function WindowObj:SetSearchVisible(vis)
        SearchContainer.Visible = vis == true
        if not SearchContainer.Visible then
            WindowObj:CloseSearch()
        end
    end

    function WindowObj:CreateWatermark(wmConfig)
        local wm = Library:CreateWatermark(wmConfig, function()
            return WindowObj.Title
        end)
        WindowObj.Watermark = wm
        return wm
    end

    function WindowObj:CreatePreview(previewConfig)
        previewConfig = previewConfig or {}
        local PreviewSize = previewConfig.Size or Vector2.new(240, 360)
        local PreviewOffset = previewConfig.Offset or Vector2.new(16, 0)
        local CamDistMult = previewConfig.DistanceMultiplier or 1.55

        local PreviewFrame = Instance.new("Frame")
        PreviewFrame.Name = "VisualPreviewWindow"
        PreviewFrame.Size = UDim2.new(0, PreviewSize.X, 0, PreviewSize.Y)
        PreviewFrame.Position = UDim2.new(0, Main.AbsolutePosition.X + Main.AbsoluteSize.X + PreviewOffset.X, 0, Main.AbsolutePosition.Y + PreviewOffset.Y)
        PreviewFrame.BackgroundColor3 = Library.CurrentTheme.MainBg
        PreviewFrame.BorderSizePixel = 1
        PreviewFrame.BorderColor3 = Library.CurrentTheme.Border
        PreviewFrame.Active = true
        PreviewFrame.ClipsDescendants = false
        local previewUserVisible = previewConfig.Visible ~= false
        PreviewFrame.Visible = previewUserVisible and Main.Visible
        PreviewFrame.Parent = ScreenGui

        local PrevShine = Instance.new("Frame")
        PrevShine.Name = "TopShine"
        PrevShine.Size = UDim2.new(1, 0, 0, 24)
        PrevShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        PrevShine.BorderSizePixel = 0
        PrevShine.ZIndex = 2
        PrevShine.Parent = PreviewFrame

        local PrevGrad = Instance.new("UIGradient")
        PrevGrad.Rotation = 90
        PrevGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.97),
            NumberSequenceKeypoint.new(1, 1)
        })
        PrevGrad.Parent = PrevShine

        local PrevTitle = Instance.new("TextLabel")
        PrevTitle.Name = "Title"
        PrevTitle.Size = UDim2.new(1, -16, 0, 24)
        PrevTitle.Position = UDim2.new(0, 8, 0, 0)
        PrevTitle.BackgroundTransparency = 1
        PrevTitle.Text = previewConfig.Title or "ESP Preview"
        PrevTitle.Font = Library.FontBold
        PrevTitle:SetAttribute("FontWeight", "Bold")
        PrevTitle.TextSize = 13
        PrevTitle.TextColor3 = Library.CurrentTheme.TextDim
        PrevTitle.TextXAlignment = Enum.TextXAlignment.Left
        PrevTitle.ZIndex = 3
        PrevTitle.Parent = PreviewFrame

        local Viewport = Instance.new("ViewportFrame")
        Viewport.Name = "CharacterViewport"
        Viewport.Size = UDim2.new(1, -16, 1, -34)
        Viewport.Position = UDim2.new(0, 8, 0, 26)
        Viewport.BackgroundColor3 = Library.CurrentTheme.ChildBg
        Viewport.BorderSizePixel = 1
        Viewport.BorderColor3 = Library.CurrentTheme.Border
        Viewport.Ambient = previewConfig.Ambient or Color3.fromRGB(180, 180, 180)
        Viewport.LightColor = previewConfig.LightColor or Color3.fromRGB(255, 255, 255)
        Viewport.LightDirection = previewConfig.LightDirection or Vector3.new(-1, -1, -1)
        Viewport.Parent = PreviewFrame

        local ViewportCamera = Instance.new("Camera")
        Viewport.CurrentCamera = ViewportCamera
        ViewportCamera.Parent = Viewport

        local Rig = nil
        local skeletonVisible = false
        local skeletonColor = Color3.fromRGB(255, 255, 255)
        local boneFrames = {}

        local SkeletonFolder = Instance.new("Folder")
        SkeletonFolder.Name = "SkeletonLines"
        SkeletonFolder.Parent = Viewport

        local function getOrCreateBoneFrame(i)
            if not boneFrames[i] then
                local b = Instance.new("Frame")
                b.BackgroundColor3 = skeletonColor
                b.BorderSizePixel = 0
                b.ZIndex = 6
                b.Visible = false
                b.Parent = SkeletonFolder
                boneFrames[i] = b
            end
            return boneFrames[i]
        end

        local function projectPoint(worldPos)
            local camCFrame = ViewportCamera.CFrame
            local pointInCam = camCFrame:PointToObjectSpace(worldPos)
            if pointInCam.Z >= 0 then return nil end

            local fovRad = math.rad(ViewportCamera.FieldOfView)
            local h = Viewport.AbsoluteSize.Y
            local w = Viewport.AbsoluteSize.X
            if h <= 0 or w <= 0 then return nil end

            local scaleY = (h / 2) / math.tan(fovRad / 2)
            local scaleX = scaleY

            local x = (w / 2) + (pointInCam.X / -pointInCam.Z) * scaleX
            local y = (h / 2) - (pointInCam.Y / -pointInCam.Z) * scaleY
            return Vector2.new(x, y)
        end

        local BoxOutline = Instance.new("Frame")
        BoxOutline.Name = "BoxOutline"
        BoxOutline.BackgroundTransparency = 1
        BoxOutline.BorderSizePixel = 1
        BoxOutline.BorderColor3 = Color3.fromRGB(0, 0, 0)
        BoxOutline.ZIndex = 5
        BoxOutline.Visible = false
        BoxOutline.Parent = Viewport

        local BoxMain = Instance.new("Frame")
        BoxMain.Name = "Box"
        BoxMain.Size = UDim2.new(1, -2, 1, -2)
        BoxMain.Position = UDim2.new(0, 1, 0, 1)
        BoxMain.BackgroundTransparency = 1
        BoxMain.BorderSizePixel = 1
        BoxMain.BorderColor3 = Color3.fromRGB(255, 255, 255)
        BoxMain.ZIndex = 6
        BoxMain.Parent = BoxOutline

        local NameTag = Instance.new("TextLabel")
        NameTag.Name = "NameTag"
        NameTag.Size = UDim2.new(1, 0, 0, 14)
        NameTag.Position = UDim2.new(0, 0, 0, -15)
        NameTag.BackgroundTransparency = 1
        NameTag.Text = (Players.LocalPlayer and Players.LocalPlayer.DisplayName or "LocalPlayer") .. " [0m]"
        NameTag.Font = Library.FontBold
        NameTag:SetAttribute("FontWeight", "Bold")
        NameTag.TextSize = 12
        NameTag.TextColor3 = Color3.fromRGB(255, 255, 255)
        NameTag.TextStrokeTransparency = 0.3
        NameTag.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        NameTag.ZIndex = 7
        NameTag.Visible = false
        NameTag.Parent = BoxOutline

        local HealthBarBg = Instance.new("Frame")
        HealthBarBg.Name = "HealthBarBg"
        HealthBarBg.Size = UDim2.new(0, 2, 1, 0)
        HealthBarBg.Position = UDim2.new(0, -5, 0, 0)
        HealthBarBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        HealthBarBg.BorderSizePixel = 1
        HealthBarBg.BorderColor3 = Color3.fromRGB(0, 0, 0)
        HealthBarBg.ZIndex = 6
        HealthBarBg.Visible = false
        HealthBarBg.Parent = BoxOutline

        local HealthBarFill = Instance.new("Frame")
        HealthBarFill.Name = "Fill"
        HealthBarFill.Size = UDim2.new(1, 0, 1, 0)
        HealthBarFill.Position = UDim2.new(0, 0, 0, 0)
        HealthBarFill.BackgroundColor3 = Color3.fromRGB(80, 220, 80)
        HealthBarFill.BorderSizePixel = 0
        HealthBarFill.ZIndex = 7
        HealthBarFill.Parent = HealthBarBg

        local function updateSkeletonAndBox()
            if not Rig then return end
            local w = Viewport.AbsoluteSize.X
            local h = Viewport.AbsoluteSize.Y
            if w <= 0 or h <= 0 then return end

            local minX, minY = math.huge, math.huge
            local maxX, maxY = -math.huge, -math.huge
            local hasPoints = false

            for _, part in ipairs(Rig:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 1 then
                    local p = projectPoint(part.Position)
                    if p then
                        hasPoints = true
                        minX = math.min(minX, p.X)
                        minY = math.min(minY, p.Y)
                        maxX = math.max(maxX, p.X)
                        maxY = math.max(maxY, p.Y)
                    end
                end
            end

            if hasPoints then
                local padX = 6
                local padY = 5
                local bX = math.clamp(minX - padX, 2, w - 10)
                local bY = math.clamp(minY - padY, 2, h - 10)
                local bW = math.clamp(maxX - minX + padX * 2, 20, w - bX - 2)
                local bH = math.clamp(maxY - minY + padY * 2, 30, h - bY - 2)

                BoxOutline.Position = UDim2.new(0, bX, 0, bY)
                BoxOutline.Size = UDim2.new(0, bW, 0, bH)
            end

            for _, b in ipairs(boneFrames) do
                b.Visible = false
            end

            if not skeletonVisible then return end

            local boneConnections = {}
            if Rig:FindFirstChild("UpperTorso") then
                boneConnections = {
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
            elseif Rig:FindFirstChild("Torso") then
                boneConnections = {
                    { "Head", "Torso" },
                    { "Torso", "Left Arm" },
                    { "Torso", "Right Arm" },
                    { "Torso", "Left Leg" },
                    { "Torso", "Right Leg" },
                }
            end

            local function findBone(name)
                return Rig:FindFirstChild(name, true)
            end

            local boneIdx = 1
            for _, pair in ipairs(boneConnections) do
                local p1Part = findBone(pair[1])
                local p2Part = findBone(pair[2])
                if p1Part and p2Part then
                    local s1 = projectPoint(p1Part.Position)
                    local s2 = projectPoint(p2Part.Position)
                    if s1 and s2 then
                        local dist = (s2 - s1).Magnitude
                        local center = (s1 + s2) / 2
                        local angle = math.deg(math.atan2(s2.Y - s1.Y, s2.X - s1.X))
                        local bf = getOrCreateBoneFrame(boneIdx)
                        bf.Size = UDim2.new(0, dist, 0, 1.2)
                        bf.Position = UDim2.new(0, center.X - dist / 2, 0, center.Y)
                        bf.Rotation = angle
                        bf.BackgroundColor3 = skeletonColor
                        bf.Visible = true
                        boneIdx = boneIdx + 1
                    end
                end
            end
        end

        local originalVisuals = {}
        local currentFov = previewConfig.Fov or 48

        local function positionCamera()
            if not Rig then return end
            local cf, sz = Rig:GetBoundingBox()
            local maxDim = math.max(sz.X, sz.Y, sz.Z)
            local dist = maxDim * CamDistMult
            ViewportCamera.FieldOfView = currentFov
            ViewportCamera.CFrame = CFrame.new(cf.Position + Vector3.new(0, 0, dist), cf.Position)
        end

        local function setupRig()
            if Rig then Rig:Destroy() end
            table.clear(originalVisuals)
            local localChar = Players.LocalPlayer and Players.LocalPlayer.Character
            if localChar and (localChar:FindFirstChild("HumanoidRootPart") or localChar:FindFirstChild("Head")) then
                local backupArch = localChar.Archivable
                localChar.Archivable = true
                local clone = localChar:Clone()
                localChar.Archivable = backupArch
                for _, desc in ipairs(clone:GetDescendants()) do
                    if desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("Sound") or desc:IsA("BillboardGui") or desc:IsA("ParticleEmitter") then
                        desc:Destroy()
                    elseif desc:IsA("BasePart") then
                        desc.Anchored = true
                        desc.CanCollide = false
                        originalVisuals[desc] = { Color = desc.Color, Material = desc.Material, Transparency = desc.Transparency }
                    end
                end
                clone.Parent = Viewport
                local hrp = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Torso") or clone:FindFirstChild("UpperTorso")
                if hrp then
                    local offset = hrp.Position
                    for _, p in ipairs(clone:GetDescendants()) do
                        if p:IsA("BasePart") then
                            p.CFrame = CFrame.new(p.Position - offset)
                        end
                    end
                end
                Rig = clone
            else
                Rig = Instance.new("Model")
                Rig.Name = "DummyRig"
                Rig.Parent = Viewport

                local function makeLimb(name, size, cframe)
                    local part = Instance.new("Part")
                    part.Name = name
                    part.Size = size
                    part.CFrame = cframe
                    part.Anchored = true
                    part.CanCollide = false
                    part.Material = Enum.Material.SmoothPlastic
                    part.Color = Color3.fromRGB(150, 150, 155)
                    part.TopSurface = Enum.SurfaceType.Smooth
                    part.BottomSurface = Enum.SurfaceType.Smooth
                    part.Parent = Rig
                    originalVisuals[part] = { Color = part.Color, Material = part.Material, Transparency = part.Transparency }
                    return part
                end

                local root = makeLimb("HumanoidRootPart", Vector3.new(2, 2, 1), CFrame.new(0, 0, 0))
                root.Transparency = 1
                makeLimb("Head", Vector3.new(1.2, 1.2, 1.2), CFrame.new(0, 1.6, 0))
                makeLimb("UpperTorso", Vector3.new(2, 1.6, 1), CFrame.new(0, 0.2, 0))
                makeLimb("LowerTorso", Vector3.new(1.9, 0.8, 1), CFrame.new(0, -1.0, 0))
                makeLimb("LeftUpperArm", Vector3.new(0.9, 1.2, 0.9), CFrame.new(-1.45, 0.4, 0))
                makeLimb("LeftLowerArm", Vector3.new(0.8, 1.1, 0.8), CFrame.new(-1.45, -0.7, 0))
                makeLimb("RightUpperArm", Vector3.new(0.9, 1.2, 0.9), CFrame.new(1.45, 0.4, 0))
                makeLimb("RightLowerArm", Vector3.new(0.8, 1.1, 0.8), CFrame.new(1.45, -0.7, 0))
                makeLimb("LeftUpperLeg", Vector3.new(0.9, 1.3, 0.9), CFrame.new(-0.55, -2.0, 0))
                makeLimb("LeftLowerLeg", Vector3.new(0.8, 1.2, 0.8), CFrame.new(-0.55, -3.2, 0))
                makeLimb("RightUpperLeg", Vector3.new(0.9, 1.3, 0.9), CFrame.new(0.55, -2.0, 0))
                makeLimb("RightLowerLeg", Vector3.new(0.8, 1.2, 0.8), CFrame.new(0.55, -3.2, 0))
            end

            positionCamera()
            task.defer(updateSkeletonAndBox)
        end

        setupRig()
        if Players.LocalPlayer then
            Players.LocalPlayer.CharacterAdded:Connect(function()
                task.wait(0.5)
                setupRig()
            end)
        end

        Viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSkeletonAndBox)
        task.delay(0.1, updateSkeletonAndBox)

        local function syncPreviewPosition()
            PreviewFrame.Position = UDim2.new(
                Main.Position.X.Scale,
                Main.Position.X.Offset + Main.AbsoluteSize.X + PreviewOffset.X,
                Main.Position.Y.Scale,
                Main.Position.Y.Offset + PreviewOffset.Y
            )
        end
        Main:GetPropertyChangedSignal("Position"):Connect(syncPreviewPosition)
        Main:GetPropertyChangedSignal("Size"):Connect(syncPreviewPosition)
        makeDraggable(PrevTitle, PreviewFrame)

        registerThemeListener(function(theme)
            if not PreviewFrame or not PreviewFrame.Parent then
                error("destroyed")
            end
            PreviewFrame.BackgroundColor3 = theme.MainBg
            PreviewFrame.BorderColor3 = theme.Border
            PrevTitle.TextColor3 = theme.TextDim
            Viewport.BackgroundColor3 = theme.ChildBg
            Viewport.BorderColor3 = theme.Border
        end)

        local PreviewObj = {
            Frame = PreviewFrame,
            Viewport = Viewport,
            Rig = Rig,
            Box = BoxOutline,
            BoxColor = BoxMain,
            NameTag = NameTag,
            HealthBar = HealthBarBg,
            HealthFill = HealthBarFill,
            Skeleton = SkeletonFolder,
        }

        function PreviewObj:SetVisible(visible)
            previewUserVisible = visible == true
            PreviewFrame.Visible = previewUserVisible and Main.Visible
        end

        function PreviewObj:SyncMenuVisibility()
            PreviewFrame.Visible = previewUserVisible and Main.Visible
        end

        function PreviewObj:SetTitle(title)
            PrevTitle.Text = tostring(title or "ESP Preview")
        end

        function PreviewObj:SetSize(sizeVec)
            if typeof(sizeVec) == "Vector2" then
                PreviewFrame.Size = UDim2.new(0, sizeVec.X, 0, sizeVec.Y)
                updateSkeletonAndBox()
            end
        end

        function PreviewObj:SetOffset(offsetVec)
            if typeof(offsetVec) == "Vector2" then
                PreviewOffset = offsetVec
                syncPreviewPosition()
            end
        end

        function PreviewObj:SetFov(fov)
            if type(fov) == "number" then
                currentFov = fov
                positionCamera()
                updateSkeletonAndBox()
            end
        end

        function PreviewObj:SetLighting(ambient, lightColor, lightDir)
            if ambient then Viewport.Ambient = ambient end
            if lightColor then Viewport.LightColor = lightColor end
            if lightDir then Viewport.LightDirection = lightDir end
        end

        function PreviewObj:SetCameraDistanceMultiplier(mult)
            if type(mult) == "number" and mult > 0 then
                CamDistMult = mult
                positionCamera()
                updateSkeletonAndBox()
            end
        end

        function PreviewObj:RebuildRig()
            setupRig()
            PreviewObj.Rig = Rig
        end

        function PreviewObj:SetBox(enabled, color)
            BoxOutline.Visible = enabled
            if color then
                BoxMain.BorderColor3 = color
            else
                BoxMain.BorderColor3 = Color3.fromRGB(255, 255, 255)
            end
            updateSkeletonAndBox()
        end

        function PreviewObj:SetName(enabled, text, color)
            NameTag.Visible = enabled
            if text then NameTag.Text = text end
            if color then NameTag.TextColor3 = color end
        end

        function PreviewObj:SetHealth(enabled, percent, color)
            HealthBarBg.Visible = enabled
            percent = math.clamp(percent or 1, 0, 1)
            HealthBarFill.Size = UDim2.new(1, 0, percent, 0)
            HealthBarFill.Position = UDim2.new(0, 0, 1 - percent, 0)
            if color then
                HealthBarFill.BackgroundColor3 = color
            end
        end

        function PreviewObj:SetSkeleton(enabled, color)
            skeletonVisible = enabled
            if color then skeletonColor = color end
            updateSkeletonAndBox()
        end

        function PreviewObj:SetChams(enabled, color, material)
            if not Rig then return end
            for _, part in ipairs(Rig:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    if enabled then
                        part.Color = color or Color3.fromRGB(150, 150, 155)
                        part.Material = material or Enum.Material.ForceField
                    else
                        local orig = originalVisuals[part]
                        if orig then
                            part.Color = orig.Color
                            part.Material = orig.Material
                            part.Transparency = orig.Transparency
                        else
                            part.Color = Color3.fromRGB(150, 150, 155)
                            part.Material = Enum.Material.SmoothPlastic
                        end
                    end
                end
            end
        end

        WindowObj.Preview = PreviewObj
        return PreviewObj
    end

    function WindowObj:Tab(tabName)
        local TabObj = {
            Name = tabName,
            Subtabs = {},
            CurrentSubtab = nil,
            Button = nil,
            Indicator = nil,
        }

        local TabBtn = Instance.new("TextButton")
        TabBtn.Name = tabName .. "_Tab"
        TabBtn.Size = UDim2.new(0, SidebarWidth - 6, 0, 32)
        TabBtn.BackgroundColor3 = Library.CurrentTheme.TabBg
        TabBtn.BackgroundTransparency = 1
        TabBtn.BorderSizePixel = 1
        TabBtn.BorderColor3 = Library.CurrentTheme.Border
        TabBtn.Text = ""
        TabBtn.AutoButtonColor = false
        TabBtn.Parent = TabList
        TabObj.Button = TabBtn

        local TabIndicator = Instance.new("Frame")
        TabIndicator.Name = "ActiveIndicator"
        TabIndicator.Size = UDim2.new(0, 3, 1, 0)
        TabIndicator.Position = UDim2.new(0, 0, 0, 0)
        TabIndicator.BackgroundColor3 = Library.CurrentTheme.Scheme
        TabIndicator.BorderSizePixel = 0
        TabIndicator.Visible = false
        TabIndicator.Parent = TabBtn
        TabObj.Indicator = TabIndicator

        local TabLabel = Instance.new("TextLabel")
        TabLabel.Name = "Label"
        TabLabel.Size = UDim2.new(1, -16, 1, 0)
        TabLabel.Position = UDim2.new(0, 10, 0, 0)
        TabLabel.BackgroundTransparency = 1
        TabLabel.Text = tabName
        TabLabel.Font = Library.Font
        TabLabel.TextSize = 14
        TabLabel.TextColor3 = Library.CurrentTheme.TextDim
        TabLabel.TextXAlignment = Enum.TextXAlignment.Left
        TabLabel.Parent = TabBtn

        registerThemeListener(function(theme)
            if not TabBtn or not TabBtn.Parent then
                error("destroyed")
            end
            TabBtn.BorderColor3 = theme.Border
            TabIndicator.BackgroundColor3 = theme.Scheme
            if WindowObj.CurrentTab == TabObj then
                TabBtn.BackgroundColor3 = theme.TabBg
                TabLabel.TextColor3 = theme.Text
            else
                TabBtn.BackgroundColor3 = theme.TabBg
                TabLabel.TextColor3 = theme.TextDim
            end
        end)

        TabBtn.MouseEnter:Connect(function()
            if WindowObj.CurrentTab ~= TabObj then
                tween(TabBtn, TweenInfo.new(0.15), { BackgroundTransparency = 0.5, BackgroundColor3 = Library.CurrentTheme.TabHover })
                tween(TabLabel, TweenInfo.new(0.15), { TextColor3 = Library.CurrentTheme.Text })
            end
        end)

        TabBtn.MouseLeave:Connect(function()
            if WindowObj.CurrentTab ~= TabObj then
                tween(TabBtn, TweenInfo.new(0.15), { BackgroundTransparency = 1 })
                tween(TabLabel, TweenInfo.new(0.15), { TextColor3 = Library.CurrentTheme.TextDim })
            end
        end)

        local SubtabsBar = Instance.new("Frame")
        SubtabsBar.Name = tabName .. "_SubtabsBar"
        SubtabsBar.Size = UDim2.new(1, 0, 0, SubtabsHeight)
        SubtabsBar.Position = UDim2.new(0, SubtabsOffset.X, 0, SubtabsOffset.Y)
        SubtabsBar.BackgroundColor3 = Library.CurrentTheme.ChildBg
        SubtabsBar.BorderSizePixel = 0
        SubtabsBar.ZIndex = 3
        SubtabsBar.Visible = false
        SubtabsBar.Parent = MainArea
        TabObj.SubtabsBar = SubtabsBar

        local SubtabsLine = Instance.new("Frame")
        SubtabsLine.Name = tabName .. "_BottomLine"
        SubtabsLine.Size = UDim2.new(1, 0, 0, 1)
        SubtabsLine.Position = UDim2.new(0, SubtabsOffset.X, 0, SubtabsOffset.Y + SubtabsHeight - 1)
        SubtabsLine.BackgroundColor3 = Library.CurrentTheme.Border
        SubtabsLine.BorderSizePixel = 0
        SubtabsLine.ZIndex = 4
        SubtabsLine.Visible = false
        SubtabsLine.Parent = MainArea
        TabObj.SubtabsLine = SubtabsLine

        registerThemeListener(function(theme)
            if not SubtabsBar or not SubtabsBar.Parent then
                error("destroyed")
            end
            SubtabsBar.BackgroundColor3 = theme.ChildBg
            SubtabsLine.BackgroundColor3 = theme.Border
        end)

        local SubtabsLayout = Instance.new("UIListLayout")
        SubtabsLayout.FillDirection = Enum.FillDirection.Horizontal
        SubtabsLayout.SortOrder = Enum.SortOrder.LayoutOrder
        SubtabsLayout.Parent = SubtabsBar

        local PageContainer = Instance.new("Frame")
        PageContainer.Name = tabName .. "_PageContainer"
        PageContainer.Size = UDim2.new(1, 0, 1, 0)
        PageContainer.Position = UDim2.new(0, 0, 0, 0)
        PageContainer.BackgroundTransparency = 1
        PageContainer.Visible = false
        PageContainer.Parent = MainArea
        TabObj.PageContainer = PageContainer

        function TabObj:SetName(newName)
            TabObj.Name = tostring(newName or "")
            TabLabel.Text = TabObj.Name
        end

        function TabObj:Activate()
            for _, otherTab in ipairs(WindowObj.Tabs) do
                otherTab.Button.BackgroundTransparency = 1
                otherTab.Button.BackgroundColor3 = Library.CurrentTheme.TabBg
                otherTab.Indicator.Visible = false
                otherTab.Button.Label:SetAttribute("FontWeight", "Regular")
                otherTab.Button.Label.Font = Library.Font
                otherTab.Button.Label.TextColor3 = Library.CurrentTheme.TextDim
                otherTab.SubtabsBar.Visible = false
                if otherTab.SubtabsLine then otherTab.SubtabsLine.Visible = false end
                otherTab.PageContainer.Visible = false
            end

            WindowObj.CurrentTab = TabObj
            TabBtn.BackgroundTransparency = 0
            TabBtn.BackgroundColor3 = Library.CurrentTheme.TabBg
            TabIndicator.Visible = true
            TabLabel:SetAttribute("FontWeight", "Bold")
            TabLabel.Font = Library.FontBold
            TabLabel.TextColor3 = Library.CurrentTheme.Text

            TabObj.PageContainer.Visible = true

            local subCount = #TabObj.Subtabs
            if subCount > 0 then
                SubtabsBar.Visible = true
                if TabObj.SubtabsLine then TabObj.SubtabsLine.Visible = true end
                local topOffset = SubtabsHeight + 6
                PageContainer.Size = UDim2.new(1, 0, 1, -topOffset)
                PageContainer.Position = UDim2.new(0, 0, 0, topOffset)

                for _, sub in ipairs(TabObj.Subtabs) do
                    sub.Button.Size = UDim2.new(1 / subCount, 0, 1, 0)
                    sub.Button.Visible = true
                end

                if TabObj.CurrentSubtab then
                    TabObj.CurrentSubtab:Activate()
                else
                    TabObj.Subtabs[1]:Activate()
                end
            else
                SubtabsBar.Visible = false
                if TabObj.SubtabsLine then TabObj.SubtabsLine.Visible = false end
                PageContainer.Size = UDim2.new(1, 0, 1, 0)
                PageContainer.Position = UDim2.new(0, 0, 0, 0)
            end
        end

        TabBtn.MouseButton1Click:Connect(function()
            TabObj:Activate()
        end)

        function TabObj:Subtab(subtabName)
            local SubtabObj = {
                Name = subtabName,
                Button = nil,
                Indicator = nil,
                PageFrame = nil,
                LeftColumn = nil,
                RightColumn = nil,
            }

            local SubBtn = Instance.new("TextButton")
            SubBtn.Name = subtabName .. "_Subtab"
            SubBtn.Size = UDim2.new(1, 0, 1, 0)
            SubBtn.BackgroundTransparency = 1
            SubBtn.BorderSizePixel = 0
            SubBtn.Text = ""
            SubBtn.AutoButtonColor = false
            SubBtn.Visible = false
            SubBtn.Parent = SubtabsBar
            SubtabObj.Button = SubBtn

            local SubGlow = Instance.new("Frame")
            SubGlow.Name = "GradientShine"
            SubGlow.Size = UDim2.new(1, 0, 1, -2)
            SubGlow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            SubGlow.BorderSizePixel = 0
            SubGlow.ZIndex = 1
            SubGlow.Parent = SubBtn

            local SubUIGrad = Instance.new("UIGradient")
            SubUIGrad.Rotation = 90
            SubUIGrad.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.96),
                NumberSequenceKeypoint.new(1, 1)
            })
            SubUIGrad.Parent = SubGlow

            local SubLabel = Instance.new("TextLabel")
            SubLabel.Name = "Label"
            SubLabel.Size = UDim2.new(1, 0, 1, -2)
            SubLabel.BackgroundTransparency = 1
            SubLabel.Text = subtabName
            SubLabel.Font = Library.Font
            SubLabel.TextSize = 13
            SubLabel.TextColor3 = Library.CurrentTheme.TextDim
            SubLabel.ZIndex = 2
            SubLabel.Parent = SubBtn

            local SubIndicator = Instance.new("Frame")
            SubIndicator.Name = "Underline"
            SubIndicator.Size = UDim2.new(1, 0, 0, 2)
            SubIndicator.Position = UDim2.new(0, 0, 1, -2)
            SubIndicator.BackgroundColor3 = Library.CurrentTheme.Scheme
            SubIndicator.BorderSizePixel = 0
            SubIndicator.Visible = false
            SubIndicator.ZIndex = 5
            SubIndicator.Parent = SubBtn
            SubtabObj.Indicator = SubIndicator

            local Page = Instance.new("Frame")
            Page.Name = subtabName .. "_Page"
            Page.Size = UDim2.new(1, 0, 1, 0)
            Page.BackgroundTransparency = 1
            Page.Visible = false
            Page.Parent = PageContainer
            SubtabObj.PageFrame = Page

            local Left = Instance.new("ScrollingFrame")
            Left.Name = "LeftColumn"
            Left.Size = UDim2.new(0.5, -5, 1, -5)
            Left.Position = UDim2.new(0, 0, 0, 5)
            Left.BackgroundTransparency = 1
            Left.BorderSizePixel = 0
            Left.ScrollBarThickness = 3
            Left.ScrollBarImageColor3 = Library.CurrentTheme.WidgetHover
            Left.CanvasSize = UDim2.new(0, 0, 0, 0)
            Left.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Left.Parent = Page
            SubtabObj.LeftColumn = Left

            local LeftLayout = Instance.new("UIListLayout")
            LeftLayout.SortOrder = Enum.SortOrder.LayoutOrder
            LeftLayout.Padding = UDim.new(0, 10)
            LeftLayout.Parent = Left

            local Right = Instance.new("ScrollingFrame")
            Right.Name = "RightColumn"
            Right.Size = UDim2.new(0.5, -5, 1, -5)
            Right.Position = UDim2.new(0.5, 5, 0, 5)
            Right.BackgroundTransparency = 1
            Right.BorderSizePixel = 0
            Right.ScrollBarThickness = 3
            Right.ScrollBarImageColor3 = Library.CurrentTheme.WidgetHover
            Right.CanvasSize = UDim2.new(0, 0, 0, 0)
            Right.AutomaticCanvasSize = Enum.AutomaticSize.Y
            Right.Parent = Page
            SubtabObj.RightColumn = Right

            local RightLayout = Instance.new("UIListLayout")
            RightLayout.SortOrder = Enum.SortOrder.LayoutOrder
            RightLayout.Padding = UDim.new(0, 10)
            RightLayout.Parent = Right

            registerThemeListener(function(theme)
                if not SubBtn or not SubBtn.Parent then
                    error("destroyed")
                end
                SubIndicator.BackgroundColor3 = theme.Scheme
                Left.ScrollBarImageColor3 = theme.WidgetHover
                Right.ScrollBarImageColor3 = theme.WidgetHover
                SubLabel.TextColor3 = (TabObj.CurrentSubtab == SubtabObj) and theme.Text or theme.TextDim
            end)

            function SubtabObj:SetName(newName)
                SubtabObj.Name = tostring(newName or "")
                SubLabel.Text = SubtabObj.Name
            end

            function SubtabObj:Activate()
                for _, s in ipairs(TabObj.Subtabs) do
                    s.Indicator.Visible = false
                    s.Button.Label:SetAttribute("FontWeight", "Regular")
                    s.Button.Label.Font = Library.Font
                    s.Button.Label.TextColor3 = Library.CurrentTheme.TextDim
                    s.PageFrame.Visible = false
                end
                TabObj.CurrentSubtab = SubtabObj
                SubtabObj.Indicator.Visible = true
                SubtabObj.Button.Label:SetAttribute("FontWeight", "Bold")
                SubtabObj.Button.Label.Font = Library.FontBold
                SubtabObj.Button.Label.TextColor3 = Library.CurrentTheme.Text
                SubtabObj.PageFrame.Visible = true
            end

            SubBtn.MouseButton1Click:Connect(function()
                SubtabObj:Activate()
            end)

            table.insert(TabObj.Subtabs, SubtabObj)

            local count = #TabObj.Subtabs
            for _, s in ipairs(TabObj.Subtabs) do
                s.Button.Size = UDim2.new(1 / count, 0, 1, 0)
                if WindowObj.CurrentTab == TabObj then
                    s.Button.Visible = true
                end
            end

            if WindowObj.CurrentTab == TabObj then
                SubtabsBar.Visible = true
                if TabObj.SubtabsLine then TabObj.SubtabsLine.Visible = true end
                local topOffset = SubtabsHeight + 6
                PageContainer.Size = UDim2.new(1, 0, 1, -topOffset)
                PageContainer.Position = UDim2.new(0, 0, 0, topOffset)
                if #TabObj.Subtabs == 1 or TabObj.CurrentSubtab == nil then
                    SubtabObj:Activate()
                end
            end

            SubBtn.MouseEnter:Connect(function()
                if TabObj.CurrentSubtab ~= SubtabObj then
                    tween(SubLabel, TweenInfo.new(0.15), { TextColor3 = Library.CurrentTheme.Text })
                end
            end)
            SubBtn.MouseLeave:Connect(function()
                if TabObj.CurrentSubtab ~= SubtabObj then
                    tween(SubLabel, TweenInfo.new(0.15), { TextColor3 = Library.CurrentTheme.TextDim })
                end
            end)

            function SubtabObj:Section(options)
                options = options or {}
                local title = options.Title or options.Name or "Section"
                local side = string.lower(options.Side or "left")
                local parentCol = side == "right" and Right or Left

                local SectionFrame = Instance.new("Frame")
                SectionFrame.Name = title .. "_Section"
                SectionFrame.Size = UDim2.new(1, -4, 0, 0)
                SectionFrame.AutomaticSize = Enum.AutomaticSize.Y
                SectionFrame.BackgroundColor3 = Library.CurrentTheme.ChildBg
                SectionFrame.BorderSizePixel = 1
                SectionFrame.BorderColor3 = Library.CurrentTheme.Border
                SectionFrame.Visible = options.Visible ~= false
                SectionFrame.Parent = parentCol

                local TitleHolder = Instance.new("Frame")
                TitleHolder.Name = "TitleHolder"
                TitleHolder.Size = UDim2.new(1, 0, 0, 24)
                TitleHolder.BackgroundTransparency = 1
                TitleHolder.Parent = SectionFrame

                local TitleLabel = Instance.new("TextLabel")
                TitleLabel.Name = "Title"
                TitleLabel.Size = UDim2.new(1, -22, 1, 0)
                TitleLabel.Position = UDim2.new(0, 11, 0, 4)
                TitleLabel.BackgroundTransparency = 1
                TitleLabel.Text = title
                TitleLabel.Font = Library.FontBold
                TitleLabel:SetAttribute("FontWeight", "Bold")
                TitleLabel.TextSize = 13
                TitleLabel.TextColor3 = Library.CurrentTheme.Text
                TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
                TitleLabel.Parent = TitleHolder

                local Content = Instance.new("Frame")
                Content.Name = "Elements"
                Content.Size = UDim2.new(1, 0, 0, 0)
                Content.Position = UDim2.new(0, 0, 0, 24)
                Content.AutomaticSize = Enum.AutomaticSize.Y
                Content.BackgroundTransparency = 1
                Content.Parent = SectionFrame

                local ContentPadding = Instance.new("UIPadding")
                ContentPadding.PaddingLeft = UDim.new(0, 11)
                ContentPadding.PaddingRight = UDim.new(0, 11)
                ContentPadding.PaddingTop = UDim.new(0, 4)
                ContentPadding.PaddingBottom = UDim.new(0, 11)
                ContentPadding.Parent = Content

                local ContentLayout = Instance.new("UIListLayout")
                ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
                ContentLayout.Padding = UDim.new(0, 6)
                ContentLayout.Parent = Content

                registerThemeListener(function(theme)
                    if not SectionFrame or not SectionFrame.Parent then
                        error("destroyed")
                    end
                    SectionFrame.BackgroundColor3 = theme.ChildBg
                    SectionFrame.BorderColor3 = theme.Border
                    TitleLabel.TextColor3 = theme.Text
                end)

                local SectionObj = {
                    Title = title,
                    Frame = SectionFrame,
                }

                local function registerWidget(name, wType, frame)
                    local entry = {
                        Name = name,
                        Type = wType,
                        Frame = frame,
                        Tab = TabObj,
                        Subtab = SubtabObj,
                        Section = SectionObj,
                        SectionTitle = SectionObj.Title,
                        Column = parentCol,
                    }
                    table.insert(allRegisteredWidgets, entry)
                    return entry
                end

                function SectionObj:SetTitle(newTitle)
                    SectionObj.Title = tostring(newTitle or "")
                    TitleLabel.Text = SectionObj.Title
                    for _, w in ipairs(allRegisteredWidgets) do
                        if w.Section == SectionObj then
                            w.SectionTitle = SectionObj.Title
                        end
                    end
                end

                function SectionObj:SetVisible(vis)
                    SectionFrame.Visible = vis == true
                end

                function SectionObj:Label(cfg)
                    cfg = type(cfg) == "string" and { Text = cfg } or (cfg or {})
                    local text = cfg.Text or cfg.Name or "Label"
                    local customColor = cfg.Color

                    local LabelFrame = Instance.new("Frame")
                    LabelFrame.Name = text .. "_Label"
                    LabelFrame.Size = UDim2.new(1, 0, 0, 16)
                    LabelFrame.BackgroundTransparency = 1
                    LabelFrame.Visible = cfg.Visible ~= false
                    LabelFrame.Parent = Content

                    local Lbl = Instance.new("TextLabel")
                    Lbl.Name = "Text"
                    Lbl.Size = UDim2.new(1, 0, 1, 0)
                    Lbl.BackgroundTransparency = 1
                    Lbl.Text = text
                    Lbl.Font = Library.Font
                    Lbl.TextSize = cfg.TextSize or 13
                    Lbl.TextColor3 = customColor or Library.CurrentTheme.TextDim
                    Lbl.TextXAlignment = cfg.Alignment or Enum.TextXAlignment.Left
                    Lbl.Parent = LabelFrame

                    local regEntry = registerWidget(text, "Label", LabelFrame)

                    registerThemeListener(function(theme)
                        if not LabelFrame or not LabelFrame.Parent then
                            error("destroyed")
                        end
                        if not customColor then
                            Lbl.TextColor3 = theme.TextDim
                        end
                    end)

                    return {
                        Set = function(_, t)
                            Lbl.Text = tostring(t or "")
                            regEntry.Name = Lbl.Text
                        end,
                        Get = function(_) return Lbl.Text end,
                        SetColor = function(_, col)
                            customColor = col
                            Lbl.TextColor3 = col or Library.CurrentTheme.TextDim
                        end,
                        SetVisible = function(_, vis)
                            LabelFrame.Visible = vis == true
                        end,
                    }
                end

                function SectionObj:Checkbox(cfg)
                    cfg = cfg or {}
                    local text = cfg.Name or "Checkbox"
                    local default = cfg.Default or false
                    local callback = cfg.Callback or function() end

                    local state = default

                    local CheckboxFrame = Instance.new("Frame")
                    CheckboxFrame.Name = text .. "_Toggle"
                    CheckboxFrame.Size = UDim2.new(1, 0, 0, 18)
                    CheckboxFrame.BackgroundTransparency = 1
                    CheckboxFrame.Visible = cfg.Visible ~= false
                    CheckboxFrame.Parent = Content
                    local regEntry = registerWidget(text, "Toggle", CheckboxFrame)

                    local Box = Instance.new("TextButton")
                    Box.Name = "Box"
                    Box.Size = UDim2.new(0, 10, 0, 10)
                    Box.Position = UDim2.new(0, 0, 0.5, -5)
                    Box.BackgroundColor3 = state and Library.CurrentTheme.Scheme or Library.CurrentTheme.WidgetBg
                    Box.BorderSizePixel = 1
                    Box.BorderColor3 = Library.CurrentTheme.Border
                    Box.Text = ""
                    Box.AutoButtonColor = false
                    Box.Parent = CheckboxFrame

                    local Label = Instance.new("TextButton")
                    Label.Name = "Label"
                    Label.Size = UDim2.new(1, -20, 1, 0)
                    Label.Position = UDim2.new(0, 18, 0, 0)
                    Label.BackgroundTransparency = 1
                    Label.Text = text
                    Label.Font = state and Library.FontBold or Library.Font
                    Label:SetAttribute("FontWeight", state and "Bold" or "Regular")
                    Label.TextSize = 13
                    Label.TextColor3 = state and Library.CurrentTheme.Text or Library.CurrentTheme.TextDim
                    Label.TextXAlignment = Enum.TextXAlignment.Left
                    Label.AutoButtonColor = false
                    Label.Parent = CheckboxFrame

                    local Extras = Instance.new("Frame")
                    Extras.Name = "Extras"
                    Extras.Size = UDim2.new(0, 0, 1, 0)
                    Extras.Position = UDim2.new(1, 0, 0, 0)
                    Extras.AnchorPoint = Vector2.new(1, 0)
                    Extras.BackgroundTransparency = 1
                    Extras.AutomaticSize = Enum.AutomaticSize.X
                    Extras.Parent = CheckboxFrame

                    local ExtrasLayout = Instance.new("UIListLayout")
                    ExtrasLayout.FillDirection = Enum.FillDirection.Horizontal
                    ExtrasLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                    ExtrasLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                    ExtrasLayout.Padding = UDim.new(0, 6)
                    ExtrasLayout.Parent = Extras

                    registerThemeListener(function(theme)
                        if not CheckboxFrame or not CheckboxFrame.Parent then
                            error("destroyed")
                        end
                        Box.BackgroundColor3 = state and theme.Scheme or theme.WidgetBg
                        Box.BorderColor3 = theme.Border
                        Label.TextColor3 = state and theme.Text or theme.TextDim
                    end)

                    local function update(val)
                        state = val == true
                        tween(Box, TweenInfo.new(0.12), {
                            BackgroundColor3 = state and Library.CurrentTheme.Scheme or Library.CurrentTheme.WidgetBg
                        })
                        tween(Label, TweenInfo.new(0.12), {
                            TextColor3 = state and Library.CurrentTheme.Text or Library.CurrentTheme.TextDim
                        })
                        Label:SetAttribute("FontWeight", state and "Bold" or "Regular")
                        Label.Font = state and Library.FontBold or Library.Font
                        callback(state)
                    end

                    local function toggle()
                        update(not state)
                    end

                    Box.MouseButton1Click:Connect(toggle)
                    Label.MouseButton1Click:Connect(toggle)

                    local CheckboxAPI = {
                        Set = function(_, v) update(v) end,
                        Get = function(_) return state end,
                        SetText = function(_, t)
                            Label.Text = tostring(t or "")
                            regEntry.Name = Label.Text
                        end,
                        SetCallback = function(_, fn)
                            if type(fn) == "function" then callback = fn end
                        end,
                        SetVisible = function(_, vis)
                            CheckboxFrame.Visible = vis == true
                        end,
                    }

                    function CheckboxAPI:Keybind(keyCfg)
                        keyCfg = keyCfg or {}
                        local currentKey = keyCfg.Default or Enum.KeyCode.Unknown
                        local onKeyChanged = keyCfg.Callback or function() end
                        local listening = false

                        local KeyBtn = Instance.new("TextButton")
                        KeyBtn.Name = "Keybind"
                        KeyBtn.Size = UDim2.new(0, 24, 0, 14)
                        KeyBtn.AutomaticSize = Enum.AutomaticSize.X
                        KeyBtn.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                        KeyBtn.BorderSizePixel = 1
                        KeyBtn.BorderColor3 = Library.CurrentTheme.Border
                        KeyBtn.Text = " " .. formatKey(currentKey) .. " "
                        KeyBtn.Font = Library.Font
                        KeyBtn.TextSize = 11
                        KeyBtn.TextColor3 = Library.CurrentTheme.TextDim
                        KeyBtn.AutoButtonColor = false
                        KeyBtn.Parent = Extras

                        local KeyPadding = Instance.new("UIPadding")
                        KeyPadding.PaddingLeft = UDim.new(0, 4)
                        KeyPadding.PaddingRight = UDim.new(0, 4)
                        KeyPadding.Parent = KeyBtn

                        KeyBtn.MouseButton1Click:Connect(function()
                            if listening then return end
                            listening = true
                            KeyBtn.Text = " ... "
                            KeyBtn.TextColor3 = Library.CurrentTheme.Scheme

                            local conn
                            conn = UserInputService.InputBegan:Connect(function(input)
                                if input.UserInputType == Enum.UserInputType.Keyboard or
                                   input.UserInputType == Enum.UserInputType.MouseButton1 or
                                   input.UserInputType == Enum.UserInputType.MouseButton2 or
                                   input.UserInputType == Enum.UserInputType.MouseButton3 then

                                    conn:Disconnect()
                                    listening = false

                                    if input.KeyCode == Enum.KeyCode.Escape then
                                        currentKey = nil
                                        KeyBtn.Text = " NONE "
                                    else
                                        currentKey = input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType
                                        KeyBtn.Text = " " .. formatKey(currentKey) .. " "
                                    end

                                    KeyBtn.TextColor3 = Library.CurrentTheme.TextDim
                                    onKeyChanged(currentKey)
                                end
                            end)
                        end)

                        local currentMode = keyCfg.Mode or "Toggle"
                        local onModeChanged = keyCfg.ModeCallback or function() end
                        local modes = keyCfg.Modes or { "Toggle", "Hold", "Always On" }

                        local ModePopup = Instance.new("Frame")
                        ModePopup.Name = "KeybindModePopup"
                        ModePopup.Size = UDim2.new(0, 92, 0, #modes * 22 + 6)
                        ModePopup.BackgroundColor3 = Library.CurrentTheme.ChildBg
                        ModePopup.BorderSizePixel = 1
                        ModePopup.BorderColor3 = Library.CurrentTheme.Border
                        ModePopup.ZIndex = 120
                        ModePopup.Visible = false
                        ModePopup.Parent = Popups

                        local ModeLayout = Instance.new("UIListLayout")
                        ModeLayout.SortOrder = Enum.SortOrder.LayoutOrder
                        ModeLayout.Padding = UDim.new(0, 2)
                        ModeLayout.Parent = ModePopup

                        local ModePadding = Instance.new("UIPadding")
                        ModePadding.PaddingLeft = UDim.new(0, 4)
                        ModePadding.PaddingRight = UDim.new(0, 4)
                        ModePadding.PaddingTop = UDim.new(0, 4)
                        ModePadding.PaddingBottom = UDim.new(0, 4)
                        ModePadding.Parent = ModePopup

                        local modeButtons = {}

                        local function updateMode(newMode)
                            currentMode = newMode
                            for m, b in pairs(modeButtons) do
                                if m == currentMode then
                                    b.TextColor3 = Library.CurrentTheme.Scheme
                                    b:SetAttribute("FontWeight", "Bold")
                                    b.Font = Library.FontBold
                                else
                                    b.TextColor3 = Library.CurrentTheme.TextDim
                                    b:SetAttribute("FontWeight", "Regular")
                                    b.Font = Library.Font
                                end
                            end
                            onModeChanged(currentMode)
                        end

                        local function rebuildModes(modeList)
                            modes = modeList
                            table.clear(modeButtons)
                            for _, child in ipairs(ModePopup:GetChildren()) do
                                if child:IsA("TextButton") then
                                    child:Destroy()
                                end
                            end
                            ModePopup.Size = UDim2.new(0, 92, 0, #modes * 22 + 6)
                            for _, m in ipairs(modes) do
                                local mBtn = Instance.new("TextButton")
                                mBtn.Name = m .. "_Mode"
                                mBtn.Size = UDim2.new(1, 0, 0, 20)
                                mBtn.BackgroundTransparency = 1
                                mBtn.Text = m
                                mBtn:SetAttribute("FontWeight", (m == currentMode) and "Bold" or "Regular")
                                mBtn.Font = (m == currentMode) and Library.FontBold or Library.Font
                                mBtn.TextSize = 11
                                mBtn.TextColor3 = (m == currentMode) and Library.CurrentTheme.Scheme or Library.CurrentTheme.TextDim
                                mBtn.TextXAlignment = Enum.TextXAlignment.Left
                                mBtn.ZIndex = 121
                                mBtn.Parent = ModePopup
                                modeButtons[m] = mBtn

                                mBtn.MouseButton1Click:Connect(function()
                                    updateMode(m)
                                    ModePopup.Visible = false
                                end)
                            end
                        end

                        rebuildModes(modes)

                        registerThemeListener(function(theme)
                            if not KeyBtn or not KeyBtn.Parent then
                                error("destroyed")
                            end
                            KeyBtn.BackgroundColor3 = theme.WidgetBg
                            KeyBtn.BorderColor3 = theme.Border
                            KeyBtn.TextColor3 = listening and theme.Scheme or theme.TextDim
                            ModePopup.BackgroundColor3 = theme.ChildBg
                            ModePopup.BorderColor3 = theme.Border
                            for m, b in pairs(modeButtons) do
                                b.TextColor3 = (m == currentMode) and theme.Scheme or theme.TextDim
                            end
                        end)

                        KeyBtn.MouseButton2Click:Connect(function()
                            if ModePopup.Visible then
                                ModePopup.Visible = false
                            else
                                for _, p in ipairs(Popups:GetChildren()) do
                                    p.Visible = false
                                end
                                ModePopup.Position = UDim2.new(0, KeyBtn.AbsolutePosition.X, 0, KeyBtn.AbsolutePosition.Y + KeyBtn.AbsoluteSize.Y + 4)
                                ModePopup.Visible = true
                            end
                        end)

                        local holding = false
                        UserInputService.InputBegan:Connect(function(input, gpe)
                            if ModePopup.Visible and input.UserInputType == Enum.UserInputType.MouseButton1 then
                                if not isMouseOver(ModePopup) and not isMouseOver(KeyBtn) then
                                    ModePopup.Visible = false
                                end
                            end
                            if gpe then return end
                            local matches = (currentKey and (input.KeyCode == currentKey or input.UserInputType == currentKey))
                            if matches then
                                if currentMode == "Toggle" then
                                    toggle()
                                elseif currentMode == "Hold" then
                                    holding = true
                                    update(true)
                                end
                            end
                        end)

                        UserInputService.InputEnded:Connect(function(input)
                            local matches = (currentKey and (input.KeyCode == currentKey or input.UserInputType == currentKey))
                            if matches and currentMode == "Hold" and holding then
                                holding = false
                                update(false)
                            end
                        end)

                        if currentMode == "Always On" then
                            update(true)
                        end

                        return {
                            SetKey = function(_, k)
                                currentKey = k
                                KeyBtn.Text = " " .. formatKey(currentKey) .. " "
                                onKeyChanged(currentKey, currentMode)
                            end,
                            SetMode = function(_, m)
                                updateMode(m)
                            end,
                            SetModes = function(_, modeList)
                                if type(modeList) == "table" and #modeList > 0 then
                                    rebuildModes(modeList)
                                end
                            end,
                            SetCallback = function(_, fn)
                                if type(fn) == "function" then onKeyChanged = fn end
                            end,
                            SetModeCallback = function(_, fn)
                                if type(fn) == "function" then onModeChanged = fn end
                            end,
                            GetKey = function(_) return currentKey end,
                            GetMode = function(_) return currentMode end,
                        }
                    end

                    function CheckboxAPI:Colorpicker(cpCfg)
                        cpCfg = cpCfg or {}
                        local curCol = cpCfg.Default or Color3.fromRGB(173, 104, 219)
                        local onColChanged = cpCfg.Callback or function() end

                        local CPBtn = Instance.new("TextButton")
                        CPBtn.Name = "ColorButton"
                        CPBtn.Size = UDim2.new(0, 20, 0, 10)
                        CPBtn.BackgroundColor3 = curCol
                        CPBtn.BorderSizePixel = 1
                        CPBtn.BorderColor3 = Library.CurrentTheme.Border
                        CPBtn.Text = ""
                        CPBtn.AutoButtonColor = false
                        CPBtn.Parent = Extras

                        local open = false
                        local CPPopup = Instance.new("Frame")
                        CPPopup.Name = "CPPopup"
                        CPPopup.Size = UDim2.new(0, 215, 0, 175)
                        CPPopup.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                        CPPopup.BorderSizePixel = 1
                        CPPopup.BorderColor3 = Library.CurrentTheme.Border
                        CPPopup.Visible = false
                        CPPopup.ZIndex = 110
                        CPPopup.Parent = Popups

                        local CPInnerPad = Instance.new("UIPadding")
                        CPInnerPad.PaddingLeft = UDim.new(0, 8)
                        CPInnerPad.PaddingRight = UDim.new(0, 8)
                        CPInnerPad.PaddingTop = UDim.new(0, 8)
                        CPInnerPad.PaddingBottom = UDim.new(0, 8)
                        CPInnerPad.Parent = CPPopup

                        local SVMap = Instance.new("ImageButton")
                        SVMap.Name = "SVMap"
                        SVMap.Size = UDim2.new(0, 193, 0, 110)
                        SVMap.Image = "rbxassetid://4155801252"
                        SVMap.BackgroundColor3 = curCol
                        SVMap.BorderSizePixel = 1
                        SVMap.BorderColor3 = Library.CurrentTheme.Border
                        SVMap.AutoButtonColor = false
                        SVMap.ZIndex = 111
                        SVMap.Parent = CPPopup

                        local PickerCircle = Instance.new("Frame")
                        PickerCircle.Name = "Circle"
                        PickerCircle.Size = UDim2.new(0, 6, 0, 6)
                        PickerCircle.AnchorPoint = Vector2.new(0.5, 0.5)
                        PickerCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        PickerCircle.BorderSizePixel = 1
                        PickerCircle.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        PickerCircle.ZIndex = 112
                        PickerCircle.Parent = SVMap

                        local HueBar = Instance.new("ImageButton")
                        HueBar.Name = "HueBar"
                        HueBar.Size = UDim2.new(0, 193, 0, 10)
                        HueBar.Position = UDim2.new(0, 0, 0, 116)
                        HueBar.Image = "rbxassetid://3641079629"
                        HueBar.BorderSizePixel = 1
                        HueBar.BorderColor3 = Library.CurrentTheme.Border
                        HueBar.AutoButtonColor = false
                        HueBar.ZIndex = 111
                        HueBar.Parent = CPPopup

                        local HuePicker = Instance.new("Frame")
                        HuePicker.Name = "HuePicker"
                        HuePicker.Size = UDim2.new(0, 3, 1, 2)
                        HuePicker.Position = UDim2.new(0, 0, 0, -1)
                        HuePicker.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        HuePicker.BorderSizePixel = 1
                        HuePicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        HuePicker.ZIndex = 112
                        HuePicker.Parent = HueBar

                        local HexLabel = Instance.new("TextLabel")
                        HexLabel.Name = "HexLabel"
                        HexLabel.Size = UDim2.new(1, 0, 0, 20)
                        HexLabel.Position = UDim2.new(0, 0, 0, 132)
                        HexLabel.BackgroundTransparency = 1
                        HexLabel.Font = Enum.Font.Code
                        HexLabel.TextSize = 12
                        HexLabel.TextColor3 = Library.CurrentTheme.TextDim
                        HexLabel.Text = "#" .. curCol:ToHex():upper()
                        HexLabel.ZIndex = 111
                        HexLabel.Parent = CPPopup

                        registerThemeListener(function(theme)
                            if not CPBtn or not CPBtn.Parent then
                                error("destroyed")
                            end
                            CPBtn.BorderColor3 = theme.Border
                            CPPopup.BackgroundColor3 = theme.WidgetBg
                            CPPopup.BorderColor3 = theme.Border
                            SVMap.BorderColor3 = theme.Border
                            HueBar.BorderColor3 = theme.Border
                            HexLabel.TextColor3 = theme.TextDim
                        end)

                        local curH, curS, curV = curCol:ToHSV()

                        local function updateColor()
                            curCol = Color3.fromHSV(curH, curS, curV)
                            CPBtn.BackgroundColor3 = curCol
                            SVMap.BackgroundColor3 = Color3.fromHSV(curH, 1, 1)
                            HexLabel.Text = "#" .. curCol:ToHex():upper()
                            onColChanged(curCol)
                        end

                        local svDown = false
                        SVMap.InputBegan:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                                svDown = true
                                local relX = math.clamp((input.Position.X - SVMap.AbsolutePosition.X) / SVMap.AbsoluteSize.X, 0, 1)
                                local relY = math.clamp((input.Position.Y - SVMap.AbsolutePosition.Y) / SVMap.AbsoluteSize.Y, 0, 1)
                                curS = relX
                                curV = 1 - relY
                                PickerCircle.Position = UDim2.new(curS, 0, 1 - curV, 0)
                                updateColor()
                            end
                        end)

                        local hueDown = false
                        HueBar.InputBegan:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                                hueDown = true
                                local relX = math.clamp((input.Position.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 1)
                                curH = relX
                                HuePicker.Position = UDim2.new(curH, -1, 0, -1)
                                updateColor()
                            end
                        end)

                        UserInputService.InputChanged:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseMovement then
                                if svDown then
                                    local relX = math.clamp((input.Position.X - SVMap.AbsolutePosition.X) / SVMap.AbsoluteSize.X, 0, 1)
                                    local relY = math.clamp((input.Position.Y - SVMap.AbsolutePosition.Y) / SVMap.AbsoluteSize.Y, 0, 1)
                                    curS = relX
                                    curV = 1 - relY
                                    PickerCircle.Position = UDim2.new(curS, 0, 1 - curV, 0)
                                    updateColor()
                                elseif hueDown then
                                    local relX = math.clamp((input.Position.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 1)
                                    curH = relX
                                    HuePicker.Position = UDim2.new(curH, -1, 0, -1)
                                    updateColor()
                                end
                            end
                        end)

                        UserInputService.InputEnded:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                                svDown = false
                                hueDown = false
                            end
                        end)

                        UserInputService.InputBegan:Connect(function(input)
                            if open and input.UserInputType == Enum.UserInputType.MouseButton1 then
                                if not isMouseOver(CPPopup) and not isMouseOver(CPBtn) then
                                    open = false
                                    CPPopup.Visible = false
                                end
                            end
                        end)

                        CPBtn.MouseButton1Click:Connect(function()
                            open = not open
                            if open then
                                for _, p in ipairs(Popups:GetChildren()) do
                                    if p ~= CPPopup then p.Visible = false end
                                end
                                local btnPos = CPBtn.AbsolutePosition
                                CPPopup.Position = UDim2.new(0, btnPos.X - 195, 0, btnPos.Y + 16)
                                CPPopup.Visible = true
                            else
                                CPPopup.Visible = false
                            end
                        end)

                        return {
                            Set = function(_, col)
                                curCol = col
                                curH, curS, curV = col:ToHSV()
                                PickerCircle.Position = UDim2.new(curS, 0, 1 - curV, 0)
                                HuePicker.Position = UDim2.new(curH, -1, 0, -1)
                                updateColor()
                            end,
                            Get = function(_)
                                return curCol
                            end,
                            SetCallback = function(_, fn)
                                if type(fn) == "function" then onColChanged = fn end
                            end,
                        }
                    end

                    return CheckboxAPI
                end

                function SectionObj:Slider(cfg)
                    cfg = cfg or {}
                    local text = cfg.Name or "Slider"
                    local min = cfg.Min or 0
                    local max = cfg.Max or 100
                    local default = cfg.Default or min
                    local suffix = cfg.Suffix or ""
                    local isFloat = cfg.Float or false
                    local callback = cfg.Callback or function() end

                    local value = math.clamp(default, min, max)

                    local SliderFrame = Instance.new("Frame")
                    SliderFrame.Name = text .. "_Slider"
                    SliderFrame.Size = UDim2.new(1, 0, 0, 24)
                    SliderFrame.BackgroundTransparency = 1
                    SliderFrame.Visible = cfg.Visible ~= false
                    SliderFrame.Parent = Content
                    local regEntry = registerWidget(text, "Slider", SliderFrame)

                    local Label = Instance.new("TextLabel")
                    Label.Name = "Label"
                    Label.Size = UDim2.new(0.7, 0, 0, 14)
                    Label.BackgroundTransparency = 1
                    Label.Text = text
                    Label.Font = Library.Font
                    Label.TextSize = 13
                    Label.TextColor3 = Library.CurrentTheme.Text
                    Label.TextXAlignment = Enum.TextXAlignment.Left
                    Label.Parent = SliderFrame

                    local ValueLabel = Instance.new("TextLabel")
                    ValueLabel.Name = "Value"
                    ValueLabel.Size = UDim2.new(0.3, 0, 0, 14)
                    ValueLabel.Position = UDim2.new(0.7, 0, 0, 0)
                    ValueLabel.BackgroundTransparency = 1
                    ValueLabel.Font = Library.Font
                    ValueLabel.TextSize = 13
                    ValueLabel.TextColor3 = Library.CurrentTheme.TextDim
                    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
                    ValueLabel.Parent = SliderFrame

                    local Track = Instance.new("TextButton")
                    Track.Name = "Track"
                    Track.Size = UDim2.new(1, 0, 0, 6)
                    Track.Position = UDim2.new(0, 0, 0, 16)
                    Track.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                    Track.BorderSizePixel = 1
                    Track.BorderColor3 = Library.CurrentTheme.Border
                    Track.Text = ""
                    Track.AutoButtonColor = false
                    Track.Parent = SliderFrame

                    local Fill = Instance.new("Frame")
                    Fill.Name = "Fill"
                    Fill.Size = UDim2.new(max ~= min and ((value - min) / (max - min)) or 0, 0, 1, 0)
                    Fill.BackgroundColor3 = Library.CurrentTheme.Scheme
                    Fill.BorderSizePixel = 0
                    Fill.Parent = Track

                    registerThemeListener(function(theme)
                        if not SliderFrame or not SliderFrame.Parent then
                            error("destroyed")
                        end
                        Label.TextColor3 = theme.Text
                        ValueLabel.TextColor3 = theme.TextDim
                        Track.BackgroundColor3 = theme.WidgetBg
                        Track.BorderColor3 = theme.Border
                        Fill.BackgroundColor3 = theme.Scheme
                    end)

                    local function formatValue(v)
                        if isFloat then
                            return string.format("%.1f", v) .. suffix
                        else
                            return tostring(math.floor(v)) .. suffix
                        end
                    end

                    local function update(v, userTriggered)
                        value = math.clamp(v, min, max)
                        if not isFloat then
                            value = math.floor(value)
                        end
                        local ratio = max ~= min and ((value - min) / (max - min)) or 0
                        Fill.Size = UDim2.new(ratio, 0, 1, 0)
                        ValueLabel.Text = formatValue(value)
                        if userTriggered then
                            callback(value)
                        end
                    end

                    ValueLabel.Text = formatValue(value)

                    local dragging = false
                    Track.InputBegan:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 then
                            dragging = true
                            local percent = math.clamp((input.Position.X - Track.AbsolutePosition.X) / math.max(1, Track.AbsoluteSize.X), 0, 1)
                            update(min + (max - min) * percent, true)
                        end
                    end)

                    UserInputService.InputChanged:Connect(function(input)
                        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                            local percent = math.clamp((input.Position.X - Track.AbsolutePosition.X) / math.max(1, Track.AbsoluteSize.X), 0, 1)
                            update(min + (max - min) * percent, true)
                        end
                    end)

                    UserInputService.InputEnded:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 then
                            dragging = false
                        end
                    end)

                    return {
                        Set = function(_, v) update(v, true) end,
                        Get = function(_) return value end,
                        SetText = function(_, t)
                            Label.Text = tostring(t or "")
                            regEntry.Name = Label.Text
                        end,
                        SetRange = function(_, newMin, newMax)
                            min = newMin or min
                            max = newMax or max
                            update(value, false)
                        end,
                        SetSuffix = function(_, newSuffix)
                            suffix = tostring(newSuffix or "")
                            ValueLabel.Text = formatValue(value)
                        end,
                        SetCallback = function(_, fn)
                            if type(fn) == "function" then callback = fn end
                        end,
                        SetVisible = function(_, vis)
                            SliderFrame.Visible = vis == true
                        end,
                    }
                end

                function SectionObj:SliderInt(cfg)
                    cfg = cfg or {}
                    cfg.Float = false
                    return self:Slider(cfg)
                end

                function SectionObj:SliderFloat(cfg)
                    cfg = cfg or {}
                    cfg.Float = true
                    return self:Slider(cfg)
                end

                function SectionObj:Dropdown(cfg)
                    cfg = cfg or {}
                    local text = cfg.Name or "Dropdown"
                    local items = cfg.Items or {}
                    local default = cfg.Default or items[1] or ""
                    local callback = cfg.Callback or function() end

                    local selected = default
                    local open = false

                    local DropdownFrame = Instance.new("Frame")
                    DropdownFrame.Name = text .. "_Dropdown"
                    DropdownFrame.Size = UDim2.new(1, 0, 0, 36)
                    DropdownFrame.BackgroundTransparency = 1
                    DropdownFrame.Visible = cfg.Visible ~= false
                    DropdownFrame.Parent = Content
                    local regEntry = registerWidget(text, "Dropdown", DropdownFrame)

                    local Label = Instance.new("TextLabel")
                    Label.Name = "Label"
                    Label.Size = UDim2.new(1, 0, 0, 14)
                    Label.BackgroundTransparency = 1
                    Label.Text = text
                    Label.Font = Library.Font
                    Label.TextSize = 13
                    Label.TextColor3 = Library.CurrentTheme.Text
                    Label.TextXAlignment = Enum.TextXAlignment.Left
                    Label.Parent = DropdownFrame

                    local DropBox = Instance.new("TextButton")
                    DropBox.Name = "Box"
                    DropBox.Size = UDim2.new(1, 0, 0, 19)
                    DropBox.Position = UDim2.new(0, 0, 0, 16)
                    DropBox.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                    DropBox.BorderSizePixel = 1
                    DropBox.BorderColor3 = Library.CurrentTheme.Border
                    DropBox.Text = ""
                    DropBox.AutoButtonColor = false
                    DropBox.Parent = DropdownFrame

                    local DropShine = Instance.new("Frame")
                    DropShine.Name = "Shine"
                    DropShine.Size = UDim2.new(1, 0, 1, 0)
                    DropShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    DropShine.BorderSizePixel = 0
                    DropShine.Parent = DropBox

                    local DropGrad = Instance.new("UIGradient")
                    DropGrad.Rotation = 90
                    DropGrad.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.97),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                    DropGrad.Parent = DropShine

                    local SelectedLabel = Instance.new("TextLabel")
                    SelectedLabel.Name = "Selected"
                    SelectedLabel.Size = UDim2.new(1, -24, 1, 0)
                    SelectedLabel.Position = UDim2.new(0, 7, 0, 0)
                    SelectedLabel.BackgroundTransparency = 1
                    SelectedLabel.Text = tostring(selected)
                    SelectedLabel.Font = Library.Font
                    SelectedLabel.TextSize = 13
                    SelectedLabel.TextColor3 = Library.CurrentTheme.Text
                    SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left
                    SelectedLabel.ZIndex = 2
                    SelectedLabel.Parent = DropBox

                    local Arrow = Instance.new("TextLabel")
                    Arrow.Name = "Arrow"
                    Arrow.Size = UDim2.new(0, 16, 1, 0)
                    Arrow.Position = UDim2.new(1, -18, 0, 0)
                    Arrow.BackgroundTransparency = 1
                    Arrow.Text = "▼"
                    Arrow.Font = Library.FontBold
                    Arrow:SetAttribute("FontWeight", "Bold")
                    Arrow.TextSize = 9
                    Arrow.TextColor3 = Library.CurrentTheme.TextDim
                    Arrow.ZIndex = 2
                    Arrow.Parent = DropBox

                    local DropList = Instance.new("ScrollingFrame")
                    DropList.Name = text .. "_Popup"
                    DropList.Size = UDim2.new(0, 100, 0, 0)
                    DropList.BackgroundColor3 = Library.CurrentTheme.TabBg
                    DropList.BorderSizePixel = 1
                    DropList.BorderColor3 = Library.CurrentTheme.Border
                    DropList.ScrollBarThickness = 2
                    DropList.ScrollBarImageColor3 = Library.CurrentTheme.Scheme
                    DropList.Visible = false
                    DropList.ZIndex = 120
                    DropList.Parent = Popups

                    local DropListLayout = Instance.new("UIListLayout")
                    DropListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                    DropListLayout.Parent = DropList

                    local function rebuild()
                        for _, child in ipairs(DropList:GetChildren()) do
                            if child:IsA("TextButton") then
                                child:Destroy()
                            end
                        end

                        for _, item in ipairs(items) do
                            local ItemBtn = Instance.new("TextButton")
                            ItemBtn.Name = tostring(item)
                            ItemBtn.Size = UDim2.new(1, 0, 0, 20)
                            ItemBtn.BackgroundColor3 = Library.CurrentTheme.WidgetHover
                            ItemBtn.BackgroundTransparency = (item == selected) and 0 or 1
                            ItemBtn.BorderSizePixel = 0
                            ItemBtn.Text = "   " .. tostring(item)
                            ItemBtn:SetAttribute("FontWeight", (item == selected) and "Bold" or "Regular")
                            ItemBtn.Font = (item == selected) and Library.FontBold or Library.Font
                            ItemBtn.TextSize = 13
                            ItemBtn.TextColor3 = (item == selected) and Library.CurrentTheme.Scheme or Library.CurrentTheme.TextDim
                            ItemBtn.TextXAlignment = Enum.TextXAlignment.Left
                            ItemBtn.ZIndex = 121
                            ItemBtn.Parent = DropList

                            ItemBtn.MouseButton1Click:Connect(function()
                                selected = item
                                SelectedLabel.Text = tostring(item)
                                open = false
                                DropList.Visible = false
                                Arrow.Text = "▼"
                                callback(selected)
                            end)

                            ItemBtn.MouseEnter:Connect(function()
                                if item ~= selected then
                                    ItemBtn.TextColor3 = Library.CurrentTheme.Text
                                    ItemBtn.BackgroundTransparency = 0.5
                                end
                            end)
                            ItemBtn.MouseLeave:Connect(function()
                                if item ~= selected then
                                    ItemBtn.TextColor3 = Library.CurrentTheme.TextDim
                                    ItemBtn.BackgroundTransparency = 1
                                end
                            end)
                        end

                        local totalH = math.min(#items * 20, 140)
                        DropList.CanvasSize = UDim2.new(0, 0, 0, #items * 20)
                        DropList.Size = UDim2.new(0, DropBox.AbsoluteSize.X, 0, totalH)
                    end

                    rebuild()

                    registerThemeListener(function(theme)
                        if not DropdownFrame or not DropdownFrame.Parent then
                            error("destroyed")
                        end
                        Label.TextColor3 = theme.Text
                        DropBox.BackgroundColor3 = theme.WidgetBg
                        DropBox.BorderColor3 = theme.Border
                        SelectedLabel.TextColor3 = theme.Text
                        Arrow.TextColor3 = theme.TextDim
                        DropList.BackgroundColor3 = theme.TabBg
                        DropList.BorderColor3 = theme.Border
                        DropList.ScrollBarImageColor3 = theme.Scheme
                        rebuild()
                    end)

                    DropBox.MouseButton1Click:Connect(function()
                        open = not open
                        if open then
                            for _, p in ipairs(Popups:GetChildren()) do
                                if p ~= DropList then p.Visible = false end
                            end
                            rebuild()
                            local absPos = DropBox.AbsolutePosition
                            DropList.Position = UDim2.new(0, absPos.X, 0, absPos.Y + DropBox.AbsoluteSize.Y + 2)
                            DropList.Size = UDim2.new(0, DropBox.AbsoluteSize.X, 0, math.min(#items * 20, 140))
                            DropList.Visible = true
                            Arrow.Text = "▲"
                        else
                            DropList.Visible = false
                            Arrow.Text = "▼"
                        end
                    end)

                    UserInputService.InputBegan:Connect(function(input)
                        if open and input.UserInputType == Enum.UserInputType.MouseButton1 then
                            if not isMouseOver(DropList) and not isMouseOver(DropBox) then
                                open = false
                                DropList.Visible = false
                                Arrow.Text = "▼"
                            end
                        end
                    end)

                    return {
                        Set = function(_, itm)
                            selected = itm
                            SelectedLabel.Text = tostring(itm)
                            callback(selected)
                        end,
                        Get = function(_) return selected end,
                        Refresh = function(_, newItems)
                            items = newItems or {}
                            rebuild()
                        end,
                        SetText = function(_, t)
                            Label.Text = tostring(t or "")
                            regEntry.Name = Label.Text
                        end,
                        SetCallback = function(_, fn)
                            if type(fn) == "function" then callback = fn end
                        end,
                        SetVisible = function(_, vis)
                            DropdownFrame.Visible = vis == true
                        end,
                    }
                end

                function SectionObj:Button(cfg)
                    cfg = cfg or {}
                    local text = cfg.Name or "Button"
                    local callback = cfg.Callback or function() end

                    local Btn = Instance.new("TextButton")
                    Btn.Name = text .. "_Button"
                    Btn.Size = UDim2.new(1, 0, 0, 22)
                    Btn.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                    Btn.BorderSizePixel = 1
                    Btn.BorderColor3 = Library.CurrentTheme.Border
                    Btn.Text = text
                    Btn.Font = Library.Font
                    Btn.TextSize = 13
                    Btn.TextColor3 = Library.CurrentTheme.Text
                    Btn.AutoButtonColor = false
                    Btn.Visible = cfg.Visible ~= false
                    Btn.Parent = Content

                    local regEntry = registerWidget(text, "Button", Btn)

                    registerThemeListener(function(theme)
                        if not Btn or not Btn.Parent then
                            error("destroyed")
                        end
                        Btn.BackgroundColor3 = theme.WidgetBg
                        Btn.BorderColor3 = theme.Border
                        Btn.TextColor3 = theme.Text
                    end)

                    Btn.MouseEnter:Connect(function()
                        tween(Btn, TweenInfo.new(0.12), { BackgroundColor3 = Library.CurrentTheme.WidgetHover })
                    end)
                    Btn.MouseLeave:Connect(function()
                        tween(Btn, TweenInfo.new(0.12), { BackgroundColor3 = Library.CurrentTheme.WidgetBg })
                    end)
                    Btn.MouseButton1Click:Connect(function()
                        callback()
                    end)

                    return {
                        Instance = Btn,
                        SetText = function(_, t)
                            Btn.Text = tostring(t or "")
                            regEntry.Name = Btn.Text
                        end,
                        SetCallback = function(_, fn)
                            if type(fn) == "function" then callback = fn end
                        end,
                        SetVisible = function(_, vis)
                            Btn.Visible = vis == true
                        end,
                        Fire = function(_)
                            callback()
                        end,
                    }
                end

                function SectionObj:TextInput(cfg)
                    cfg = cfg or {}
                    local text = cfg.Name or "Text Input"
                    local placeholder = cfg.Placeholder or "Enter text..."
                    local callback = cfg.Callback or function() end

                    local InputHolder = Instance.new("Frame")
                    InputHolder.Name = text .. "_InputHolder"
                    InputHolder.Size = UDim2.new(1, 0, 0, 36)
                    InputHolder.BackgroundTransparency = 1
                    InputHolder.Visible = cfg.Visible ~= false
                    InputHolder.Parent = Content
                    local regEntry = registerWidget(text, "Input", InputHolder)

                    local Label = Instance.new("TextLabel")
                    Label.Name = "Label"
                    Label.Size = UDim2.new(1, 0, 0, 14)
                    Label.BackgroundTransparency = 1
                    Label.Text = text
                    Label.Font = Library.Font
                    Label.TextSize = 13
                    Label.TextColor3 = Library.CurrentTheme.Text
                    Label.TextXAlignment = Enum.TextXAlignment.Left
                    Label.Parent = InputHolder

                    local Box = Instance.new("TextBox")
                    Box.Name = "Box"
                    Box.Size = UDim2.new(1, 0, 0, 20)
                    Box.Position = UDim2.new(0, 0, 0, 16)
                    Box.BackgroundColor3 = Library.CurrentTheme.WidgetBg
                    Box.BorderSizePixel = 1
                    Box.BorderColor3 = Library.CurrentTheme.Border
                    Box.Text = cfg.Default or ""
                    Box.PlaceholderText = placeholder
                    Box.PlaceholderColor3 = Library.CurrentTheme.TextDisabled
                    Box.Font = Library.Font
                    Box.TextSize = 13
                    Box.TextColor3 = Library.CurrentTheme.Text
                    Box.ClearTextOnFocus = false
                    Box.Parent = InputHolder

                    registerThemeListener(function(theme)
                        if not InputHolder or not InputHolder.Parent then
                            error("destroyed")
                        end
                        Label.TextColor3 = theme.Text
                        Box.BackgroundColor3 = theme.WidgetBg
                        Box.BorderColor3 = theme.Border
                        Box.PlaceholderColor3 = theme.TextDisabled
                        Box.TextColor3 = theme.Text
                    end)

                    Box.FocusLost:Connect(function(enterPressed)
                        callback(Box.Text, enterPressed)
                    end)

                    return {
                        Set = function(_, val) Box.Text = tostring(val or "") end,
                        Get = function(_) return Box.Text end,
                        SetText = function(_, t)
                            Label.Text = tostring(t or "")
                            regEntry.Name = Label.Text
                        end,
                        SetPlaceholder = function(_, p)
                            Box.PlaceholderText = tostring(p or "")
                        end,
                        SetCallback = function(_, fn)
                            if type(fn) == "function" then callback = fn end
                        end,
                        SetVisible = function(_, vis)
                            InputHolder.Visible = vis == true
                        end,
                    }
                end

                return SectionObj
            end

            return SubtabObj
        end

        table.insert(WindowObj.Tabs, TabObj)
        if #WindowObj.Tabs == 1 then
            TabObj:Activate()
        end

        return TabObj
    end

    function WindowObj:CreateSubGui(subConfig)
        subConfig = subConfig or {}
        local title = subConfig.Title or "Window"
        local size = subConfig.Size or Vector2.new(180, 200)
        local position = subConfig.Position or UDim2.new(0, 50, 0, 50)
        local draggable = subConfig.Draggable ~= false

        local SubWindow = Instance.new("Frame")
        SubWindow.Name = title .. "_SubGui"
        SubWindow.Size = UDim2.new(0, size.X, 0, size.Y)
        SubWindow.Position = position
        SubWindow.BackgroundColor3 = Library.CurrentTheme.MainBg
        SubWindow.BorderSizePixel = 1
        SubWindow.BorderColor3 = Library.CurrentTheme.Border
        SubWindow.Active = true
        SubWindow.ClipsDescendants = false
        SubWindow.Visible = subConfig.Visible ~= false
        SubWindow.Parent = ScreenGui

        local TopShine = Instance.new("Frame")
        TopShine.Name = "TopShine"
        TopShine.Size = UDim2.new(1, 0, 0, 20)
        TopShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TopShine.BorderSizePixel = 0
        TopShine.ZIndex = 2
        TopShine.Parent = SubWindow

        local Grad = Instance.new("UIGradient")
        Grad.Rotation = 90
        Grad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.97),
            NumberSequenceKeypoint.new(1, 1)
        })
        Grad.Parent = TopShine

        local TitleLabel = Instance.new("TextLabel")
        TitleLabel.Name = "Title"
        TitleLabel.Size = UDim2.new(1, -12, 0, 20)
        TitleLabel.Position = UDim2.new(0, 6, 0, 0)
        TitleLabel.BackgroundTransparency = 1
        TitleLabel.Text = title
        TitleLabel.Font = Library.FontBold
        TitleLabel:SetAttribute("FontWeight", "Bold")
        TitleLabel.TextSize = 12
        TitleLabel.TextColor3 = Library.CurrentTheme.TextDim
        TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
        TitleLabel.ZIndex = 3
        TitleLabel.Parent = SubWindow

        local DragHandle = Instance.new("Frame")
        DragHandle.Name = "DragHandle"
        DragHandle.Size = UDim2.new(1, 0, 0, 20)
        DragHandle.BackgroundTransparency = 1
        DragHandle.ZIndex = 4
        DragHandle.Parent = SubWindow
        makeDraggable(DragHandle, SubWindow, function()
            return draggable
        end)

        local SubContent = Instance.new("ScrollingFrame")
        SubContent.Name = "Content"
        SubContent.Size = UDim2.new(1, -10, 1, -26)
        SubContent.Position = UDim2.new(0, 5, 0, 22)
        SubContent.BackgroundColor3 = Library.CurrentTheme.ChildBg
        SubContent.BorderSizePixel = 1
        SubContent.BorderColor3 = Library.CurrentTheme.Border
        SubContent.ScrollBarThickness = 2
        SubContent.ScrollBarImageColor3 = Library.CurrentTheme.WidgetHover
        SubContent.CanvasSize = UDim2.new(0, 0, 0, 0)
        SubContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
        SubContent.Parent = SubWindow

        local SubLayout = Instance.new("UIListLayout")
        SubLayout.SortOrder = Enum.SortOrder.LayoutOrder
        SubLayout.Padding = UDim.new(0, 4)
        SubLayout.Parent = SubContent

        local SubPadding = Instance.new("UIPadding")
        SubPadding.PaddingLeft = UDim.new(0, 6)
        SubPadding.PaddingRight = UDim.new(0, 6)
        SubPadding.PaddingTop = UDim.new(0, 6)
        SubPadding.PaddingBottom = UDim.new(0, 6)
        SubPadding.Parent = SubContent

        registerThemeListener(function(theme)
            if not SubWindow or not SubWindow.Parent then
                error("destroyed")
            end
            SubWindow.BackgroundColor3 = theme.MainBg
            SubWindow.BorderColor3 = theme.Border
            TitleLabel.TextColor3 = theme.TextDim
            SubContent.BackgroundColor3 = theme.ChildBg
            SubContent.BorderColor3 = theme.Border
            SubContent.ScrollBarImageColor3 = theme.WidgetHover
        end)

        local SubGuiObj = {
            Window = SubWindow,
            Content = SubContent,
            Title = TitleLabel,
        }

        function SubGuiObj:SetVisible(vis)
            SubWindow.Visible = vis == true
        end

        function SubGuiObj:SetTitle(newTitle)
            TitleLabel.Text = tostring(newTitle or "")
        end

        function SubGuiObj:SetSize(newSize)
            if typeof(newSize) == "Vector2" then
                SubWindow.Size = UDim2.new(0, newSize.X, 0, newSize.Y)
            end
        end

        function SubGuiObj:SetPosition(newPos)
            SubWindow.Position = newPos
        end

        function SubGuiObj:SetDraggable(enabled)
            draggable = enabled == true
        end

        function SubGuiObj:Clear()
            for _, child in ipairs(SubContent:GetChildren()) do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end
        end

        function SubGuiObj:AddLabel(text)
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 0, 16)
            lbl.BackgroundTransparency = 1
            lbl.Text = text
            lbl.Font = Library.Font
            lbl.TextSize = 12
            lbl.TextColor3 = Library.CurrentTheme.Text
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = SubContent

            local customCol = nil
            registerThemeListener(function(theme)
                if not lbl or not lbl.Parent then
                    error("destroyed")
                end
                if not customCol then
                    lbl.TextColor3 = theme.Text
                end
            end)

            return {
                SetText = function(_, t) lbl.Text = t end,
                SetColor = function(_, c)
                    customCol = c
                    lbl.TextColor3 = c
                end,
                Remove = function() lbl:Destroy() end,
            }
        end

        function SubGuiObj:AddRow(leftText, rightText)
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 16)
            row.BackgroundTransparency = 1
            row.Parent = SubContent

            local leftLbl = Instance.new("TextLabel")
            leftLbl.Size = UDim2.new(0.65, 0, 1, 0)
            leftLbl.BackgroundTransparency = 1
            leftLbl.Text = leftText
            leftLbl.Font = Library.Font
            leftLbl.TextSize = 12
            leftLbl.TextColor3 = Library.CurrentTheme.Text
            leftLbl.TextXAlignment = Enum.TextXAlignment.Left
            leftLbl.Parent = row

            local rightLbl = Instance.new("TextLabel")
            rightLbl.Size = UDim2.new(0.35, 0, 1, 0)
            rightLbl.Position = UDim2.new(0.65, 0, 0, 0)
            rightLbl.BackgroundTransparency = 1
            rightLbl.Text = rightText
            rightLbl.Font = Library.FontBold
            rightLbl:SetAttribute("FontWeight", "Bold")
            rightLbl.TextSize = 12
            rightLbl.TextColor3 = Library.CurrentTheme.Scheme
            rightLbl.TextXAlignment = Enum.TextXAlignment.Right
            rightLbl.Parent = row

            registerThemeListener(function(theme)
                if not row or not row.Parent then
                    error("destroyed")
                end
                leftLbl.TextColor3 = theme.Text
            end)

            return {
                SetLeft = function(_, t) leftLbl.Text = t end,
                SetRight = function(_, t) rightLbl.Text = t end,
                SetColor = function(_, c) rightLbl.TextColor3 = c end,
                Remove = function() row:Destroy() end,
            }
        end

        return SubGuiObj
    end

    function WindowObj:KeybindList(cfg)
        cfg = cfg or {}
        local listWidth = cfg.Size and cfg.Size.X or 165
        local sub = self:CreateSubGui({
            Title = cfg.Title or "Keybinds",
            Size = cfg.Size or Vector2.new(listWidth, 32),
            Position = cfg.Position or UDim2.new(0, 30, 0.5, -90),
            Visible = false,
        })

        local keybindRows = {}
        local keybindStates = {}
        local count = 0
        local userVisible = true

        local function refreshSize()
            local currentCount = 0
            for _ in pairs(keybindRows) do
                currentCount = currentCount + 1
            end
            count = currentCount

            if count == 0 or not userVisible then
                sub.Window.Visible = false
            else
                sub.Window.Visible = true
                local rowHeight = 18
                local topHeight = 24
                local padding = 12
                local totalHeight = topHeight + (count * rowHeight) + padding
                sub.Window.Size = UDim2.new(0, listWidth, 0, totalHeight)
                sub.Content.Size = UDim2.new(1, -10, 0, count * rowHeight + padding)
            end
        end

        registerThemeListener(function(theme)
            for name, row in pairs(keybindRows) do
                local st = keybindStates[name]
                row:SetColor(st and theme.Scheme or theme.TextDim)
            end
        end)

        local KeybindAPI = {
            SubGui = sub,
            Rows = keybindRows,
        }

        function KeybindAPI:SetVisible(vis)
            userVisible = vis == true
            refreshSize()
        end

        function KeybindAPI:SetTitle(newTitle)
            sub:SetTitle(newTitle)
        end

        function KeybindAPI:SetPosition(newPos)
            sub:SetPosition(newPos)
        end

        function KeybindAPI:SetWidth(w)
            if type(w) == "number" then
                listWidth = w
                refreshSize()
            end
        end

        function KeybindAPI:Add(name, key, state)
            if keybindRows[name] then
                keybindRows[name]:Remove()
            end
            local row = sub:AddRow(name, "[" .. formatKey(key) .. "]")
            keybindRows[name] = row
            keybindStates[name] = state == true
            row:SetColor(keybindStates[name] and Library.CurrentTheme.Scheme or Library.CurrentTheme.TextDim)
            refreshSize()
            return row
        end

        function KeybindAPI:Update(name, state)
            keybindStates[name] = state == true
            if keybindRows[name] then
                keybindRows[name]:SetColor(keybindStates[name] and Library.CurrentTheme.Scheme or Library.CurrentTheme.TextDim)
            end
        end

        function KeybindAPI:Remove(name)
            if keybindRows[name] then
                keybindRows[name]:Remove()
                keybindRows[name] = nil
                keybindStates[name] = nil
                refreshSize()
            end
        end

        function KeybindAPI:Clear()
            for name, row in pairs(keybindRows) do
                row:Remove()
            end
            table.clear(keybindRows)
            table.clear(keybindStates)
            refreshSize()
        end

        function KeybindAPI:GetCount()
            return count
        end

        return KeybindAPI
    end

    function WindowObj:ConfigManager(cfgOptions)
        cfgOptions = cfgOptions or {}
        local folderName = cfgOptions.Folder or Title
        local configDir = folderName .. "/configs"

        local function ensureDir()
            if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
                pcall(function()
                    if not isfolder(folderName) then makefolder(folderName) end
                    if not isfolder(configDir) then makefolder(configDir) end
                end)
            end
        end

        ensureDir()

        local ConfigAPI = {
            Folder = folderName,
            Directory = configDir,
        }

        function ConfigAPI:SetFolder(newFolder)
            folderName = tostring(newFolder or Title)
            configDir = folderName .. "/configs"
            ConfigAPI.Folder = folderName
            ConfigAPI.Directory = configDir
            ensureDir()
        end

        function ConfigAPI:Save(name, dataTable)
            ensureDir()
            local json = HttpService:JSONEncode(dataTable)
            local filePath = configDir .. "/" .. name .. ".json"
            if typeof(writefile) == "function" then
                writefile(filePath, json)
                return true, filePath
            end
            return false, "writefile not supported"
        end

        function ConfigAPI:Load(name)
            ensureDir()
            local filePath = configDir .. "/" .. name .. ".json"
            if typeof(readfile) == "function" and typeof(isfile) == "function" then
                if isfile(filePath) then
                    local content = readfile(filePath)
                    local ok, decoded = pcall(function()
                        return HttpService:JSONDecode(content)
                    end)
                    if ok then return decoded end
                end
            end
            return nil
        end

        function ConfigAPI:Delete(name)
            ensureDir()
            local filePath = configDir .. "/" .. name .. ".json"
            if typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(filePath) then
                pcall(delfile, filePath)
                return true
            end
            return false
        end

        function ConfigAPI:List()
            ensureDir()
            local configs = {}
            if typeof(listfiles) == "function" then
                local ok, files = pcall(function() return listfiles(configDir) end)
                if ok and files then
                    for _, path in ipairs(files) do
                        local fileName = string.match(path, "([^/\\]+)%.json$")
                        if fileName then
                            table.insert(configs, fileName)
                        end
                    end
                end
            end
            return configs
        end

        function ConfigAPI:ExportToClipboard(dataTable)
            local json = HttpService:JSONEncode(dataTable)
            if typeof(setclipboard) == "function" then
                setclipboard(json)
                return true
            end
            return false
        end

        function ConfigAPI:ImportFromClipboard()
            if typeof(getclipboard) == "function" then
                local clip = getclipboard()
                local ok, decoded = pcall(function()
                    return HttpService:JSONDecode(clip)
                end)
                if ok and typeof(decoded) == "table" then
                    return decoded
                end
            end
            return nil
        end

        return ConfigAPI
    end

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        for _, key in ipairs(ToggleKeys) do
            if input.KeyCode == key or input.UserInputType == key then
                WindowObj:Toggle()
                break
            end
        end
    end)

    return WindowObj
end

return Library
