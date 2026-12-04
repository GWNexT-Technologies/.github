# Scrum na GWNext

## Cadência
Sprint de 1 semana, começando na segunda: planejamento no primeiro dia, revisão e retrospectiva na sexta. O Project
[*GWNext Scrum*](https://github.com/orgs/GWNexT-Technologies/projects/2) (da organização) junta as issues de todos os
repositórios. Papéis, responsabilidades e o roteiro das cerimônias ficam no repositório privado
[gwnext-docs](https://github.com/GWNexT-Technologies/gwnext-docs), ligado ao Project.

## Como as peças se encaixam
- **Issue** nasce dos formulários da org (Funcionalidade, Defeito, Tarefa). O *issue type* já diz o tipo; não há rótulo de tipo.
- **Milestone** = etapa/entrega, e dele sai o progresso do cliente (regras no [padrão de issues](README.md): sem milestone não conta; fechar como
  *Não planejada* ou *Duplicada* tira do progresso).
- **Épico** = issue pai; histórias e tarefas são sub-issues dela.
- **Sprint, estimativa e prioridade** vivem no Project, não na issue. O milestone diz *o que entrega*; a sprint diz *quando*.

## Campos do Project
- **Status**: Backlog → Pronto → Em andamento → Em revisão → Feito
- **Sprint**: iteração de 1 semana, começando na segunda. As próximas sprints são criadas no campo antes de acabarem.
- **Estimativa**: número (1, 2, 3, 5, 8; acima de 8 = quebrar)
- **Prioridade**: P0 produção parada ou dado errado; P1 funcionalidade principal; P2 normal; P3 detalhe

## Views
1. **Quadro da sprint**: quadro por Status, filtro `sprint:@current`, soma de Estimativa por coluna
2. **Backlog por produto**: tabela agrupada por repositório, filtro `is:open no:sprint`, ordenada por Prioridade
3. **Próxima sprint**: tabela agrupada por responsável, filtro `sprint:@next`
4. **Por pessoa**: quadro com uma raia por responsável, filtro `is:open -status:Backlog`
5. **Entregas (milestones)**: tabela agrupada por milestone, filtro `has:milestone`
6. **Roadmap**: linha do tempo pelas datas da Sprint, agrupada por repositório, filtro `has:sprint`
7. **Bugs**: filtro `type:Bug is:open`, ordenada por Prioridade (depende do *issue type* estar preenchido)

## Insights
- **Burn up** (padrão): progresso da organização ao longo do tempo
- **Status ao longo do tempo**: quantos itens havia em cada Status em cada data
- **Progresso por produto**: itens por repositório e Status
- **Velocity por sprint (pontos)**: soma de Estimativa por Sprint e Status
- **Carga por pessoa (sprint atual)**: soma de Estimativa por responsável
- **Prioridades em aberto por produto**: itens abertos por Prioridade e repositório

## Automações
- **Entrada**: o *Auto-add* do Project cobre no máximo 5 repositórios no plano Team (hoje: site-backend, site-FrontEnd,
  DiamondsViagens-frontend, DiamondsViagens-backend e infra-borda). Nos demais, os formulários de issue da org já
  adicionam a issue ao Project (chave `projects`). Issue aberta sem formulário, num repositório fora do Auto-add,
  entra à mão. Sub-issues de itens do Project entram sozinhas.
- **Status**: item adicionado → Backlog; PR ligado → Em andamento; item fechado ou PR mergeado → Feito; item reaberto →
  Pronto. *Em revisão* é marcado à mão quando o PR fica pronto para revisão.
- **Arquivamento automático desligado**, para o histórico de Feito continuar nos gráficos.

## Definition of Ready (entra na sprint)
Valor claro; "Como saber que está pronto" verificável; dependências conhecidas; milestone definido; estimada; cabe em
uma sprint (senão vira épico).

## Definition of Done (sai da sprint)
Critérios atendidos; testes passando; CI verde; documentação atualizada; PR mergeado; versão publicada quando o
repositório publica imagem.

## Rótulos
Poucos de propósito: `area:*`, `bloqueado` e `ci-completo` (o CI do site-backend usa para rodar tudo).
[`scripts/rotulos.sh`](../scripts/rotulos.sh) `<repo>...` os cria e atualiza. Prioridade não é rótulo: é o campo
Prioridade do Project.
