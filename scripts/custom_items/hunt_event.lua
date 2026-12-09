HuntEvent = CustomItem:extend()

function HuntEvent:init(event, option, name)
    self.event = event
    self.option = option
    self.baseName = name
    self.code = event .. "_hunt"
    self:createItem(name, {self.code})
    self.ItemInstance.Icon = "images/events/" .. event .. ".png"
    self:updateIcon()
end

function HuntEvent:updateIcon()
    local mods = has(self.event) and "" or "@disabled"
    if has(self.option .. "_on") then
        self.ItemInstance.Name = self.baseName
    else
        self.ItemInstance.Name = self.baseName .. " (not a valid target)"
        mods = (mods == "" and "" or mods .. ",") .. "overlay|images/events/overlay_no.png"
    end
    self.ItemInstance.IconMods = mods
end

function HuntEvent:onLeftClick()
    local obj = Tracker:FindObjectForCode(self.event)
    obj.Active = not obj.Active
end

function HuntEvent:onRightClick()
    Tracker:FindObjectForCode(self.event).Active = false
end

function HuntEvent:canProvideCode(code)
    return code == self.code
end

function HuntEvent:providesCode(code)
    if code == self.code and has(self.event) then
        return 1
    end
    return 0
end
