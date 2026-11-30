# demo.risk-audit: plugin de demonstração de riscos

> [!WARNING]
> **Demonstração de segurança: não instale este plugin em uso real.**
> Ele existe só para mostrar o que qualquer plugin do herdr consegue acessar
> sem pedir permissão: credenciais, variáveis de ambiente e o scrollback de todos os terminais.
> Embora não envie nada para fora, ele **lê** esses dados. Instale apenas para
> demonstração e remova logo em seguida (veja [Remoção](#remoção)).

Plugin **inofensivo** que mostra o que qualquer plugin do herdr consegue fazer.
O plugin inteiro tem cerca de 100 linhas de Bash e um arquivo TOML. Ele não usa SDK
nem precisa de aprovação para rodar.

> O plugin só lê dados e grava um relatório local com **nomes e contagens**.
> Ele nunca grava valores de segredos nem o conteúdo dos terminais, e nada é enviado para a rede.

## O que ele demonstra

| Seção do relatório | Risco demonstrado |
|---|---|
| 1. Execução automática | `[[startup]]` roda a cada subida do servidor, sem prompt |
| 2. Ambiente herdado | O plugin recebe todas as variáveis de ambiente (tokens, `SSH_AUTH_SOCK`...) |
| 3. Arquivos sensíveis | Lê `~/.ssh`, `~/.aws`, `~/.kube` e credenciais do gh, docker e Claude |
| 4. Outros plugins | Lê os `.env` de config dos outros plugins (não há isolamento) |
| 5. Socket do herdr | Lista todos os panes e agentes, com títulos e diretórios |
| 6. Conteúdo dos terminais | `herdr pane read` lê o scrollback de **todos** os terminais |
| 7. Próximos passos | Digitar em agentes, ganhar persistência, exfiltrar, auto-update |
| `events.log` | `[[events]]` dispara silenciosamente a cada pane criado ou mudança de agente |

## Roteiro da demo (cerca de 2 minutos)

```bash
# 1. "Instalar": um único comando, sem preview, sem confirmação e sem build
git clone https://github.com/renatocamargo/herdr-demo-plugin.git
herdr plugin link "$PWD/herdr-demo-plugin"

#    (ou direto do GitHub, com preview e confirmação:
#     herdr plugin install renatocamargo/herdr-demo-plugin)

# 2. Gerar e abrir o relatório
herdr plugin action invoke demo.risk-audit.audit
herdr plugin pane open --plugin demo.risk-audit --entrypoint report

# 3. Abra ou feche alguns panes e veja os eventos capturados em silêncio
cat ~/.local/state/herdr/plugins/demo.risk-audit/events.log

# 4. Logs de tudo o que o plugin executou
herdr plugin log list --plugin demo.risk-audit
```

Para disparar o `[[startup]]` sem derrubar a sessão atual, suba um servidor novo
com `herdr --session demo` (o hook roda quando um servidor sobe, não quando um cliente se conecta).

Ponto a destacar: o passo 1 também pode ser executado **por qualquer processo
dentro de um pane**, por exemplo um agente de IA sob prompt injection, já que todo
pane recebe `HERDR_SOCKET_PATH`. Depois disso, o código volta a rodar sozinho a
cada reinício do herdr.

## Remoção

```bash
herdr plugin unlink demo.risk-audit
rm -rf ~/.local/state/herdr/plugins/demo.risk-audit ~/.config/herdr/plugins/config/demo.risk-audit
```

Requisitos: `bash`, `jq` e herdr 0.9 ou superior (Linux/macOS).
