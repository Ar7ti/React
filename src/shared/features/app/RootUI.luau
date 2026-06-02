local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local e = React.createElement

local Menu = require(script.Parent.Menu)
local Shop = require(ReplicatedStorage.Shared.features.app.Shop.Shop)
local leftBar = require(ReplicatedStorage.Shared.features.app.left.leftBar)

local function RootUI()
	local shopOpen, setShopOpen = React.useState(false)

	return e(React.Fragment, nil, {
		Left = e(leftBar, {
			OnShopClick = function()
				setShopOpen(not shopOpen)
			end,
		}),

		Shop = shopOpen and e(Shop, {
			Close = function()
				setShopOpen(false)
			end,
		}) or nil,
	})
end

return RootUI
