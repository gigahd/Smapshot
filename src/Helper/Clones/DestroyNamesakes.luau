return function(parent: Instance, name: string, keep: { [Instance]: true })
    for _, existing in parent:GetChildren() do
        if existing.Name == name and not keep[existing] then
            existing:Destroy()
        end
    end
end
