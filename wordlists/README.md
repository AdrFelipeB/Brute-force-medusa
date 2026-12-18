# Wordlists

Wordlists simples e propositalmente pequenas, criadas para este laboratório — o objetivo é demonstrar o **método**, não rodar listas gigantes (tipo `rockyou.txt`) sem necessidade.

| Arquivo | Conteúdo | Uso |
|---|---|---|
| `usuarios.txt` | Nomes de usuário comuns e os padrões do Metasploitable2 (`msfadmin`, `user`, `postgres`, `klog`, etc.) | Enumeração/spray em FTP e SMB |
| `senhas.txt` | Senhas fracas comuns + a senha padrão conhecida do Metasploitable2 (`msfadmin`) | Dicionário de senhas nos três cenários |

> As credenciais padrão do Metasploitable2 (`msfadmin:msfadmin`) são **públicas e documentadas oficialmente** pelo próprio projeto (Rapid7), já que a VM foi feita de propósito para ser vulnerável em laboratórios de estudo. Usá-las aqui serve só para validar que o ataque funciona — nunca use essas listas contra sistemas reais ou que você não tenha autorização explícita para testar.
