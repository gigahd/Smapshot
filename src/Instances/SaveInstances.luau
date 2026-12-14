local CloneAndParent = require(script.Parent.Parent.Helper.Clones.CloneAndParent)
return function(instances: { Instance }, saveParents: boolean?)
    local instanceSnapshot = Instance.new("Folder")
    instanceSnapshot.Name = "Instances"

    for _, instance in instances do
        local clone = CloneAndParent(instance, instanceSnapshot)
        if not clone or not saveParents then
            continue
        end
        local fullName = instance:GetFullName()
        if instance:IsDescendantOf(game) then
            clone:SetAttribute("FullName", fullName)
        end
    end
    return instanceSnapshot
end
