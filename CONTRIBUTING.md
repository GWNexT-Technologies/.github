# Como trabalhamos

- **Nunca commit direto na `main`.** Um PR por responsabilidade; nome de branch curto e descritivo.
- **Commits convencionais** (`feat:`, `fix:`, `perf:`, `ci:`, `docs:`, `refactor:`, `test:`). `feat`, `fix`, `perf` e mudança
  incompatível (`!`) geram versão nova nos repositórios que publicam imagem.
- **PR como rascunho** até estar pronto; marque *Ready for review* quando for para valer. Se o rascunho roda o CI depende
  do repositório: quem usa o workflow reutilizável `ci-workflows/node-ci.yml` pula rascunho; os demais rodam em todo push.
  O CI do `site-backend` roda só o que o push mudou; o rótulo `ci-completo`, posto antes do push, faz rodar tudo.
- **Toda issue** nasce de um formulário (Funcionalidade, Defeito ou Tarefa; veja o
  [padrão de issues](https://github.com/GWNexT-Technologies/.github/blob/main/docs/README.md)) e entra no Project
  *GWNext Scrum*.
- **Definition of Ready** e **Definition of Done**: veja o
  [Scrum na GWNext](https://github.com/GWNexT-Technologies/.github/blob/main/docs/scrum.md).
