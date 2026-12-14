return function(parent: Instance, ignore: { Instance }?)
    if not ignore or #ignore == 0 then
        parent:ClearAllChildren()
        return
    end

    local keep: { [Instance]: true } = {}
    for _, instance in ignore do
        keep[instance] = true
    end

    for _, child in parent:GetChildren() do
        if not keep[child] then
            child:Destroy()
        end
    end
end
