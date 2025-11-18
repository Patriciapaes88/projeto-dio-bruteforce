
# 🔐 Projeto DIO – Ataques de Força Bruta com Medusa e Kali Linux

## 🎯 Objetivo

Simular ataques de força bruta em serviços vulneráveis (FTP, DVWA, SMB) usando Kali Linux e Medusa, com foco em auditoria de segurança, automação e mitigação de riscos.

---

## 📁 Estrutura do Projeto

- **wordlists/**: listas de usuários e senhas
- **scans/**: resultados de varreduras
- **images/**: prints das etapas
- **scripts/**: automações utilizadas

---

## 🧪 Etapas Realizadas

### 1. Configuração da Rede (Host-only)
- Duas VMs: Kali Linux e Metasploitable 2
- Rede interna configurada
- Comunicação validada via ping

📷 Evidências:
- `images/01-rede-kali-ip.jpg`
- `images/02-rede-meta-ip.jpg`
- `images/03-ping-ok.jpg`

---

### 2. Enumeração com Nmap
- Comando:
  ```bash
  nmap -sV -Pn 192.168.56.101 -oN scans/nmap-inicial.txt
Identificação de serviços ativos

📷 Evidência:

images/04-nmap-servicos.jpg

3. Criação de Wordlists
Arquivos criados manualmente:

wordlists/users.txt

wordlists/pass.txt

📷 Evidência:

images/05-wordlists.jpg

4. Ataque FTP com Medusa
Comando:

bash
medusa -h 192.168.56.101 -U wordlists/users.txt -P wordlists/pass.txt -M ftp -t 6
Login bem-sucedido identificado

📷 Evidência:

images/06-medusa-ftp-success.jpg

5. Configuração do DVWA (Database Setup)
Acesso à página de configuração via http://127.0.0.1:8080/setup.php

Banco de dados conectado com sucesso

Verificação de permissões PHP e status do servidor

📷 Evidência:

images/06b-dvwa-fdp-sucess.jpg

6. Login no DVWA
Login realizado com usuário admin

Tela de autenticação acessada com sucesso

📷 Evidência:

images/08-dvwa-login.jpg

7. Acesso ao Dashboard do DVWA
Visualização dos módulos de vulnerabilidades disponíveis

Confirmação de ambiente funcional

📷 Evidência:

images/08b-dvwa-dashboard.jpg

8. Configuração de Segurança do DVWA
Nível ajustado para Low para facilitar testes

PHPIDS desativado

📷 Evidência:

images/08c-dvwa-security-low.jpg

🛡️ Mitigação e Boas Práticas
Uso de senhas fortes e únicas

Bloqueio após tentativas falhas

Desativação de serviços inseguros (ex: Telnet)

Autenticação multifator

Monitoramento contínuo de logs

🧠 Aprendizados
Durante o desenvolvimento deste projeto, aprendi a:

Configurar ambientes vulneráveis com VirtualBox e rede interna

Utilizar ferramentas de pentest como Medusa, Nmap e smbclient

Automatizar ataques com Bash e curl

Identificar vulnerabilidades em serviços comuns (FTP, Web, SMB)

Documentar evidências e propor medidas de mitigação

🚀 Como Executar
Configure duas VMs no VirtualBox:

Kali Linux

Metasploitable 2

Configure rede interna (host-only)

Execute os scripts na VM Kali:

bash
./scripts/dvwa-bruteforce.sh
Analise os resultados e compare com as evidências salvas em /images
