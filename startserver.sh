#!/bin/bash

echo "Criando os diretórios padrão...."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Finalizado criação dos diretórios padrão..."

echo "Criando os grupos de acesso..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Finalizado criação dos grupos de acesso..."

echo "Alterando permissão dos diretórios padrão de acordo com as definições..."

chmod 777 /publico

chmod 770 /adm
chown root:GRP_ADM /adm

chmod 770 /ven
chown root:GRP_VEN /ven

chmod 770 /sec
chown root:GRP_SEC /sec

echo "Finalizado a alteração de permissão dos diretórios padrão de acordo com as definições..."

echo "Criando os usuários de acesso ao servidor..."

echo "Usuários do grupo de ADM"
useradd carlos -c "Carlos Santana" -m -s /bin/bash -G GRP_ADM
echo "carlos:padrao" | chpasswd
passwd -e carlos

useradd maria -c "Maria Helena" -m -s /bin/bash -G GRP_ADM
echo "maria:padrao" | chpasswd
passwd -e maria

useradd joao -c "Joao Augusto" -m -s /bin/bash -G GRP_ADM
echo "joao:padrao" | chpasswd
passwd -e joao


echo "Usuários do grupo de VEN"
useradd debora -c "Debora Tereza" -m -s /bin/bash -G GRP_VEN
echo "debora:padrao" | chpasswd
passwd -e debora

useradd sebastiana -c "Sebastiana Gabrielle" -m -s /bin/bash -G GRP_VEN
echo "sebastiana:padrao" | chpasswd
passwd -e sebastiana

useradd roberto -c "Roberto Feliciano" -m -s /bin/bash -G GRP_VEN
echo "roberto:padrao" | chpasswd
passwd -e roberto


echo "Usuários do grupo de SEC"
useradd josefina -c "Josefina Marta" -m -s /bin/bash -G GRP_SEC
echo "josefina:padrao" | chpasswd
passwd -e josefina

useradd amanda -c "Amanda Maria" -m -s /bin/bash -G GRP_SEC
echo "amanda:padrao" | chpasswd
passwd -e amanda

useradd rogerio -c "Rogerio Oliveira" -m -s /bin/bash -G GRP_SEC
echo "rogerio:padrao" | chpasswd
passwd -e rogerio


echo "Finalizado criação a criação dos usuários de acesso ao servidor..."

