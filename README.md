# RamsoLauncher

<p align="center">
  <strong>Central desktop para gerenciamento de plugins, traduções e ferramentas de grandMA2 e Resolume Arena.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Windows-PowerShell%20%7C%20WPF-0078D6?style=for-the-badge&logo=windows" />
  <img src="https://img.shields.io/badge/grandMA2-supported-111111?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Resolume%20Arena-supported-7B2CBF?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Current-v0.7-blue?style=for-the-badge" />
</p>

<p align="center">
  <a href="https://github.com/OsmarT27/RamsoLauncher/releases">Releases</a> •
  <a href="https://github.com/OsmarT27/RamsoLauncher/issues">Issues</a>
</p>

---

## Sobre o projeto

O **RamsoLauncher** é uma aplicação independente para Windows, desenvolvida em **PowerShell com interface WPF**, que centraliza o gerenciamento, a configuração, a instalação e a distribuição de plugins, traduções e ferramentas para **grandMA2** e **Resolume Arena**. O launcher integra o ecossistema **RamsoHubStudio**.

O projeto nasceu como uma biblioteca gráfica para facilitar a instalação de plugins no grandMA2 onPC e em dispositivos externos. Evoluiu para atender também fluxos de iluminação e vídeo em tempo real, mantendo as regras específicas de cada ferramenta desacopladas do núcleo do launcher.

A evolução ocorre de forma incremental e compatível com os pacotes existentes, preservando os formatos utilizados na linha atual enquanto a arquitetura modular é consolidada.

> Projeto independente e não oficial. Desenvolvido por **Osmar Tavares** — [@osmar.t.neto](https://instagram.com/osmar.t.neto).

## Estado do projeto

| Linha | Estado | Objetivo |
| :--- | :--- | :--- |
| **v0.7 — Linha atual** | Ativa | Manter o launcher funcional com suporte a grandMA2 e Resolume Arena |
| **v1.0 — Plataforma modular** | Planejamento / evolução | Separar núcleo, serviços, compatibilidade e testes em módulos independentes |

A documentação diferencia recursos existentes de objetivos futuros. Itens descritos como planejados não devem ser considerados disponíveis na versão atual.

## Recursos existentes — v0.7

- **Biblioteca de plugins:** interface gráfica com pesquisa, filtros por plataforma (Todos, grandMA2 e Resolume Arena) e identificação do tipo e status de instalação.
- **Suporte a diferentes destinos:** detecção de versões do grandMA2 onPC, pendrives, instalações do Resolume Arena e pastas personalizadas.
- **Destinos grandMA2:** suporte às pastas de plugins do onPC e a caminhos de pendrive no formato <code>&lt;Letra&gt;:\grandMA2\plugins</code>.
- **Destinos Resolume Arena:** suporte a diretórios de instalação, incluindo Extra Effects e docs\gui, conforme o tipo de pacote.
- **Configuração por plugin:** painéis laterais gerados dinamicamente a partir de plugin.json, quando aplicável ao pacote.
- **Configurações persistentes:** preferências salvas em %APPDATA%\RamsoLauncher\settings.json.
- **Pacotes e diretórios:** suporte a pacotes .rlp, .zip e pastas soltas em plugins\ para desenvolvimento.
- **Instalação e remoção:** cópia ou geração de arquivos nos destinos selecionados e remoção dos arquivos gerenciados.
- **Atualizações:** consulta de Releases publicadas no GitHub.
- **Empacotamento:** EmpacotarPlugin.ps1 e EMPACOTAR_PLUGIN.bat geram pacotes .rlp a partir de pastas de plugins.
- **Diagnóstico:** inicialização em modo de depuração e registro de erros.
- **Termos de uso:** apresentação do EULA na primeira execução.

## Visão da v1.0 — plataforma modular

A versão 1.0 busca consolidar uma base ainda mais extensível e testável, separando interface, regras de negócio, serviços de instalação, camada de compatibilidade e integrações externas.

### Princípios arquiteturais

- **Modularidade:** componentes independentes com responsabilidades bem delimitadas.
- **Contratos explícitos:** comunicação entre camadas por estruturas documentadas.
- **Compatibilidade:** preservação do suporte aos pacotes .rlp, .zip e manifestos existentes.
- **Evolução incremental:** melhorias sem quebrar o fluxo de trabalho atual em produções.
- **Segurança operacional:** validação de caminhos e arquivos, backup e recuperação em operações que alterem diretórios.
- **Testabilidade:** verificação isolada e integrada dos módulos.

### Módulos previstos

| Módulo | Responsabilidade |
| :--- | :--- |
| **Core** | Inicialização, ciclo de vida e coordenação da aplicação |
| **Domain** | Modelos, entidades e regras centrais |
| **Plugin System** | Descoberta, registro, metadados e ciclo de vida dos pacotes |
| **Package Manager** | Leitura, validação, empacotamento e distribuição de .rlp |
| **Installation Service** | Instalação, atualização e remoção de arquivos por plataforma |
| **Compatibility Layer** | Adaptação e leitura de formatos e configurações existentes |
| **Infrastructure** | Sistema de arquivos, persistência, logs e integração com GitHub |
| **UI** | Interface gráfica WPF e interação com o usuário |
| **Developer Tools** | Diagnóstico, validação e utilitários para autores de pacotes |

Os módulos acima representam a arquitetura planejada, não uma descrição literal da implementação atual.

## Compatibilidade e formatos de pacote

A linha atual utiliza pacotes .rlp — arquivos compactados que contêm plugin.json e os arquivos do pacote — e suporta pastas durante o desenvolvimento.

| Elemento | Uso |
| :--- | :--- |
| **plugin.json** | Metadados como id, name, version, platform, target, installType e files, além de configurações quando aplicáveis |
| **.lua** | Código executado no ambiente grandMA2 |
| **.xml** | Estrutura e importação associadas a plugins grandMA2 |
| **.dll e outros arquivos** | Binários e recursos copiados para o destino, incluindo componentes e recursos do Resolume Arena |
| **.rlp** | Pacote de distribuição do RamsoLauncher |
| **.zip** | Formato alternativo de distribuição |

### Configurações declarativas e cópia direta

Para plugins configuráveis de grandMA2, o plugin.json pode declarar seções e controles como toggle, text, choice, heading, note e preview, além de regras condicionais como showIf. Esses valores podem ser utilizados para substituir marcadores nos modelos Lua.

Para pacotes de cópia direta, com installType definido como copy, o manifesto pode indicar a plataforma Resolume (platform: resolume), o destino (target: plugins) e os itens em files.items, especificando origem (src) e destino (dest).

Assim, o launcher pode gerenciar tanto plugins que exigem configuração e geração de arquivos quanto pacotes que precisam apenas copiar seus recursos para o diretório apropriado.

## Ecossistema Ramso

O RamsoLauncher atua como gerenciador e instalador central. Cada ferramenta mantém seu próprio propósito e ciclo de desenvolvimento.

- **grandMA2:** ferramentas como **Layout Merger** e **RamsoPSR**, voltadas a fluxos de trabalho de programação, organização e gerenciamento de dados.
- **Resolume Arena:** ferramentas e utilitários para vídeo e operação em tempo real, incluindo o **RamsoClock**, projeto de relógio, timer, contagem regressiva e automação desenvolvido para o ambiente Resolume.

O objetivo do ecossistema é oferecer uma distribuição consistente para ferramentas distintas, sem transformar o launcher em um componente obrigatório da lógica interna de cada plugin.

## Segurança e integridade

Como os pacotes podem gravar ou remover arquivos em diretórios utilizados durante shows, a evolução da plataforma prioriza:

- Validação de caminhos e diretórios de destino antes da gravação.
- Verificação da presença dos arquivos exigidos pelo plugin.json.
- Identificação clara dos arquivos envolvidos na instalação ou remoção.
- Backups antes de operações críticas.
- Instalação transacional e rollback para operações que exijam recuperação.
- Logs de diagnóstico e registro de falhas.
- Testes em ambiente controlado antes da utilização em produções.

A presença desses objetivos nesta seção não significa que todos os mecanismos avançados de backup e rollback já estejam implementados na versão atual.

## Estrutura atual do projeto

Estrutura de referência da linha atual:

~~~text
RamsoLauncher/
├── INICIAR_RamsoLauncher.bat
├── DIAGNOSTICO.bat
├── EMPACOTAR_PLUGIN.bat
├── EmpacotarPlugin.ps1
├── RamsoLauncher.ps1
├── termos.txt
├── README.md
└── plugins/
    ├── RamsoPSR.rlp
    ├── LayoutMerger.rlp
    └── [outros pacotes e pastas de desenvolvimento]
~~~

A estrutura acima resume os principais arquivos e a biblioteca de plugins; os pacotes disponíveis podem mudar conforme a versão e o conteúdo do repositório.

## Como usar

1. Baixe a versão desejada em [Releases](https://github.com/OsmarT27/RamsoLauncher/releases).
2. Extraia o conteúdo em uma pasta local. Não execute o launcher diretamente de dentro do arquivo compactado.
3. Execute INICIAR_RamsoLauncher.bat.
4. Na primeira execução, leia e aceite os termos de uso.
5. Na Biblioteca, utilize a pesquisa e os filtros para localizar o pacote desejado.
6. Se o pacote oferecer configurações, abra o painel correspondente e ajuste as opções.
7. Selecione o destino compatível com a plataforma e confirme a instalação.

### grandMA2

Para instalações no grandMA2, selecione a instalação do onPC, um pendrive compatível ou um diretório personalizado. Após a instalação, importe o plugin pelo ambiente grandMA2 quando o tipo de pacote exigir importação manual.

### Resolume Arena

Para pacotes do Resolume Arena, selecione a instalação ou o destino correspondente. O manifesto do pacote determina os arquivos e subdiretórios que serão copiados. Consulte as instruções específicas de cada ferramenta para concluir a ativação dentro do Resolume.

## Criando e empacotando plugins

O launcher utiliza manifestos para descrever os pacotes. Para desenvolver uma ferramenta compatível:

1. Crie uma pasta para o pacote dentro de plugins/.
2. Adicione um plugin.json com os metadados e a definição de instalação.
3. Inclua os arquivos necessários para a plataforma de destino.
4. Para plugins configuráveis de grandMA2, inclua os modelos Lua, os marcadores correspondentes às configurações e os arquivos XML necessários.
5. Para instalações por cópia direta, defina installType, platform, target e files.items com src e dest.
6. Execute EMPACOTAR_PLUGIN.bat ou utilize EmpacotarPlugin.ps1 para gerar o pacote .rlp.
7. Importe o pacote pela Biblioteca do RamsoLauncher para testar o fluxo de instalação.

Consulte os pacotes de exemplo do repositório e valide os caminhos de origem e destino antes de distribuir uma ferramenta.

## Roadmap

### Linha atual — v0.7
- [x] Biblioteca gráfica e pesquisa de pacotes.
- [x] Filtros por plataforma grandMA2 e Resolume Arena.
- [x] Suporte a pacotes RLP, ZIP e pastas de desenvolvimento.
- [x] Configuração declarativa por plugin.json, quando aplicável.
- [x] Instalação em destinos compatíveis com cada plataforma.
- [x] Empacotador de plugins.
- [x] Consulta de Releases do GitHub.

### Plataforma modular — v1.0
- [ ] Formalizar os contratos entre módulos.
- [ ] Definir a estrutura definitiva da plataforma.
- [ ] Implementar o núcleo modular.
- [ ] Consolidar os serviços de instalação por plataforma.
- [ ] Criar a camada de compatibilidade com os manifestos existentes.
- [ ] Documentar versionamento e contrato de pacotes.
- [ ] Criar testes de regressão para pacotes e configurações legadas.

### Confiabilidade e ferramentas para desenvolvedores
- [ ] Ampliar validação de integridade dos pacotes.
- [ ] Implementar backups e recuperação de operações críticas.
- [ ] Implementar instalação transacional e rollback.
- [ ] Ampliar logs, diagnóstico e tratamento de erros.
- [ ] Criar testes unitários, de integração, compatibilidade e segurança.
- [ ] Documentar o processo de criação e publicação de ferramentas no ecossistema Ramso.

## Solução de problemas

| Situação | Possível solução |
| :--- | :--- |
| O launcher não abre | Execute DIAGNOSTICO.bat e consulte o registro de erros em %APPDATA%\RamsoLauncher, quando disponível. |
| O destino do grandMA2 não aparece | Verifique se o grandMA2 onPC está instalado e se o diretório de destino existe. |
| O destino do Resolume não aparece | Confirme a instalação do Resolume Arena e verifique se o diretório selecionado corresponde à versão instalada. |
| Erro de permissão | Verifique as permissões da pasta de destino; se necessário, execute o launcher como administrador. |
| O pacote não é reconhecido | Confira se o arquivo está íntegro e se contém um manifesto plugin.json válido. |

## Termos de uso e aviso legal

- **Projeto independente:** RamsoLauncher não é afiliado, certificado ou aprovado pela MA Lighting ou pela Resolume.
- **Uso por conta e risco:** plugins e ferramentas podem alterar arquivos e dados utilizados em produções. Mantenha backups e teste novos pacotes em ambiente controlado.
- **Compatibilidade:** cada ferramenta pode possuir requisitos próprios de versão, instalação e ativação. Consulte sua documentação.
- **Inteligência artificial:** ferramentas de IA podem ser utilizadas como apoio ao desenvolvimento; a revisão, manutenção e responsabilidade pelo projeto permanecem com seu autor.

## Créditos

**Osmar Tavares**

- GitHub: [@OsmarT27](https://github.com/OsmarT27)
- Instagram: [@osmar.t.neto](https://instagram.com/osmar.t.neto)

---

<p align="center">
  <strong>RamsoLauncher</strong><br/>
  <sub>One platform. Multiple tools. A unified workflow.</sub>
</p>
