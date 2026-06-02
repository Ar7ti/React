local FeatureRestrictionManager = game:GetService("FeatureRestrictionManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local IconsID = require(ReplicatedStorage.Shared.features.app.IconsID)
local e = React.createElement

type ShopProps = {}

local function Shop(props)
	return e("Frame", {
		Size = UDim2.fromScale(1, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(0, 7, 70),
	}, {
		UICorner = e("UICorner", {
			CornerRadius = UDim.new(0, 10),
		}),
		UIStroke = e("UIStroke", {
			Color = Color3.fromRGB(0, 0, 0),
			Thickness = 5,
		}),
		UIAspectRatioConstraint = e("UIAspectRatioConstraint", {
			AspectRatio = 2.3,
		}),
		X = e("ImageButton", {
			Image = IconsID.X,
			Size = UDim2.fromScale(0.15, 0.15),
			Position = UDim2.fromScale(0.92, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 1,
			[React.Event.Activated] = function()
				if props.Close then
					props.Close()
				end
			end,
		}),
		XBack = e("ImageLabel", {
			Image = IconsID.X,
			ImageColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.fromScale(0.154, 0.15),
			Position = UDim2.fromScale(0.918, 0.005),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 0,
		}),
		Title = e("TextLabel", {
			Text = "Shop",
			Size = UDim2.fromScale(1, 0.2),
			Font = Enum.Font.GothamBold,
			BackgroundTransparency = 1,
			TextScaled = true,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			Position = UDim2.fromScale(0.1, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
		}, {
			UIStroke = e("UIStroke", {
				Color = Color3.fromRGB(0, 0, 0),
				Thickness = 6,
			}),
		}),
	})
end

return Shop
