# Diagrama entidade-relacionamento — EcoColeta

Modelo lógico proposto com **25 tabelas**. O SQL correspondente está em `database/ecocoleta.sql`. O modelo é documentação de projeto, não prova de banco implantado.

```mermaid
erDiagram
 USUARIOS ||--o{ USUARIO_PERFIS : possui
 PERFIS ||--o{ USUARIO_PERFIS : atribuido
 USUARIOS ||--o| CATADORES : perfil
 USUARIOS ||--o| GERADORES : perfil
 CATADORES ||--o{ VINCULOS_COOPERATIVA : vinculo
 COOPERATIVAS ||--o{ VINCULOS_COOPERATIVA : agrega
 USUARIOS ||--o{ ENDERECOS : cadastra
 GERADORES ||--o{ SOLICITACOES_COLETA : solicita
 ENDERECOS ||--o{ SOLICITACOES_COLETA : localiza
 SOLICITACOES_COLETA ||--|{ SOLICITACAO_ITENS : contem
 TIPOS_MATERIAIS ||--o{ SOLICITACAO_ITENS : material
 SOLICITACOES_COLETA ||--o| COLETAS : origina
 COOPERATIVAS ||--o{ COLETAS : organiza
 COLETAS ||--|{ COLETA_CATADORES : equipe
 CATADORES ||--o{ COLETA_CATADORES : participa
 COLETAS ||--o| ROTAS : possui
 ROTAS ||--|{ ROTA_PONTOS : ordena
 ENDERECOS ||--o{ ROTA_PONTOS : local
 COLETAS ||--o{ COLETA_ITENS : registra
 TIPOS_MATERIAIS ||--o{ COLETA_ITENS : classifica
 COLETA_ITENS ||--o{ PESAGENS : recebe
 USUARIOS ||--o{ PESAGENS : registra
 COOPERATIVAS ||--o{ MOVIMENTOS_ESTOQUE : controla
 TIPOS_MATERIAIS ||--o{ MOVIMENTOS_ESTOQUE : movimenta
 COOPERATIVAS ||--o{ ENTREGAS : realiza
 DESTINOS_MATERIAIS ||--o{ ENTREGAS : recebe
 ENTREGAS ||--|{ ENTREGA_ITENS : detalha
 TIPOS_MATERIAIS ||--o{ ENTREGA_ITENS : classifica
 COLETAS ||--o{ AVALIACOES : recebe
 USUARIOS ||--o{ AVALIACOES : escreve
 USUARIOS ||--o{ NOTIFICACOES : recebe
 USUARIOS ||--o{ ANEXOS : envia
 USUARIOS ||--o{ AUDITORIA : executa
```

## As 25 tabelas
1. `usuarios` — identidade e acesso.
2. `perfis` — papéis de autorização.
3. `usuario_perfis` — associação N:N usuário/perfil.
4. `catadores` — dados específicos de catadores.
5. `cooperativas` — cooperativas.
6. `vinculos_cooperativa` — histórico de vínculos.
7. `geradores` — residências, condomínios, comércios e instituições.
8. `enderecos` — endereços.
9. `tipos_materiais` — catálogo de materiais.
10. `solicitacoes_coleta` — pedidos de retirada.
11. `solicitacao_itens` — materiais estimados por pedido.
12. `coletas` — execução agendada/realizada.
13. `coleta_catadores` — equipe da coleta.
14. `rotas` — rota planejada.
15. `rota_pontos` — sequência de locais.
16. `coleta_itens` — materiais efetivamente recolhidos.
17. `pesagens` — registros de peso.
18. `movimentos_estoque` — entradas, saídas e ajustes.
19. `destinos_materiais` — recicladoras/compradores/destinos.
20. `entregas` — entregas a destinos.
21. `entrega_itens` — materiais por entrega.
22. `avaliacoes` — avaliação da coleta.
23. `notificacoes` — mensagens e leitura.
24. `anexos` — metadados de arquivos.
25. `auditoria` — rastreabilidade de operações.

## Regras de integridade
PKs identificam registros e FKs mantêm relacionamentos; tabelas associativas resolvem N:N. Pesos e quantidades usam tipos decimais. A tabela auditoria usa entidade/entidade_id polimórficos e requer controle na camada de aplicação. O modelo limita uma coleta por solicitação; se o processo permitir múltiplas viagens, essa restrição deverá ser revista.
