# OPL Video Manager: informações técnicas

Detalhes para quem mantém este repositório, faz temas ou quer usar os vídeos em outro programa. Para instalar e
usar, veja o [README](README.md).

## Estrutura

| Caminho | O que é |
|---|---|
| `videos/<letra>/` | os vídeos; `videos/0-9/` para nomes que começam com número ou símbolo |
| `indice.txt` | lista de todos os vídeos: `caminho|tamanho em bytes` por linha, em ordem alfabética |
| `opl/OPNPS2LD.ELF` | o OPL com vídeos (Open PS2 Loader v1.1.0 modificado) |
| `opl/versao.txt` | versão, data, tamanho e SHA-256 do ELF |
| `opl/LICENSE` | licença do OPL (Academic Free License 3.0) |
| `scripts/atualizar_indice.ps1` | organiza vídeos novos por letra e refaz o `indice.txt` |
| `scripts/publicar_opl.ps1` | coloca uma versão nova do OPL em `opl/` e refaz o `versao.txt` |
| `scripts/enviar.ps1` | envia ao GitHub um commit por vez (para envios grandes) |
| `docs/` | imagens do README |

Os vídeos ficam em subpastas por letra porque o site do GitHub só lista 1.000 arquivos por pasta.

## Os vídeos

| | |
|---|---|
| Formato | MP4 (H.264 + AAC), 320×240, ~40 s, de 0,5 a 1 Mbps, ~3 MB cada |
| Nomes | padrão Redump/No-Intro: `Nome do Jogo (Região).mp4`, por exemplo `Resident Evil 4 (USA).mp4` |
| Total | 3.582 vídeos, ~11,5 GB |

O OPL não toca MP4: cada vídeo é convertido para `.opv` e gravado na pasta `ART` do dispositivo, ao lado da capa,
com o código do jogo no nome: `ART/SLUS_211.34_VID.opv` junto de `ART/SLUS_211.34_COV.jpg`. O Multi Tools OPL faz
isso sozinho.

O `.opv` tem um cabeçalho de 32 bytes (`OPLV`, versão 1, flags com o bit 1 indicando áudio, largura, altura,
fps como numerador e denominador, quadros, taxa de amostragem, canais, bits e maior pacote), seguido de um pacote por quadro: `[u32 tamanho do JPEG][u32 tamanho do áudio]`, o
JPEG do quadro e o áudio em PCM s16le. O padrão do Multi Tools OPL é 256 px de largura, 20 fps, 30 s, JPEG
qualidade 5 e áudio mono de 22.050 Hz, o que dá cerca de 150 KB/s, ou ~4,5 MB por jogo.

## Usar os vídeos em outro programa

- **Lista:** `https://raw.githubusercontent.com/Guga-Tavinho/OPL-Video-Manager/main/indice.txt`. É um arquivo só,
  sem o limite de 60 consultas por hora da API do GitHub.
- **Download:** `https://raw.githubusercontent.com/Guga-Tavinho/OPL-Video-Manager/main/<caminho do indice>`, com
  espaços e parênteses codificados (`%20`, `%28`, `%29`).
- **Associar ao jogo:** o código do jogo (por exemplo, SLUS-21134) leva ao título pelo banco do PCSX2
  (`GameIndex.yaml`). Compare esse título com o nome do arquivo sem a região, ignorando maiúsculas, pontuação e
  artigos (`The`, `A`, `An`), com `&` valendo `and`. Exemplo: `Bard's Tale, The (USA)` → `bardstale`. A região
  (`USA`, `Europe`, `Japan`...) desempata as versões. Com esse método, cerca de 3.000 dos vídeos casam pelo nome
  exato com algum jogo do banco.

## O OPL com vídeos

O `opl/versao.txt` tem uma chave por linha:

```
versao=1.1.0-videos
data=2026-12-11
arquivo=OPNPS2LD.ELF
tamanho=3578908
sha256=28d184a6...
notas=texto mostrado na ferramenta
```

O Multi Tools OPL compara esse SHA-256 com o do `OPNPS2LD.ELF` que está no pendrive (`mass:/OPNPS2LD.ELF`) ou no
HD (`hdd0:/+OPL/OPNPS2LD.ELF`) para dizer se o OPL está atualizado. Ele também confere o arquivo baixado e o
gravado.

Opções novas do OPL, em **Configurações → Áudio**, também gravadas no `conf_opl.cfg`:

| Opção | Chave no `conf_opl.cfg` |
|---|---|
| Vídeos dos Jogos | `enable_video` |
| Som dos Vídeos | `video_sound` |
| Volume dos Vídeos | `video_volume` |

Os vídeos funcionam nos modos USB/BDM, HDD e SMB (rede) e são lidos da pasta `ART` do mesmo dispositivo das capas.

### Para quem faz temas

O elemento `ItemVideo` toca o vídeo do jogo selecionado:

```
main9:
	type=ItemVideo
	toggle=1          # 1 = só no modo vídeo (L3/R3), no lugar da capa; 0 = sempre aparece (padrão)
	x=-166
	y=-295
	width=320         # só a largura: a altura segue a proporção do vídeo
	pattern=VID       # sufixo do arquivo: ART/<ID>_VID.opv (padrão VID)
	delay=0           # quadros parados no jogo antes de tocar (padrão 30, além do atraso do dispositivo)
	sound=1           # 0 = mudo
	overlay=frame     # opcional: moldura por cima, com overlay_ulx/uly/urx/ury/llx/lly/lrx/lry como no ItemCover
```

Com `toggle=1`, enquanto o vídeo está na tela, o `ItemCover` e o `ItemIcon` não são desenhados. Se o jogo não
tiver vídeo, a capa continua aparecendo. Com `toggle=0`, o vídeo toca sempre que o jogo fica selecionado, como
no `info16` do tema padrão, que cobre o primeiro screenshot da tela de informações.

O elemento `MediaHint` mostra a dica de L3/R3 embaixo da capa, só quando o jogo tem vídeo:

```
main10:
	type=MediaHint
	style=icons       # icons = [L3] Capa / Vídeo [R3], com o modo atual destacado; text = "L3/R3: trocar capa/vídeo"
	x=-109
	y=-122
	pattern=VID       # sufixo do vídeo, como no ItemVideo
```

Os ícones `L3.png` e `R3.png` podem ser trocados pelo tema, como os outros ícones de botão.

## Manutenção (dono do repositório)

### Adicionar ou trocar vídeos

1. Coloque o `.mp4` em `videos/`, com o nome `Nome do Jogo (Região).mp4`. Um vídeo com o mesmo nome é substituído.
2. Rode o script, que move o vídeo para a pasta da letra e atualiza o `indice.txt`:
   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\atualizar_indice.ps1
   ```
3. Faça o commit e o push pelo GitHub Desktop.

Para o vídeo ficar bom no PS2: 320×240 ou maior, de 20 a 60 s, sem tela preta nem logos no começo, até 20 MB.

### Publicar uma versão nova do OPL

```powershell
powershell -ExecutionPolicy Bypass -File scripts\publicar_opl.ps1 -Elf ..\build\OPNPS2LD.ELF -Versao 1.1.1-videos -Notas "o que mudou"
```

Depois faça o commit e o push. Na próxima verificação, o Multi Tools OPL oferece **Atualizar OPL**.

### Envios grandes

O GitHub recusa um push maior que 2 GB. Para enviar muitos vídeos de uma vez, faça commits de até ~1 GB e envie
com o script, que manda um commit por vez e, se a conexão cair, continua de onde parou:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\enviar.ps1
```

Os vídeos ficam direto no git, sem Git LFS, porque o LFS gratuito tem só 1 GB de espaço e de banda por mês. O
repositório passa de 10 GB, acima dos 5 GB que o GitHub recomenda.
