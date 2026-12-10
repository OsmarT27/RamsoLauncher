# RamsoLauncher

<p align="center">
  <strong>Uma plataforma modular para gerenciamento e distribuição de plugins para grandMA2.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Windows-0078D6?style=for-the-badge&logo=windows" />
  <img src="https://img.shields.io/badge/PowerShell-WPF-5391FE?style=for-the-badge&logo=powershell" />
  <img src="https://img.shields.io/badge/Target-grandMA2-111111?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Legacy-v0.3-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Next-1.0%20in%20planning-orange?style=for-the-badge" />
</p>

<p align="center">
  <a href="https://github.com/OsmarT27/RamsoLauncher/releases">Releases</a> •
  <a href="https://github.com/OsmarT27/RamsoLauncher/issues">Issues</a> •
  <a href="https://github.com/OsmarT27">Developer</a>
</p>

---

## Sobre o projeto

O **RamsoLauncher** é uma aplicação independente para Windows que centraliza o gerenciamento, a configuração, a instalação e a distribuição de plugins para o **grandMA2**.

O projeto começou como uma biblioteca gráfica para facilitar a instalação de ferramentas no grandMA2 onPC e em dispositivos externos. A próxima etapa é ampliar essa proposta: evoluir o launcher para uma **plataforma modular de plugins**, com componentes independentes, contratos bem definidos e uma base preparada para receber novas ferramentas.

A evolução será feita em paralelo à versão legada, preservando os fluxos e formatos já utilizados. O objetivo é permitir que o ecossistema cresça sem obrigar os plugins existentes a serem reescritos.

> Projeto independente e não oficial. Desenvolvido por **Osmar Tavares** — [@osmar.t.neto](https://instagram.com/osmar.t.neto).

## Estado do projeto

| Linha | Estado | Objetivo |
|---|---|---|
| **v0.3 — Legacy** | Versão existente | Manter o launcher atual funcional e compatível |
| **v1.0 — Next Generation** | Planejamento e arquitetura | Construir a plataforma modular em desenvolvimento paralelo |

A documentação diferencia recursos existentes de objetivos futuros. Itens descritos como planejados não devem ser considerados disponíveis na versão atual.

## Recursos existentes — v0.3

- **Biblioteca de plugins:** interface gráfica com pesquisa, filtros e identificação do tipo/status dos itens.
- **Configuração por plugin:** menus laterais gerados dinamicamente a partir de plugin.json.
- **Configurações persistentes:** preferências salvas em %APPDATA%\RamsoLauncher\settings.json.
- **Pacotes e diretórios:** suporte a arquivos .rlp, .zip e pastas de desenvolvimento.
- **Instalação flexível:** detecção de instalações do grandMA2 onPC, instalação em pendrive ou em diretório personalizado.
- **Desinstalação:** remoção dos arquivos Lua e XML associados ao plugin selecionado.
- **Atualizações:** consulta de Releases do GitHub.
- **Empacotamento:** ferramenta para gerar pacotes .rlp a partir de pastas de plugins.
- **Diagnóstico:** inicialização em modo de depuração e registro de erros.
- **Termos de uso:** apresentação do EULA na primeira execução.

## Visão da v1.0 — plataforma modular

A versão 1.0 pretende transformar o RamsoLauncher em uma base extensível. Em vez de concentrar todas as responsabilidades em um único script, a aplicação deverá separar interface, regras de negócio, serviços e integrações.

### Princípios arquiteturais

- **Modularidade:** funcionalidades independentes, com responsabilidades delimitadas.
- **Contratos explícitos:** comunicação entre módulos por interfaces e estruturas documentadas.
- **Compatibilidade:** suporte aos plugins e pacotes da linha 0.3.
- **Desenvolvimento paralelo:** evolução da nova arquitetura sem interromper a versão existente.
- **Segurança operacional:** validação, backup e recuperação antes de operações que alterem arquivos.
- **Testabilidade:** componentes que possam ser verificados isoladamente e em conjunto.

### Módulos previstos

| Módulo | Responsabilidade |
|---|---|
| **Core** | Inicialização, ciclo de vida e coordenação da aplicação |
| **Domain** | Modelos, entidades e regras centrais |
| **Plugin System** | Descoberta, registro, metadados e ciclo de vida dos plugins |
| **Package Manager** | Leitura, validação, empacotamento e distribuição de pacotes |
| **Installation Service** | Instalação, atualização e remoção de arquivos |
| **Compatibility Layer** | Leitura e adaptação dos formatos e configurações legados |
| **Infrastructure** | Sistema de arquivos, persistência, logs e integração com GitHub |
| **UI** | Interface gráfica e interação com o usuário |
| **Developer Tools** | Diagnóstico, validação e ferramentas para autores de plugins |

*Os módulos acima representam a arquitetura planejada, não uma descrição da implementação atual.*

## Compatibilidade com plugins existentes

A compatibilidade com o formato atual é um requisito da evolução.

A linha 0.3 utiliza uma estrutura orientada a dados, com arquivos e metadados que descrevem o conteúdo e as opções de cada plugin.

| Elemento | Uso |
|---|---|
| plugin.json | Metadados, arquivos e configuração da interface |
| .lua | Código executado pelo ambiente grandMA2 |
| .xml | Cadastro/importação do plugin no grandMA2 |
| .rlp | Pacote de distribuição do RamsoLauncher |
| .zip | Formato alternativo de distribuição |

A nova camada de compatibilidade deverá preservar a leitura desses formatos e adaptar os dados legados aos contratos internos da plataforma.

### Configurações declarativas

O modelo atual de configuração permite definir seções e opções no plugin.json, incluindo:

- toggle
- text
- choice
- heading
- note
- preview
- Regras condicionais, como showIf

Os marcadores presentes nos modelos Lua são substituídos com base nas configurações correspondentes. A evolução deverá documentar esse contrato e evitar mudanças incompatíveis sem um mecanismo de versão/migração.

## Ecossistema Ramso

O launcher é a base de distribuição e gerenciamento; os plugins são ferramentas independentes, com objetivos próprios.

Projetos como **RamsoPSR** e **LayoutMerger** fazem parte do contexto de ferramentas desenvolvidas para o fluxo de trabalho grandMA2 e são referências importantes para validar a compatibilidade e a evolução do sistema.

O objetivo é que novas ferramentas possam ser distribuídas e gerenciadas de maneira consistente, sem acoplar suas regras específicas ao núcleo do launcher.

## Segurança e integridade

Como plugins podem alterar arquivos utilizados em shows, a segurança operacional é um requisito central.

A evolução da plataforma deverá contemplar:

- Validação de caminhos e diretórios de destino.
- Verificação de integridade dos pacotes.
- Identificação clara dos arquivos que serão criados, substituídos ou removidos.
- Backup antes de operações destrutivas ou substituições.
- Instalação transacional sempre que possível.
- Rollback em caso de falha.
- Logs de operações e erros.
- Testes em ambientes controlados antes da utilização em produções.

A implementação desses mecanismos será acompanhada por testes; sua presença nesta seção não significa que todos já estejam disponíveis na v0.3.

## Estrutura atual do projeto

A estrutura abaixo representa a organização conhecida da linha legada:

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
    └── LayoutMerger.rlp
~~~

A estrutura da v1.0 será definida e documentada durante a implementação da nova arquitetura, sem presumir que os diretórios planejados já existam no repositório.

## Como usar — v0.3

1. Baixe a versão disponível em [Releases](https://github.com/OsmarT27/RamsoLauncher/releases).
2. Extraia o conteúdo em uma pasta local. Não execute o launcher diretamente de dentro do arquivo compactado.
3. Feche o grandMA2 onPC, caso esteja aberto.
4. Execute INICIAR_RamsoLauncher.bat.
5. Na primeira execução, leia e aceite os termos de uso.
6. Na aba **Biblioteca**, escolha o plugin e clique em **Configurar**, quando aplicável.
7. Na aba **Instalação**, selecione o destino desejado.
8. Quando o launcher indicar que está pronto, execute a instalação.

### Importação no grandMA2

No grandMA2, abra **Add Window → Data Pools → Plugins**, selecione um slot vazio, escolha **Import** e localize o arquivo do plugin instalado.

## Criando e empacotando plugins — v0.3

O launcher atual utiliza uma estrutura orientada a dados.

1. Crie uma pasta para o plugin dentro de plugins/.
2. Inclua o arquivo plugin.json com metadados, arquivos e seções de configuração.
3. Inclua o modelo Lua com os marcadores correspondentes às chaves declaradas no JSON.
4. Inclua o XML necessário para a importação no grandMA2.
5. Execute EMPACOTAR_PLUGIN.bat ou arraste a pasta do plugin sobre ele.
6. Distribua o arquivo .rlp gerado e importe-o pela Biblioteca do launcher.

Consulte os exemplos presentes nos pacotes do repositório para seguir o formato esperado pela versão atual.

## Roadmap

### Manutenção da linha legada
- [x] Biblioteca gráfica de plugins.
- [x] Configuração individual por plugin.
- [x] Suporte a pacotes RLP/ZIP e pastas.
- [x] Instalação em diferentes destinos.
- [x] Empacotador de plugins.
- [x] Consulta de Releases do GitHub.

### Fundação da v1.0
- [ ] Formalizar os contratos entre módulos.
- [ ] Definir a estrutura definitiva do projeto.
- [ ] Implementar o núcleo modular.
- [ ] Criar a camada de compatibilidade com a v0.3.
- [ ] Documentar o contrato e versionamento de plugins.
- [ ] Criar testes de regressão para pacotes e configurações legadas.

### Plataforma e confiabilidade
- [ ] Evoluir o gerenciamento e o ciclo de vida dos plugins.
- [ ] Implementar validação de integridade dos pacotes.
- [ ] Implementar backups e recuperação de operações.
- [ ] Implementar instalação transacional e rollback.
- [ ] Ampliar logs, diagnóstico e tratamento de erros.
- [ ] Criar testes unitários, de integração, compatibilidade e segurança.

## Solução de problemas

| Situação | Possível solução |
|---|---|
| O launcher não abre | Execute DIAGNOSTICO.bat e consulte %APPDATA%\RamsoLauncher\erro.log. |
| Nenhuma instalação do grandMA2 é encontrada | Abra o grandMA2 onPC ao menos uma vez e utilize a opção de atualização do launcher. |
| Erro de permissão | Verifique as permissões da pasta de destino; se necessário, execute o launcher como administrador. |
| Aviso do Windows SmartScreen | Verifique a origem do arquivo e a Release antes de decidir executá-lo. |

## Termos de uso e aviso legal

- **Projeto independente:** RamsoLauncher não é afiliado, certificado ou aprovado pela MA Lighting.
- **Uso por conta e risco:** plugins podem alterar arquivos e dados de shows. Mantenha backups atualizados e teste ferramentas novas em um show de teste ou no onPC.
- **Inteligência artificial:** ferramentas de IA podem ter sido utilizadas como apoio ao desenvolvimento; a responsabilidade pela revisão e manutenção do projeto permanece com seu autor.

## Créditos

**Osmar Tavares**

- GitHub: [@OsmarT27](https://github.com/OsmarT27)
- Instagram: [@osmar.t.neto](https://instagram.com/osmar.t.neto)

---

<p align="center">
  <strong>RamsoLauncher</strong><br/>
  <sub>One platform. Multiple tools. A unified workflow.</sub>
</p>
