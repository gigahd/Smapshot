local CloneAndParent = require(script.Parent.CloneAndParent)
local DestroyNamesakes = require(script.Parent.DestroyNamesakes)
return function(
    origin: Instance,
    parent: Instance,
    replaceExisting: boolean,
    consume: boolean?,
    protect: { Instance }?
): { Instance }
    local keep: { [Instance]: true } = {}
    if protect then
        for _, instance in protect do
            keep[instance] = true
        end
    end

    local placed = {}
    for _, child in origin:GetChildren() do
        if replaceExisting then
            DestroyNamesakes(parent, child.Name, keep)
        end
        local result = CloneAndParent(child, parent, consume)
        if result then
            keep[result] = true
            table.insert(placed, result)
        end
    end
    return placed
end
