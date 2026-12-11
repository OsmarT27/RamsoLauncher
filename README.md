# RamsoLauncher · RamsoHubStudio

<p align="center">
  <strong>Central leve e portátil para instalar, configurar e iniciar plugins e aplicativos do ecossistema RamsoHubStudio.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?style=for-the-badge&logo=windows" />
  <img src="https://img.shields.io/badge/Rust-Tauri-orange?style=for-the-badge&logo=rust" />
  <img src="https://img.shields.io/badge/grandMA2-supported-111111?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Resolume%20Arena-supported-7B2CBF?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Current-v2.0.0-blue?style=for-the-badge" />
</p>

<p align="center">
  <a href="https://github.com/OsmarT27/RamsoLauncher/releases">Releases</a> •
  <a href="https://github.com/OsmarT27/RamsoLauncher/issues">Issues</a>
</p>

---

## Sobre o projeto

O **RamsoLauncher** é uma central desktop do ecossistema **RamsoHubStudio**, criada para facilitar a instalação, configuração, inicialização e distribuição de plugins e aplicativos para **grandMA2**, **Resolume Arena** e outras ferramentas desenvolvidas pelo estúdio.

A partir da versão **2.0.0**, o launcher utiliza **Rust + Tauri**, com uma aplicação desktop leve e portátil para Windows. A interface reúne uma biblioteca de ferramentas, gerenciamento de pacotes, instalação por plataforma, verificação de requisitos e acesso a atualizações.

O projeto evoluiu de uma biblioteca gráfica inicialmente desenvolvida em PowerShell/WPF para uma plataforma dedicada à distribuição das ferramentas do ecossistema RamsoHubStudio. A migração mantém como prioridade a compatibilidade com os formatos de pacotes e os fluxos de trabalho já utilizados.

> Projeto independente e não oficial. Desenvolvido por **Osmar Tavares** — [@osmar.t.neto](https://instagram.com/osmar.t.neto).

## Estado do projeto

| Versão / linha | Estado | Descrição |
| :--- | :--- | :--- |
| **v2.0.0 — Rust + Tauri** | Atual | Nova aplicação desktop, biblioteca unificada, instalação de plugins e inicialização de Studio Apps |
| **v0.7 — PowerShell + WPF** | Legada | Linha anterior que introduziu suporte a grandMA2 e Resolume Arena e os manifestos de pacotes |
| **Evolução contínua** | Em desenvolvimento | Expansão da biblioteca, compatibilidade, ferramentas de desenvolvimento e confiabilidade |

A documentação abaixo descreve o fluxo da linha 2.0.0 e registra os formatos e conceitos herdados da geração anterior quando continuam relevantes. Recursos planejados ou específicos de pacotes individuais não devem ser interpretados como funcionalidades universais do launcher.

## Requisitos do sistema

- **Windows 10 ou Windows 11 (64 bits).**
- **Microsoft Edge WebView2 Runtime:** necessário para a interface Tauri. Em instalações atualizadas do Windows, normalmente já está disponível.
- **Microsoft Visual C++ Redistributable (x64):** necessário para alguns aplicativos nativos do ecossistema, como o **RamsoClock Studio**. O launcher verifica esse requisito e oferece a instalação pela aba **Requisitos**.

Os requisitos adicionais podem variar conforme o aplicativo selecionado. Consulte o card da ferramenta e sua documentação.

## Recursos do launcher — v2.0.0

- **Biblioteca unificada:** acesso centralizado aos plugins grandMA2, plugins Resolume Arena e aplicativos do ecossistema RamsoHubStudio.
- **Cards de ferramentas:** cada item apresenta as ações disponíveis, como abrir configurações, instalar ou iniciar.
- **Configuração de plugins:** acesso às opções declaradas pelo pacote, quando suportadas.
- **Escolha do destino:** instalação em diretórios compatíveis, incluindo instalações no PC, console ou dispositivos USB/pendrive, conforme a plataforma e o pacote.
- **Studio Apps:** inicialização direta de aplicativos pelo card ou instalação em uma pasta fixa, quando essa opção estiver disponível.
- **Importação de pacotes:** adição de arquivos .rlp e .zip pela ação **Importar**.
- **Biblioteca local:** descoberta de pacotes .rlp e pastas de plugins colocados no diretório plugins/ ao lado do executável.
- **Verificação de requisitos:** identificação de dependências necessárias para determinados aplicativos e acesso à instalação pela aba **Requisitos**.
- **Atualizações:** verificação de novas versões publicadas no repositório oficial do GitHub, automaticamente e pela opção **Atualizações** na barra superior.
- **Termos de uso:** apresentação e confirmação do EULA na primeira abertura.

A disponibilidade de cada ação depende do tipo de pacote e da ferramenta selecionada.

## Como usar

1. Baixe a versão desejada em [Releases](https://github.com/OsmarT27/RamsoLauncher/releases).
2. Extraia toda a pasta `RamsoLauncher_v2.0.0` para um local de sua preferência, como Área de Trabalho ou Documentos.
3. Execute **`RamsoLauncher.exe`**.
4. Na primeira abertura, leia e confirme os **Termos de Uso (EULA)**.
5. Abra a **Biblioteca** e escolha a ferramenta desejada.

### Instalar plugins grandMA2 ou Resolume Arena

1. Selecione o card do plugin na Biblioteca.
2. Configure as opções disponíveis, se houver.
3. Escolha a pasta de destino compatível com a plataforma — por exemplo, instalação no PC/console ou pendrive, conforme o pacote.
4. Clique em **Instalar** e aguarde a conclusão.

Alguns plugins podem exigir etapas adicionais dentro do grandMA2 ou do Resolume Arena. Siga as instruções fornecidas pelo próprio pacote.

### Iniciar ou instalar Studio Apps

- Para abrir um aplicativo, clique em **Iniciar** diretamente no card, quando disponível.
- Abra o card para consultar requisitos, informações e opções adicionais.
- Alguns aplicativos podem oferecer instalação em uma pasta fixa, além da inicialização direta.
- Se houver dependências pendentes, acesse a aba **Requisitos** para verificar e instalar os componentes necessários.

## Como adicionar novos pacotes

Há duas maneiras de adicionar ferramentas à biblioteca:

**Pelo launcher**
1. Clique em **Importar** na parte superior da janela.
2. Selecione um arquivo `.rlp` ou `.zip`.

**Manualmente**
1. Abra a pasta onde está o `RamsoLauncher.exe`.
2. Coloque o pacote `.rlp` ou a pasta do plugin dentro de `plugins/`.
3. Reabra ou atualize a Biblioteca, se necessário.

A estrutura e os metadados internos do pacote precisam ser compatíveis com o tipo de ferramenta que será instalado.

## Atualizações

O RamsoLauncher verifica automaticamente se existem novas versões no repositório oficial do GitHub.

Para verificar manualmente:
1. Abra o launcher.
2. Clique em **Atualizações** na barra superior.
3. Siga as instruções apresentadas pelo aplicativo.

Baixe versões oficiais somente pela página de Releases:

[ github.com/OsmarT27/RamsoLauncher/releases ](https://github.com/OsmarT27/RamsoLauncher/releases)

## Compatibilidade e formatos de pacote

O launcher mantém a linha de compatibilidade com os pacotes utilizados na geração anterior, incluindo arquivos `.rlp`, arquivos `.zip` e pastas de plugins para desenvolvimento. A compatibilidade efetiva depende da versão do manifesto e dos recursos utilizados pelo pacote.

| Elemento | Finalidade |
| :--- | :--- |
| **plugin.json** | Manifesto com metadados, plataforma, destino, arquivos e configurações do pacote |
| **.rlp** | Formato de pacote utilizado pelo ecossistema RamsoLauncher |
| **.zip** | Formato alternativo de distribuição/importação |
| **.lua** | Código e modelos utilizados por plugins grandMA2 |
| **.xml** | Estruturas e arquivos associados a plugins grandMA2 |
| **.dll e outros arquivos** | Binários e recursos de aplicativos ou plugins, conforme a plataforma |

### Manifesto plugin.json

Os manifestos da geração anterior utilizam campos como:

- `id`, `name` e `version`: identificação do pacote.
- `platform`: plataforma de destino, como grandMA2 ou Resolume.
- `target`: diretório lógico de instalação.
- `installType`: estratégia de instalação, incluindo o modo de cópia direta (`copy`).
- `files`: arquivos que compõem o pacote e seus caminhos de origem/destino.

Para plugins configuráveis de grandMA2, os manifestos também podem declarar controles como `toggle`, `text`, `choice`, `heading`, `note` e `preview`, além de condições como `showIf`. Em pacotes que utilizam modelos Lua, as opções podem preencher marcadores definidos pelo próprio plugin.

Em pacotes de cópia direta, a definição de `files.items` pode indicar os caminhos `src` e `dest` dos arquivos. A interpretação desses campos depende do formato e da compatibilidade do pacote com a versão do launcher.

> Os campos acima documentam o formato de pacotes já utilizado pelo projeto. Nem todo campo ou controle é aplicável a todos os tipos de ferramenta.

## Ecossistema RamsoHubStudio

O RamsoLauncher funciona como ponto central de distribuição. Cada ferramenta mantém sua finalidade, seus requisitos e seu próprio ciclo de desenvolvimento.

### grandMA2

- **RamsoPSR:** ferramenta relacionada a fluxos de PSR e gerenciamento de conteúdo de shows.
- **Layout Merger:** utilitário para trabalhar com layouts e organização de dados.

### Resolume Arena

- **RamsoClock / RamsoClock Studio:** ferramentas de relógio, timer, contagem regressiva e automação para fluxos de vídeo e operação ao vivo.

A presença de uma ferramenta nesta lista identifica sua participação no ecossistema; a disponibilidade para instalação ou inicialização depende dos pacotes publicados na Biblioteca e das respectivas versões.

## Arquitetura e evolução técnica

A versão 2.0.0 marca a migração da aplicação desktop de **PowerShell + WPF** para **Rust + Tauri**. Essa mudança estabelece uma base mais adequada à evolução do launcher como central de distribuição e gerenciamento de ferramentas.

Os princípios que orientam a evolução do projeto são:

- **Leveza e portabilidade:** manter uma aplicação desktop simples de distribuir e executar.
- **Separação de responsabilidades:** distinguir interface, gerenciamento de pacotes, instalação e inicialização de aplicativos.
- **Compatibilidade:** preservar os formatos e fluxos de pacotes existentes sempre que possível.
- **Extensibilidade:** permitir a inclusão de novas ferramentas e plataformas sem acoplar suas regras específicas ao núcleo.
- **Confiabilidade:** validar arquivos e destinos e apresentar mensagens claras durante operações.
- **Manutenção:** facilitar diagnóstico, atualização e evolução independente dos componentes.

A implementação interna pode evoluir entre versões. Esta seção apresenta os princípios técnicos da linha atual, não uma garantia de que toda arquitetura modular planejada anteriormente já esteja concluída.

## Segurança e integridade

A instalação de plugins e aplicativos pode gravar, substituir ou remover arquivos em diretórios utilizados durante produções. Por isso:

- Confira a origem dos pacotes antes de importá-los.
- Utilize os destinos indicados pela ferramenta e pelo pacote.
- Mantenha cópias de segurança dos arquivos importantes.
- Não interrompa instalações ou atualizações em andamento.
- Teste novas versões em ambiente controlado antes de utilizá-las em uma produção.
- Instale dependências somente quando forem solicitadas pelo launcher ou pela documentação oficial da ferramenta.

Os mecanismos de validação, backup, recuperação e diagnóstico podem variar conforme a versão e o tipo de operação.

## Solução de problemas

| Situação | O que verificar |
| :--- | :--- |
| O launcher não abre | Confirme se está utilizando Windows 10/11 64 bits e se o WebView2 Runtime está disponível. |
| Um Studio App não inicia | Abra o card do aplicativo e consulte a aba **Requisitos**. Verifique, por exemplo, o Microsoft Visual C++ Redistributable (x64), quando solicitado. |
| O plugin não aparece na Biblioteca | Confirme se o pacote .rlp ou a pasta foi colocado em plugins/ ou se a importação foi concluída. |
| O destino não aparece | Verifique se a instalação do grandMA2/Resolume ou a unidade USB está conectada e se o diretório existe. |
| A instalação falha | Confira as permissões da pasta de destino, o espaço disponível e a integridade do pacote. |
| A atualização não é encontrada | Verifique a conexão com a internet e consulte a página de Releases do GitHub. |

Se o problema persistir, abra uma solicitação na página de [Issues](https://github.com/OsmarT27/RamsoLauncher/issues), informando a versão do launcher, a ferramenta envolvida e uma descrição do erro.

## Histórico de desenvolvimento

- **Geração inicial:** biblioteca gráfica em PowerShell + WPF, inicialmente focada em plugins grandMA2.
- **Linha v0.7:** expansão para Resolume Arena, suporte a pacotes .rlp/.zip, manifestos plugin.json e ferramentas do ecossistema.
- **Linha v2.0.0:** migração para Rust + Tauri e consolidação da experiência de Biblioteca, importação, instalação, Studio Apps e atualização.

## Termos de uso e aviso legal

- **Projeto independente:** RamsoLauncher não é afiliado, certificado ou aprovado pela MA Lighting ou pela Resolume.
- **Uso por conta e risco:** plugins e aplicativos podem alterar arquivos e dados utilizados em produções. Mantenha backups e teste novos pacotes em ambiente controlado.
- **Compatibilidade:** cada ferramenta pode possuir requisitos próprios de versão, instalação e ativação. Consulte sua documentação.
- **Distribuição:** utilize os canais oficiais do projeto para obter o launcher e os pacotes publicados.

## Créditos

**Osmar Tavares**

- GitHub: [@OsmarT27](https://github.com/OsmarT27)
- Instagram: [@osmar.t.neto](https://instagram.com/osmar.t.neto)

---

<p align="center">
  <strong>RamsoLauncher · RamsoHubStudio</strong><br/>
  <sub>One platform. Multiple tools. A unified workflow.</sub>
</p>
