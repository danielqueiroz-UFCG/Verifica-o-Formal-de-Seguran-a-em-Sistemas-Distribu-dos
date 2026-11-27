# Catálogo de 100 propriedades e cenários de segurança

> Status: requisitos catalogados. Não significa que os 100 itens já estejam implementados como monitores P ou aprovados pelo PChecker.

## Autenticação

### SEC001 — Credenciais válidas
- **Propriedade:** Uma sessão autenticada só pode ser criada após validação positiva das credenciais.
- **Cenário TS001:** Enviar credenciais inválidas e solicitar sessão.
- **Resultado esperado:** A sessão permanece não autenticada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC002 — MFA obrigatório
- **Propriedade:** Contas configuradas com MFA não concluem autenticação sem segundo fator válido.
- **Cenário TS002:** Enviar senha válida sem apresentar MFA e solicitar recurso protegido.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC003 — MFA inválido
- **Propriedade:** Um segundo fator inválido nunca autentica a identidade.
- **Cenário TS003:** Enviar senha válida seguida de código MFA inválido.
- **Resultado esperado:** Autenticação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC004 — Limite de tentativas
- **Propriedade:** Tentativas inválidas consecutivas atingem o limite configurado e bloqueiam a conta.
- **Cenário TS004:** Executar tentativas inválidas até ultrapassar o limite.
- **Resultado esperado:** Conta bloqueada e acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC005 — Reset seguro de tentativas
- **Propriedade:** A política de reset do contador ocorre somente conforme regra explícita após autenticação válida.
- **Cenário TS005:** Intercalar falhas e autenticação válida.
- **Resultado esperado:** Contador segue a política definida.
- **Status:** CATALOGADO - requer formalização/execução

### SEC006 — Replay de desafio
- **Propriedade:** Um desafio de autenticação consumido não pode ser aceito novamente.
- **Cenário TS006:** Reenviar o mesmo desafio após autenticação concluída.
- **Resultado esperado:** Replay rejeitado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC007 — Expiração de desafio
- **Propriedade:** Desafios expirados não podem concluir autenticação.
- **Cenário TS007:** Aguardar expiração lógica e enviar resposta correta ao desafio antigo.
- **Resultado esperado:** Autenticação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC008 — Identidade consistente
- **Propriedade:** A identidade autenticada permanece vinculada à sessão até encerramento ou revogação.
- **Cenário TS008:** Tentar trocar o identificador do usuário durante uma sessão.
- **Resultado esperado:** Identidade não é alterada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC009 — Recuperação de conta
- **Propriedade:** A recuperação de conta exige prova independente de posse/identidade.
- **Cenário TS009:** Solicitar recuperação sem apresentar prova válida.
- **Resultado esperado:** Recuperação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC010 — Enumeração de usuários
- **Propriedade:** Respostas externas não revelam se uma conta existe.
- **Cenário TS010:** Comparar respostas para usuário existente e inexistente.
- **Resultado esperado:** Respostas observáveis equivalentes.
- **Status:** CATALOGADO - requer formalização/execução

## Autorização

### SEC011 — Negação por padrão
- **Propriedade:** Operações não explicitamente autorizadas são negadas.
- **Cenário TS011:** Solicitar operação sem regra de permissão.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC012 — Privilégio mínimo
- **Propriedade:** Uma identidade recebe somente permissões necessárias ao seu papel.
- **Cenário TS012:** Usuário comum solicita operação administrativa.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC013 — Separação de funções
- **Propriedade:** Papéis incompatíveis não podem ser acumulados pela mesma identidade quando proibido.
- **Cenário TS013:** Atribuir simultaneamente papéis conflitantes.
- **Resultado esperado:** A segunda atribuição é rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC014 — Verificação por requisição
- **Propriedade:** Toda requisição protegida é autorizada no momento da execução.
- **Cenário TS014:** Autenticar uma vez e enviar operação sem autorização correspondente.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC015 — Escopo de tenant
- **Propriedade:** Um usuário não acessa recursos pertencentes a outro tenant.
- **Cenário TS015:** Alterar tenant/resourceId na requisição.
- **Resultado esperado:** Acesso cross-tenant negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC016 — Autorização de serviço
- **Propriedade:** Serviços internos também precisam de identidade e permissão válidas.
- **Cenário TS016:** Serviço não autorizado chama endpoint interno.
- **Resultado esperado:** Chamada rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC017 — Elevação controlada
- **Propriedade:** Elevação temporária exige aprovação e possui escopo e duração limitados.
- **Cenário TS017:** Solicitar privilégio elevado sem aprovação.
- **Resultado esperado:** Elevação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC018 — Revogação de privilégio
- **Propriedade:** Permissões revogadas deixam de valer nas próximas decisões de autorização.
- **Cenário TS018:** Revogar papel e repetir operação.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC019 — Integridade de política
- **Propriedade:** Políticas inválidas ou adulteradas não são ativadas.
- **Cenário TS019:** Submeter política sem assinatura/validação.
- **Resultado esperado:** Política rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC020 — Conflito de políticas
- **Propriedade:** Conflitos são resolvidos por regra determinística segura, sem concessão acidental.
- **Cenário TS020:** Criar regras conflitantes allow/deny.
- **Resultado esperado:** Regra de negação prevalece conforme política.
- **Status:** CATALOGADO - requer formalização/execução

## Identidades e privilégios

### SEC021 — Identificador único
- **Propriedade:** Cada principal possui identificador único e não ambíguo.
- **Cenário TS021:** Registrar duas identidades com o mesmo identificador.
- **Resultado esperado:** Duplicidade rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC022 — Conta desabilitada
- **Propriedade:** Contas desabilitadas não iniciam novas sessões.
- **Cenário TS022:** Desabilitar conta e tentar autenticar.
- **Resultado esperado:** Autenticação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC023 — Conta removida
- **Propriedade:** Identidades removidas não mantêm autorização ativa.
- **Cenário TS023:** Remover principal com sessão ativa e solicitar nova operação.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC024 — Aprovação administrativa
- **Propriedade:** Ações administrativas críticas exigem aprovador autorizado.
- **Cenário TS024:** Executar mudança crítica sem aprovação.
- **Resultado esperado:** Mudança não é aplicada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC025 — Duplo controle
- **Propriedade:** Operações críticas exigem dois responsáveis distintos quando configurado.
- **Cenário TS025:** Mesmo usuário solicita e aprova a operação.
- **Resultado esperado:** Operação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC026 — Privilégio temporário
- **Propriedade:** Privilégios temporários expiram no prazo configurado.
- **Cenário TS026:** Usar privilégio após expiração.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC027 — Proteção de credencial privilegiada
- **Propriedade:** Credenciais administrativas não são reutilizadas por contas comuns.
- **Cenário TS027:** Tentar usar credencial privilegiada em contexto não autorizado.
- **Resultado esperado:** Uso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC028 — Inventário de contas de serviço
- **Propriedade:** Contas de serviço sem proprietário ou finalidade válida são bloqueadas.
- **Cenário TS028:** Ativar conta de serviço sem registro.
- **Resultado esperado:** Ativação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC029 — Rotação de segredo
- **Propriedade:** Segredos vencidos não autenticam serviços.
- **Cenário TS029:** Autenticar serviço com segredo expirado.
- **Resultado esperado:** Autenticação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC030 — Desativação emergencial
- **Propriedade:** Uma identidade pode ser suspensa e ter sessões revogadas em procedimento emergencial.
- **Cenário TS030:** Suspender identidade comprometida e reutilizar sessão.
- **Resultado esperado:** Sessão rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

## Sessões

### SEC031 — Sessão exige autenticação
- **Propriedade:** Sessões privilegiadas só existem após autenticação concluída.
- **Cenário TS031:** Pedir criação de sessão sem autenticação.
- **Resultado esperado:** Sessão não criada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC032 — Expiração por inatividade
- **Propriedade:** Sessões inativas expiram conforme limite configurado.
- **Cenário TS032:** Avançar relógio além do timeout e reutilizar sessão.
- **Resultado esperado:** Sessão rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC033 — Logout efetivo
- **Propriedade:** Após logout, a sessão não executa operações protegidas.
- **Cenário TS033:** Encerrar sessão e repetir requisição.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC034 — Revogação imediata
- **Propriedade:** Sessões revogadas não podem continuar sendo utilizadas.
- **Cenário TS034:** Revogar token/sessão e reutilizar identificador.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC035 — Rotação de identificador
- **Propriedade:** Identificador de sessão é renovado após mudança de privilégio/autenticação.
- **Cenário TS035:** Tentar reutilizar identificador anterior.
- **Resultado esperado:** Identificador antigo rejeitado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC036 — Proteção contra fixação
- **Propriedade:** Um identificador fornecido antes da autenticação não permanece como sessão autenticada.
- **Cenário TS036:** Fixar ID pré-login e autenticar.
- **Resultado esperado:** Novo ID é emitido.
- **Status:** CATALOGADO - requer formalização/execução

### SEC037 — Limite de sessões
- **Propriedade:** A quantidade de sessões simultâneas respeita a política da conta.
- **Cenário TS037:** Abrir sessões acima do limite.
- **Resultado esperado:** Sessão excedente negada ou anterior encerrada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC038 — Vínculo de contexto
- **Propriedade:** Sessão não pode ser usada fora do contexto autorizado quando há vínculo de dispositivo/rede.
- **Cenário TS038:** Reutilizar sessão em contexto incompatível.
- **Resultado esperado:** Sessão bloqueada ou revalidada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC039 — Isolamento entre usuários
- **Propriedade:** Uma sessão não pode executar ações em nome de outra identidade.
- **Cenário TS039:** Trocar userId no contexto de sessão.
- **Resultado esperado:** A operação é negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC040 — Proteção de token
- **Propriedade:** Token inválido, adulterado ou expirado não autoriza operações.
- **Cenário TS040:** Alterar token ou usar token expirado.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

## Servidores e serviços

### SEC041 — Servidor não autenticado
- **Propriedade:** Servidor sem identidade válida não participa de operações internas protegidas.
- **Cenário TS041:** Servidor desconhecido chama serviço interno.
- **Resultado esperado:** Conexão lógica recusada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC042 — Isolamento de aplicação
- **Propriedade:** Comprometimento de um serviço não concede acesso automático a outro serviço.
- **Cenário TS042:** Aplicação tenta acessar banco sem permissão.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC043 — Banco restrito
- **Propriedade:** Banco de dados aceita conexões somente de serviços autorizados.
- **Cenário TS043:** Cliente externo tenta conexão direta.
- **Resultado esperado:** Conexão negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC044 — Privilégio de serviço mínimo
- **Propriedade:** Conta de serviço possui somente operações necessárias.
- **Cenário TS044:** Serviço de leitura tenta executar escrita.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC045 — Integridade de configuração
- **Propriedade:** Configuração crítica adulterada não é carregada.
- **Cenário TS045:** Alterar configuração sem validação.
- **Resultado esperado:** Inicialização segura falha/recusa configuração.
- **Status:** CATALOGADO - requer formalização/execução

### SEC046 — Inicialização segura
- **Propriedade:** Servidor não anuncia disponibilidade antes de concluir verificações de segurança.
- **Cenário TS046:** Enviar requisição durante bootstrap incompleto.
- **Resultado esperado:** Requisição rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC047 — Quarentena de servidor
- **Propriedade:** Servidor suspeito é isolado e não recebe tráfego protegido.
- **Cenário TS047:** Marcar servidor comprometido e enviar requisição.
- **Resultado esperado:** Tráfego não é encaminhado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC048 — Failover autorizado
- **Propriedade:** Servidor substituto só assume após validação de identidade e estado.
- **Cenário TS048:** Promover nó desconhecido.
- **Resultado esperado:** Failover negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC049 — Consistência de política
- **Propriedade:** Servidores aplicam versão compatível e aprovada da política.
- **Cenário TS049:** Enviar requisição a nó com política revogada.
- **Resultado esperado:** Nó bloqueia ou sincroniza antes de servir.
- **Status:** CATALOGADO - requer formalização/execução

### SEC050 — Desligamento seguro
- **Propriedade:** Servidor em encerramento não aceita novas operações privilegiadas.
- **Cenário TS050:** Iniciar shutdown e enviar nova operação.
- **Resultado esperado:** Operação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

## Comunicação distribuída

### SEC051 — Canal autenticado
- **Propriedade:** Mensagens entre serviços exigem autenticação mútua quando configurado.
- **Cenário TS051:** Enviar mensagem de peer não autenticado.
- **Resultado esperado:** Mensagem rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC052 — Integridade de mensagem
- **Propriedade:** Mensagens alteradas em trânsito não são processadas.
- **Cenário TS052:** Modificar payload após geração do autenticador.
- **Resultado esperado:** Mensagem rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC053 — Proteção contra replay
- **Propriedade:** Mensagens repetidas não repetem operações não idempotentes.
- **Cenário TS053:** Reenviar mensagem com nonce já consumido.
- **Resultado esperado:** Replay rejeitado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC054 — Freshness
- **Propriedade:** Mensagens fora da janela temporal são rejeitadas.
- **Cenário TS054:** Enviar mensagem com timestamp vencido.
- **Resultado esperado:** Mensagem rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC055 — Confidencialidade de canal
- **Propriedade:** Dados classificados não trafegam por canal não protegido.
- **Cenário TS055:** Enviar dado sensível em canal inseguro.
- **Resultado esperado:** Transmissão bloqueada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC056 — Validação de origem
- **Propriedade:** A origem declarada é validada antes de confiar em uma mensagem.
- **Cenário TS056:** Falsificar remetente.
- **Resultado esperado:** Mensagem rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC057 — Fila confiável
- **Propriedade:** Mensagens de fila são validadas antes do consumo.
- **Cenário TS057:** Inserir mensagem sem autenticação na fila.
- **Resultado esperado:** Mensagem descartada/quarentenada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC058 — Entrega duplicada segura
- **Propriedade:** Duplicatas não causam efeitos críticos repetidos.
- **Cenário TS058:** Entregar duas vezes a mesma operação.
- **Resultado esperado:** Efeito ocorre no máximo uma vez.
- **Status:** CATALOGADO - requer formalização/execução

### SEC059 — Timeout fail-closed
- **Propriedade:** Falha/timeout de serviço de autorização não concede acesso.
- **Cenário TS059:** Simular timeout do autorizador.
- **Resultado esperado:** Requisição negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC060 — Partição de rede segura
- **Propriedade:** Durante partição, operações críticas não violam política por decisão local permissiva.
- **Cenário TS060:** Particionar nós e solicitar operação protegida.
- **Resultado esperado:** Operação bloqueada ou política segura aplicada.
- **Status:** CATALOGADO - requer formalização/execução

## Criptografia e segredos

### SEC061 — Algoritmo aprovado
- **Propriedade:** Somente algoritmos permitidos pela política são usados.
- **Cenário TS061:** Configurar algoritmo proibido.
- **Resultado esperado:** Configuração rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC062 — Chave protegida
- **Propriedade:** Chaves privadas não são expostas a componentes não autorizados.
- **Cenário TS062:** Componente comum solicita material de chave.
- **Resultado esperado:** Solicitação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC063 — Rotação de chave
- **Propriedade:** Chaves antigas deixam de ser aceitas após período de transição.
- **Cenário TS063:** Assinar/autenticar com chave retirada.
- **Resultado esperado:** Operação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC064 — Revogação de certificado
- **Propriedade:** Certificados revogados não autenticam peers.
- **Cenário TS064:** Conectar com certificado revogado.
- **Resultado esperado:** Handshake lógico rejeitado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC065 — Validade de certificado
- **Propriedade:** Certificados fora da validade não são aceitos.
- **Cenário TS065:** Usar certificado expirado ou ainda não válido.
- **Resultado esperado:** Conexão rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC066 — Separação de chaves
- **Propriedade:** Chaves de ambientes/finalidades distintas não são intercambiáveis.
- **Cenário TS066:** Usar chave de teste em produção.
- **Resultado esperado:** Operação rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC067 — Não exposição de segredo
- **Propriedade:** Segredos não aparecem em eventos de auditoria.
- **Cenário TS067:** Gerar log durante autenticação.
- **Resultado esperado:** Log contém referência/redação, não segredo.
- **Status:** CATALOGADO - requer formalização/execução

### SEC068 — Aleatoriedade de nonce
- **Propriedade:** Nonces não são reutilizados no escopo definido.
- **Cenário TS068:** Repetir nonce em operações distintas.
- **Resultado esperado:** Monitor detecta violação.
- **Status:** CATALOGADO - requer formalização/execução

### SEC069 — Hash de senha adequado
- **Propriedade:** Senhas são armazenadas por derivação apropriada, não em texto claro.
- **Cenário TS069:** Inspecionar representação persistida abstrata.
- **Resultado esperado:** Somente verificador derivado é armazenado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC070 — Integridade de atualização
- **Propriedade:** Pacotes e atualizações só são aplicados após validação criptográfica.
- **Cenário TS070:** Aplicar pacote com assinatura inválida.
- **Resultado esperado:** Atualização rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

## Controle de acesso a recursos

### SEC071 — Negação padrão de recurso
- **Propriedade:** Recurso sem política explícita permanece fechado.
- **Cenário TS071:** Solicitar recurso recém-criado sem ACL.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC072 — Isolamento de objeto
- **Propriedade:** Usuário não acessa objeto fora do escopo autorizado.
- **Cenário TS072:** Alterar identificador de objeto.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC073 — Controle por operação
- **Propriedade:** Permissões de leitura, escrita e administração são distintas.
- **Cenário TS073:** Usuário com leitura tenta escrever.
- **Resultado esperado:** Escrita negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC074 — Bloqueio de recurso
- **Propriedade:** Recurso em manutenção/quarentena não aceita operações normais.
- **Cenário TS074:** Solicitar operação durante bloqueio.
- **Resultado esperado:** Operação negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC075 — Liberação condicionada
- **Propriedade:** Recurso só é reaberto após concluir verificações de segurança.
- **Cenário TS075:** Solicitar liberação antes de confirmação.
- **Resultado esperado:** Recurso permanece bloqueado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC076 — Concorrência de autorização
- **Propriedade:** Duas operações concorrentes não contornam uma revogação.
- **Cenário TS076:** Intercalar revogação e requisição.
- **Resultado esperado:** Operação posterior à revogação é negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC077 — Proteção contra TOCTOU
- **Propriedade:** A autorização é revalidada quando estado do recurso muda entre checagem e uso.
- **Cenário TS077:** Alterar ACL entre check e use.
- **Resultado esperado:** Uso bloqueado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC078 — Limite de escopo
- **Propriedade:** Token com escopo restrito não acessa recurso fora dele.
- **Cenário TS078:** Usar token limitado em endpoint administrativo.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC079 — Proteção de endpoint administrativo
- **Propriedade:** Endpoints administrativos não são acessíveis por perfil comum.
- **Cenário TS079:** Usuário comum chama endpoint admin.
- **Resultado esperado:** Acesso negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC080 — Acesso emergencial auditado
- **Propriedade:** Acesso break-glass exige justificativa, prazo e auditoria.
- **Cenário TS080:** Solicitar acesso emergencial sem justificativa.
- **Resultado esperado:** Acesso negado ou escalonado para aprovação.
- **Status:** CATALOGADO - requer formalização/execução

## Auditoria e rastreabilidade

### SEC081 — Registro de acesso privilegiado
- **Propriedade:** Toda operação privilegiada gera evento de auditoria.
- **Cenário TS081:** Executar operação administrativa.
- **Resultado esperado:** Evento de auditoria correspondente existe.
- **Status:** CATALOGADO - requer formalização/execução

### SEC082 — Integridade de log
- **Propriedade:** Eventos de auditoria não podem ser alterados sem detecção.
- **Cenário TS082:** Modificar evento armazenado.
- **Resultado esperado:** Verificação de integridade falha.
- **Status:** CATALOGADO - requer formalização/execução

### SEC083 — Ordem de eventos
- **Propriedade:** Eventos correlacionados preservam sequência causal verificável.
- **Cenário TS083:** Entregar eventos fora de ordem.
- **Resultado esperado:** Inconsistência detectada ou ordenação recuperada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC084 — Identidade no log
- **Propriedade:** Evento registra principal e serviço responsáveis sem ambiguidade.
- **Cenário TS084:** Executar ação delegada.
- **Resultado esperado:** Ator e executor ficam identificados.
- **Status:** CATALOGADO - requer formalização/execução

### SEC085 — Não registrar segredo
- **Propriedade:** Senhas, tokens e chaves não são gravados em log.
- **Cenário TS085:** Executar autenticação e inspecionar log.
- **Resultado esperado:** Segredos ausentes/redigidos.
- **Status:** CATALOGADO - requer formalização/execução

### SEC086 — Falha de auditoria segura
- **Propriedade:** Operação crítica falha fechada se auditoria obrigatória não puder ser registrada.
- **Cenário TS086:** Indisponibilizar coletor e solicitar ação crítica.
- **Resultado esperado:** Ação não é concluída.
- **Status:** CATALOGADO - requer formalização/execução

### SEC087 — Retenção de log
- **Propriedade:** Logs retidos não são removidos antes do prazo mínimo.
- **Cenário TS087:** Solicitar expurgo antecipado.
- **Resultado esperado:** Expurgo negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC088 — Acesso a logs
- **Propriedade:** Somente auditores autorizados consultam registros sensíveis.
- **Cenário TS088:** Usuário comum consulta trilha protegida.
- **Resultado esperado:** Consulta negada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC089 — Correlação distribuída
- **Propriedade:** Eventos de múltiplos servidores podem ser correlacionados por identificador de operação.
- **Cenário TS089:** Executar operação distribuída.
- **Resultado esperado:** Eventos compartilham correlation ID.
- **Status:** CATALOGADO - requer formalização/execução

### SEC090 — Alerta de violação
- **Propriedade:** Violação crítica gera alerta observável.
- **Cenário TS090:** Disparar condição de violação.
- **Resultado esperado:** Alerta emitido sem suprimir o evento original.
- **Status:** CATALOGADO - requer formalização/execução

## Disponibilidade e resposta a incidentes

### SEC091 — Rate limiting
- **Propriedade:** Excesso de requisições é limitado sem conceder acesso por falha.
- **Cenário TS091:** Enviar rajada acima do limite.
- **Resultado esperado:** Requisições excedentes são limitadas.
- **Status:** CATALOGADO - requer formalização/execução

### SEC092 — Proteção contra DoS lógico
- **Propriedade:** Carga excessiva não desativa controles essenciais de segurança.
- **Cenário TS092:** Saturar fila de autenticação.
- **Resultado esperado:** Controle mantém comportamento fail-closed.
- **Status:** CATALOGADO - requer formalização/execução

### SEC093 — Fail-safe em indisponibilidade
- **Propriedade:** Falha de componente crítico não resulta em autorização permissiva.
- **Cenário TS093:** Desligar serviço de política.
- **Resultado esperado:** Acesso protegido negado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC094 — Recuperação segura
- **Propriedade:** Após reinício, estado de revogação/bloqueio é restaurado antes de servir.
- **Cenário TS094:** Reiniciar serviço com sessões revogadas.
- **Resultado esperado:** Sessões continuam revogadas.
- **Status:** CATALOGADO - requer formalização/execução

### SEC095 — Backup protegido
- **Propriedade:** Restauração exige integridade e origem confiável.
- **Cenário TS095:** Restaurar backup adulterado.
- **Resultado esperado:** Restauração rejeitada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC096 — Isolamento de incidente
- **Propriedade:** Componente comprometido é isolado sem propagar privilégios.
- **Cenário TS096:** Marcar serviço como comprometido.
- **Resultado esperado:** Chamadas e credenciais do serviço são revogadas.
- **Status:** CATALOGADO - requer formalização/execução

### SEC097 — Resposta idempotente
- **Propriedade:** Repetir comando de contenção não desfaz nem duplica efeitos críticos.
- **Cenário TS097:** Enviar comando de quarentena duas vezes.
- **Resultado esperado:** Estado final permanece contido.
- **Status:** CATALOGADO - requer formalização/execução

### SEC098 — Prioridade de revogação
- **Propriedade:** Revogações críticas têm precedência sobre concessões concorrentes.
- **Cenário TS098:** Intercalar grant e revoke.
- **Resultado esperado:** Estado final é revogado.
- **Status:** CATALOGADO - requer formalização/execução

### SEC099 — Limite de recuperação
- **Propriedade:** Serviço não retorna ao estado operacional antes de checks de integridade.
- **Cenário TS099:** Solicitar retomada com check pendente.
- **Resultado esperado:** Retomada bloqueada.
- **Status:** CATALOGADO - requer formalização/execução

### SEC100 — Notificação de incidente
- **Propriedade:** Incidente confirmado gera notificação a destinatários autorizados.
- **Cenário TS100:** Confirmar incidente de segurança.
- **Resultado esperado:** Notificação emitida e auditada.
- **Status:** CATALOGADO - requer formalização/execução
