Atlanta.Functions.Logger = function(self: table, call_type: number, function_name: string, text: string)
    if call_type == 1 then
        return warn("[DEBUG|".. function_name.. "|".. os.date("%I:%M%p").. "] ".. text)
    elseif call_type == 2 then
        return warn("[ERROR|".. function_name.. "|".. os.date("%I:%M%p").. "] ".. text)
    end
end

Atlanta.Functions.CanCallFunction = function(self: table, call_type: string)
    if call_type:lower() == 'general' then
        if game.Players.LocalPlayer and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
            return true
        end
        return false
    elseif call_type:lower() == 'aimbot' then
        if game.Players.LocalPlayer and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character:FindFirstChild('Basketball') then
            return true
        end
        return false
    else
        Atlanta.Functions:Logger(2, "Atlanta.Functions.CanCallFunction", "Invalid call_type")
        return nil
    end
end

Atlanta.Functions.FetchClient = function(self: table)
    if not Atlanta.Functions.CanCallFunction('general') then return end

    local client = {}
    client.client = game.Players.LocalPlayer
    client.humanoid = client.client.Character
    client.rootpart = client.client.Character.HumanoidRootPart

    return client
end
