local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local IconsID = require(ReplicatedStorage.Shared.features.app.IconsID)
local e = React.createElement

type leftProps = {}

local function Left(props)
	return (
		e("Frame", {
			Size = UDim2.fromScale(0.2, 0.6),
			Position = UDim2.fromScale(0, 0.5),
			AnchorPoint = Vector2.new(0, 0.5),
			ZIndex = 1,
			BackgroundTransparency = 1,
		}, {
			UIListLayout = e("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0.02, 0),
			}),
			Buttons = e("Frame", {
				Size = UDim2.fromScale(1, 0.4),
				BackgroundTransparency = 1,
			}, {
				UIGridLayout = e("UIGridLayout", {
					CellPadding = UDim2.fromScale(0.05, 0.01),
					CellSize = UDim2.fromScale(0.25, 0.4),
				}),
				Shop = e("ImageButton", {
					Size = UDim2.fromScale(0.5, 0.1),
					Image = IconsID.Shop,
					BackgroundTransparency = 1,
					ScaleType = Enum.ScaleType.Fit,
					[React.Event.Activated] = function()
						if props.OnShopClick then
							props.OnShopClick()
						end
					end,
				}),
			}),
		})
	)
end

return Left
