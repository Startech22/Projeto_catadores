# Casos de uso — EcoColeta

**Contexto:** proposta acadêmica para apoiar catadores e cooperativas na organização da coleta de recicláveis. Especificações propostas; não representam funcionalidades já implementadas no protótipo estático.

## Atores
- **Catador:** consulta coletas, registra materiais e acompanha histórico.
- **Cooperativa:** administra equipe, distribui coletas, confere materiais e consulta indicadores.
- **Gerador:** residência, condomínio, comércio ou instituição que solicita retirada.
- **Administrador:** administra cadastros de referência, permissões e auditoria.
- **Serviço de notificação:** integração futura para avisos.

## Diagrama geral
```mermaid
flowchart LR
 G[Gerador] --> UC1((UC01 Gerenciar cadastros))
 A[Administrador] --> UC1
 C[Catador] --> UC1
 K[Cooperativa] --> UC1
 G --> UC2((UC02 Solicitar e acompanhar coleta))
 C --> UC2
 K --> UC2
 C --> UC3((UC03 Registrar materiais e relatórios))
 K --> UC3
 A --> UC3
```

## UC01 — Gerenciar cadastros e participantes
**Objetivo:** cadastrar e manter usuários, catadores, cooperativas, geradores e seus vínculos.  
**Atores principais:** Administrador e Cooperativa. **Secundários:** Catador e Gerador.  
**Pré-condições:** plataforma disponível; usuário autenticado e autorizado.  
**Pós-condições:** cadastro gravado/atualizado e operação auditada.

**Fluxo principal**
1. Ator abre a área de participantes.
2. Sistema exibe os tipos de cadastro permitidos ao perfil.
3. Ator escolhe catador, cooperativa ou gerador.
4. Sistema apresenta campos e orientações de privacidade.
5. Ator informa dados e, quando aplicável, endereço e vínculo.
6. Sistema valida obrigatoriedade, formato e duplicidade.
7. Sistema grava cadastro e auditoria.
8. Sistema confirma a operação.

**Alternativas**
- Dados inválidos: destacar campos e solicitar correção.
- Registro possivelmente duplicado: informar e permitir consulta conforme permissão.
- Vínculo sujeito à aprovação: manter pendente até decisão autorizada.
- Sem permissão: bloquear a ação.
- Edição: preservar o histórico da alteração.

**Regras**
- RN01: identificador único para cada usuário.
- RN02: credenciais armazenadas somente como hash seguro no backend.
- RN03: dados pessoais limitados ao necessário e com acesso restrito.
- RN04: vínculos Catador–Cooperativa devem registrar início, fim e situação.
- RN05: somente perfis autorizados aprovam, suspendem ou inativam participantes.

## UC02 — Solicitar, planejar e acompanhar coleta
**Objetivo:** registrar solicitação de retirada, designar responsável e acompanhar execução.  
**Atores principais:** Gerador e Catador. **Secundário:** Cooperativa e Administrador.  
**Pré-condições:** gerador cadastrado, endereço informado e catálogo de materiais disponível.  
**Pós-condições:** solicitação registrada; quando aceita, coleta agendada com situação e responsável.

**Fluxo principal**
1. Gerador escolhe solicitar coleta.
2. Sistema permite selecionar ou cadastrar endereço.
3. Gerador informa materiais estimados, descrição e disponibilidade.
4. Sistema valida e registra como PENDENTE.
5. Catador/Cooperativa consulta solicitações compatíveis.
6. Responsável aceita e propõe data/horário.
7. Sistema cria coleta e associa equipe.
8. Gerador recebe confirmação e acompanha situação.
9. Catador atualiza andamento e conclusão.
10. Sistema mantém histórico de mudanças.

**Alternativas**
- Dados incompletos: não registrar até correção.
- Sem responsável: manter pendente.
- Recusa: registrar motivo e devolver à fila ou encerrar conforme regra.
- Cancelamento: exigir motivo e registrar autor/data.
- Mudança de horário: solicitar confirmação quando necessário.
- Falha de GPS/rede: permitir endereço textual e registro básico.

**Regras**
- RN06: uma solicitação origina no máximo uma coleta nesta versão inicial.
- RN07: alterações de situação exigem usuário autorizado.
- RN08: toda mudança registra usuário e data/hora.
- RN09: GPS é opcional e futuro; endereço manual deve ser aceito.
- RN10: regras de agenda e cancelamento devem ser validadas com cooperativas.

## UC03 — Registrar materiais e emitir relatórios
**Objetivo:** registrar materiais recolhidos, pesagens, movimentações e entregas, permitindo relatórios.  
**Atores principais:** Catador e Cooperativa. **Secundário:** Administrador.  
**Pré-condições:** coleta existente, usuário autorizado e tipos de materiais ativos.  
**Pós-condições:** itens/pesagens vinculados à coleta e relatórios consultáveis conforme permissão.

**Fluxo principal**
1. Catador abre coleta em andamento.
2. Sistema apresenta catálogo de materiais.
3. Catador seleciona material e informa quantidade/unidade.
4. Catador informa peso em quilogramas quando houver balança.
5. Sistema valida valores e vínculo com a coleta.
6. Sistema grava item e pesagem com responsável e data/hora.
7. Cooperativa confere registros e lança movimentações de estoque.
8. Cooperativa registra entrega/destinação.
9. Ator autorizado seleciona filtros de relatório.
10. Sistema apresenta totais e histórico; exportação pode ser implementada posteriormente.

**Alternativas**
- Peso inválido: rejeitar valor negativo ou nulo.
- Material ausente: solicitar inclusão ao perfil autorizado.
- Divergência: marcar pendência e preservar lançamento original.
- Coleta encerrada: bloquear lançamento, salvo reabertura auditada.
- Sem dados no período: apresentar mensagem, sem inventar resultados.

**Regras**
- RN11: peso armazenado em kg com precisão decimal.
- RN12: correções preservam valor anterior, autor e data.
- RN13: movimento de estoque registra tipo, quantidade, data e referência.
- RN14: relatórios respeitam permissões e minimizam dados pessoais.
- RN15: indicadores demonstrativos devem ser identificados como fictícios.

## Rastreabilidade
| Caso | Requisitos |
|---|---|
| UC01 | RF01 cadastro de catadores/cooperativas; controle de acesso |
| UC02 | RF02 pontos geradores; RF03 solicitações; RF04 consulta de pontos; RF05 organização de rotas |
| UC03 | RF06 tipo/peso/valor dos materiais; RF07 histórico e relatórios |

## Pontos para validação com usuários
Confirmar campos realmente necessários, regras de aprovação/cancelamento, possibilidade de múltiplas viagens por pedido, processo de pesagem, unidades, privacidade e necessidade de GPS.
