local CloneAndParent = require(script.Parent.Parent.Helper.Clones.CloneAndParent)
local DestroyNamesakes = require(script.Parent.Parent.Helper.Clones.DestroyNamesakes)

local function ResolveParent(instance: Instance, fullName: string): Instance?
    local parent: Instance = game
    local path = fullName:split(".")
    table.remove(path, #path)
    for _, name in path do
        local next = parent:FindFirstChild(name)
        if next == nil then
            warn(
                `Couldn't place {instance.Name} in its supposed location {fullName}, closest approach {parent:GetFullName()}`
            )
            return nil
        end
        parent = next
    end
    return parent
end

return function(folder: Folder, keepDirty: boolean?, consume: boolean?): { Instance }
    local keep: { [Instance]: true } = {}
    local placed = {}
    for _, instance in folder:GetChildren() do
        local fullName = instance:GetAttribute("FullName")
        if typeof(fullName) ~= "string" then
            continue
        end
        local parent = ResolveParent(instance, fullName)
        if not parent then
            continue
        end
        if not keepDirty then
            DestroyNamesakes(parent, instance.Name, keep)
        end
        local result = CloneAndParent(instance, parent, consume)
        if result then
            result:SetAttribute("FullName", nil)
            keep[result] = true
            table.insert(placed, result)
        end
    end
    return placed
end
