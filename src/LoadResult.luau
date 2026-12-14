local Workspace = game:GetService("Workspace")

--[=[
    @class LoadResult

    Returned by [Smapshot.Load]. Holds what each section placed into the game.
]=]
local LoadResult = {}
LoadResult.__index = LoadResult

export type Section = "terrain" | "instances" | "lighting" | "workspace" | "music" | "material"

type Fields = {
    snapshot: Folder,
    terrain: Region3?,
    instances: { Instance }?,
    lighting: { Instance }?,
    workspace: { Instance }?,
    music: { Instance }?,
    material: { Instance }?,
    _clearTerrainOnUnload: boolean,
}

export type LoadResult = typeof(setmetatable({} :: Fields, LoadResult))

local INSTANCE_SECTIONS: { Section } = { "instances", "lighting", "workspace", "music", "material" }

function LoadResult.new(fields: Fields): LoadResult
    return setmetatable(fields, LoadResult)
end

--[=[
    Unloads a single section.
]=]
function LoadResult.UnloadSection(self: LoadResult, section: Section)
    if section == "terrain" then
        local region = self.terrain
        if not region then
            return
        end
        if self._clearTerrainOnUnload then
            Workspace.Terrain:Clear()
        else
            Workspace.Terrain:FillRegion(region, 4, Enum.Material.Air)
        end
        self.terrain = nil
        return
    end

    assert(table.find(INSTANCE_SECTIONS, section), `{section} is not a valid LoadResult section`)
    local fields = self :: any
    local placed: { Instance }? = fields[section]
    if not placed then
        return
    end
    for _, instance in placed do
        instance:Destroy()
    end
    fields[section] = nil
end

--[=[
    Unloads every section.
]=]
function LoadResult.Unload(self: LoadResult)
    self:UnloadSection("terrain")
    for _, section in INSTANCE_SECTIONS do
        self:UnloadSection(section :: Section)
    end
end

--[=[
    Alias for [LoadResult:Unload].
]=]
function LoadResult.Destroy(self: LoadResult)
    self:Unload()
end

return LoadResult
