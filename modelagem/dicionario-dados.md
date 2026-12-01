# Dicionário de dados — EcoColeta

| Nº | Tabela | Finalidade | Chaves/relacionamentos |
|---:|---|---|---|
| 1 | usuarios | Identidade e acesso. | PK id; email único. |
| 2 | perfis | Papéis de autorização. | PK id; nome único. |
| 3 | usuario_perfis | Associação usuário/perfil. | PK composta; FKs usuarios e perfis. |
| 4 | catadores | Dados do catador. | PK id; FK usuario_id único. |
| 5 | cooperativas | Cadastro da cooperativa. | PK id; registro único opcional. |
| 6 | vinculos_cooperativa | Histórico de vínculo. | PK id; FKs catador e cooperativa. |
| 7 | geradores | Perfil do gerador. | PK id; FK usuario_id único. |
| 8 | enderecos | Endereços dos participantes e locais. | PK id; FK usuario_id opcional. |
| 9 | tipos_materiais | Catálogo de recicláveis. | PK id; nome único. |
| 10 | solicitacoes_coleta | Pedidos de retirada. | PK id; FKs gerador e endereço. |
| 11 | solicitacao_itens | Materiais estimados por pedido. | PK id; FKs solicitação e tipo. |
| 12 | coletas | Execução da solicitação. | PK id; FK solicitação única e cooperativa. |
| 13 | coleta_catadores | Equipe designada. | PK composta coleta/catador. |
| 14 | rotas | Rota de uma coleta. | PK id; FK coleta única. |
| 15 | rota_pontos | Ordem dos endereços visitados. | PK id; FKs rota/endereço; ordem única por rota. |
| 16 | coleta_itens | Quantidades efetivamente recolhidas. | PK id; FKs coleta/tipo. |
| 17 | pesagens | Pesagens dos itens. | PK id; FKs item/usuário. |
| 18 | movimentos_estoque | Entradas, saídas e ajustes. | PK id; FKs cooperativa/tipo. |
| 19 | destinos_materiais | Destinos de materiais. | PK id. |
| 20 | entregas | Entrega da cooperativa ao destino. | PK id; FKs cooperativa/destino. |
| 21 | entrega_itens | Materiais por entrega. | PK id; FKs entrega/tipo. |
| 22 | avaliacoes | Avaliação da coleta. | PK id; FKs coleta/usuário. |
| 23 | notificacoes | Mensagens para usuários. | PK id; FK usuário. |
| 24 | anexos | Metadados dos arquivos. | PK id; FK usuário. |
| 25 | auditoria | Histórico de operações. | PK id; FK usuário opcional. |

**Convenções:** PK = chave primária; FK = chave estrangeira; N:N = muitos para muitos. UUID é o identificador lógico; timestamps usam fuso horário; pesos e quantidades usam NUMERIC. Senhas nunca devem ser armazenadas em texto puro. Dados pessoais devem ser minimizados e protegidos conforme a LGPD. Ver detalhes de tipos, restrições e índices em `database/ecocoleta.sql`.
