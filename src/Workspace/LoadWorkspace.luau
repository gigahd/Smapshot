local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local ClearChildren = require(script.Parent.Parent.Helper.ClearChildren)
local CloneAndParentChildren = require(script.Parent.Parent.Helper.Clones.CloneAndParentChildren)
local CopyPropertiesFromAttributes = require(script.Parent.Parent.Helper.Attributes.CopyPropertiesFromAttributes)

local function GetProtected(): { Instance }
    local protected: { Instance } = { Workspace.Terrain }
    if Workspace.CurrentCamera then
        table.insert(protected, Workspace.CurrentCamera)
    end
    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(protected, player.Character)
        end
    end
    return protected
end

return function(workspaceSnapshot: Folder, keepDirty: boolean?, consume: boolean?, ignoreOnClear: { Instance }?): { Instance }
    local protected = GetProtected()

    if not keepDirty then
        local keep = table.clone(protected)
        if ignoreOnClear then
            table.move(ignoreOnClear, 1, #ignoreOnClear, #keep + 1, keep)
        end
        ClearChildren(Workspace, keep)
    end

    CopyPropertiesFromAttributes(workspaceSnapshot, Workspace, keepDirty)

    local CameraCFrameValue = workspaceSnapshot:FindFirstChild("CameraCFrame")

    if CameraCFrameValue and CameraCFrameValue:IsA("CFrameValue") and Workspace.CurrentCamera then
        Workspace.CurrentCamera.CFrame = CameraCFrameValue.Value
    end

    local children = assert(workspaceSnapshot:FindFirstChild("Children"), `Couldn't find Children in Workspace Snapshot`)
    return CloneAndParentChildren(children, Workspace, keepDirty == true, consume, protected)
end
