# OPL Video Manager

Vídeos curtos de apresentação de **jogos de PlayStation 2**, para o menu do **OPL (Open PS2 Loader)** com vídeos.
Na lista de jogos do OPL modificado, **R3** troca a capa pelo vídeo do jogo, que toca em loop com som, e **L3**
volta para a capa.

São **3.582 vídeos**, um por jogo ou disco, com cerca de **11,5 GB** no total.
O OPL modificado está na pasta [`opl/`](#o-opl-com-vídeos).

| | |
|---|---|
| Formato | MP4 (H.264 + AAC), 320×240, ~40 s, ~3 MB cada |
| Nomes | padrão Redump/No-Intro: `Nome do Jogo (Região).mp4` |
| Pastas | `videos/<letra>/`, e `videos/0-9/` para nomes que começam com número ou símbolo |
| Lista | [`indice.txt`](indice.txt): `caminho|tamanho` de cada vídeo |

Exemplo: [`videos/R/Resident Evil 4 (USA).mp4`](videos/R/Resident%20Evil%204%20(USA).mp4)

## O OPL com vídeos

A pasta [`opl/`](opl) tem o **OPL modificado** que toca esses vídeos: o
[Open PS2 Loader v1.1.0](https://github.com/ps2homebrew/open-ps2-loader) com o vídeo do jogo no menu.

| Arquivo | O que é |
|---|---|
| [`opl/OPNPS2LD.ELF`](opl/OPNPS2LD.ELF) | o OPL, pronto para o PS2 |
| [`opl/versao.txt`](opl/versao.txt) | versão, tamanho e SHA-256, que o Multi Tools OPL usa para saber se o OPL do pendrive/HD está atualizado |
| [`opl/LICENSE`](opl/LICENSE) | licença do OPL (Academic Free License 3.0) |

- Na lista de jogos, **R3** troca a capa pelo vídeo, que toca em loop com som, e **L3** volta para a capa.
- Em **Configurações → Áudio** há as opções *Vídeos dos Jogos*, *Som dos Vídeos* e *Volume dos Vídeos*.
- O vídeo é lido da pasta `ART` do dispositivo, como `ART/SLUS_211.34_VID.opv`, ao lado da capa.

**Instalar:** no Multi Tools OPL, use **Instalar OPL**. Ele baixa o OPL daqui, confere o SHA-256 e copia para o
pendrive (`mass:/OPNPS2LD.ELF`) ou para o HD do PS2 (`hdd0:/+OPL/OPNPS2LD.ELF`). No PS2, abra pelo wLaunchELF,
ou aponte o FMCB/PS2BBL para esse arquivo. À mão, basta copiar o `OPNPS2LD.ELF`, como o OPL original.

**Publicar uma versão nova** (dono do repositório):

```powershell
powershell -ExecutionPolicy Bypass -File scripts\publicar_opl.ps1 -Elf ..\build\OPNPS2LD.ELF -Versao 1.1.1-videos
```

Depois faça o commit e o push. Na próxima verificação, o Multi Tools OPL oferece **Atualizar OPL**.

## Como usar

### Com o Multi Tools OPL (recomendado)

O **Multi Tools OPL** é um programa para Windows que:

- lê os jogos do pendrive, do HD interno do PS2 ou da pasta de rede;
- acha o vídeo de cada jogo aqui, pelo título e pela região;
- converte o vídeo para o formato do PS2 (`.opv`) e grava na pasta `ART`.

Basta clicar em **Associar vídeos automaticamente**. O programa pode ficar aqui no repositório ou num repositório
próprio; este README ganha o link quando ele for publicado.

### À mão

1. Baixe o vídeo do jogo daqui, pelo botão *Download raw* do arquivo.
2. Converta com o `opv_convert.py` do OPL modificado, informando o código do jogo:
   ```powershell
   python opv_convert.py "Resident Evil 4 (USA).mp4" --game-id SLUS_211.34 --art-dir E:\ART
   ```
3. O vídeo fica em `ART\SLUS_211.34_VID.opv`, ao lado da capa (`SLUS_211.34_COV.jpg`).

## Para programas: como achar e baixar um vídeo

- **Lista**: `https://raw.githubusercontent.com/Guga-Tavinho/OPL-Video-Manager/main/indice.txt`. É um arquivo
  só, sem o limite de 60 consultas por hora da API do GitHub.
- **Download**: `https://raw.githubusercontent.com/Guga-Tavinho/OPL-Video-Manager/main/<caminho do indice>`,
  com espaços e parênteses codificados (`%20`, `%28`, `%29`).
- **Associar ao jogo**: compare o título do jogo com o nome do arquivo sem a região, ignorando maiúsculas,
  pontuação e artigos (`The`, `A`). Exemplo: `Bard's Tale, The (USA)` → `bardstale`. Use a região
  (`USA`, `Europe`, `Japan`...) para escolher entre versões. O código do jogo (SLUS-21134) leva ao título pelo
  banco do PCSX2 (`GameIndex.yaml`).

## Adicionar ou trocar vídeos

1. Coloque o `.mp4` em `videos/`, com o nome no padrão `Nome do Jogo (Região).mp4`. Se já existir um vídeo com
   esse nome, ele é substituído.
2. Rode o script abaixo, que move o vídeo para a pasta da letra e atualiza o `indice.txt`:
   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\atualizar_indice.ps1
   ```
3. Faça o commit e o push, mantendo cada push abaixo de 2 GB.

Para o vídeo ficar bom no PS2: 320×240 ou maior, de 20 a 60 s, sem tela preta nem logos no começo. Até
20 MB por arquivo.

## Primeiro envio (para o dono do repositório)

1. Em <https://github.com/new>, crie o repositório `OPL-Video-Manager` **vazio**: público e sem README,
   licença ou .gitignore.
2. Na pasta do repositório, rode o script de envio. Na primeira vez, o Git abre o navegador para você entrar
   na conta do GitHub.

O GitHub recusa um push maior que 2 GB, então os vídeos já estão em commits de até ~1 GB. O script envia um
por vez e, se a conexão cair, continua de onde parou:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\enviar.ps1 https://github.com/Guga-Tavinho/OPL-Video-Manager.git
```

Os vídeos são guardados direto no git, sem Git LFS: o LFS gratuito tem só 1 GB de espaço e de banda por mês.

## Aviso

Os vídeos são trechos curtos de gameplay e apresentação, que pertencem às empresas donas de cada jogo. Estão
aqui só como prévia, para o menu de quem já tem os jogos. Se você é dono de algum conteúdo e quer que ele saia
daqui, abra uma *issue*.
