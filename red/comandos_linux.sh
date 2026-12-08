# Comandos de red y servicio usados en ambos nodos (Oracle Linux 9.8)
# No es un script para ejecutar de corrido: es la referencia de comandos.

# Estado de Oracle (usuario con sudo)
sudo /etc/init.d/oracledb_ORCLCDB-26ai status
sudo /etc/init.d/oracledb_ORCLCDB-26ai start

# Variables de entorno (usuario oracle)
export ORACLE_HOME=/opt/oracle/product/26ai/dbhome_1
export ORACLE_SID=ORCLCDB
export PATH=$ORACLE_HOME/bin:$PATH

# IP de cada nodo: enp0s8 = 192.168.43.201 (Nodo 1) / 192.168.43.204 (Nodo 4)
ip -br -4 addr

# Conectividad
ping -c 4 192.168.43.204   # desde Nodo 1
ping -c 4 192.168.43.201   # desde Nodo 4

# Listener y puerto 1521
lsnrctl status
sudo firewall-cmd --permanent --add-port=1521/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-ports

# Oracle Net
tnsping LINK_NODE4         # desde Nodo 1
tnsping LINK_NODE1         # desde Nodo 4

# Entrar a la base
sqlplus DESARROLLO@"localhost:1521/ORCLPDB1"
