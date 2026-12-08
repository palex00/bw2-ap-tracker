TmhmHunt = CustomItem:extend()

function TmhmHunt:init()
    self.code = "opt_goal_tmhm_hunt"
    self.countCode = "opt_tmhm_hunt"
    self.codes = {self.code, self.code .. "_on", self.code .. "_off", self.countCode}
    self:createItem("Goal: TM/HM Hunt", self.codes)
    self.baseImage = "images/events/event_tmhm_hunt.png"
    self.minCount = 0
    self.maxCount = 101
    self:setActive(false)
    self:setStage(60)
    self:updateIcon()
end

function TmhmHunt:setActive(active)
    self:setProperty("active", active)
end

function TmhmHunt:getActive()
    return self:getProperty("active")
end

function TmhmHunt:setStage(stage)
    self:setProperty("stage", math.max(self.minCount, math.min(self.maxCount, stage)))
end

function TmhmHunt:getStage()
    return self:getProperty("stage")
end

function TmhmHunt:updateIcon()
    self.ItemInstance.Icon = self.baseImage
    if self:getActive() then
        self.ItemInstance.Name = "Goal: TM/HM Hunt - ON (" .. self:getStage() .. " required)"
        self.ItemInstance.IconMods = ""
        self.ItemInstance:SetOverlay(tostring(math.floor(self:getStage())))
    else
        self.ItemInstance.Name = "Goal: TM/HM Hunt - OFF"
        self.ItemInstance.IconMods = "@disabled"
        self.ItemInstance:SetOverlay("")
    end
    self.ItemInstance:SetOverlayBackground("#000000")
end

function TmhmHunt:onLeftClick()
    if not self:getActive() then
        self:setActive(true)
    elseif self:getStage() >= self.maxCount then
        self:setStage(self.minCount)
    else
        self:setStage(self:getStage() + 1)
    end
end

function TmhmHunt:onRightClick()
    if not self:getActive() then
        self:setActive(true)
    elseif self:getStage() <= self.minCount then
        self:setStage(self.maxCount)
    else
        self:setStage(self:getStage() - 1)
    end
end

function TmhmHunt:onMiddleClick()
    self:setActive(not self:getActive())
end

function TmhmHunt:canProvideCode(code)
    for _, c in ipairs(self.codes) do
        if c == code then
            return true
        end
    end
    return false
end

function TmhmHunt:providesCode(code)
    local active = self:getActive()
    if code == self.code or code == self.code .. "_on" then
        return active and 1 or 0
    elseif code == self.code .. "_off" then
        return active and 0 or 1
    elseif code == self.countCode then
        return self:getStage()
    end
    return 0
end

function TmhmHunt:save()
    return {active = self:getActive(), stage = self:getStage()}
end

function TmhmHunt:load(data)
    if data["active"] ~= nil then
        self:setActive(data["active"])
    end
    if data["stage"] ~= nil then
        self:setStage(data["stage"])
    end
    self:updateIcon()
    return true
end

function TmhmHunt:propertyChanged(key, value)
    if key == "active" or key == "stage" then
        self:updateIcon()
    end
end
