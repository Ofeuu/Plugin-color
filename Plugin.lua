local Selection = game:GetService("Selection")

local toolBar = plugin:CreateToolbar("Plugin") -- Nome do plugin
local button = toolBar:CreateButton("Titulo", "Descrição", "Imagem") -- ("titulo do plugin", "descrição do plugin", "imagem vísivel")

local function openGui()
	local infoWidget = DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Float, 
		true,
		true,
		0, -- X valor tamanho
		0, -- Y valor tamanho
		0, -- largura minima
		0 -- altura minima
	)
  
	local widget = plugin:CreateDockWidgetPluginGui("Edit parts", infoWidget)
	widget.Title = "Plugin" -- titulo da frame/widget

  -- configuravel
	
	local frame = Instance.new("Frame", widget)
	frame.BackgroundColor3 = Color3.new(0.254902, 0.254902, 0.254902)
	frame.BackgroundTransparency = 0.2

	frame.Size = UDim2.new(1, 0, 1, 0)
	
	local colorValue = Instance.new("Color3Value")
	colorValue.Value = Color3.fromRGB(0, 0, 0)
	
	local colorPicker = Instance.new("TextButton", frame)
	colorPicker.Text = "Text" -- texto visivel ao jogador no butão

	colorPicker.Size = UDim2.new(0.80, 0,0.40) -- configuravel
	colorPicker.BackgroundColor3 = Color3.new(0.254902, 0.254902, 0.254902)
	
	colorPicker.Position = UDim2.new(0, 0, 0.3, 0)
	colorPicker.BackgroundTransparency = 0.15
	
	colorPicker.TextColor3 = Color3.new(1, 1, 1)
	
	colorPicker.MouseButton1Click:Connect(function()
		local newColor = Color3.fromHSV(math.random(), math.random() , math.random())
		colorValue.Value = newColor
		colorPicker.BackgroundColor3 = newColor
	end)

	local aplicateButton = Instance.new("TextButton", frame)

	aplicateButton.Text = "Text" -- texto visivel ao jogador no butão

	aplicateButton.Size = UDim2.new(0.80, 0,0.40)
	aplicateButton.BackgroundColor3 = Color3.new(1, 0, 0)

	aplicateButton.Position = UDim2.new(0, 0, 0.1, 0)
	aplicateButton.BackgroundTransparency = 0.15

	aplicateButton.TextColor3 = Color3.new(1, 1, 1)
	
	aplicateButton.MouseButton1Click:Connect(function()
		local selectedObjects = Selection:Get()
		
		if #selectedObjects == 0 then
			selectedObjects = workspace:GetDescendants()
		end
		
		for _,v in ipairs(selectedObjects) do
			if v:IsA("BasePart") then
				v.Color = colorValue.Value
			end
		end
	end)
	
	return widget 
end

local widget

button.Click:Connect(function()
	if not widget then
		widget = openGui()
	end 
	widget.Enabled = not widget.Enabled
end)



