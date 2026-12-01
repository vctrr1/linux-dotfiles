# OCR Wayland — Reconhecimento de Texto

Script para capturar uma região da tela, reconhecer o texto presente na imagem (OCR) e copiá-lo automaticamente para a área de transferência.

Desenvolvido utilizando ferramentas nativas do ecossistema Wayland, sem necessidade de Flatpak ou interface gráfica adicional.

## 1. Dependências

Instalar os seguintes pacotes:

sudo pacman -S --needed grim slurp tesseract tesseract-data-por tesseract-data-eng wl-clipboard libnotify

### Função dos pacotes

- `grim`: captura de tela no Wayland.
- `slurp`: seleção de região da tela.
- `tesseract`: mecanismo de reconhecimento de texto (OCR).
- `tesseract-data-por`: dados de reconhecimento em português.
- `tesseract-data-eng`: dados de reconhecimento em inglês.
- `wl-clipboard`: gerenciamento da área de transferência Wayland.
- `libnotify`: notificações do sistema.

## 2. Instalação do script

Copiar o arquivo `ocr-screen.sh` para:

Conceder permissão de execução:

chmod +x ~/.local/bin/ocr-screen.sh

## 4. Configuração do Umbriel

Adicionar o seguinte atalho ao arquivo:

~/.config/umbriel/cfg/keybinds.toml

Adicionar:

"Mod+Shift+O" = { action = "spawn /home/victor/.local/bin/ocr-screen.sh", repeat = false }


## 5. Funcionamento

1. Pressionar `Super + Shift + O`.
2. Selecionar a região desejada da tela.
3. O Grim captura a região selecionada.
4. O Tesseract reconhece o texto em português e inglês.
5. O resultado é copiado automaticamente para a área de transferência.

## Observações

- O processamento do OCR é realizado localmente.
- Não depende de serviços externos.
- Funciona no ambiente Wayland.
- O comando utiliza `por+eng` para reconhecimento simultâneo dos dois idiomas.
- A seleção de região deve ser testada em todos os monitores, especialmente em configurações com diferentes orientações.
