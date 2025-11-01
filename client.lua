-- Tutoriel pour le configurer 
-- https://www.youtube.com/watch?v=LMwO_c_JX-g&t=344s

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(100)
        --This is the Application ID 
        SetDiscordAppId(DiscordApp)

        --Here you will have to put the image name for the "large" icon.
        SetDiscordRichPresenceAsset('imgName')

        --(11-11-2018) New Natives:

        --Here you can add hover text for the "large" icon.
        SetDiscordRichPresenceAssetText('Nom du serveur')

        --Here you will have to put the image name for the "small" icon.
        SetDiscordRichPresenceAssetSmall('imgName')

        --Here you can add hover text for the "small" icon.
        SetDiscordRichPresenceAssetSmallText('')

        --link button
        SetDiscordRichPresenceAction(0, "label", "link")
        SetDiscordRichPresenceAction(1, "Nous rejoindre", "fivem://connect/team-project.fr:30120") --exemple

        local players = {}
        for _,player in ipairs(GetActivePlayers()) do
            table.insert(players, player)
        end
        maxClients = GetActivePlayers()
        SetRichPresence(--[[GetPlayerName(PlayerId() .. " - "..]] #players .." / 32")--)

        --It updates every one minute just in case.
        Citizen.Wait(60000)
    end
end)