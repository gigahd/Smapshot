local CloneAndParent = require(script.Parent.Parent.Helper.Clones.CloneAndParent)
local function TryParent(instance: Instance, fullName: string, keepDirty: boolean?, consume: boolean?): Instance?
    local parent: Instance = game
    local path = fullName:split(".")
    table.remove(path, #path)
    for i, name in path do
        local next = parent:FindFirstChild(name)
        if next == nil then
            warn(
                `Couldn't place {instance.Name} in it's supposed location {fullName}, closest approach {parent:GetFullName()}`
            )
            return nil
        end
        parent = next
    end
    local clone = CloneAndParent(instance, parent, not keepDirty, consume)
    clone:SetAttribute("FullName", nil)
    return clone
end

return function(folder: Folder, keepDirty: boolean?, consume: boolean?): { Instance }
    local placed = {}
    for _, instance in folder:GetChildren() do
        local fullName = instance:GetAttribute("FullName")
        if fullName == nil or not (typeof(fullName) == "string") then
            continue
        end
        local result = TryParent(instance, fullName, keepDirty, consume)
        if result then
            table.insert(placed, result)
        end
    end
    return placed
end
