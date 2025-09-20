#!/bin/bash

echo "Excluindo os diretórios padrão...."

rm -r -f /publico
rm -r -f /adm
rm -r -f /ven
rm -r -f /sec

echo "Finalizado exclusão dos diretórios padrão..."

echo "Excluindo os usuários de acesso ao servidor..."

echo "Usuários do grupo de ADM"
userdel -r -f carlos
userdel -r -f maria
userdel -r -f joao

echo "Usuários do grupo de VEN"
userdel -r -f debora
userdel -r -f sebastiana
userdel -r -f roberto

echo "Usuários do grupo de SEC"
userdel -r -f josefina
userdel -r -f amanda
userdel -r -f rogerio

echo "Finalizado a exclusão dos usuários de acesso ao servidor..."

echo "Excluindo os grupos de acesso..."

groupdel -f GRP_ADM
groupdel -f GRP_VEN
groupdel -f GRP_SEC

echo "Finalizado exclusão dos grupos de acesso..."

