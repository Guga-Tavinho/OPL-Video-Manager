# OPL Video Manager

Veja um **vídeo do jogo** no menu do **OPL (Open PS2 Loader)**, no PlayStation 2, em vez de só a capa.

Na lista de jogos, aperte **L3 ou R3** (afundar um dos analógicos) e a capa vira um vídeo do jogo, que toca em
loop com som. Aperte de novo para voltar à capa.

![Menu do OPL: à esquerda a capa, à direita o vídeo do jogo depois de apertar L3 ou R3](docs/menu_capa_video.jpg)

Aqui você encontra:

- **o OPL com vídeos**, pronto para o PS2;
- **3.582 vídeos de jogos de PS2**, um por jogo ou disco, de várias regiões.

## Do que você precisa

- Um PS2 que já abre programas caseiros, com FreeMcBoot (FMCB), PS2BBL ou FHDB e o **wLaunchELF**.
- Seus jogos num **pendrive**, no **HD interno** do PS2 ou numa **pasta de rede**, como no OPL normal.
- Um PC com Windows, para colocar os vídeos.

## 1. Instale o OPL com vídeos

1. Baixe o arquivo [**OPNPS2LD.ELF**](https://github.com/Guga-Tavinho/OPL-Video-Manager/raw/main/opl/OPNPS2LD.ELF).
2. Copie esse arquivo para o pendrive, fora de qualquer pasta.
3. No PS2, abra o **wLaunchELF**, entre em **mass:** e abra o **OPNPS2LD.ELF**.

Se preferir, configure o FMCB ou o PS2BBL para abrir esse arquivo direto pelo menu.

Ele funciona igual ao OPL que você já conhece, e suas configurações, capas e jogos continuam valendo.

## 2. Coloque os vídeos dos seus jogos

O jeito fácil é o **Multi Tools OPL**, um programa para Windows que será publicado aqui em breve.

1. Ligue o pendrive ou o HD do PS2 no PC e escolha o dispositivo no programa.
2. Clique em **Associar vídeos automaticamente**.

O programa encontra os seus jogos, procura o vídeo de cada um aqui, converte para o formato do PS2 e grava no
lugar certo. Ele também instala ou atualiza o OPL com vídeos, pela opção **Instalar OPL**.

Cada vídeo ocupa cerca de 4,5 MB, ou seja, uns 450 MB para 100 jogos.

## 3. Use no PS2

- **L3 ou R3** alterna entre a capa e o vídeo. A escolha vale para todos os jogos até você trocar de novo, e o
  OPL sempre abre mostrando a capa.
- Embaixo da capa aparece a dica **L3 Capa / Vídeo R3** nos jogos que têm vídeo.
- Na tela de informações do jogo (botão **Quadrado**), o vídeo toca sozinho.
- Em **Configurações → Áudio**, você liga ou desliga os vídeos e escolhe se eles tocam com som e em qual volume.

## Dúvidas

**O vídeo não aparece.** Confira se a opção de vídeos está ligada em **Configurações → Áudio** e se o jogo tem
vídeo: a dica *L3 Capa / Vídeo R3* só aparece quando ele tem. Use o Multi Tools OPL para colocar o vídeo de novo.

**Meu jogo não tem vídeo aqui.** Alguns jogos não têm vídeo nesta coleção. Nesse caso, o OPL continua mostrando
a capa normalmente. Para pedir um vídeo, abra uma *issue* com o nome do jogo e a região.

**Funciona no OPL original?** Não: só esta versão do OPL toca os vídeos. O OPL original ignora os arquivos de
vídeo, então eles não atrapalham.

**Funciona no emulador PCSX2?** Sim, com o HD virtual do emulador.

## Aviso

Os vídeos são trechos curtos de gameplay e de apresentação, e pertencem às empresas donas de cada jogo. Eles estão
aqui só como prévia, para o menu de quem já tem os jogos. Se você é dono de algum conteúdo e quer que ele saia
daqui, abra uma *issue*.

O OPL é um projeto livre da comunidade ([Open PS2 Loader](https://github.com/ps2homebrew/open-ps2-loader)),
distribuído sob a licença [AFL 3.0](opl/LICENSE). Esta é uma versão modificada para tocar os vídeos.

Detalhes técnicos, para quem quer contribuir ou usar estes vídeos em outro programa, estão em
[DESENVOLVEDORES.md](DESENVOLVEDORES.md).
