<p align="center"><img src="dragon-records.svg" width="92" alt="Dragão dourado do Dragon Records"></p>
<h1 align="center">Dragon Records</h1>
<p align="center">Uma pasta para suas notas, decisões e conversas. Uma memória que suas IAs podem consultar.</p>
<p align="center"><strong><a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe">Baixar para Windows</a></strong>　·　<a href="https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Portable-1.2.2-Windows-x64.zip">ZIP portátil</a>　·　<a href="#servidor-por-terminal">Linux e Mac</a>　·　<a href="https://github.com/SirusInsano/Dragon-Records/releases/tag/v1.2.2">Novidades da 1.2.2</a></p>

![Observatório do Dragon Records com as notas em órbita de um buraco negro](imagens/universo.png)

Imagine que você definiu as regras de um jogo no Claude Code e voltou ao projeto uma semana depois no Codex. Com os dois conectados ao mesmo cofre, você pode pedir **“O que decidimos sobre a progressão e de onde eu continuo?”**. O Dragon Records procura trechos relevantes por texto e significado e entrega as fontes para a IA.

O cofre é uma pasta de arquivos Markdown. Você escolhe onde ela fica e pode abri-la em qualquer editor. **Obsidian e AI Memory são opcionais.** O índice semântico E5 já acompanha o aplicativo.

## Escolha sua edição

| Quero… | O que usar |
| --- | --- |
| Organizar minhas notas, explorar o mapa e conectar assistentes no PC | [Desktop para Windows 10 ou 11 x64](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe) |
| Levar o aplicativo em uma pasta | [ZIP portátil para Windows x64](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Portable-1.2.2-Windows-x64.zip) |
| Criar um cofre para uma equipe em Linux, macOS ou Windows | [Servidor por terminal](#servidor-por-terminal) |
| Usar no Mac ou em outro dispositivo um servidor que já existe | [Conectar minha IA](#conectar-minha-ia-a-uma-equipe) |

A interface gráfica e as bibliotecas conectadas ficam no **desktop Windows**. O servidor por terminal mantém seu próprio cofre e suas chaves. As pastas pessoais do desktop permanecem separadas.

## Começar no Windows

1. Abra o instalador. Escolha a pasta do programa e, separadamente, uma pasta para o cofre. Pode ser uma pasta Markdown que você já usa.
2. Marque os assistentes que quer conectar. Confira as opções de captura, busca entre projetos, início com o Windows e atualização automática.
3. Abra **Dragon Records → Configurações → Geral**. Confira o caminho e o progresso da indexação. Na edição portátil, extraia o ZIP inteiro, abra `DragonRecords-Cosmos.exe`, escolha a pasta e salve.
4. Em **Assistentes**, conecte os clientes desejados e reabra cada um. Aprove a integração no próprio cliente quando ele solicitar.
5. Faça um teste. Peça à IA para executar `records_status` e confirmar o cofre. Depois peça uma busca sobre uma nota que você conhece. Confira **Atividade das IAs**.

Se preferir baixar o instalador pelo Prompt de Comando do Windows, execute na pasta onde quer salvar o arquivo.

```bat
curl.exe -fL "https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe" -o DragonRecords-Setup.exe
certutil -hashfile DragonRecords-Setup.exe SHA256
```

Compare o resultado com o [SHA-256 do instalador R2](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe.sha256). Se corresponder, abra `DragonRecords-Setup.exe`. O Windows pode mostrar um aviso de editor desconhecido. O editor clássico usa WebView2, que o instalador pode baixar da Microsoft.

### Se a instalação antiga mostrou “DeleteFile falhou, código 5”

Feche o Dragon Records e os clientes de IA, inclusive na bandeja do Windows. Se o instalador anterior ainda estiver aberto e **Tentar novamente** não funcionar, cancele. Não ignore o arquivo. Faça uma cópia do cofre e de `memory/profiles` e execute o [instalador R2](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe) na mesma pasta do programa. Confirme o caminho do cofre que você já usa. Não é necessário desinstalar primeiro.

O R2 mantém o `node.exe` quando é idêntico ao do pacote. Se o Windows ainda bloquear algum componente, reinicie o PC e instale antes de abrir as IAs. Se persistir, confira se o usuário pode gravar na pasta. Quem já usa a 1.2.2 sem erro pode continuar com a instalação atual.

## Explore seu cofre

![Cérebro preto e dourado com pontos de memória](imagens/cerebro.png)

- **Universo e Cérebro** mostram até 1.400 notas recentes. Arraste para girar, use a roda para aproximar e passe o mouse sobre uma estrela para identificar a nota. Clique para ler um trecho. As linhas indicam proximidade visual dentro de cada projeto.
- **Ctrl + K** pesquisa em todo o cofre, inclusive nas notas que estão fora do mapa. **Esc** fecha o painel.
- **Ctrl + vírgula** abre as configurações. Em **Biblioteca e editor**, você pode abrir e editar as notas completas. Para iniciar diretamente o editor clássico, execute `DragonRecords-1.2.exe --library` na pasta do programa.
- **Atividade das IAs** sinaliza consultas e gravações compatíveis enquanto o Observatório está aberto e a captura está ativada. Uma onda dourada indica consulta. Uma gravação aparece em verde no Universo e em marfim no Cérebro. O movimento de fundo é contínuo.
- **Histórico** agrupa as conversas dos últimos 14 dias pela data de modificação dos arquivos. Mostra também o total de notas de cada projeto.

| Atividade das IAs | Histórico de conversas |
| --- | --- |
| [![Consultas e gravações recentes](imagens/atividade.png)](imagens/atividade.png) | [![Gráfico de 14 dias e lista de projetos](imagens/historico.png)](imagens/historico.png) |

*Capturas da versão Windows com um cofre de demonstração. Nenhum projeto pessoal acompanha o download.*

## Pastas, aprendizado e assistentes

**Bibliotecas.** Em Configurações → Bibliotecas, escolha uma pasta de projetos, skills ou assets, clique em **Adicionar** e salve. Acompanhe o índice ou use **Atualizar índice**. As IAs podem pesquisar arquivos compatíveis e solicitar uma cópia para outro projeto. Desconectar preserva os originais. Arquivos grandes podem aparecer apenas pelo caminho.

**IA local.** Em Geral, habilite o salvamento das conversas e o aprendizado de decisões. Em IA local, instale o Ollama e o Qwen sugerido ou selecione um modelo de texto instalado. Use **Testar e ativar** e acompanhe a fila. O modelo organiza novas conversas e produz sínteses que podem conter erros. Confira as fontes. A pesquisa por significado também funciona sem esse modelo.

**Assistentes.** O MCP é a conexão entre a IA e as ferramentas do cofre. A captura automática exige que o aplicativo envie os turnos por hooks ou por uma integração nativa.

| Integração no Windows | Clientes detectáveis |
| --- | --- |
| MCP e hooks | Codex, Claude Code, Gemini CLI, Grok CLI, Antigravity |
| MCP e integração nativa ou plugin | Dragon Harness, Dragon Code, OpenCode compatível |
| MCP para consultar e editar notas | Claude Desktop, Cursor, VS Code, Windsurf |

A disponibilidade depende da versão e das permissões do cliente. Para outro aplicativo com MCP local por stdio, use **Assistentes → Copiar para minha IA** ou **Copiar JSON**. A conexão habilita ferramentas. Cada cliente decide quando chamá-las.

O desktop oferece 46 ferramentas MCP. Entre elas, `records_recall` seleciona trechos para retomar uma tarefa, `records_save_turn` registra uma troca quando a captura está habilitada, `records_assets` localiza recursos, `records_preview` mostra prévias e `records_reuse` copia um recurso sem substituir o original.

## Servidor por terminal

Use esta edição para hospedar as notas de uma equipe. Ela inclui o runtime, SQLite, a busca E5 e 41 ferramentas MCP. Você pode manter o serviço rodando sem abrir uma interface gráfica.

### Linux e macOS

Abra o Terminal. O [instalador](install.sh) identifica o sistema e a arquitetura, baixa o pacote e confere o SHA-256. Execute como o usuário que vai manter o cofre.

```sh
curl -fsSL https://raw.githubusercontent.com/SirusInsano/Dragon-Records/main/install.sh -o dragon-install.sh && sh dragon-install.sh
```

Para usar o comando na sessão atual do Terminal, execute

```sh
export PATH="$HOME/.local/bin:$PATH"
dragon-records help
```

Se preferir, use diretamente `"$HOME/.local/bin/dragon-records"`. No Linux, use uma distribuição com glibc moderna. No Mac, o pacote é para terminal. Use `watch` em primeiro plano se desejar atualizações automáticas.

### Windows PowerShell

Este comando instala apenas o servidor. [Confira o script](install.ps1) antes de executá-lo.

```powershell
Invoke-WebRequest -UseBasicParsing https://raw.githubusercontent.com/SirusInsano/Dragon-Records/main/install.ps1 -OutFile .\dragon-install.ps1 -ErrorAction Stop
.\dragon-install.ps1
dragon-records.cmd help
```

### Criar uma equipe

Execute `init` uma única vez para um cofre novo. Troque os nomes dos exemplos pelos dos integrantes.

```sh
dragon-records init
dragon-records user add ana write
dragon-records user add visitante read
dragon-records serve
```

Cada comando de criação de usuário mostra uma chave individual uma única vez. Guarde-a e entregue-a ao titular em um canal privado. Para cancelar o acesso, use `dragon-records user revoke visitante`. No Windows, use `dragon-records.cmd`.

### Conectar minha IA a uma equipe

Peça ao administrador o endereço HTTPS do servidor e uma chave pessoal. Em um cliente MCP que aceite **Streamable HTTP**, adicione um servidor remoto com a URL fornecida, terminando em `/mcp`. Configure a chave como token Bearer no armazenamento de segredos do cliente. Se o aplicativo usar cabeçalhos, a forma é `Authorization: Bearer SUA_CHAVE`. Não envie a chave no chat.

Para testar na mesma máquina do servidor, use `http://127.0.0.1:7481/mcp`. Em outro dispositivo, use o endereço HTTPS acessível na sua rede. Não é necessário instalar o Codex para usar o Dragon Records com outro cliente compatível.

[Manual do servidor](SERVER.md) · [Testes de instalação](https://github.com/SirusInsano/Dragon-Records/actions/workflows/linux.yml)

<details>
<summary>Pacotes do servidor para instalação manual</summary>

| Sistema | Download |
| --- | --- |
| Linux | [x64](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Server-1.2.2-Linux-x64.tar.gz) · [ARM64](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Server-1.2.2-Linux-arm64.tar.gz) |
| macOS | [Apple Silicon](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Server-1.2.2-macOS-arm64.tar.gz) · [Intel](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Server-1.2.2-macOS-x64.tar.gz) |
| Windows | [x64](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Server-1.2.2-Windows-x64.zip) |

</details>

## Privacidade, backup e atualizações

- Comece uma mensagem com `[privado]` para pular o registro desse turno no Dragon Records. O assistente pode manter seu próprio histórico. Trechos recuperados e caminhos de arquivos podem chegar ao provedor da IA.
- Escolha com cuidado as pastas e os clientes conectados. O aplicativo não criptografa o cofre nem o perfil. Faça backup do cofre e de `memory/profiles`. No servidor, preserve o diretório de dados, por padrão `~/.dragon-records-server`.
- **Windows instalado** com atualização automática ativa desde a 1.2 verifica versões estáveis após o login. Se o aplicativo estiver em uso, tenta de novo no próximo login. Para atualizar manualmente, feche os clientes e use o instalador na mesma pasta.
- **ZIP portátil** requer atualização manual. Feche o aplicativo e os clientes, faça backup e extraia o novo ZIP na mesma pasta preservando o perfil.
- **Servidor** com `watch` ou serviço supervisionado verifica o manifesto assinado. Consulte `dragon-records update status`. O modo `serve` permanece manual. Veja o [guia de migração](SERVER.md) antes de trocar a instalação.

[Notas de versão](https://github.com/SirusInsano/Dragon-Records/releases) · [Verificar o R2](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/DragonRecords-Setup-1.2.2-Windows-x64-r2.exe.sha256) · [Verificar os pacotes originais](https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/SHA256SUMS.txt) · [Relatar um problema sem anexar dados privados](https://github.com/SirusInsano/Dragon-Records/issues)
