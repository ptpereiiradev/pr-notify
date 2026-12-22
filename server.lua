-- Envia uma notificação para um jogador específico.
-- Uso noutro recurso: TriggerEvent('rp_notifications:notifyPlayer', playerId, 'Mensagem', 'success', 5000, 'Título')
RegisterNetEvent('rp_notifications:notifyPlayer', function(target, message, notificationType, duration, title)
    local sourcePlayer = source
    local targetPlayer = tonumber(target)

    if not targetPlayer or not GetPlayerName(targetPlayer) then
        return
    end

    TriggerClientEvent('rp_notifications:notify', targetPlayer, message, notificationType, duration, title)
end)

-- Envia uma notificação para todos os jogadores.
-- Uso: TriggerEvent('rp_notifications:notifyAll', 'Servidor reiniciado.', 'warning')
RegisterNetEvent('rp_notifications:notifyAll', function(message, notificationType, duration, title)
    TriggerClientEvent('rp_notifications:notify', -1, message, notificationType, duration, title)
end)
