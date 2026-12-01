# Diagrama UML de classes — EcoColeta

Modelo conceitual proposto para a solução. Não indica que backend ou classes de software estejam implementados.

```mermaid
classDiagram
direction LR
class Usuario {+UUID id;+string nome;+string email;+string telefone;+string senhaHash;+string status}
class Perfil {+UUID id;+string nome;+string descricao}
class UsuarioPerfil {+UUID usuarioId;+UUID perfilId;+datetime atribuidoEm}
class Catador {+UUID id;+UUID usuarioId;+string documento;+date dataIngresso;+string situacao}
class Cooperativa {+UUID id;+string nome;+string registro;+string situacao}
class VinculoCooperativa {+UUID id;+UUID catadorId;+UUID cooperativaId;+date inicio;+date fim}
class Gerador {+UUID id;+UUID usuarioId;+string tipoGerador;+string nomeExibicao}
class Endereco {+UUID id;+string logradouro;+string numero;+string bairro;+string municipio;+string uf;+string cep}
class TipoMaterial {+UUID id;+string nome;+string unidadePadrao;+bool ativo}
class SolicitacaoColeta {+UUID id;+UUID geradorId;+UUID enderecoId;+datetime solicitadaEm;+string status}
class SolicitacaoItem {+UUID id;+UUID solicitacaoId;+UUID tipoMaterialId;+decimal quantidadeEstimada}
class Coleta {+UUID id;+UUID solicitacaoId;+UUID cooperativaId;+datetime agendadaPara;+string status}
class ColetaCatador {+UUID coletaId;+UUID catadorId;+string papel}
class Rota {+UUID id;+UUID coletaId;+string descricao;+string status}
class RotaPonto {+UUID id;+UUID rotaId;+UUID enderecoId;+int ordem;+string status}
class ColetaItem {+UUID id;+UUID coletaId;+UUID tipoMaterialId;+decimal quantidade;+string unidade}
class Pesagem {+UUID id;+UUID coletaItemId;+UUID usuarioId;+decimal pesoKg;+datetime pesadaEm}
class MovimentoEstoque {+UUID id;+UUID cooperativaId;+UUID tipoMaterialId;+string tipoMovimento;+decimal quantidade}
class DestinoMaterial {+UUID id;+string nome;+string tipoDestino}
class Entrega {+UUID id;+UUID cooperativaId;+UUID destinoMaterialId;+datetime entregueEm}
class EntregaItem {+UUID id;+UUID entregaId;+UUID tipoMaterialId;+decimal quantidadeKg}
class Avaliacao {+UUID id;+UUID coletaId;+UUID usuarioId;+int nota}
class Notificacao {+UUID id;+UUID usuarioId;+string titulo;+datetime enviadaEm}
class Anexo {+UUID id;+UUID usuarioId;+string nomeArquivo;+string caminho}
class Auditoria {+UUID id;+UUID usuarioId;+string entidade;+UUID entidadeId;+string acao}

Usuario "1" --> "0..*" UsuarioPerfil
Perfil "1" --> "0..*" UsuarioPerfil
Usuario "1" --> "0..1" Catador
Usuario "1" --> "0..1" Gerador
Catador "1" --> "0..*" VinculoCooperativa
Cooperativa "1" --> "0..*" VinculoCooperativa
Gerador "1" --> "0..*" SolicitacaoColeta
Endereco "1" --> "0..*" SolicitacaoColeta
SolicitacaoColeta "1" --> "1..*" SolicitacaoItem
TipoMaterial "1" --> "0..*" SolicitacaoItem
SolicitacaoColeta "1" --> "0..1" Coleta
Cooperativa "1" --> "0..*" Coleta
Coleta "1" --> "1..*" ColetaCatador
Catador "1" --> "0..*" ColetaCatador
Coleta "1" --> "0..1" Rota
Rota "1" --> "1..*" RotaPonto
Endereco "1" --> "0..*" RotaPonto
Coleta "1" --> "0..*" ColetaItem
TipoMaterial "1" --> "0..*" ColetaItem
ColetaItem "1" --> "0..*" Pesagem
Usuario "1" --> "0..*" Pesagem
Cooperativa "1" --> "0..*" MovimentoEstoque
TipoMaterial "1" --> "0..*" MovimentoEstoque
Cooperativa "1" --> "0..*" Entrega
DestinoMaterial "1" --> "0..*" Entrega
Entrega "1" --> "1..*" EntregaItem
TipoMaterial "1" --> "0..*" EntregaItem
Coleta "1" --> "0..*" Avaliacao
Usuario "1" --> "0..*" Avaliacao
Usuario "1" --> "0..*" Notificacao
Usuario "1" --> "0..*" Anexo
Usuario "1" --> "0..*" Auditoria
```

## Responsabilidades
- **Usuario, Perfil, UsuarioPerfil:** identidade e autorização.
- **Catador, Cooperativa, VinculoCooperativa:** dados profissionais e histórico de vínculo.
- **Gerador, Endereco:** origem e localização textual.
- **SolicitacaoColeta, SolicitacaoItem:** pedido e materiais estimados.
- **Coleta, ColetaCatador, Rota, RotaPonto:** execução, equipe e sequência de locais.
- **TipoMaterial, ColetaItem, Pesagem:** catálogo, material recolhido e pesagem.
- **MovimentoEstoque, DestinoMaterial, Entrega, EntregaItem:** estoque e destinação.
- **Avaliacao, Notificacao, Anexo, Auditoria:** avaliação, comunicação, arquivos e rastreabilidade.

## Decisões
UUID como identificador; credenciais sempre armazenadas como hash; endereço textual disponível mesmo sem GPS; vínculo histórico em entidade associativa; movimentos registrados como eventos. Validar multiplicidades e regras com catadores/cooperativas antes da implementação.
