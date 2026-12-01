<img src="logo-ecocoleta.png" alt="Logotipo EcoColeta" style="width: 60%; height: auto;" align="center">

# EcoColeta  - **Conectando pessoas, preservando o futuro.**

Portfólio público do Projeto Interdisciplinar I — Gestão da Tecnologia da Informação (2026.02).  
>- **Integrante:** Alessandra Ribas.  
>- **Instituição:** Instituto Federal do Paraná (IFPR) — Campus Pinhais.

### Conteúdo
- `index.html`: página pública do projeto.
- `assets/logo-ecocoleta.png`: logotipo e identidade visual.
- `docs/`: requisitos, arquitetura, instalação, evolução e resultados da pesquisa.
- `pesquisa/`: relatório em PDF e gráfico de indicadores.

### Identidade visual
A identidade utiliza tons de verde para comunicar sustentabilidade, reciclagem e conexão com a natureza, com elementos gráficos que remetem ao trabalho dos catadores e à paisagem urbana.

### Publicação
Consulte: https://startech22.github.io/Projeto_catadores/

# Estrutura 

Projeto_catadores/ <br>
├── docs/<br>
│   ├── casos-de-uso/<br>
│   │   ├── UC01-cadastros.md<br>
│   │   ├── UC02-coletas.md<br>
│   │   └── UC03-materiais-relatorios.md<br>
│   ├── diagramas/<br>
│   │   ├── casos-de-uso.png<br>
│   │   ├── diagrama-classes.png<br>
│   │   └── diagrama-der.png<br>
│   ├── modelo-dados/<br>
│   │   ├── modelo.sql<br>
│   │   └── dicionario-dados.md<br>
│   ├── requisitos.md<br>
│   └── arquitetura.md<br>
└── README.md<br>

# Requisitos do EcoColeta

## Objetivo
Apoiar a conexão entre catadores/cooperativas e geradores de materiais recicláveis, além de organizar informações básicas sobre coletas.

### Alinhamento aos Objetivos de Desenvolvimento Sustentável (ODS)
O projeto EcoColeta está alinhado principalmente aos ODS 8 (Trabalho Decente e Crescimento Econômico), 11 (Cidades e Comunidades Sustentáveis) e 12 (Consumo e Produção Responsáveis), ao propor uma solução tecnológica para melhorar a organização, a eficiência e a segurança da coleta de materiais recicláveis. 
A iniciativa busca valorizar e profissionalizar o trabalho dos catadores, contribuir para a gestão adequada dos resíduos e incentivar a economia circular. 
Também se relaciona aos ODS 3 (Saúde e Bem-Estar), pela busca da redução do esforço físico e dos riscos ocupacionais, e 13 (Ação Contra a Mudança Global do Clima), pelo incentivo a práticas mais sustentáveis.

### Requisitos funcionais propostos
- RF01 — Cadastrar catadores e cooperativas.
- RF02 — Cadastrar pontos geradores (residências, condomínios, comércios e instituições).
- RF03 — Registrar solicitações e oportunidades de coleta.
- RF04 — Consultar pontos de coleta e materiais disponíveis.
- RF05 — Organizar uma sequência básica de locais/rotas.
- RF06 — Registrar tipo, peso/quantidade e valor dos materiais.
- RF07 — Consultar histórico e relatórios simples.

### Requisitos não funcionais propostos
- RNF01 — Interface simples, responsiva e acessível em celulares.
- RNF02 — Proteger dados pessoais e restringir acesso conforme perfil.
- RNF03 — Utilizar linguagem clara e orientações objetivas.
- RNF04 — Manter registros consistentes e permitir correção de informações.
- RNF05 — Considerar conectividade limitada e condições reais de uso.

> Os requisitos são propostas iniciais e devem ser priorizados e validados diretamente com catadores e cooperativas antes da implementação.

# Arquitetura e estado atual

### Visão proposta
1. Interface web responsiva para os participantes.
2. Camada de aplicação para cadastro, solicitações, coletas e relatórios.
3. Serviço de dados com autenticação e controle de acesso.
4. Integrações futuras, se justificadas: mapas/geolocalização e notificações.

### Estado deste repositório
- `index.html`: página pública/portfólio acadêmico.
- `assets/logo-ecocoleta.png`: identidade visual.
- `pesquisa/`: relatório e indicadores da pesquisa exploratória.
- `docs/`: documentação do projeto.

> A arquitetura acima é uma visão de evolução, não uma descrição de funcionalidades já entregues.

# Pesquisa e validação com potenciais usuários

### Metodologia:

Foi aplicado um questionário para compreender a percepção da população sobre o trabalho dos catadores e identificar oportunidades de aplicação de tecnologia e logística. A pesquisa reuniu 134 respostas, entre **25/08/2026 e 01/10/2026**.

> Os resultados representam as percepções das pessoas que responderam ao questionário, não devem ser tratados como amostra estatisticamente representativa de toda a população. 

### Problemas mais citados:
- 81,3% As condições precárias de trabalho.
- 69,4% Baixa remuneração.
- 68,7% Falta apoio do poder público.
- 67,9% O trabalho dos catadores não é devidamente valorizado. 
- 61.9% Falta de formalização/reconhecimento.
- 53.7% Dificuldade de transporte do material.
- 47.8% Falta de organização logística.

### Soluções tecnológicas mais citadas:
- 91,8% Utilizariam ou talvez utilizariam um site/aplicativo para solicitar coletas.
- 71.6% Conexão com condomínios, comércios e indústrias.
- 65.7% Pontos de entrega pela cidade.
- 53.7% Mapa, pontos de coleta e preços atualizados.
- 53.7% Cadastro digital de catadores/cooperativas.
- 47.8% Organização de rotas.
- 46.3% Registro de peso e valor.

### Fatores que motivam a destinação correta:
- 74.6% Conscientização ambiental.
- 64.2% Apoiar a renda dos catadores.
- 56.7% Saber que o material chega ao catador.
- 47.0% Facilidade por app ou ponto próximo.

### Tecnologia / Logística
- 82.8% Acreditam que Tecnologia/logística podem ajudar.
- 88.1% Acreditam em melhora de renda/qualidade de vida.

### Profissionalização dos catadores
A média de apoio à profissionalização dos catadores com tecnologia foi de **4,43** em uma escala de **1 a 5**. 

> Os resultados indicam aceitação potencial da proposta e ajudam a orientar as funcionalidades iniciais do EcoColeta. Entretanto, será necessário validar a solução diretamente com catadores e cooperativas, considerando suas condições de acesso, necessidades e rotinas de trabalho.
  
# Interpretação para o projeto
Os resultados reforçam a pertinência de uma solução que conecte catadores/cooperativas a geradores de recicláveis e organize os fluxos de coleta. As dificuldades mais percebidas — condições precárias, baixa remuneração, falta de apoio institucional, transporte e logística — apontam para a necessidade de uma abordagem que vá além de um simples aplicativo de agendamento.

Para a primeira versão do EcoColeta, os achados sustentam priorizar:
1. Cadastro de catadores/cooperativas e pontos geradores;
2. Solicitação e registro de coletas;
3. Organização básica de rotas e pontos de entrega;
4. Registro de tipos, pesos e valores dos materiais;
5. Transparência sobre o destino da coleta e orientações de separação.

# Próximas etapas sugeridas
1. Realizar entrevistas e observação com catadores e cooperativas.
2. Validar prioridades e barreiras de acesso à tecnologia.
3. Desenhar fluxos e protótipos de baixa fidelidade com participação dos usuários.
4. Testar usabilidade e ajustar a linguagem e os processos.
5. Implementar um MVP com cadastro, pontos e registro de coletas.
6. Avaliar segurança, privacidade, acessibilidade e viabilidade de manutenção.
7. Medir resultados com indicadores definidos em conjunto com os participantes.

# Indicadores possíveis
- Solicitações de coleta registradas e atendidas.
- Tempo entre solicitação e atendimento.
- Quantidade e tipos de materiais registrados.
- Participantes ativos e pontos cadastrados.
- Satisfação e facilidade de uso relatadas pelos catadores.

> Os indicadores só devem ser divulgados após coleta e validação de dados reais.

# Documentação técnica e modelagem
- [Casos de uso (3)](modelagem/casos-de-uso.md)
- [Diagrama UML de classes](modelagem/diagrama-classes.md)
- [Diagrama entidade-relacionamento (25 tabelas)](modelagem/der.md)
- [Dicionário de dados](modelagem/dicionario-dados.md)
- [Script SQL PostgreSQL](database/ecocoleta.sql)
- [Índice da documentação técnica](modelagem/README.md)

> A modelagem é uma especificação proposta. O site/protótipo continua estático; banco, API, autenticação e GPS ainda exigem implementação.

# Protótipo | Figma
https://www.figma.com/design/k0hx6Nax6tujzOaLU9kdP9/EcoColeta-%E2%80%94-Prot%C3%B3tipo-do-Sistema?node-id=0-1&p=f&t=pGSn6Ti7o1rsylFo-0

