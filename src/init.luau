return function(ModuleFolder: Folder)
	for _, Module in ModuleFolder:GetDescendants() do
		if not Module:IsA("ModuleScript") then
			continue
		end

		local suc, module = pcall(function()
			local module = require(Module)
			if module.OnStart then
				task.spawn(function()
					module.OnStart()
					if module.OnFinish then
						module.OnFinish()
					end
				end)
			end
			return module
		end)
		if not suc then
			warn("Failed to load module: " .. Module:GetFullName() .. " - " .. module)
			continue
		end
	end
end
