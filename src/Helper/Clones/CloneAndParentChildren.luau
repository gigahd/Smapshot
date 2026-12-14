local CloneAndParent = require(script.Parent.CloneAndParent)
return function(origin: Instance, parent: Instance, replaceExisting: boolean, consume: boolean?): { Instance }
    local placed = {}
    for _, child in origin:GetChildren() do
        table.insert(placed, CloneAndParent(child, parent, replaceExisting, consume))
    end
    return placed
end
