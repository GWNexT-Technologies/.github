# Scrum na GWNext

## Cadência
**Sprint = milestone.** Cada projeto tem as suas sprints, com cronograma próprio: a duração é a que a entrega pede e a
data combinada fica na *Due date* do milestone. Planejamento no início da milestone, atualização curta todo dia útil,
revisão e retrospectiva no fechamento. Nenhuma cerimônia tem dia fixo da semana. O Project
[*GWNext Scrum*](https://github.com/orgs/GWNexT-Technologies/projects/2) (da organização) junta as issues de todos os
repositórios. Papéis, responsabilidades e o roteiro das cerimônias ficam no repositório privado
[gwnext-docs](https://github.com/GWNexT-Technologies/gwnext-docs), ligado ao Project.

## Como as peças se encaixam
- **Issue** nasce dos formulários da org (Funcionalidade, Defeito, Tarefa). O *issue type* já diz o tipo; não há rótulo de tipo.
- **Milestone** = sprint e etapa de entrega, e dele sai o progresso do cliente (regras no [padrão de issues](README.md): sem milestone não conta; fechar como
  *Não planejada* ou *Duplicada* tira do progresso).
  Num produto com mais de um repositório, milestones de mesmo título são a mesma sprint.
- **Épico** = issue pai; histórias e tarefas são sub-issues dela.
- **Milestone** fica na issue e diz *o que entrega* e *até quando*; **estimativa e prioridade** vivem no Project.
- Issue sem milestone (manutenção ou tarefa interna) fica fora das sprints e é puxada pela Prioridade.

## Campos do Project
- **Status**: Backlog → Pronto → Em andamento → Em revisão → Feito
- **Milestone**: a sprint do item. Não há campo de iteração.
- **Estimativa**: número (1, 2, 3, 5, 8; acima de 8 = quebrar)
- **Prioridade**: P0 produção parada ou dado errado; P1 funcionalidade principal; P2 normal; P3 detalhe

## Views
1. **Quadro**: quadro por Status, filtro `is:open`, soma de Estimativa por coluna (o que fechou sai do quadro; o
   entregue se vê em *Entregas (milestones)*)
2. **Backlog por produto**: tabela agrupada por repositório, filtro `is:open status:Backlog`, ordenada por Prioridade
3. **Por milestone**: tabela agrupada por milestone, filtro `is:open`
4. **Por pessoa**: quadro com uma raia por responsável, filtro `is:open -status:Backlog`
5. **Entregas (milestones)**: tabela agrupada por milestone, filtro `has:milestone` (abertos e fechados)
6. **Roadmap**: linha do tempo com um marcador na data de entrega de cada milestone, agrupada por repositório, filtro
   `has:milestone`
7. **Bugs**: filtro `type:Bug is:open`, ordenada por Prioridade (depende do *issue type* estar preenchido)

## Insights
- **Burn up** (padrão): itens abertos e concluídos da organização, dia a dia
- **Status ao longo do tempo**: quantos itens havia em cada Status em cada data
- **Progresso por produto**: itens por repositório e Status
- **Entregas por milestone**: soma de Estimativa dos itens *Feito*, por milestone
- **Carga por pessoa**: soma de Estimativa por responsável, filtro `is:open -status:Backlog`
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
Valor claro; "Como saber que está pronto" verificável; dependências conhecidas; milestone definido; estimada; é uma
fatia da milestone, não a entrega inteira (acima de 8 pontos vira épico).

## Definition of Done (sai da sprint)
Critérios atendidos; testes passando; CI verde; documentação atualizada; PR mergeado; versão publicada quando o
repositório publica imagem. A sprint termina quando a revisão passa e o milestone é fechado.

## Rótulos
Poucos de propósito: `area:*`, `bloqueado` e `ci-completo` (o CI do site-backend usa para rodar tudo).
[`scripts/rotulos.sh`](../scripts/rotulos.sh) `<repo>...` os cria e atualiza. Prioridade não é rótulo: é o campo
Prioridade do Project.
