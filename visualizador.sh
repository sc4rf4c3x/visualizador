#!/bin/bash

# Projeto Final 1.4 - Pipeline de Processamento de Dados
# Objetivo: Dominar grep, awk, sed e pipelines

echo "=== PROCESSADOR DE LOGS WEB ==="
echo ""

# TODO 1: Criar arquivo de log simulado
# Crie access.log com 10+ linhas no formato: IP MÉTODO URL STATUS TAMANHO
# Exemplo: 192.168.1.100 GET /home 200 1234

echo "Criando o arquivo access.log"
touch access.log

echo "Criando 10 linhas para o conteudo do arquivo"

echo "192.168.1.101 GET /home 200 1234" >> access.log
echo "192.168.1.105  GET /home 200 1234" >> access.log
echo "192.168.1.105 GET /login 404 1234" >> access.log
echo "192.168.1.105 POST /home 500 1234" >> access.log
echo "192.168.1.105 GET /home 200 1234" >> access.log
echo "192.168.1.106  GET /home 200 1234" >> access.log
echo "192.168.1.107 GET /login 404 1234" >> access.log
echo "192.168.1.108 POST /home 500 1234" >> access.log
echo "192.168.1.109 GET /home 200 1234" >> access.log
echo "192.168.1.105  GET /home 200 1234" >> access.log

echo "10 linhas com conteudos criados com sucesso"


# TODO 2: Mostrar total de requisições
echo "=== TOTAL DE REQUISIÇÕES ==="
# Use wc -l para contar linhas

wc -l access.log

# TODO 3: Filtrar e contar requisições com sucesso (status 200)
echo ""
echo "=== REQUISIÇÕES COM SUCESSO (200) ==="
# Use grep para filtrar status 200 e wc -l para contar

grep "200" access.log | wc -l

# TODO 4: Extrair lista de IPs únicos que acessaram



echo ""
echo "=== IPs QUE ACESSARAM ==="



# Use awk para pegar coluna 1 (IP), sort e uniq para remover duplicatas

awk '{print $1}' access.log | sort -u




# TODO 5: Mostrar quais URLs tiveram erro 404
echo ""
echo "=== URLs COM ERRO 404 ==="
# Use grep 404, depois awk para extrair coluna 3 (URL)

grep "404" access.log | awk '{print $3}'


# TODO 6: Contar quantos GETs e POSTs foram feitos
echo ""
echo "=== MÉTODOS HTTP ==="
# Use grep GET | wc -l e grep POST | wc -l

echo "Quantidade de GETs feitos"
grep "GET" access.log | wc -l 
echo "Quantidade de POSTs feitos"
grep "POST" access.log | wc -l

# TODO 7: Pipeline completo - IPs com mais de 3 acessos
echo ""
echo "=== IPs COM MAIS DE 3 ACESSOS ==="
# awk extrai IP, sort ordena, uniq -c conta, awk filtra >= 3

awk '{print $1}' access.log | sort | uniq -c | awk '$1 > 3'


# TODO 8: Transformar IPs 192.168 em [INTERNO] usando sed
echo ""
echo "=== LOG ANONIMIZADO ==="
# Use sed para substituir padrão de IP local por [INTERNO]

sed 's/192.168/INTERNO/g' access.log

# TODO 9: Limpar arquivo temporário
rm -f access.log

echo ""
echo "=== ANÁLISE FINALIZADA ==="
echo "Você domina grep, awk, sed e pipelines! 🚀"
