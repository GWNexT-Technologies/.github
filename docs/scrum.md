# Scrum na GWNext

## Cadência
Sprint de 2 semanas: planejamento no primeiro dia, revisão e retrospectiva no último. O Project *GWNext Scrum* (da
organização) junta as issues de todos os repositórios.

## Como as peças se encaixam
- **Issue** nasce dos formulários da org (Funcionalidade, Defeito, Tarefa). O *issue type* já diz o tipo; não há rótulo de tipo.
- **Milestone** = etapa/entrega, e dele sai o progresso do cliente (regras no [padrão de issues](README.md): sem milestone não conta; fechar como
  *Não planejada* ou *Duplicada* tira do progresso).
- **Épico** = issue pai; histórias e tarefas são sub-issues dela.
- **Sprint, estimativa e prioridade** vivem no Project, não na issue. O milestone diz *o que entrega*; a sprint diz *quando*.

## Project da organização (criar uma vez, pela interface)
Campos:
- **Status**: Backlog, Pronto, Em andamento, Em revisão, Feito
- **Sprint**: iteração de 2 semanas
- **Estimativa**: número (1, 2, 3, 5, 8; acima de 8 = quebrar)
- **Prioridade**: P0 produção parada ou dado errado; P1 funcionalidade principal; P2 normal; P3 detalhe

Views:
1. **Sprint atual**: quadro por Status, filtro `iteration:@current`
2. **Backlog**: tabela por Prioridade, filtro `no:iteration`
3. **Próxima sprint**: tabela, filtro `iteration:@next`
4. **Roadmap**: por milestone
5. **Bugs**: filtro `type:Bug`

Insights (fora das views): o gráfico padrão de burn up, filtrado pela Sprint; velocity num gráfico customizado com a soma
de Estimativa por Sprint.

Automações (Workflows do Project): adicionar issues dos repositórios da org; *Item closed* → Feito; *Pull request
merged* → Feito; arquivar Feito depois de 14 dias.

## Definition of Ready (entra na sprint)
Valor claro; "Como saber que está pronto" verificável; dependências conhecidas; milestone definido; estimada; cabe em
uma sprint (senão vira épico).

## Definition of Done (sai da sprint)
Critérios atendidos; testes passando; CI verde; documentação atualizada; PR mergeado; versão publicada quando o
repositório publica imagem.

## Rótulos
Poucos de propósito: `area:*`, `bloqueado` e `ci-completo` (o CI do site-backend usa para rodar tudo).
[`scripts/rotulos.sh`](../scripts/rotulos.sh) `<repo>...` os cria e atualiza.
