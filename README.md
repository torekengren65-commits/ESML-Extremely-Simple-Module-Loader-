# esml

Extremely Simple Module Loader for Roblox.

## Install

Add to your `wally.toml`:

```toml
[dependencies]
esml = "torekengren65-commits/esml@0.1.0"
```

## Usage

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local esml = require(ReplicatedStorage.Packages.esml)

esml(script.Modules)
```

Every ModuleScript in the folder (and its subfolders) is required. If a module has
`OnStart`, it runs in its own thread, followed by `OnFinish` when `OnStart` returns.

```lua
local Example = {}

function Example.OnStart()
	print("started")
end

function Example.OnFinish()
	print("finished")
end

return Example
```

## Publish

```bash
wally login
wally publish
```
