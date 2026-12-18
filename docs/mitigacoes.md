# Recomendações de Mitigação

Resumo prático do que corrigir em cada cenário testado, pensando em um ambiente de produção (o Metasploitable2 é vulnerável de propósito — aqui vale como checklist de "o que NÃO fazer").

## 1. FTP (vsftpd)

- **Desabilitar login anônimo** e, se possível, desabilitar FTP puro em favor de SFTP/FTPS (tráfego cifrado).
- **Rate limiting / fail2ban**: bloquear IP após N tentativas falhas em curto intervalo.
- **Política de senha forte** (tamanho mínimo, complexidade, sem reuso de padrões comuns).
- **MFA** quando o serviço suportar, ou ao menos restringir acesso por IP/VPN.
- Monitorar e alertar sobre picos de tentativas de autenticação nos logs (`/var/log/vsftpd.log`).

## 2. Formulário web (DVWA / aplicações web em geral)

- **CAPTCHA** ou desafio equivalente após poucas tentativas falhas.
- **Rate limiting por IP e por conta** (ex: nginx `limit_req`, WAF, Fail2ban com filtro de log da aplicação).
- **Bloqueio progressivo de conta** (lockout temporário crescente) em vez de bloqueio permanente (evita negação de serviço contra o próprio usuário).
- **Mensagens de erro genéricas** ("usuário ou senha inválidos"), nunca indicar se o usuário existe ou não.
- **Autenticação multifator (MFA/2FA)**.
- Validar corretamente o **token CSRF** por sessão (o DVWA em nível "low" não dificulta isso de propósito).
- Logar tentativas de login (sucesso/falha) com IP de origem para análise posterior.

## 3. SMB (Samba / Windows)

- **Desabilitar sessões nulas** (`restrict anonymous` / `map to guest = never`), que permitem enumeração de usuários sem autenticação.
- **Política de lockout de conta** (ex: 5 tentativas → bloqueio de 15–30 min), fundamental contra password spraying.
- **Segmentação de rede**: SMB não deveria estar exposto fora da rede interna/VPN.
- **Desabilitar SMBv1** (protocolo legado, alvo de exploits conhecidos como EternalBlue).
- **Auditoria de contas de serviço**: remover contas padrão/sem uso (ex: `guest`, usuários de teste).

## Recomendações gerais (todos os cenários)

1. **Nunca usar credenciais padrão** (ex: `msfadmin:msfadmin`) em qualquer ambiente real.
2. **Monitoramento centralizado** (SIEM) para correlacionar tentativas de login em múltiplos serviços — um password spray costuma aparecer em vários serviços ao mesmo tempo.
3. **Honeypots/alertas** para detectar reconhecimento (ex: varreduras Nmap, enumeração SMB) antes mesmo do ataque de força bruta começar.
4. **Testes de segurança recorrentes** (pentest interno, como este laboratório) para validar que as mitigações realmente funcionam.
