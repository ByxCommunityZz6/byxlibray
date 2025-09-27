--[[
    Bytox UI Library v2 - Complete Fix
    Github: https://raw.githubusercontent.com/ByxCommunityZz6/Byx-libray/refs/heads/main/Bytox.lua
]]

local BytoxLib = {}

function BytoxLib:CreateWindow(title)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game.CoreGui

	local UserInputService = game:GetService("UserInputService")

	-- Style Helper
	local function StyleRedFrame(frame, radius)
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, radius or 12)
		corner.Parent = frame
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(255,0,0)
		stroke.Thickness = 1
		stroke.Parent = frame
	end

	-- Draggable
	local function MakeDraggable(frame)
		local dragging, dragInput, dragStart, startPos
		frame.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				dragStart = input.Position
				startPos = frame.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then dragging = false end
				end)
			end
		end)
		frame.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
				dragInput = input
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if dragging and input == dragInput then
				local delta = input.Position - dragStart
				frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end)
	end

	-- Main Frame
	local MainFrame = Instance.new("Frame")
	MainFrame.Size = UDim2.new(0,450,0,350)
	MainFrame.Position = UDim2.new(0.5,-225,0.5,-175)
	MainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)
	MainFrame.Parent = ScreenGui
	StyleRedFrame(MainFrame,16)
	MakeDraggable(MainFrame)

	-- Title
	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(1,0,0,35)
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Text = title or "Bytox UI"
	TitleLabel.TextColor3 = Color3.fromRGB(255,0,0)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.TextSize = 20
	TitleLabel.Parent = MainFrame

	-- Hide Button
	local HideBtn = Instance.new("TextButton")
	HideBtn.Size = UDim2.new(0,35,0,35)
	HideBtn.Position = UDim2.new(1,-40,0,0)
	HideBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
	HideBtn.Text = "✗"
	HideBtn.TextColor3 = Color3.fromRGB(255,0,0)
	HideBtn.Font = Enum.Font.GothamBold
	HideBtn.TextSize = 18
	HideBtn.Parent = MainFrame
	StyleRedFrame(HideBtn,8)
	HideBtn.MouseButton1Click:Connect(function()
		ScreenGui.Enabled = not ScreenGui.Enabled
	end)

	-- Tabs Frame
	local TabsFrame = Instance.new("Frame")
	TabsFrame.Size = UDim2.new(0,100,1,-35)
	TabsFrame.Position = UDim2.new(1,-100,0,35)
	TabsFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
	TabsFrame.Parent = MainFrame
	StyleRedFrame(TabsFrame,10)

	-- Content Frame
	local ContentFrame = Instance.new("Frame")
	ContentFrame.Size = UDim2.new(1,-100,1,-35)
	ContentFrame.Position = UDim2.new(0,0,0,35)
	ContentFrame.BackgroundColor3 = Color3.fromRGB(15,15,15)
	ContentFrame.Parent = MainFrame
	StyleRedFrame(ContentFrame,10)

	-- Scrollable Content
	local ContentCanvas = Instance.new("ScrollingFrame")
	ContentCanvas.Size = UDim2.new(1,0,1,0)
	ContentCanvas.CanvasSize = UDim2.new(0,0,0,0)
	ContentCanvas.BackgroundTransparency = 1
	ContentCanvas.ScrollBarThickness = 8
	ContentCanvas.Parent = ContentFrame

	local UIList = Instance.new("UIListLayout")
	UIList.Padding = UDim.new(0,10)
	UIList.FillDirection = Enum.FillDirection.Horizontal
	UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIList.SortOrder = Enum.SortOrder.LayoutOrder
	UIList.Parent = ContentCanvas

	UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		ContentCanvas.CanvasSize = UDim2.new(0,0,0,UIList.AbsoluteContentSize.Y)
	end)

	local window = {}
	window.tabs = {}

	-- Add Elements
	function window:AddButton(parent,name,callback)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0,200,0,35)
		btn.BackgroundColor3 = Color3.fromRGB(25,25,25)
		btn.Text = name
		btn.TextColor3 = Color3.fromRGB(255,0,0)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 16
		btn.Parent = parent
		StyleRedFrame(btn,8)
		btn.MouseButton1Click:Connect(callback)
		return btn
	end

	function window:AddToggle(parent,name,default,callback)
		local state = default
		local toggle = Instance.new("TextButton")
		toggle.Size = UDim2.new(0,200,0,35)
		toggle.BackgroundColor3 = Color3.fromRGB(25,25,25)
		toggle.Text = name.." : "..(state and "تشغيل" or "إيقاف")
		toggle.TextColor3 = Color3.fromRGB(255,0,0)
		toggle.Font = Enum.Font.Gotham
		toggle.TextSize = 16
		toggle.Parent = parent
		StyleRedFrame(toggle,8)
		toggle.MouseButton1Click:Connect(function()
			state = not state
			toggle.Text = name.." : "..(state and "تشغيل" or "إيقاف")
			if callback then callback(state) end
		end)
		return toggle
	end

	function window:AddSlider(parent,name,default,min,max,callback)
		local value = default
		local txt = Instance.new("TextLabel")
		txt.Size = UDim2.new(0,200,0,35)
		txt.BackgroundColor3 = Color3.fromRGB(25,25,25)
		txt.Text = name.." : "..value
		txt.TextColor3 = Color3.fromRGB(255,0,0)
		txt.Font = Enum.Font.Gotham
		txt.TextSize = 16
		txt.Parent = parent
		StyleRedFrame(txt,8)
		return txt
	end

	-- Tabs system
	function window:CreateTab(tabName)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1,0,0,35)
		btn.BackgroundColor3 = Color3.fromRGB(25,25,25)
		btn.Text = tabName
		btn.TextColor3 = Color3.fromRGB(255,0,0)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 16
		btn.Parent = TabsFrame
		StyleRedFrame(btn,8)

		local container = Instance.new("Frame")
		container.Size = UDim2.new(1,0,1,0)
		container.Position = UDim2.new(0,0,0,0)
		container.BackgroundTransparency = 1
		container.Visible = false
		container.Parent = ContentCanvas

		btn.MouseButton1Click:Connect(function()
			for _,t in pairs(window.tabs) do
				t.container.Visible = false
			end
			container.Visible = true
		end)

		local tab = {button=btn, container=container}
		table.insert(window.tabs,tab)
		return tab
	end

	return window
end

return BytoxLib
