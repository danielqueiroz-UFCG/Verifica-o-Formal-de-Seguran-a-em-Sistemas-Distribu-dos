# Verificação Formal e Observabilidade de Segurança em Sistemas Distribuídos

**Projeto baseado em P, PChecker e PObserve**

## Visão geral

Este repositório reúne uma estrutura de pesquisa e desenvolvimento voltada à modelagem, verificação formal e observabilidade de mecanismos de segurança em sistemas distribuídos.

A solução combina duas ferramentas complementares do ecossistema P:

- **P / PChecker:** modelagem de sistemas concorrentes, especificação de propriedades de segurança e exploração de comportamentos por meio de verificação sistemática de cenários e escalonamentos (*schedules*).
- **PObserve:** ferramenta de observabilidade e análise de eventos, com suporte ao processamento de fluxos provenientes de arquivos e conexões de rede, reprodução de eventos, coleta de métricas e registro de ocorrências.

A organização conjunta permite trabalhar tanto com a análise de propriedades de segurança em modelos formais quanto com a observação e o processamento de eventos. Os componentes são mantidos como módulos distintos, com responsabilidades próprias.

O projeto adapta a estrutura de `Secure-Authentication-Checker` para o domínio de segurança cibernética em sistemas distribuídos, ampliando sua organização com o módulo PObserve.

## Objetivos

- Modelar mecanismos de segurança em ambientes distribuídos com múltiplos usuários, servidores e serviços.
- Especificar propriedades de segurança utilizando a linguagem P.
- Explorar comportamentos concorrentes e identificar possíveis violações com o PChecker.
- Organizar requisitos, cenários de teste e evidências de verificação.
- Disponibilizar recursos de observabilidade e análise de fluxos de eventos por meio do PObserve.
- Estabelecer uma base extensível para experimentos envolvendo segurança, concorrência e sistemas distribuídos.

## Arquitetura do projeto

O repositório está organizado em dois módulos principais.

### 1. Verificação formal — P / PChecker

Responsável pela modelagem do sistema, especificação de propriedades e exploração de comportamentos.

Principais elementos:

- **PSrc:** eventos, estados e modelo abstrato do sistema.
- **PSpec:** monitores e especificações iniciais de propriedades de segurança.
- **PTst:** cenários de teste e configurações de exploração do PChecker.
- **PCheckerOutput:** diretório destinado às saídas e aos rastros de execução.

### 2. Observabilidade — PObserve

O módulo PObserve é mantido como um projeto Java independente dentro do repositório.

Sua estrutura contempla recursos para:

- Leitura de eventos provenientes de arquivos.
- Recepção e processamento de fluxos por conexão de rede.
- Análise de diferentes formatos de entrada, incluindo JSON, texto e eventos serializados.
- Particionamento e processamento de fluxos de eventos.
- Reprodução (*replay*) de eventos.
- Coleta de métricas e registro de ocorrências.
- Geração de informações para análise e diagnóstico.

O módulo possui configuração própria de compilação e testes por meio do Gradle Wrapper.

**Observação arquitetural:** a presença do PObserve neste repositório representa a disponibilização conjunta dos módulos. Não implica, por si só, uma integração automática entre os fluxos do PObserve e os modelos executados pelo PChecker.

## Estrutura do repositório

```text
Secure-Distributed-Systems-Checker/
│
├── SecureDistributedSystems.pproj
│
├── PSrc/
│   └── Modelo abstrato e eventos do sistema
│
├── PSpec/
│   └── Monitores de propriedades de segurança
│
├── PTst/
│   └── Cenários de teste do PChecker
│
├── PCheckerOutput/
│   └── Saídas e rastros de verificação
│
├── PObserve/
│   ├── config/
│   │   ├── checkstyle/
│   │   └── spotbugs/
│   ├── gradle/
│   │   └── wrapper/
│   ├── src/
│   │   └── main/
│   │       └── java/
│   │           └── pobserve/
│   ├── build.gradle.kts
│   ├── gradlew
│   └── gradlew.bat
│
├── docs/
│   ├── SECURITY_CATALOG_100.md
│   ├── security_catalog_100.csv
│   ├── TEST_MATRIX_100.md
│   └── TRACEABILITY.md
│
├── experiments/
│   └── Registros e evidências experimentais
│
├── .gitignore
├── README.md
└── run_all.ps1
```

## Catálogo de requisitos de segurança

O projeto contempla um catálogo de **100 requisitos e propriedades de segurança**, distribuídos em dez domínios. Cada item possui identificação, descrição, cenário associado e resultado esperado.

| Domínio | Quantidade | Identificadores |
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

### Documentação do catálogo

- `docs/SECURITY_CATALOG_100.md`: descrição dos requisitos, propriedades, cenários e resultados esperados.
- `docs/security_catalog_100.csv`: representação tabular dos requisitos para rastreabilidade.
- `docs/TEST_MATRIX_100.md`: matriz de cenários de teste.
- `docs/TRACEABILITY.md`: relação entre requisitos, monitores e testes iniciais.

**Ressalva sobre o estágio de implementação:** os 100 itens representam um catálogo de requisitos e cenários de segurança. Não significam que existam 100 monitores P implementados ou que todos tenham sido aprovados pelo PChecker. O diretório `PSpec/` contém especificações iniciais executáveis e expansíveis para as propriedades-base. Cada requisito deverá ser refinado em modelo, monitor, teste e evidência antes de ser considerado formalmente verificado.

## Modelo formal em P

O modelo inicial utiliza uma representação abstrata dos mecanismos de segurança, contemplando:

- Autenticação de usuários.
- Autenticação multifator (MFA).
- Autorização e controle de permissões.
- Acesso a recursos protegidos.
- Gerenciamento e encerramento de sessões.
- Bloqueio de contas.

Os servidores de aplicação e de banco de dados são inicialmente representados como recursos e serviços protegidos.

A evolução do modelo prevê a decomposição desses elementos em máquinas P concorrentes, com introdução de troca de mensagens, falhas, atrasos e diferentes interleavings. Essa abordagem permite ampliar progressivamente a representação dos comportamentos distribuídos.

## Tecnologias e ferramentas

| Tecnologia | Finalidade |
|---|---|
| Linguagem P | Modelagem de sistemas concorrentes e especificação de propriedades |
| PChecker | Exploração de comportamentos e verificação de modelos |
| PObserve | Observabilidade e análise de fluxos de eventos |
| Java | Implementação do módulo PObserve |
| Gradle | Compilação e gerenciamento de dependências do PObserve |
| .NET SDK | Suporte à execução das ferramentas do ecossistema P |
| PowerShell | Automação dos procedimentos no ambiente Windows |

## Compilação e execução

Os módulos possuem procedimentos de compilação independentes.

### P / PChecker

**Pré-requisitos:**
- Ferramentas do ecossistema P compatíveis com o arquivo `.pproj`.
- .NET SDK compatível com a versão instalada do P.
- PowerShell.

Na raiz do repositório, execute:

```powershell
p --version
dotnet --info
p compile
```

Para executar os cenários configurados:

```powershell
.\run_all.ps1
```

O script utiliza os casos de teste declarados em `PTst/TestScript.p`.

A configuração de exploração com `-s 100` representa uma quantidade inicial de schedules, não uma prova exaustiva de todos os comportamentos possíveis.

### PObserve

**Pré-requisitos:**
- JDK compatível com a configuração do projeto.
- Gradle Wrapper incluído no próprio módulo.

No PowerShell, a partir da raiz do repositório:

```powershell
cd PObserve
```

Para executar os testes:

```powershell
.\gradlew.bat clean test
```

Para compilar o projeto:

```powershell
.\gradlew.bat build
```

O Gradle Wrapper utiliza as configurações e dependências declaradas em `PObserve/build.gradle.kts`.

## Evidências experimentais e reprodutibilidade

A avaliação dos módulos deve ser documentada de maneira independente, respeitando as características de cada ferramenta.

Para os experimentos com PChecker, registrar:

- Versão do P e do .NET SDK.
- Modelo e propriedades analisadas.
- Comandos de execução.
- Quantidade de schedules explorados.
- Profundidade e parâmetros de exploração.
- Resultado da verificação.
- Rastros e eventuais violações identificadas.

Os resultados do PChecker podem ser consultados no diretório:

```text
PCheckerOutput/BugFinding/
```

Para os experimentos com PObserve, registrar:

- Versão do Java e do Gradle.
- Configuração utilizada.
- Tipo e origem dos dados de entrada.
- Formato dos eventos processados.
- Métricas e ocorrências observadas.
- Resultados dos testes e relatórios gerados.

**Critério de interpretação dos resultados:** a ausência de violações em uma quantidade finita de schedules não demonstra, isoladamente, que o sistema é seguro. Da mesma forma, a execução bem-sucedida dos testes do PObserve não constitui uma prova formal das propriedades do sistema distribuído.

A formulação recomendada é: *“Nenhuma violação foi encontrada nos N schedules explorados, considerando o modelo, os parâmetros e as hipóteses experimentais descritas.”*

## Plano de evolução

1. Consolidar e validar a compilação do modelo-base em P.
2. Validar os monitores iniciais por meio de cenários positivos e mutantes negativos.
3. Evoluir o modelo para representar máquinas concorrentes de gateway, servidor de aplicação, banco de dados e gerenciamento de sessões.
4. Implementar progressivamente os requisitos do catálogo, priorizando autenticação, autorização, sessões e comunicação distribuída.
5. Utilizar o PObserve em experimentos de processamento, observação e análise de eventos.
6. Investigar mecanismos de interoperabilidade entre os módulos, quando houver uma definição explícita dos formatos de eventos e das interfaces.
7. Criar mutantes para avaliar a capacidade dos monitores de detectar as violações pretendidas.
8. Executar, documentar e avaliar os 100 cenários, mantendo a rastreabilidade entre requisito, implementação, teste e evidência.

## Considerações finais

O repositório estabelece uma base modular para pesquisas e experimentos em segurança de sistemas distribuídos, reunindo modelagem formal, exploração de comportamentos concorrentes e recursos de observabilidade.

A separação entre P/PChecker e PObserve permite evoluir cada componente de acordo com sua finalidade, preservando a rastreabilidade dos requisitos e a reprodutibilidade dos experimentos.

O desenvolvimento permanece incremental: a ampliação do catálogo, a evolução dos modelos, a validação dos monitores e a investigação de mecanismos de integração constituem etapas fundamentais para o amadurecimento da solução.
