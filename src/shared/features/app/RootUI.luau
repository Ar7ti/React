local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)
local e = React.createElement

local Menu = require(script.Parent.Menu)
local Shop = require(ReplicatedStorage.Shared.features.app.Shop.Shop)

local function RootUI()
	return e(React.Fragment, nil, {
		Shop = e(Shop, {}),
	})
end

return RootUI
