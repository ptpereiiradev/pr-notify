const container = document.getElementById('notifications');
const timers = new Map();
let audioContext;

const icons = {
    success: '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 12.5 9.2 17 19 7"/></svg>',
    error: '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="m7 7 10 10M17 7 7 17"/></svg>',
    warning: '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 4 21 19H3L12 4Z"/><path d="M12 9v4M12 16.5v.1"/></svg>',
    info: '<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8.5"/><path d="M12 11v5M12 8.2v.1"/></svg>'
};

function playNotificationSound(type) {
    try {
        audioContext ||= new (window.AudioContext || window.webkitAudioContext)();

        if (audioContext.state === 'suspended') {
            audioContext.resume();
        }

        const oscillator = audioContext.createOscillator();
        const gain = audioContext.createGain();
        const now = audioContext.currentTime;
        const frequencies = {
            success: [520, 700],
            error: [220, 165],
            warning: [390, 320],
            info: [440, 560]
        };
        const [startFrequency, endFrequency] = frequencies[type] || frequencies.info;

        oscillator.type = 'sine';
        oscillator.frequency.setValueAtTime(startFrequency, now);
        oscillator.frequency.exponentialRampToValueAtTime(endFrequency, now + 0.11);
        gain.gain.setValueAtTime(0.0001, now);
        gain.gain.exponentialRampToValueAtTime(0.055, now + 0.015);
        gain.gain.exponentialRampToValueAtTime(0.0001, now + 0.16);
        oscillator.connect(gain);
        gain.connect(audioContext.destination);
        oscillator.start(now);
        oscillator.stop(now + 0.17);
    } catch (_) {
        // O áudio é opcional; a notificação continua a funcionar sem som.
    }
}

function removeNotification(element, id) {
    if (!element || !element.isConnected) return;

    element.classList.add('leaving');
    window.setTimeout(() => {
        element.remove();
        timers.delete(id);
    }, 250);
}

function showNotification(data) {
    const type = ['success', 'error', 'warning', 'info'].includes(data.type)
        ? data.type
        : 'info';
    const duration = Math.max(Number(data.duration) || 5000, 1000);
    const id = data.id ?? `${Date.now()}-${Math.random()}`;

    playNotificationSound(type);

    const element = document.createElement('article');
    element.className = `notification ${type}`;
    element.dataset.id = id;
    element.innerHTML = `
        <div class="icon">${icons[type]}</div>
        <div class="content">
            <h2 class="title"></h2>
            <p class="message"></p>
        </div>
        <div class="progress"></div>
    `;

    element.querySelector('.title').textContent = data.title || 'Notificação';
    element.querySelector('.message').textContent = data.message || '';
    element.querySelector('.progress').style.animationDuration = `${duration}ms`;
    container.appendChild(element);

    const timer = window.setTimeout(() => removeNotification(element, id), duration);
    timers.set(id, timer);
}

window.addEventListener('message', (event) => {
    if (event.data?.action === 'showNotification') {
        showNotification(event.data);
    }
});
