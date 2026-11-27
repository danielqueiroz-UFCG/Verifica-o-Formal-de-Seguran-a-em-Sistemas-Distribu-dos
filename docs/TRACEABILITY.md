# Rastreabilidade inicial

| Monitor inicial | Requisitos relacionados | Observação |
|---|---|---|
| AuthenticationSafety | SEC001–SEC010 | Autenticação, MFA, desafios e recuperação; formalização parcial no modelo-base. |
| AuthorizationSafety | SEC011–SEC020 | Autorização e privilégios; precisa ser refinado por operação e escopo. |
| Identity / privilege | SEC021–SEC030 | Identidades e privilégios; catálogo ainda não implementado integralmente. |
| SessionSafety | SEC031–SEC040 | Ciclo de vida e isolamento de sessão; monitor inicial cobre criação e revogação. |
| Server isolation | SEC041–SEC050 | Isolamento de serviços; exige decomposição em máquinas concorrentes. |
| Distributed communication | SEC051–SEC060 | Integridade, replay, freshness e falhas de canal; ainda abstrato. |
| Crypto and secrets | SEC061–SEC070 | Criptografia, chaves, certificados e segredos; ainda não implementado. |
| Resource access control | SEC071–SEC080 | ACL, escopo, bloqueio e concorrência; parcialmente relacionado ao monitor AuthorizationSafety. |
| AuditSafety | SEC081–SEC090 | Auditoria e rastreabilidade; monitor inicial é apenas um esqueleto. |
| Availability and incidents | SEC091–SEC100 | Disponibilidade e resposta a incidentes; ainda não implementado. |

Os monitores presentes são uma base inicial, não uma cobertura completa dos 100 itens. Consulte o catálogo CSV como fonte de verdade para os IDs.
