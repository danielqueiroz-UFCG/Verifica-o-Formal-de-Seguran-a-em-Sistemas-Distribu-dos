# Verificação Formal de Segurança em Sistemas Distribuídos

**Projeto P / PChecker — versão inicial de estrutura e catálogo de requisitos**

Este repositório adapta a base `Secure-Authentication-Checker` para o domínio de segurança cibernética de sistemas distribuídos. O domínio de robótica/manufatura foi removido: os elementos centrais agora são identidades, serviços, servidores, sessões, canais de comunicação, recursos protegidos, políticas e trilhas de auditoria.

## Escopo

O pacote contém **100 requisitos/propriedades de segurança catalogados**, cada um associado a um cenário de teste e resultado esperado. Eles estão organizados em dez domínios: autenticação, autorização, identidades e privilégios, sessões, servidores e serviços, comunicação distribuída, criptografia e segredos, controle de acesso a recursos, auditoria e resposta a incidentes.

> **Importante sobre o status:** os 100 itens são um catálogo de requisitos e cenários. Eles ainda não representam 100 monitores P implementados nem 100 resultados aprovados pelo PChecker. A pasta `PSpec/` contém monitores iniciais executáveis/expansíveis para as propriedades-base. Cada item do catálogo deve ser refinado em modelo, monitor, teste e evidência antes de ser declarado verificado.

## Estrutura

```text
Secure-Distributed-Systems-Checker/
├── SecureDistributedSystems.pproj
├── PSrc/                 # eventos e modelo abstrato de segurança
├── PSpec/                # monitores de propriedades-base
├── PTst/                 # cenários iniciais do PChecker
├── docs/                 # catálogo de 100 propriedades/cenários
├── experiments/          # registro reprodutível de execuções
├── scripts/              # automação PowerShell
├── README.md
└── run_all.ps1
```

## Domínios do catálogo

| Domínio | Quantidade | IDs |
|---|---:|---|
| Autenticação | 10 | SEC001–SEC010 |
| Autorização | 10 | SEC011–SEC020 |
| Identidades e privilégios | 10 | SEC021–SEC030 |
| Sessões | 10 | SEC031–SEC040 |
| Servidores e serviços | 10 | SEC041–SEC050 |
| Comunicação distribuída | 10 | SEC051–SEC060 |
| Criptografia e segredos | 10 | SEC061–SEC070 |
| Controle de acesso a recursos | 10 | SEC071–SEC080 |
| Auditoria e rastreabilidade | 10 | SEC081–SEC090 |
| Disponibilidade e resposta a incidentes | 10 | SEC091–SEC100 |
| **Total** | **100** | **SEC001–SEC100** |

Arquivos do catálogo:
- `docs/SECURITY_CATALOG_100.md`: descrição, propriedade, cenário e resultado esperado.
- `docs/security_catalog_100.csv`: formato tabular para rastreabilidade.
- `docs/TEST_MATRIX_100.md`: matriz dos 100 cenários.
- `docs/TRACEABILITY.md`: relação entre requisitos, monitores e testes iniciais.

## Modelo P inicial

O modelo é intencionalmente abstrato. Ele representa autenticação, MFA, autorização, acesso a recurso, encerramento de sessão e bloqueio de conta. Os servidores de aplicação e banco de dados são representados como recursos/serviços protegidos no primeiro incremento. A evolução deve decompor esses elementos em máquinas P concorrentes e introduzir mensagens, falhas, atrasos e interleavings.

## Compilação e execução

Requisitos: versão do P compatível com o formato `.pproj`, .NET SDK suportado pelo P instalado e PowerShell. Registre as versões reais antes de executar.

```powershell
p --version
dotnet --info
p compile
.\run_all.ps1
```

O script executa os test cases declarados em `PTst/TestScript.p`. A opção `-s 100` é uma configuração inicial de exploração, não uma prova exaustiva. Ajuste-a e registre a justificativa experimental.

## Evidências e reprodutibilidade

Para cada experimento, registre comando exato, versões das ferramentas, semente/número de schedules, resultado e rastros em `PCheckerOutput/BugFinding/`. Não escreva “o sistema é seguro” apenas porque nenhum bug foi encontrado em uma quantidade finita de schedules. Prefira “nenhuma violação foi encontrada nos N schedules explorados, sob o modelo e as hipóteses descritas”.

## Limitações

- Não implementa servidor real, protocolo de rede, banco de dados ou criptografia de produção.
- Eventos de autenticação/MFA e decisões de política são abstrações formais.
- Os 100 requisitos ainda precisam ser formalizados individualmente ou agrupados com justificativa de cobertura.
- Compilação e execução precisam ser confirmadas no ambiente local com a versão instalada do P.

## Plano recomendado

1. Compilar o modelo-base e registrar a saída.
2. Validar os monitores iniciais com testes positivos e mutantes negativos.
3. Decompor gateway, servidor de aplicação, banco e gerenciador de sessão em máquinas concorrentes.
4. Implementar o catálogo por domínio, priorizando autenticação, autorização, sessões e comunicação.
5. Criar mutantes para demonstrar que cada monitor detecta a violação pretendida.
6. Executar e documentar os 100 cenários, sem confundir catálogo, implementação e evidência.
