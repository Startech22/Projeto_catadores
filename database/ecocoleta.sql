-- EcoColeta — modelo lógico relacional proposto
-- SGBD: PostgreSQL 14+
-- ATENÇÃO: script de referência acadêmica. Não executa implantação automática.
-- Antes de produção: revisão de segurança, LGPD, backups, migrações e testes.
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE usuarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(160) NOT NULL,
  email VARCHAR(180) NOT NULL UNIQUE,
  telefone VARCHAR(30),
  senha_hash TEXT NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ATIVO' CHECK (status IN ('ATIVO','PENDENTE','SUSPENSO','INATIVO')),
  criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE perfis (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(40) NOT NULL UNIQUE,
  descricao VARCHAR(250)
);

CREATE TABLE usuario_perfis (
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  perfil_id UUID NOT NULL REFERENCES perfis(id) ON DELETE RESTRICT,
  atribuido_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (usuario_id, perfil_id)
);

CREATE TABLE catadores (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL UNIQUE REFERENCES usuarios(id) ON DELETE CASCADE,
  documento VARCHAR(20) UNIQUE,
  data_ingresso DATE,
  situacao VARCHAR(20) NOT NULL DEFAULT 'ATIVO' CHECK (situacao IN ('ATIVO','PENDENTE','INATIVO'))
);

CREATE TABLE cooperativas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(180) NOT NULL,
  registro VARCHAR(40) UNIQUE,
  telefone VARCHAR(30),
  email VARCHAR(180),
  situacao VARCHAR(20) NOT NULL DEFAULT 'ATIVA' CHECK (situacao IN ('ATIVA','SUSPENSA','INATIVA')),
  criada_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE vinculos_cooperativa (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  catador_id UUID NOT NULL REFERENCES catadores(id) ON DELETE RESTRICT,
  cooperativa_id UUID NOT NULL REFERENCES cooperativas(id) ON DELETE RESTRICT,
  inicio DATE NOT NULL,
  fim DATE,
  situacao VARCHAR(20) NOT NULL DEFAULT 'ATIVO' CHECK (situacao IN ('ATIVO','ENCERRADO','PENDENTE')),
  CHECK (fim IS NULL OR fim >= inicio)
);

CREATE TABLE geradores (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL UNIQUE REFERENCES usuarios(id) ON DELETE CASCADE,
  tipo_gerador VARCHAR(30) NOT NULL CHECK (tipo_gerador IN ('RESIDENCIA','CONDOMINIO','COMERCIO','INSTITUICAO','OUTRO')),
  nome_exibicao VARCHAR(180) NOT NULL
);

CREATE TABLE enderecos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID REFERENCES usuarios(id) ON DELETE SET NULL,
  apelido VARCHAR(80),
  logradouro VARCHAR(180) NOT NULL,
  numero VARCHAR(30),
  complemento VARCHAR(100),
  bairro VARCHAR(100) NOT NULL,
  municipio VARCHAR(100) NOT NULL,
  uf CHAR(2) NOT NULL,
  cep VARCHAR(10),
  referencia TEXT,
  latitude NUMERIC(10,7),
  longitude NUMERIC(10,7),
  CHECK (latitude IS NULL OR latitude BETWEEN -90 AND 90),
  CHECK (longitude IS NULL OR longitude BETWEEN -180 AND 180)
);

CREATE TABLE tipos_materiais (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(80) NOT NULL UNIQUE,
  descricao VARCHAR(250),
  unidade_padrao VARCHAR(20) NOT NULL DEFAULT 'KG',
  ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE solicitacoes_coleta (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  gerador_id UUID NOT NULL REFERENCES geradores(id) ON DELETE RESTRICT,
  endereco_id UUID NOT NULL REFERENCES enderecos(id) ON DELETE RESTRICT,
  solicitada_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  preferencia_inicio TIMESTAMPTZ,
  preferencia_fim TIMESTAMPTZ,
  descricao TEXT,
  status VARCHAR(25) NOT NULL DEFAULT 'PENDENTE' CHECK (status IN ('PENDENTE','ACEITA','AGENDADA','EM_ATENDIMENTO','CONCLUIDA','CANCELADA','RECUSADA')),
  motivo_encerramento TEXT,
  CHECK (preferencia_fim IS NULL OR preferencia_inicio IS NULL OR preferencia_fim >= preferencia_inicio)
);

CREATE TABLE solicitacao_itens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  solicitacao_id UUID NOT NULL REFERENCES solicitacoes_coleta(id) ON DELETE CASCADE,
  tipo_material_id UUID NOT NULL REFERENCES tipos_materiais(id) ON DELETE RESTRICT,
  quantidade_estimada NUMERIC(12,3),
  unidade VARCHAR(20) NOT NULL DEFAULT 'KG',
  observacao VARCHAR(250),
  CHECK (quantidade_estimada IS NULL OR quantidade_estimada >= 0)
);

CREATE TABLE coletas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  solicitacao_id UUID NOT NULL UNIQUE REFERENCES solicitacoes_coleta(id) ON DELETE RESTRICT,
  cooperativa_id UUID REFERENCES cooperativas(id) ON DELETE SET NULL,
  agendada_para TIMESTAMPTZ,
  iniciada_em TIMESTAMPTZ,
  concluida_em TIMESTAMPTZ,
  status VARCHAR(25) NOT NULL DEFAULT 'AGENDADA' CHECK (status IN ('AGENDADA','CONFIRMADA','EM_ANDAMENTO','CONCLUIDA','CANCELADA','NAO_REALIZADA')),
  observacao TEXT,
  CHECK (concluida_em IS NULL OR iniciada_em IS NULL OR concluida_em >= iniciada_em)
);

CREATE TABLE coleta_catadores (
  coleta_id UUID NOT NULL REFERENCES coletas(id) ON DELETE CASCADE,
  catador_id UUID NOT NULL REFERENCES catadores(id) ON DELETE RESTRICT,
  papel VARCHAR(40) NOT NULL DEFAULT 'PARTICIPANTE',
  confirmado_em TIMESTAMPTZ,
  PRIMARY KEY (coleta_id, catador_id)
);

CREATE TABLE rotas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coleta_id UUID NOT NULL UNIQUE REFERENCES coletas(id) ON DELETE CASCADE,
  descricao VARCHAR(250),
  status VARCHAR(20) NOT NULL DEFAULT 'PLANEJADA' CHECK (status IN ('PLANEJADA','EM_EXECUCAO','CONCLUIDA','CANCELADA'))
);

CREATE TABLE rota_pontos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  rota_id UUID NOT NULL REFERENCES rotas(id) ON DELETE CASCADE,
  endereco_id UUID NOT NULL REFERENCES enderecos(id) ON DELETE RESTRICT,
  ordem INTEGER NOT NULL CHECK (ordem > 0),
  status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE' CHECK (status IN ('PENDENTE','VISITADO','IGNORADO')),
  horario_previsto TIMESTAMPTZ,
  horario_real TIMESTAMPTZ,
  UNIQUE (rota_id, ordem)
);

CREATE TABLE coleta_itens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coleta_id UUID NOT NULL REFERENCES coletas(id) ON DELETE CASCADE,
  tipo_material_id UUID NOT NULL REFERENCES tipos_materiais(id) ON DELETE RESTRICT,
  quantidade NUMERIC(12,3) NOT NULL DEFAULT 0 CHECK (quantidade >= 0),
  unidade VARCHAR(20) NOT NULL DEFAULT 'KG',
  observacao VARCHAR(250)
);

CREATE TABLE pesagens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coleta_item_id UUID NOT NULL REFERENCES coleta_itens(id) ON DELETE CASCADE,
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
  peso_kg NUMERIC(12,3) NOT NULL CHECK (peso_kg > 0),
  pesada_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  observacao VARCHAR(250),
  validada BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE movimentos_estoque (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  cooperativa_id UUID NOT NULL REFERENCES cooperativas(id) ON DELETE RESTRICT,
  tipo_material_id UUID NOT NULL REFERENCES tipos_materiais(id) ON DELETE RESTRICT,
  tipo_movimento VARCHAR(20) NOT NULL CHECK (tipo_movimento IN ('ENTRADA','SAIDA','AJUSTE')),
  quantidade_kg NUMERIC(12,3) NOT NULL CHECK (quantidade_kg > 0),
  ocorrido_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  origem VARCHAR(80),
  referencia_id UUID,
  observacao VARCHAR(250),
  usuario_id UUID REFERENCES usuarios(id) ON DELETE SET NULL
);

CREATE TABLE destinos_materiais (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(180) NOT NULL,
  tipo_destino VARCHAR(30) NOT NULL CHECK (tipo_destino IN ('RECICLADORA','COMPRADOR','PONTO_TRIAGEM','OUTRO')),
  documento VARCHAR(30),
  telefone VARCHAR(30),
  ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE entregas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  cooperativa_id UUID NOT NULL REFERENCES cooperativas(id) ON DELETE RESTRICT,
  destino_material_id UUID NOT NULL REFERENCES destinos_materiais(id) ON DELETE RESTRICT,
  entregue_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  comprovante VARCHAR(500),
  observacao TEXT,
  usuario_id UUID REFERENCES usuarios(id) ON DELETE SET NULL
);

CREATE TABLE entrega_itens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entrega_id UUID NOT NULL REFERENCES entregas(id) ON DELETE CASCADE,
  tipo_material_id UUID NOT NULL REFERENCES tipos_materiais(id) ON DELETE RESTRICT,
  quantidade_kg NUMERIC(12,3) NOT NULL CHECK (quantidade_kg > 0),
  valor_total NUMERIC(12,2) CHECK (valor_total IS NULL OR valor_total >= 0)
);

CREATE TABLE avaliacoes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  coleta_id UUID NOT NULL REFERENCES coletas(id) ON DELETE CASCADE,
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
  nota SMALLINT NOT NULL CHECK (nota BETWEEN 1 AND 5),
  comentario TEXT,
  criada_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (coleta_id, usuario_id)
);

CREATE TABLE notificacoes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  titulo VARCHAR(140) NOT NULL,
  mensagem TEXT NOT NULL,
  canal VARCHAR(20) NOT NULL DEFAULT 'SISTEMA' CHECK (canal IN ('SISTEMA','EMAIL','SMS')),
  enviada_em TIMESTAMPTZ NOT NULL DEFAULT now(),
  lida_em TIMESTAMPTZ
);

CREATE TABLE anexos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE RESTRICT,
  nome_arquivo VARCHAR(255) NOT NULL,
  caminho TEXT NOT NULL,
  tipo_mime VARCHAR(100),
  tamanho_bytes BIGINT CHECK (tamanho_bytes IS NULL OR tamanho_bytes >= 0),
  enviado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE auditoria (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID REFERENCES usuarios(id) ON DELETE SET NULL,
  entidade VARCHAR(80) NOT NULL,
  entidade_id UUID NOT NULL,
  acao VARCHAR(30) NOT NULL,
  detalhes JSONB,
  ocorrido_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_solicitacoes_status_data ON solicitacoes_coleta(status, solicitada_em);
CREATE INDEX idx_coletas_status_data ON coletas(status, agendada_para);
CREATE INDEX idx_vinculos_catador_situacao ON vinculos_cooperativa(catador_id, situacao);
CREATE INDEX idx_pesagens_item_data ON pesagens(coleta_item_id, pesada_em);
CREATE INDEX idx_movimentos_cooperativa_data ON movimentos_estoque(cooperativa_id, ocorrido_em);
CREATE INDEX idx_notificacoes_usuario_data ON notificacoes(usuario_id, enviada_em);
CREATE INDEX idx_auditoria_entidade ON auditoria(entidade, entidade_id, ocorrido_em);

-- Perfis iniciais ilustrativos; ajustar à política real de autorização.
INSERT INTO perfis (nome, descricao) VALUES
 ('CATADOR','Acesso às próprias coletas e registros autorizados'),
 ('COOPERATIVA','Gestão de equipe, coletas e movimentações da cooperativa'),
 ('GERADOR','Solicitação e acompanhamento das próprias coletas'),
 ('ADMINISTRADOR','Administração da plataforma e auditoria')
ON CONFLICT (nome) DO NOTHING;

-- O modelo contém 25 tabelas. Validar regras e migrações antes de uso real.
