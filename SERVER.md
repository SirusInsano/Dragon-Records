# Dragon Records Server 1.0.0

Um processo sem tela por equipe. Execute na conta do serviço com acesso exclusivo ao diretório de dados. O pacote tem Node, SQLite, o modelo E5 e o servidor MCP. Não precisa do desktop, Obsidian ou AI Memory. Linux requer glibc moderna em x64 ou arm64. No Windows x64 use dragon-records.cmd.

## Primeira execução

O instalador por comando coloca o programa em ~/.local/share/dragon-records/1.0.0 no Linux e em %LOCALAPPDATA%\DragonRecordsServer\1.0.0 no Windows. Se extrair manualmente, use ./dragon-records no diretório extraído. A pasta de dados padrão é ~/.dragon-records-server. Use --home com o mesmo caminho absoluto em todos os comandos para escolher outra, inclusive para hospedar várias equipes em portas diferentes.

```sh
dragon-records init
dragon-records user add ana write
dragon-records user add bia write
dragon-records user add visitante read
dragon-records serve
```

Cada comando user add mostra uma chave individual uma única vez. Guarde-a em um gerenciador de segredos. Evite histórico de terminal, capturas de tela, repositórios e arquivos de projeto. Para trocar uma chave use user revoke e depois user add. Revogar impede novas chamadas, sem cancelar as já em execução.

- **read** consulta o cofre inteiro, inclusive conversas, histórico e metadados compartilhados.
- **write** também edita notas, registra fatos, envia mensagens e publica conversas. A edição permite substituir o texto inteiro de uma nota.
- **admin** também gerencia a lixeira, aprova sugestões, grava lotes, compartilha preferências globais e aplica a retenção. Somente o terminal do servidor administra usuários.

Todos os projetos desse cofre são compartilhados. Separe equipes ou dados privados com outra instância e diretórios distintos. Os nomes dos operadores são vinculados à chave. Agentes e sessões são rótulos declarados pelos clientes. A auditoria registra operador, ação, alvo e resultado, sem gravar tokens. Não aponta autores de alterações externas no disco.

## Conexão

O servidor inicia apenas em 127.0.0.1:7481. Para acesso remoto sem abrir portas novas, mantenha um túnel no computador de cada usuário autorizado ao SSH.

```sh
ssh -N -L 7481:127.0.0.1:7481 usuario@servidor
```

No cliente MCP com suporte a Streamable HTTP, use http://127.0.0.1:7481/mcp e cabeçalho Authorization com Bearer seguido de espaço e da chave pessoal. Em clientes com suporte a variável de ambiente, selecione DRAGON_RECORDS_TEAM_TOKEN para o bearer. Nunca cole a chave em conversas com IAs. Para rede privada com HTTPS, use um certificado válido para o nome do servidor e uma chave PEM legível apenas pela conta do serviço.

```sh
dragon-records serve --bind 10.0.0.8 --cert /etc/dragon/fullchain.pem --key /etc/dragon/key.pem
```

Proteja o serviço com rede privada ou firewall. O instalador não altera o firewall. O servidor aceita clientes nativos, sem acesso direto a partir de páginas web. Para clientes que exigem OAuth ou apenas stdio, essa URL sozinha não é suficiente.

## Operação e reinício

Com o servidor de teste parado, use dragon-records service install. No Linux, a unidade systemd do usuário precisa de um gerenciador de usuário ativo. Para iniciar antes de abrir uma sessão, um administrador pode habilitar linger para essa conta com loginctl enable-linger NOME. No Windows a tarefa inicia no login. Use service remove para desfazer. Passe as mesmas opções de porta, certificado e host ao instalar o serviço permanente. O comando status verifica a instância no endereço configurado, com acesso ao certificado quando aplicável.

```sh
dragon-records status
dragon-records user list
dragon-records audit
dragon-records user revoke visitante
```

Para backup, pare a instância e copie de forma privada todo o diretório de dados, incluindo Cofre, state e team.sqlite. Restaure no mesmo caminho e sistema para manter a chave do índice. Proteja esse backup como informação confidencial. Os arquivos e o banco não têm criptografia própria. Não sirva uma cópia da pasta de instalação já usada por alguém.

## Captura opcional na equipe

A conexão MCP autoriza consultas e gravações. Para enviar conversas automaticamente, configure também o hook do cliente na máquina do usuário. O comando dragon-records hook codex lê o JSON do evento em stdin. Para Claude Code troque codex por claude. Registre UserPromptSubmit, Stop e, se desejar nomes das ferramentas usadas, PostToolUse. O cliente precisa repassar as quatro variáveis ao processo do hook.

- DRAGON_RECORDS_TEAM_URL contém o endereço do servidor com /mcp. Use HTTPS ou http://127.0.0.1:7481/mcp.
- DRAGON_RECORDS_TEAM_TOKEN contém a chave individual.
- DRAGON_RECORDS_TEAM_ROOT é o caminho local absoluto da pasta de trabalho autorizada.
- DRAGON_RECORDS_TEAM_PROJECT é o mesmo identificador nas máquinas da equipe, com letras ASCII, dígitos, hífen e sublinhado.

Com essas variáveis, o hook utiliza a equipe no lugar do cofre pessoal e ignora diretórios fora da pasta autorizada. Só configure esse ambiente para clientes de trabalho. O prefixo [privado] pula um turno. Perguntas, respostas e sugestões de aprendizado da equipe podem ser vistas por todos os membros. Não inclua segredos. Em falha de rede o turno pode não ser registrado. A instalação do servidor por si só não copia conversas do desktop.
