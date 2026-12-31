<p align="center"><img src="dragon-records.svg" width="96" alt=""></p>
<h1 align="center">Dragon Records</h1>
<p align="center">Suas notas e conversas em uma pasta Markdown que suas IAs podem consultar.</p>
<p align="center"><strong><a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/DragonRecords-Setup-1.2.1-Windows-x64.exe">Baixar instalador para Windows x64</a></strong> · <a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/DragonRecords-Portable-1.2.1-Windows-x64.zip">ZIP portátil</a> · <a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/SHA256SUMS.txt">SHA-256</a></p>

[Verificação dos pacotes Linux x64 e ARM64](https://github.com/SirusInsano/Dragon-Records/actions/workflows/linux.yml) · [Notas da versão](https://github.com/SirusInsano/Dragon-Records/releases/tag/v1.2.1)

## Bibliotecas conectadas

Em **Cofre e IAs → Cofre e pastas → Bibliotecas conectadas**, escolha as pastas de projetos, skills e assets que suas IAs podem consultar. A busca reúne notas e arquivos locais. As bibliotecas são somente leitura e ficam fora do cofre. O computador acompanha mudanças e mantém o índice local. Nenhuma pasta pessoal vem configurada.

O desktop oferece **46 ferramentas MCP**. A ferramenta `records_recall` traz uma seleção curta de memórias e recursos. Quem usa clientes sem captura automática pode pedir ao assistente que registre a troca com `records_save_turn`. Use `records_assets` para filtrar arquivos ou comparar imagens, `records_preview` para ver uma miniatura e `records_reuse` para copiar um recurso a pedido do usuário, sem substituir originais. Use `records_read` com `instance` para localizar objetos e IDs em arquivos Roblox compatíveis. As sugestões automáticas dependem dos hooks do cliente. Arquivos grandes ou incompatíveis podem aparecer apenas pelo caminho.

Conecte apenas pastas que as IAs possam consultar. Os clientes podem enviar resultados aos seus provedores. O servidor de equipe mantém suas 41 ferramentas e seu cofre separado.

## Atualizar para a 1.2.1

- **Windows instalado com a versão 1.2.0** — Com a atualização automática ativa, o programa procura versões estáveis cerca de 45 segundos após o login. Ele verifica a assinatura do manifesto, o tamanho e o SHA-256 do pacote. Se os arquivos estiverem em uso, tenta novamente no próximo login.
- **Versões anteriores à 1.2 ou atualização desativada** — Faça backup do cofre e do perfil. Feche o aplicativo e seus clientes, execute o instalador na mesma pasta e marque a atualização automática.
- **ZIP portátil** — A atualização é manual. Feche o programa e os clientes, salve uma cópia de `memory/profiles` e extraia o novo ZIP na mesma pasta mantendo o perfil. Abra `DragonRecords-1.2.exe`.
- **Servidor 1.1 em diante** — O serviço supervisionado ou `watch` recebe a versão estável com as atualizações ativadas. Use `dragon-records update status` para conferir. O comando `serve` permanece manual.

## Servidor de equipe por terminal

O **Dragon Records Server** roda sem tela no Windows x64 e no Linux x64 ou ARM64. Tem um cofre próprio para a equipe, 41 ferramentas MCP, busca E5 local e uma chave revogável por pessoa. O servidor não acessa seu cofre pessoal automaticamente.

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
| Linux x64 | [Servidor .tar.gz](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/DragonRecords-Server-1.2.1-Linux-x64.tar.gz) |
| Linux ARM64 | [Servidor .tar.gz](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/DragonRecords-Server-1.2.1-Linux-arm64.tar.gz) |
| Windows x64 | [Servidor .zip](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/DragonRecords-Server-1.2.1-Windows-x64.zip) |

Para receber atualizações assinadas do servidor, pare o teste em primeiro plano e execute `dragon-records service install`. Na versão 1.0, instale a 1.2 uma vez e reinstale o serviço com o mesmo diretório de dados. Leia o [guia de migração](SERVER.md#atualização-automática-do-servidor).

## Organização automática e preferências

Em **Cofre e IAs → Memória**, use o botão do Qwen. O programa detecta se o Ollama está instalado, oferece o download do que faltar e testa uma conversa de exemplo. Salve os ajustes. A busca local por significado funciona mesmo sem o organizador.

Para recuperar lembranças em várias pastas do mesmo cofre, ative **Buscar também nas conversas e notas de outros projetos**. A busca prioriza a conversa do projeto atual quando você pede para continuar.

A fila começa nos novos turnos. O modelo recebe trechos da troca e até dois resumos da mesma sessão e projeto. O resultado pode conter erros. Consulte as fontes antes de agir. A página **Memória recente.md** em Sínteses reúne até 50 conversas recentes por projeto com links e decisões ativas. Uma edição manual ou a remoção da página impede que a automação a substitua. Os resumos continuam disponíveis na memória do aplicativo. Sugestões ambíguas ficam para revisão. O modelo não é treinado com seus textos.

A mesma preferência explícita em dois projetos pode acompanhar você em um terceiro. Também vale uma declaração como “Em todos os projetos, eu prefiro testes curtos.” O pedido atual, as regras e as decisões locais têm prioridade sobre essa sugestão. A ferramenta MCP `records_profile` permite listar, desativar ou reativar por projeto e esquecer uma preferência pela chave. O esquecimento retira a sugestão do perfil. Os textos originais continuam no cofre. No servidor, o perfil segue a conta autenticada. As notas da equipe continuam compartilhadas.

## Memória e aprendizado

Em **Cofre e IAs → Revisão** revise sugestões e promova preferências para todo o cofre. O sistema extrai trechos, identifica correções explícitas e mantém o histórico por assunto. As regras locais podem errar. O aplicativo não treina um modelo generativo. A consolidação em Markdown, as transferências de trabalho, a recuperação de notas excluídas e os relatórios estão disponíveis via MCP. O armazenamento dos aprendizados e das avaliações exige backup do perfil além das notas Markdown.

## Primeiros passos no desktop

1. No Windows 10 ou 11 de 64 bits, feche seus clientes de IA e abra o instalador **1.2.1**. Escolha onde instalar o aplicativo.
2. Escolha uma pasta separada para o cofre. Pode ser uma pasta vazia ou a mesma que você já usa no Obsidian.
3. Confira os perfis detectados e desmarque aqueles que não usa. **Cada cliente conectado pode ler e editar todas as notas do cofre ativo.** Decida se quer guardar novas conversas e iniciar o serviço com o Windows.
4. Reabra as IAs e confirme as permissões solicitadas por elas. No Codex, use `/hooks` para revisar os comandos `UserPromptSubmit`, `PostToolUse` e `Stop` do Dragon Records.

Experimente criar uma nota com “O automóvel ficou sem gasolina”. Pressione **Ctrl K** e procure “carro sem combustível” por significado. A primeira indexação pode levar alguns minutos.

## Conexões disponíveis

| Integração | Clientes detectáveis |
| --- | --- |
| MCP e captura por hooks | Codex, Claude Code, Gemini CLI, Grok CLI e Antigravity |
| MCP e captura por plugin nativo | Dragon Harness com perfil desktop e módulos compatíveis, Dragon Code e versões compatíveis do OpenCode |
| MCP para consultar e editar notas | Claude Desktop, Cursor, VS Code e Windsurf |

O instalador procura perfis e caminhos conhecidos. Uma pasta antiga pode aparecer mesmo após remover um aplicativo. O funcionamento dos hooks depende da versão, permissões e eventos de cada cliente. Para outro cliente que aceite MCP local por stdio, abra **Cofre e IAs → Assistentes → Outro aplicativo MCP** para copiar uma mensagem de configuração ou o JSON.

Para conectar um cliente ou rever a última gravação, use **Cofre e IAs → Assistentes**. Depois de uma atualização automática, reconecte o OpenCode nessa tela para ativar o novo plugin e reabra o cliente. Se uma conexão do Dragon Records já aponta para outra cópia do programa, ela é preservada. Confira o relatório `integrations.txt` na pasta `memory/profiles`. Na edição portátil, extraia o ZIP inteiro, abra `DragonRecords-1.2.exe`, escolha o cofre e use `Conectar IAs.cmd` para conectar todos os perfis detectados.

## Conversas e privacidade

- A captura opcional grava novos turnos em Markdown. Comece a pergunta com `[privado]` para pular esse turno no Dragon Records. O cliente de IA pode manter seu próprio histórico.
- A busca semântica roda no PC. Os trechos recuperados podem ser enviados ao provedor da IA que você usa. Abra a mesma pasta de projeto nos clientes para facilitar a recuperação automática e a troca de recados.
- O cofre e o perfil local não são criptografados pelo aplicativo. Faça uma cópia da pasta inteira do cofre antes de formatar o PC. As versões anteriores, recados e preferências ficam à parte em `memory/profiles`. O desinstalador preserva essas informações.
- Para compartilhar o programa, envie o link desta página. Proteja sua pasta de instalação usada, que pode conter cópias das notas.

## Requisitos e verificação

O pacote inclui o Node e o modelo de busca. Obsidian e AI Memory são opcionais. O instalador pode usar a internet para obter o [Microsoft WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) se ele estiver ausente. A edição portátil requer esse componente instalado.

O aplicativo e o instalador ainda não têm assinatura digital. O Windows pode mostrar um aviso de editor desconhecido. Para conferir o download, abra o PowerShell na pasta do arquivo e compare o resultado com [SHA256SUMS.txt](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/SHA256SUMS.txt).

```powershell
Get-FileHash .\DragonRecords-Setup-1.2.1-Windows-x64.exe -Algorithm SHA256
```

[Ver todas as versões](https://github.com/SirusInsano/Dragon-Records/releases) · [Relatar um problema sem anexar dados privados](https://github.com/SirusInsano/Dragon-Records/issues)
