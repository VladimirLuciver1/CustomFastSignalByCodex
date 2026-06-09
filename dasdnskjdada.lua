
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Library = {}

local function rippleEffect(object)
	spawn(function()
		local ripple = Instance.new("Frame")
		local corner = Instance.new("UICorner")
		ripple.Name = "Ripple"
		ripple.Parent = object
		ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ripple.BackgroundTransparency = 0.8
		ripple.ZIndex = object.ZIndex + 1
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = ripple
		
		local mouse = game.Players.LocalPlayer:GetMouse()
		ripple.Position = UDim2.new(0, mouse.X - object.AbsolutePosition.X, 0, mouse.Y - object.AbsolutePosition.Y)
		
		local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local tween = TweenService:Create(ripple, tweenInfo, {
			Size = UDim2.new(0, object.AbsoluteSize.X * 2, 0, object.AbsoluteSize.X * 2),
			Position = UDim2.new(0, (mouse.X - object.AbsolutePosition.X) - object.AbsoluteSize.X, 0, (mouse.Y - object.AbsolutePosition.Y) - object.AbsoluteSize.X),
			BackgroundTransparency = 1
		})
		tween:Play()
		tween.Completed:Wait()
		ripple:Destroy()
	end)
end

function Library:CreateWindow(titleText)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "PremiumUiLibrary"
	pcall(function() ScreenGui.Parent = CoreGui end) or pcall(function() ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui") end)

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainFrame"
	MainFrame.Position = UDim2.new(0.5, -275, 0.5, -175)
	MainFrame.Size = UDim2.new(0, 550, 0, 350)
	MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	MainFrame.BorderSizePixel = 0
	MainFrame.Parent = ScreenGui

	local MainCorner = Instance.new("UICorner")
	MainCorner.CornerRadius = UDim.new(0, 9)
	MainCorner.Parent = MainFrame
	
	local MainStroke = Instance.new("UIStroke")
	MainStroke.Color = Color3.fromRGB(35, 35, 35)
	MainStroke.Thickness = 1
	MainStroke.Parent = MainFrame

	local dragging, dragInput, dragStart, startPos
	MainFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; dragStart = input.Position; startPos = MainFrame.Position
			input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
		end
	end)
	MainFrame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			MainFrame.Position = UDim2.new(startPos.Width.Scale, startPos.Width.Offset + delta.X, startPos.Height.Scale, startPos.Height.Offset + delta.Y)
		end
	end)

	local Sidebar = Instance.new("Frame")
	Sidebar.Size = UDim2.new(0, 150, 1, 0)
	Sidebar.BackgroundColor3 = Color3.fromRGB(11, 11, 11)
	Sidebar.BorderSizePixel = 0
	Sidebar.Parent = MainFrame

	local SidebarCorner = Instance.new("UICorner")
	SidebarCorner.CornerRadius = UDim.new(0, 9)
	SidebarCorner.Parent = Sidebar

	-- Скрытие лишних углов слева у сайдбара
	local TopLeftFix = Instance.new("Frame")
	TopLeftFix.Position = UDim2.new(1, -10, 0, 0)
	TopLeftFix.Size = UDim2.new(0, 10, 1, 0)
	TopLeftFix.BackgroundColor3 = Color3.fromRGB(11, 11, 11)
	TopLeftFix.BorderSizePixel = 0
	TopLeftFix.Parent = Sidebar

	local Title = Instance.new("TextLabel")
	Title.Size = UDim2.new(1, 0, 0, 45)
	Title.BackgroundTransparency = 1
	Title.Text = titleText or "PREMIUM SCRIPT"
	Title.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title.Font = Enum.Font.GothamBold
	Title.TextSize = 15
	Title.TextXAlignment = Enum.TextXAlignment.Center
	Title.Parent = Sidebar

	local TabButtonsContainer = Instance.new("ScrollingFrame")
	TabButtonsContainer.Position = UDim2.new(0, 0, 0, 50)
	TabButtonsContainer.Size = UDim2.new(1, 0, 1, -50)
	TabButtonsContainer.BackgroundTransparency = 1
	TabButtonsContainer.ScrollBarThickness = 0
	TabButtonsContainer.Parent = Sidebar

	local TabLayout = Instance.new("UIListLayout")
	TabLayout.Padding = UDim.new(0, 5)
	TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	TabLayout.Parent = TabButtonsContainer

	local PagesContainer = Instance.new("Frame")
	PagesContainer.Position = UDim2.new(0, 160, 0, 15)
	PagesContainer.Size = UDim2.new(1, -175, 1, -30)
	PagesContainer.BackgroundTransparency = 1
	PagesContainer.Parent = MainFrame

	local Window = { CurrentTab = nil }

	function Window:NewTab(tabName)
		local TabButton = Instance.new("TextButton")
		TabButton.Size = UDim2.new(0, 135, 0, 32)
		TabButton.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
		TabButton.Text = "  " .. tabName
		TabButton.TextColor3 = Color3.fromRGB(160, 160, 160)
		TabButton.Font = Enum.Font.GothamMedium
		TabButton.TextSize = 13
		TabButton.TextXAlignment = Enum.TextXAlignment.Left
		TabButton.AutoButtonColor = false
		TabButton.Parent = TabButtonsContainer

		local ButtonCorner = Instance.new("UICorner")
		ButtonCorner.CornerRadius = UDim.new(0, 6)
		ButtonCorner.Parent = TabButton

		local Page = Instance.new("ScrollingFrame")
		Page.Size = UDim2.new(1, 0, 1, 0)
		Page.BackgroundTransparency = 1
		Page.Visible = false
		Page.ScrollBarThickness = 2
		Page.ScrollBarImageColor3 = Color3.fromRGB(45, 45, 45)
		Page.Parent = PagesContainer

		local PageLayout = Instance.new("UIListLayout")
		PageLayout.Padding = UDim.new(0, 8)
		PageLayout.Parent = Page
		
		PageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			Page.CanvasSize = UDim2.new(0, 0, 0, PageLayout.AbsoluteContentSize.Y + 10)
		end)

		TabButton.MouseButton1Click:Connect(function()
			if Window.CurrentTab then
				Window.CurrentTab.Page.Visible = false
				TweenService:Create(Window.CurrentTab.Button, TweenInfo.new(0.2), {
					BackgroundColor3 = Color3.fromRGB(18, 18, 18),
					TextColor3 = Color3.fromRGB(160, 160, 160)
				}):Play()
			end
			
			Page.Visible = true
			Window.CurrentTab = { Page = Page, Button = TabButton }
			
			TweenService:Create(TabButton, TweenInfo.new(0.2), {
				BackgroundColor3 = Color3.fromRGB(35, 90, 250),
				TextColor3 = Color3.fromRGB(255, 255, 255)
			}):Play()
		end)

		if not Window.CurrentTab then
			Page.Visible = true
			Window.CurrentTab = { Page = Page, Button = TabButton }
			TabButton.BackgroundColor3 = Color3.fromRGB(35, 90, 250)
			TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		end

		local Tab = {}

		function Tab:NewSection(sectionName)
			local SectionLabel = Instance.new("TextLabel")
			SectionLabel.Size = UDim2.new(1, 0, 0, 25)
			SectionLabel.BackgroundTransparency = 1
			SectionLabel.Text = string.upper(sectionName)
			SectionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
			SectionLabel.Font = Enum.Font.GothamBold
			SectionLabel.TextSize = 11
			SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
			SectionLabel.Parent = Page

			local Section = {}

			function Section:NewButton(btnText, btnDesc, callback)
				local callback = callback or function() end
				
				local ButtonFrame = Instance.new("TextButton")
				ButtonFrame.Size = UDim2.new(1, -5, 0, 45)
				ButtonFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
				ButtonFrame.Text = ""
				ButtonFrame.AutoButtonColor = false
				ButtonFrame.ClipsDescendants = true
				ButtonFrame.Parent = Page

				local FrameCorner = Instance.new("UICorner")
				FrameCorner.CornerRadius = UDim.new(0, 6)
				FrameCorner.Parent = ButtonFrame
				
				local FrameStroke = Instance.new("UIStroke")
				FrameStroke.Color = Color3.fromRGB(30, 30, 30)
				FrameStroke.Thickness = 1
				FrameStroke.Parent = ButtonFrame

				local TextLabel = Instance.new("TextLabel")
				TextLabel.Position = UDim2.new(0, 12, 0, (btnDesc and btnDesc ~= "") and 6 or 0)
				TextLabel.Size = UDim2.new(1, -20, 0, 20)
				TextLabel.BackgroundTransparency = 1
				TextLabel.Text = btnText
				TextLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
				TextLabel.Font = Enum.Font.GothamMedium
				TextLabel.TextSize = 13
				TextLabel.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel.Parent = ButtonFrame

				if btnDesc and btnDesc ~= "" then
					local DescLabel = Instance.new("TextLabel")
					DescLabel.Position = UDim2.new(0, 12, 0, 24)
					DescLabel.Size = UDim2.new(1, -20, 0, 15)
					DescLabel.BackgroundTransparency = 1
					DescLabel.Text = btnDesc
					DescLabel.TextColor3 = Color3.fromRGB(130, 130, 130)
					DescLabel.Font = Enum.Font.Gotham
					DescLabel.TextSize = 11
					DescLabel.TextXAlignment = Enum.TextXAlignment.Left
					DescLabel.Parent = ButtonFrame
				else
					TextLabel.Size = UDim2.new(1, -20, 1, 0)
				end

				-- Эффекты при наведении и клике
				ButtonFrame.MouseEnter:Connect(function()
					TweenService:Create(FrameStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(45, 45, 45)}):Play()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(26, 26, 26)}):Play()
				end)

				ButtonFrame.MouseLeave:Connect(function()
					TweenService:Create(FrameStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(30, 30, 30)}):Play()
					TweenService:Create(ButtonFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(22, 22, 22)}):Play()
				end)

				ButtonFrame.MouseButton1Click:Connect(function()
					rippleEffect(ButtonFrame)
					pcall(callback)
				end)
			end

			return Section
		end

		return Tab
	end

	return Window
end

return Library
