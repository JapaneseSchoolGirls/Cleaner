local Toothbrush  = {}
Toothbrush.__index = Toothbrush


function Toothbrush.Bathroom()
    local self =  setmetatable({
        _Actions = {},
        _Running = {},
    }, Toothbrush)
    return self
end


function Toothbrush:Extract()
    local Actions = self._Actions
    local RunningConnections = self._Running
    return Actions, RunningConnections
end


function Toothbrush:Check(Connection : RBXScriptConnection)
    return self._Running[Connection]
end

function Toothbrush:Brush(Method : Any?)
    if self._Actions[Method] then
        return self._Actions[Method]
    else
        self._Actions[#self._Actions + 1] = Method

        if typeof(Method) == "RBXScriptConnection" then
            self._Running[Method]  = true
        end

        return Method
    end
end

function Toothbrush:Clean(Toothbrush : Any?)
    assert(not self._Actions[Toothbrush], "Not Found") 
    

    if typeof(Toothbrush) == "RBXScriptConnection" then
        self._Running[Toothbrush] = false
        self._Running[Toothbrush] = nil
        Toothbrush:Disconnect()
    elseif typeof(Toothbrush) == "Instance" then
        Toothbrush:Destroy()
        
    elseif typeof(Toothbrush) == "AnimationTrack" then
        Toothbrush:Stop()
    else
        warn("Method of destroying not a thing.")
    end

    self._Actions[Toothbrush] = nil
end



function Toothbrush:DeepClean()
    for _, Mouth in pairs(self._Actions) do
        self:Clean(Mouth)
    end

    self._Actions = {}
    self._Running = {}
end

--@Alies
Toothbrush.Remove = Toothbrush.Clean
Toothbrush.RemoveAll = Toothbrush.DeepClean



return Toothbrush
