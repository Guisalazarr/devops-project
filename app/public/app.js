async function carregarMensagem() {
    try {
        const response = await fetch('/api/hello');
        const data = await response.json();

        document.getElementById('message').textContent =
            data.message;
        document.getElementById('version').textContent =
            `Versão: ${data.version}`;
    } catch (error) {
        document.getElementById('message').textContent =
            'Erro ao carregar API';
    }
}

async function carregarStatus() {
    try {
        const response = await fetch('/health');
        const data = await response.json();

        document.getElementById('health').innerHTML =
            `<span class="status">${data.status.toUpperCase()}</span>`;

        document.getElementById('timestamp').textContent =
            `Última verificação: ${new Date(data.timestamp).toLocaleString('pt-BR')}`;
    } catch (error) {
        document.getElementById('health').textContent =
            'Serviço indisponível';
    }
}

carregarMensagem();
carregarStatus();

setInterval(carregarStatus, 10000);