# Como trabalhamos

- **Nunca commit direto na `main`.** Um PR por responsabilidade; nome de branch curto e descritivo.
- **Commits convencionais** (`feat:`, `fix:`, `perf:`, `ci:`, `docs:`, `refactor:`, `test:`). `feat`, `fix`, `perf` e mudança
  incompatível (`!`) geram versão nova nos repositórios que publicam imagem.
- **PR como rascunho** até estar pronto: rascunho não roda o CI e não gasta minutos de Actions. Marque *Ready for review*
  quando for para valer; cada push depois disso roda o CI inteiro.
- **Toda issue** nasce de um formulário (Funcionalidade, Defeito ou Tarefa; veja o README) e entra no Project *GWNext Scrum*.
- **Definition of Ready** e **Definition of Done**: veja `docs/scrum.md`.
