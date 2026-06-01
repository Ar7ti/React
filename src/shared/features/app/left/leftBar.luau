local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local IconsID = require(ReplicatedStorage.Shared.features.app.IconsID)
local e = React.createElement

type leftProps = {}

local function Left()
	return (
		e("Frame", {
			Size = UDim2.fromScale(0.4, 0.8),
			Position = UDim2.fromScale(0, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			ZIndex = 2,
		}, {
			UIListLayout = e("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
			}),
		})
	)
end

return Left
