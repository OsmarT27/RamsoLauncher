# RamsoLight Launcher

**Biblioteca e Central de Plugins para grandMA2** — um launcher gráfico para Windows (PowerShell + WPF) que permite gerenciar, configurar individualmente, instalar e desinstalar plugins no **grandMA2 onPC**, em **pendrive** ou em **qualquer pasta**, sem precisar editar código manualmente.

> **Projeto independente e não oficial.** Desenvolvido por **Osmar Tavares** ([@osmar.t.neto](https://instagram.com/osmar.t.neto)).

---

## Recursos principais (v0.3)

- **Biblioteca de Plugins:** Interface limpa com busca/filtro em tempo real, importação de pacotes com um clique e selos de status (`INSTALADO`, `.RLP`, `PASTA`).
- **Configurações individuais por plugin:** Cada plugin carrega seu próprio menu lateral dinamicamente a partir do `plugin.json` e salva suas escolhas separadamente em `%APPDATA%\RamsoLauncher\settings.json`.
- **Suporte híbrido a pacotes `.rlp` e pastas:** Lê pacotes fechados `.rlp` (ou `.zip`) diretamente da memória sem extrair arquivos temporários, mantendo suporte a pastas soltas para desenvolvimento.
- **Instalação flexível:** Detecta automaticamente todas as versões do **grandMA2 onPC** instaladas no PC, além de suportar **pendrive** (`\grandMA2\plugins`) ou **outra pasta**. Inclui atalho direto para abrir a pasta mãe do grandMA2 (`ProgramData`).
- **Desinstalação segura:** Remove os arquivos `.lua` (mesmo protegidos contra leitura) e `.xml` do destino selecionado, mantendo suas configurações salvas no launcher.
- **Verificação de atualizações via GitHub:** Botão integrado que consulta a última *Release* publicada neste repositório.
- **Proteção contra alteração acidental:** Os arquivos `.lua` gerados são salvos em UTF-8 sem BOM e marcados como somente leitura.

---

## Estrutura do projeto

```text
RamsoLauncher/
├── INICIAR_RamsoLauncher.bat   # Abre o launcher (atalho principal)
├── DIAGNOSTICO.bat             # Abre mostrando erros no console (debug)
├── EMPACOTAR_PLUGIN.bat        # Empacota pastas de plugins em arquivos .rlp
├── EmpacotarPlugin.ps1         # Script do empacotador de pacotes .rlp
├── RamsoLauncher.ps1           # Código principal do launcher (PowerShell + WPF)
├── termos.txt                  # Termos de uso (EULA) exibidos na primeira abertura
├── README.md                   # Este arquivo
└── plugins/                    # Biblioteca local de plugins (.rlp, .zip ou pastas)
    ├── RamsoPSR.rlp
    └── LayoutMerger.rlp
```

---

## Como usar

1. Baixe a última versão em [**Releases**](https://github.com/OsmarT27/RamsoLauncher/releases) e extraia o conteúdo em uma pasta do seu computador (não execute de dentro do `.zip`).
2. Feche o **grandMA2 onPC**, se estiver aberto.
3. Dê dois cliques em **`INICIAR_RamsoLauncher.bat`**.
4. Na primeira abertura, leia e aceite os **Termos de uso (EULA)**.
5. Na aba **Biblioteca**, clique em **Configurar** no plugin desejado para abrir as abas de configuração dele no menu lateral (atalhos `Ctrl+1` a `Ctrl+9`).
6. Na aba **Instalação**, escolha o destino (versão do grandMA2 onPC, pendrive ou outra pasta).
7. Quando o indicador no topo mostrar **Pronto para instalar**, clique em **INSTALAR** (ou pressione `Enter`).

> **Importando na mesa / onPC:**
> Abra o grandMA2 na versão escolhida, vá em **Add Window → Data Pools → Plugins**, selecione um **slot vazio**, clique em **Import** e escolha o plugin instalado.

---

## Como criar e empacotar novos plugins (`.rlp`)

O launcher é orientado a dados: qualquer plugin com um `plugin.json`, um modelo `.lua` e um `.xml` funciona automaticamente.

1. Crie uma pasta em `plugins/NomeDoPlugin/` contendo:
   - `plugin.json` (metadados, `files` e `sections` com opções `toggle`, `text`, `choice`, `heading`, `note`, `preview` e regras `showIf`).
   - `NomeDoPlugin_modelo.lua` (com marcadores `@@CHAVE@@` correspondentes às chaves do `plugin.json`).
   - `NomeDoPlugin.xml` (cadastro XML para importação no grandMA2).
2. Para distribuir em arquivo único (`.rlp`), execute **`EMPACOTAR_PLUGIN.bat`** (ou arraste a pasta do plugin sobre ele).
3. O pacote `.rlp` será gerado na pasta `pacotes/`. Basta distribuí-lo e usar o botão **Importar .rlp** dentro da Biblioteca do launcher.

---

## Solução de problemas

| Situação | Como resolver |
|---|---|
| O launcher não abre | Execute `DIAGNOSTICO.bat` para ver o erro na tela ou verifique `%APPDATA%\RamsoLauncher\erro.log`. |
| Nenhuma versão do grandMA2 onPC encontrada | Abra o grandMA2 onPC pelo menos uma vez (para criar a pasta em `C:\ProgramData\MA Lighting Technologies\grandma`) e clique em **Atualizar**. |
| Erro de permissão ao instalar ou desinstalar | Clique com o botão direito em `INICIAR_RamsoLauncher.bat` e escolha **Executar como administrador**. |
| Aviso de segurança do Windows (SmartScreen) | Clique em **Mais informações** e depois em **Executar assim mesmo**. |

---

## Termos de uso (EULA)

- **Projeto não oficial:** Não possui vínculo, certificação ou aprovação da MA Lighting.
- **Uso de inteligência artificial:** O launcher e os plugins foram desenvolvidos com auxílio de inteligência artificial e revisados pelo autor.
- **Uso por conta e risco:** Plugins podem sobrescrever ou apagar dados do show (PSR, layouts, presets, grupos, universos DMX). Teste sempre em um show de teste ou no onPC e mantenha backups atualizados.

---

## Créditos

Criado por **Osmar Tavares**  
Instagram: [@osmar.t.neto](https://instagram.com/osmar.t.neto)