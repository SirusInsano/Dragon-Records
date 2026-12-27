<p align="center"><img src="dragon-records.svg" width="96" alt=""></p>
<h1 align="center">Dragon Records</h1>
<p align="center">Suas notas e conversas em uma pasta Markdown que suas IAs podem consultar.</p>
<p align="center"><strong><a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Setup-1.0.0-Windows-x64.exe">Baixar instalador para Windows x64</a></strong> · <a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Portable-1.0.0-Windows-x64.zip">ZIP portátil</a> · <a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/SHA256SUMS.txt">SHA-256</a></p>

[Verificação dos pacotes Linux x64 e ARM64](https://github.com/SirusInsano/Dragon-Records/actions/runs/52145809444) · [Notas da versão](https://github.com/SirusInsano/Dragon-Records/releases/tag/v1.0.0)

## Servidor de equipe por terminal

O **Dragon Records Server** roda sem tela no Windows x64 e no Linux x64 ou ARM64. Tem um cofre próprio para a equipe, 40 ferramentas MCP, busca E5 local e uma chave revogável por pessoa. O servidor não acessa seu cofre pessoal automaticamente.

**Linux via SSH** · [Inspecionar instalador](install.sh)

```sh
curl -fsSL https://raw.githubusercontent.com/SirusInsano/Dragon-Records/main/install.sh -o dragon-install.sh && sh dragon-install.sh
```

**Windows PowerShell** · [Inspecionar instalador](install.ps1)

```powershell
Invoke-WebRequest -UseBasicParsing https://raw.githubusercontent.com/SirusInsano/Dragon-Records/main/install.ps1 -OutFile .\dragon-install.ps1 -ErrorAction Stop; .\dragon-install.ps1
```

**Criar uma equipe** · No Linux use `~/.local/bin/dragon-records` se o comando ainda não estiver no PATH.

```sh
dragon-records init
dragon-records user add ana write
dragon-records user add bia write
dragon-records serve
```

Guarde cada chave separadamente. A conta com acesso de escrita pode editar todas as notas dessa equipe. O endpoint local é `http://127.0.0.1:7481/mcp`. Para outros PCs use HTTPS ou um túnel SSH. Consulte o [manual do servidor](SERVER.md) para configurar o início automático, os hooks e as permissões.

| Plataforma | Pacote independente |
| --- | --- |
| Linux x64 | [Servidor .tar.gz](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Server-1.0.0-Linux-x64.tar.gz) |
| Linux ARM64 | [Servidor .tar.gz](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Server-1.0.0-Linux-arm64.tar.gz) |
| Windows x64 | [Servidor .zip](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Server-1.0.0-Windows-x64.zip) |

## Memória e aprendizado

Em **Cofre e IAs → Memória e aprendizados** revise sugestões e promova preferências para todo o cofre. O sistema extrai trechos, identifica correções explícitas e mantém o histórico por assunto. As regras locais podem errar. O aplicativo não treina um modelo generativo. A consolidação em Markdown, as transferências de trabalho, a recuperação de notas excluídas e os relatórios estão disponíveis via MCP. O armazenamento dos aprendizados e das avaliações exige backup do perfil além das notas Markdown.

## Primeiros passos no desktop

1. No Windows 10 ou 11 de 64 bits, feche seus clientes de IA e abra o instalador **1.0.0**. Escolha onde instalar o aplicativo.
2. Escolha uma pasta separada para o cofre. Pode ser uma pasta vazia ou a mesma que você já usa no Obsidian.
3. Confira os perfis detectados e desmarque aqueles que não usa. **Cada cliente conectado pode ler e editar todas as notas do cofre ativo.** Decida se quer guardar novas conversas e iniciar o serviço com o Windows.
4. Reabra as IAs e confirme as permissões solicitadas por elas. No Codex, use `/hooks` para revisar os comandos `UserPromptSubmit`, `PostToolUse` e `Stop` do Dragon Records.

Experimente criar uma nota com “O automóvel ficou sem gasolina”. Pressione **Ctrl K** e procure “carro sem combustível” por significado. A primeira indexação pode levar alguns minutos.

## Conexões disponíveis

| Integração | Clientes detectáveis |
| --- | --- |
| MCP e captura por hooks | Codex, Claude Code, Gemini CLI, Grok CLI e Antigravity |
| MCP e captura por plugin nativo | Dragon Harness com perfil desktop e módulos compatíveis |
| MCP para consultar e editar notas | Claude Desktop, Cursor, VS Code, Windsurf e OpenCode |

O instalador procura perfis e caminhos conhecidos. Uma pasta antiga pode aparecer mesmo após remover um aplicativo. O funcionamento dos hooks depende da versão, permissões e eventos de cada cliente. Para outro cliente que aceite MCP local por stdio, copie a configuração em **Cofre e IAs**.

Para mudar a seleção, execute o instalador novamente. Se uma conexão do Dragon Records já aponta para outra cópia do programa, ela é preservada. Confira o relatório `integrations.txt` na pasta `memory/profiles`. Na edição portátil, extraia o ZIP inteiro, abra `DragonRecords-1.0.exe`, escolha o cofre e use `Conectar IAs.cmd` para conectar todos os perfis detectados.

## Conversas e privacidade

- A captura opcional grava novos turnos em Markdown. Comece a pergunta com `[privado]` para pular esse turno no Dragon Records. O cliente de IA pode manter seu próprio histórico.
- A busca semântica roda no PC. Os trechos recuperados podem ser enviados ao provedor da IA que você usa. Abra a mesma pasta de projeto nos clientes para facilitar a recuperação automática e a troca de recados.
- O cofre e o perfil local não são criptografados pelo aplicativo. Faça uma cópia da pasta inteira do cofre antes de formatar o PC. As versões anteriores, recados e preferências ficam à parte em `memory/profiles`. O desinstalador preserva essas informações.
- Para compartilhar o programa, envie o link desta página. Proteja sua pasta de instalação usada, que pode conter cópias das notas.

## Requisitos e verificação

O pacote inclui o Node e o modelo de busca. Obsidian e AI Memory são opcionais. O instalador pode usar a internet para obter o [Microsoft WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) se ele estiver ausente. A edição portátil requer esse componente instalado.

O aplicativo e o instalador ainda não têm assinatura digital. O Windows pode mostrar um aviso de editor desconhecido. Para conferir o download, abra o PowerShell na pasta do arquivo e compare o resultado com [SHA256SUMS.txt](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/SHA256SUMS.txt).

```powershell
Get-FileHash .\DragonRecords-Setup-1.0.0-Windows-x64.exe -Algorithm SHA256
```

[Ver todas as versões](https://github.com/SirusInsano/Dragon-Records/releases) · [Relatar um problema sem anexar dados privados](https://github.com/SirusInsano/Dragon-Records/issues)
