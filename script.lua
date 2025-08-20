--[[
Script by martin بي مع رينبو
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- GUI رئيسي
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PlayerToolsGUI"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- زرار إظهار/إخفاء
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 90, 0, 35)
ToggleButton.Position = UDim2.new(0, 10, 0, 10)
ToggleButton.Text = "Show"
ToggleButton.Parent = ScreenGui
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 18
ToggleButton.BackgroundColor3 = Color3.fromRGB(35,35,35)
ToggleButton.TextColor3 = Color3.new(1,1,1)
ToggleButton.BorderSizePixel = 0
ToggleButton.AutoButtonColor = true

-- الفريم الرئيسي
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 200) -- مناسب للموبايل
MainFrame.Position = UDim2.new(0, 10, 0, 55)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
MainFrame.ClipsDescendants = true
MainFrame.BorderSizePixel = 0

-- الليبل اللي فيه الاسم
local CreatorLabel = Instance.new("TextLabel")
CreatorLabel.Size = UDim2.new(1, 0, 0, 30)
CreatorLabel.BackgroundTransparency = 1
CreatorLabel.Text = "Script by martin بي"
CreatorLabel.Font = Enum.Font.SourceSansBold
CreatorLabel.TextSize = 20
CreatorLabel.Parent = MainFrame

-- دالة تحويل HSL إلى RGB للرينبو
local function HSLToRGB(h, s, l)
    local c = (1 - math.abs(2*l -1)) * s
    local x = c * (1 - math.abs((h*6) % 2 - 1))
    local m = l - c/2

    local r, g, b = 0, 0, 0

    if h < 1/6 then
        r, g, b = c, x, 0
    elseif h < 2/6 then
        r, g, b = x, c, 0
    elseif h < 3/6 then
        r, g, b = 0, c, x
    elseif h < 4/6 then
        r, g, b = 0, x, c
    elseif h < 5/6 then
        r, g, b = x, 0, c
    else
        r, g, b = c, 0, x
    end

    return Color3.new(r + m, g + m, b + m)
end

-- تحديث لون الرينبو
local hue = 0
RunService.Heartbeat:Connect(function(deltaTime)
    hue = (hue + deltaTime * 0.2) % 1
    CreatorLabel.TextColor3 = HSLToRGB(hue, 1, 0.5)
end)

-- صندوق البحث
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -20, 0, 30)
SearchBox.Position = UDim2.new(0, 10, 0, 40)
SearchBox.PlaceholderText = "Type first 2 letters"
SearchBox.Parent = MainFrame
SearchBox.ClearTextOnFocus = false
SearchBox.Text = ""

-- ليستة اللاعبين
local PlayerListFrame = Instance.new("ScrollingFrame")
PlayerListFrame.Size = UDim2.new(1, -20, 0, 90)
PlayerListFrame.Position = UDim2.new(0, 10, 0, 80)
PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerListFrame.ScrollBarThickness = 8
PlayerListFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
PlayerListFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = PlayerListFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)

local selectedPlayer = nil

-- الليبل بتاع اللاعب المحدد
local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Size = UDim2.new(1, -20, 0, 30)
SelectedLabel.Position = UDim2.new(0, 10, 0, 175)
SelectedLabel.BackgroundTransparency = 0.5
SelectedLabel.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
SelectedLabel.TextColor3 = Color3.new(1, 1, 1)
SelectedLabel.Font = Enum.Font.SourceSansBold
SelectedLabel.TextSize = 18
SelectedLabel.Text = "Selected Player: None"
SelectedLabel.Parent = MainFrame

-- دالة تحديث ليستة اللاعبين
local function updatePlayerList()
    local searchText = SearchBox.Text:lower()
    for _, child in pairs(PlayerListFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Name:lower():sub(1, #searchText) == searchText then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 30)
            btn.Text = player.Name
            btn.Parent = PlayerListFrame
            btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            btn.TextColor3 = Color3.new(1,1,1)
            btn.Font = Enum.Font.SourceSans
            btn.TextSize = 16

            btn.MouseButton1Click:Connect(function()
                selectedPlayer = player
                SelectedLabel.Text = "Selected Player: " .. player.Name
                -- تغيير لون الزر المحدد
                for _, sibling in pairs(PlayerListFrame:GetChildren()) do
                    if sibling:IsA("TextButton") then
                        sibling.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                    end
                end
                btn.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
            end)
        end
    end

    local count = 0
    for _, child in pairs(PlayerListFrame:GetChildren()) do
        if child:IsA("TextButton") then
            count = count + 1
        end
    end
    PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, count * 35)
end

SearchBox.Changed:Connect(updatePlayerList)

ToggleButton.MouseButton1Click:Connect(function()
    if MainFrame.Visible then
        MainFrame.Visible = false
        ToggleButton.Text = "Show"
    else
        MainFrame.Visible = true
        ToggleButton.Text = "Hide"
    end
end)

updatePlayerList()
