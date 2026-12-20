# Teste de Autenticação Web — DVWA

## 1. Objetivo

Estudar o funcionamento da autenticação em formulários web e compreender como ferramentas de auditoria podem analisar mecanismos de login.

## 2. Ambiente

- Kali Linux
- Metasploitable 2
- DVWA
- Hydra 9.7
- Firefox

## 3. Configuração

O DVWA foi acessado pelo endereço:

`http://192.168.56.101/dvwa/`

O nível de segurança utilizado foi Low.

## 4. Testes manuais

Foram realizadas duas tentativas:

**Autenticação inválida:**
- Usuário: admin
- Senha: teste123
- Resposta: Username and/or password incorrect.

**Autenticação válida:**
- Usuário: admin
- Senha: password
- Resposta: Welcome to the password protected area admin.

## 5. Análise do formulário

Foi identificado o método HTTP GET, com os seguintes parâmetros:

- username
- password
- Login

Também foram identificados os cookies PHPSESSID e security, sem exposição de seus valores.

## 6. Wordlist

Foi criada uma lista local chamada `dvwa-pass.txt`, contendo três senhas de teste.

## 7. Ferramenta Hydra

Foi verificada a disponibilidade do Hydra 9.7 e consultada a documentação do módulo `http-get-form`.

A automação de tentativas de autenticação não foi executada nem validada nesta etapa.

## 8. Conclusão

O exercício permitiu compreender a estrutura de um formulário de autenticação web, identificar seus parâmetros HTTP e observar as respostas para credenciais válidas e inválidas.

## 9. Recomendações de segurança

- Utilizar senhas fortes.
- Implementar limitação de tentativas.
- Adotar autenticação multifator.
- Monitorar tentativas de login.
- Implementar mecanismos contra automação abusiva.
## 10. Investigação técnica complementar

Foi realizada uma análise adicional do comportamento HTTP do DVWA.

### Verificações realizadas

- Página `/dvwa/`: resposta HTTP `302 Found`, com redirecionamento para `login.php`.
- Página `/dvwa/login.php`: resposta HTTP `200 OK`.
- Servidor identificado: Apache 2.2.8 (Ubuntu).
- Versão PHP identificada: 5.2.4.
- Cookie de sessão identificado: `PHPSESSID`.
- Cookie de configuração identificado: `security`.

Também foi confirmada a diferença entre a sessão autenticada do navegador e as requisições independentes realizadas com `curl`.

### Situação da automação

O Hydra 9.7 foi instalado e sua documentação do módulo `http-get-form` foi consultada.

A estrutura do formulário foi identificada, incluindo o método GET e os campos `username` e `password`.

Entretanto, a automação de tentativas de autenticação ainda não foi executada nem validada. Portanto, não há resultado automatizado a apresentar nesta etapa.
