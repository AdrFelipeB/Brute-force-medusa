# Wordlists

Wordlists simples e propositalmente pequenas, criadas para este laboratório — o objetivo é demonstrar o **método**, não rodar listas gigantes (tipo `rockyou.txt`) sem necessidade.

| Arquivo | Conteúdo | Uso |
|---|---|---|
| `usuarios.txt` | `user`, `msfadmin`, `admin`, `root` — nomes de usuário comuns e o padrão do Metasploitable2 | Testado contra FTP (ver [evidências](../README.md#5-cenário-1--força-bruta-em-ftp)) |
| `senhas.txt` | `123456`, `password`, `qwerty`, `msfadmin` — senhas fracas comuns + a senha padrão conhecida do Metasploitable2 | Dicionário de senhas usado no ataque |

Criadas direto no Kali com `echo -e` antes do ataque:

```bash
echo -e "user\nmsfadmin\nadmin\nroot" > usuarios.txt
echo -e "123456\npassword\nqwerty\nmsfadmin" > senhas.txt
```

> As credenciais padrão do Metasploitable2 (`msfadmin:msfadmin`) são **públicas e documentadas oficialmente** pelo próprio projeto (Rapid7), já que a VM foi feita de propósito para ser vulnerável em laboratórios de estudo. Usá-las aqui serve só para validar que o ataque funciona — nunca use essas listas contra sistemas reais ou que você não tenha autorização explícita para testar.
