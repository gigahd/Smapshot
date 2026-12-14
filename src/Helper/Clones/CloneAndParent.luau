return function(child: Instance, parent: Instance, consume: boolean?): Instance?
    if consume then
        child.Parent = parent
        return child
    end
    local clone = child:Clone()
    if not clone then
        warn(`Skipped {child:GetFullName()}, it is not Archivable`)
        return nil
    end
    clone.Parent = parent
    return clone
end
