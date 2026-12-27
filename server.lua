-- Envia uma notificação para um jogador específico.
-- Uso noutro recurso: TriggerEvent('pr-notify:notifyPlayer', playerId, 'Mensagem', 'success', 5000, 'Título')
RegisterNetEvent('pr-notify:notifyPlayer', function(target, message, notificationType, duration, title)
    local sourcePlayer = source
    local targetPlayer = tonumber(target)

    if not targetPlayer or not GetPlayerName(targetPlayer) then
        return
    end

    TriggerClientEvent('pr-notify:notify', targetPlayer, message, notificationType, duration, title)
end)

-- Envia uma notificação para todos os jogadores.
-- Uso: TriggerEvent('pr-notify:notifyAll', 'Servidor reiniciado.', 'warning')
RegisterNetEvent('pr-notify:notifyAll', function(message, notificationType, duration, title)
    TriggerClientEvent('pr-notify:notify', -1, message, notificationType, duration, title)
end)
