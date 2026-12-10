dofile("$CONTENT_632be32f-6ebd-414e-a061-d45906ae4dc6/Scripts/Config.lua")

---@class ToolTest : ToolClass
ToolTest = class()

---@param self ShapeClass
local function environmentHook(self)
    return {
        sc = {
            getTest = function () return sm.scrapcomputers.componentManager.getComponentsSimplified("ComponentTest", self.interactable) end
        }
    }
end

table.insert(sm.scrapcomputers.environmentManager.environmentHooks, environmentHook)

function ToolTest:server_onCreate()
    sm.scrapcomputers.config.initConfig()
    sm.scrapcomputers.config.createConfig("test_config", "Test Configuration", "HahaYes", false, {"Test 1", "Test2"})
end
