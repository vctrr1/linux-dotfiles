1. INSTALAÇÃO

Instalar Voxtype pelo AUR:
    paru -S voxtype-bin

Dependências usadas na configuração:
    sudo pacman -S pipewire-alsa wtype wl-clipboard libnotify

Quickshell é necessário para o OSD nativo:
    sudo pacman -S quickshell

Verificar:
    voxtype --version
    qs --version
    echo $XDG_SESSION_TYPE

2. CONFIGURAR MODELO E IDIOMA

Executar o assistente:
    voxtype configure
    voxtype setup model

No seletor de modelos, escolher:
    large-v3-turbo

O arquivo do modelo usado ficou em:
    ~/.local/share/voxtype/models/ggml-large-v3-turbo.bin

Editar, se necessário:
    ~/.config/voxtype/config.toml

Configuração principal:
    [whisper]
    model = "large-v3-turbo"
    language = "pt"
    translate = false
    mode = "local"

3. HABILITAR ACELERAÇÃO GPU (VULKAN)

Executar:
    sudo voxtype setup gpu --enable

Verificar:
    voxtype setup gpu

A configuração testada identificou a RX 6750 XT (AMD Navi 22) e o backend
Vulkan. O log do Voxtype confirmou carregamento do modelo na GPU.

4. SERVIÇO EM SEGUNDO PLANO

Habilitar e iniciar o serviço do usuário:
    systemctl --user enable --now voxtype

Verificar:
    systemctl --user status voxtype

Reiniciar após alterações no config.toml:
    systemctl --user restart voxtype

5. ATALHO GLOBAL NO UMBRIEL

O listener interno de hotkey do Voxtype foi desativado porque falhou ao
acessar /dev/input/event*. Não adicionar o usuário ao grupo input apenas
para contornar isso.

No arquivo de configuração de atalhos do Umbriel, adicionar:
    "Ctrl+Alt+Space" = { action = "spawn voxtype record toggle", repeat = false }

No config.toml do Voxtype, manter o hotkey interno desativado:
    [hotkey]
    enabled = false
    key = "SCROLLLOCK"
    modifiers = []
    mode = "toggle"

Atenção: não deixar chaves enabled duplicadas dentro da mesma seção TOML.

Teste manual:
    voxtype record toggle

6. OSD NATIVO COM QUICKSHELL

Configuração usada em ~/.config/voxtype/config.toml:
    [osd]
    frontend = "auto"
    style = "capsule"

O layout da cápsula é:
    layout = "pill"

Configurações visuais adicionais podem incluir posição, largura, altura e
margem. O setup testado usou:
    enabled = true
    position = "bottom-center"
    width_px = 400
    height_px = 48
    margin_px = 24

Depois de alterar o OSD:
    systemctl --user restart voxtype

Verificar frontend:
    voxtype setup osd --status

Ver estilos disponíveis e o ativo:
    voxtype info styles

Trocar estilo (exemplo):
    voxtype config set osd.style aura
    systemctl --user restart voxtype

Voltar para capsule:
    voxtype config set osd.style capsule
    systemctl --user restart voxtype

7. VRAM / JOGOS — OPÇÕES OPCIONAIS

No bloco [whisper], existem estas opções:
    on_demand_loading = false
    gpu_isolation = false

A ideia é evitar manter o modelo residente na GPU quando não estiver
transcrevendo. Para experimentar isolamento de GPU:
    voxtype config set whisper.gpu_isolation true
    systemctl --user restart voxtype


8. DIAGNÓSTICO RÁPIDO

Estado do serviço:
    systemctl --user status voxtype

Log recente:
    journalctl --user -u voxtype -n 80 --no-pager

Configuração do OSD:
    voxtype setup osd --status
    voxtype info styles

Teste de gravação:
    voxtype record toggle

Recarregar configuração:
    systemctl --user restart voxtype

9. CAMINHOS IMPORTANTES

Configuração:
    ~/.config/voxtype/config.toml

Modelos:
    ~/.local/share/voxtype/models/

Histórico:
    ~/.local/share/voxtype/history/

