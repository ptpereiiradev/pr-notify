local notificationId = 0

local function normalizeType(notificationType)
    local allowed = {
        success = true,
        error = true,
        warning = true,
        info = true
    }

    if allowed[notificationType] then
        return notificationType
    end

    return 'info'
end

local function notify(message, notificationType, duration, title)
    if type(message) ~= 'string' or message == '' then
        return
    end

    notificationId = notificationId + 1

    SendNUIMessage({
        action = 'showNotification',
        id = notificationId,
        title = title or 'Notificação',
        message = message,
        type = normalizeType(notificationType),
        duration = tonumber(duration) or 5000
    })
end

-- Uso: exports['rp_notifications']:Notify('Mensagem', 'success', 5000, 'Sucesso')
exports('Notify', notify)

-- Uso: TriggerEvent('rp_notifications:notify', 'Mensagem', 'info', 5000, 'Aviso')
RegisterNetEvent('rp_notifications:notify', function(message, notificationType, duration, title)
    notify(message, notificationType, duration, title)
end)

-- Compatibilidade com outros scripts que usam este padrão.
RegisterNetEvent('notify', function(message, notificationType, duration, title)
    notify(message, notificationType, duration, title)
end)

RegisterCommand('testnotify', function(_, args)
    local notificationType = args[1] or 'success'
    local message = table.concat(args, ' ', 2)

    if message == '' then
        message = 'Esta é uma notificação de teste.'
    end

    notify(message, notificationType, 5000, 'Teste')
end, false)
