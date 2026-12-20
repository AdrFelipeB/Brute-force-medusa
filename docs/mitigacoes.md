# Recomendações de Mitigação

Com base no ataque de força bruta em FTP testado neste laboratório (o Metasploitable2 é vulnerável de propósito, então aqui vale como checklist de "o que NÃO fazer" em produção).

## FTP (vsftpd)

- **Desabilitar login anônimo** e, se possível, substituir FTP puro por SFTP/FTPS (tráfego cifrado).
- **Rate limiting / fail2ban**: bloquear IP após N tentativas falhas em curto intervalo.
- **Política de senha forte** (tamanho mínimo, complexidade, sem reuso de padrões comuns como `msfadmin`, `123456`, `password`).
- **MFA** quando o serviço suportar, ou ao menos restringir acesso por IP/VPN.
- Monitorar e alertar sobre picos de tentativas de autenticação nos logs (`/var/log/vsftpd.log`).

## Recomendações gerais

1. **Nunca usar credenciais padrão** (ex: `msfadmin:msfadmin`) em qualquer ambiente real. Foi exatamente essa credencial fraca que o Medusa encontrou em segundos neste laboratório.
2. **Monitoramento centralizado** (SIEM) para correlacionar tentativas de login e detectar varreduras/ataques em andamento.
3. **Testes de segurança recorrentes** (pentest interno, como este laboratório) para validar que as mitigações realmente funcionam.
