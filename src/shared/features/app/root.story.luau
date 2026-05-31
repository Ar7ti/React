local RootUI = require(script.Parent.RootUI)
local ReactRoblox = require(game:GetService("ReplicatedStorage").Packages.ReactRoblox)
local React = require(game:GetService("ReplicatedStorage").Packages.React)
local e = React.createElement

return function(parent)
	local root = ReactRoblox.createRoot(parent)
	local app = e(RootUI)
	root:render(app)

	return function()
		root:unmount()
	end
end
