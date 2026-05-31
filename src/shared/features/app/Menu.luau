local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local e = React.createElement

type MenuProps = {
	Text: string,
	Color: Color3,
	Position: UDim2,
}

local function Menu(props)
	return e("Frame", {
		Size = UDim2.fromScale(0.5, 0.5),
		Position = props.Position,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = props.Color,
	}, {
		UICorner = e("UICorner", {
			CornerRadius = UDim.new(0, 10),
		}),

		Stroke = e("UIStroke", {
			Color = Color3.fromRGB(0, 0, 0),
			Thickness = 2,
		}),

		Title = e("TextLabel", {
			Text = props.Text,
			Size = UDim2.fromScale(1, 0.2),
			BackgroundTransparency = 1,
			TextScaled = true,
			TextColor3 = Color3.fromRGB(0, 204, 255),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
		}),

		Frame = e("Frame", {}),
	})
end

return Menu
