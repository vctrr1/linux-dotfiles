# Voxtype — Reconhecimento de Voz

Configuração do Voxtype para reconhecimento de voz local no Wayland, com aceleração por GPU Vulkan e integração com Quickshell e Umbriel.

## 1. Instalação

Instalar o Voxtype pelo AUR:
paru -S voxtype-bin

Instalar as dependências recomendadas:
sudo pacman -S --needed pipewire-alsa wtype wl-clipboard libnotify

Parao OSD QuickShell:
sudo pacman -S quickshell
voxtype setup osd --status

Para o OSD GTK4, caso necessário:
sudo pacman -S gtk4 gtk4-layer-shell

Observação: o Quickshell é utilizado como frontend OSD nesta configuração.

## 2. Configuração do usuário
O diretório de configuração do Voxtype é:
text
~/.config/voxtype/

Arquivo principal:
text
~/.config/voxtype/config.toml

Restaurar a configuração deste repositório:
mkdir -p ~/.config/voxtype
cp -a voxtype/. ~/.config/voxtype/

## 3. Modelo de reconhecimento
Os modelos são armazenados em:
~/.local/share/voxtype/models/

Após instalar o Voxtype, executar:
voxtype setup model

Selecionar o modelo desejado e aguardar o download.

## 4. Aceleração por GPU
Esta configuração utiliza o backend Vulkan. Para habilitar:
sudo voxtype setup gpu --enable

Verificar o backend:
voxtype setup gpu

O objetivo é utilizar o backend GPU (Vulkan), evitando o processamento exclusivamente pela CPU.

## 5. OSD — Quickshell
O Voxtype detecta automaticamente o Quickshell em sessões Wayland compatíveis. Verificar o estado:
voxtype setup osd --status

Verificar o Quickshell:
qs --version

Para consultar as opções de configuração do OSD:
voxtype setup osd --help

Temas OSD personalizados do usuário devem ser armazenados em:
~/.config/voxtype/osd/

## 6. Serviço systemd
Habilitar o serviço do usuário para iniciar automaticamente:
systemctl --user enable --now voxtype

Verificar o funcionamento:
systemctl --user status voxtype


Consultar logs:
journalctl --user -u voxtype -f

## 7. Integração com Umbriel
O atalho de gravação está configurado no arquivo:

~/.config/umbriel/cfg/keybinds.toml
"Ctrl+Alt+Space" = { action = "spawn voxtype record toggle", repeat = false }

## 8. Verificação geral
Executar:
voxtype setup
voxtype setup gpu
voxtype setup osd --status
voxtype info

Verificar também se o serviço está ativo:
systemctl --user is-active voxtype

Se precisar reiniciar:
systemctl --user restart voxtype

## Observações
- O reconhecimento de voz é realizado localmente com o modelo instalado.
- O backend configurado nesta máquina utiliza Vulkan.
- O OSD utiliza Quickshell.
- O histórico de transcrições não é incluído no backup.
- Os modelos de reconhecimento não são incluídos no repositório.
- A configuração principal é preservada em `~/.config/voxtype/`.
- O atalho de teclado é mantido na configuração do Umbriel.
