# Tavinho PS2 Videos

Vídeos curtos de apresentação de **jogos de PlayStation 2**, para o menu do **OPL (Open PS2 Loader)** com vídeos.
Na lista de jogos do OPL modificado, **R3** troca a capa pelo vídeo do jogo, que toca em loop com som, e **L3**
volta para a capa.

São **3.582 vídeos**, um por jogo ou disco, com cerca de **11,5 GB** no total.

| | |
|---|---|
| Formato | MP4 (H.264 + AAC), 320×240, ~40 s, ~3 MB cada |
| Nomes | padrão Redump/No-Intro: `Nome do Jogo (Região).mp4` |
| Pastas | `videos/<letra>/`, e `videos/0-9/` para nomes que começam com número ou símbolo |
| Lista | [`indice.txt`](indice.txt): `caminho|tamanho` de cada vídeo |

Exemplo: [`videos/R/Resident Evil 4 (USA).mp4`](videos/R/Resident%20Evil%204%20(USA).mp4)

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

- **Lista**: `https://raw.githubusercontent.com/Guga-Tavinho/Tavinho-PS2-Videos/main/indice.txt`. É um arquivo
  só, sem o limite de 60 consultas por hora da API do GitHub.
- **Download**: `https://raw.githubusercontent.com/Guga-Tavinho/Tavinho-PS2-Videos/main/<caminho do indice>`,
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

1. Em <https://github.com/new>, crie o repositório `Tavinho-PS2-Videos` **vazio**: público e sem README,
   licença ou .gitignore.
2. Na pasta do repositório, rode o script de envio. Na primeira vez, o Git abre o navegador para você entrar
   na conta do GitHub.

O GitHub recusa um push maior que 2 GB, então os vídeos já estão em commits de até ~1 GB. O script envia um
por vez e, se a conexão cair, continua de onde parou:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\enviar.ps1 https://github.com/Guga-Tavinho/Tavinho-PS2-Videos.git
```

Os vídeos são guardados direto no git, sem Git LFS: o LFS gratuito tem só 1 GB de espaço e de banda por mês.

## Aviso

Os vídeos são trechos curtos de gameplay e apresentação, que pertencem às empresas donas de cada jogo. Estão
aqui só como prévia, para o menu de quem já tem os jogos. Se você é dono de algum conteúdo e quer que ele saia
daqui, abra uma *issue*.
