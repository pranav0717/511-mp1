#!/bin/bash
export JAVA_HOME=/usr/local/openjdk-8/jre

####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

ssh-keygen -t rsa -P '' -f ~/.ssh/id_rsa
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 0600 ~/.ssh/authorized_keys

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

# Setup HDFS/Spark worker here

cat >> /root/.bashrc <<'EOF'
export JAVA_HOME=/usr/local/openjdk-8
export HADOOP_HOME=/usr/local/hadoop
export HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop
export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin
# Allow Hadoop daemons to run as root (Docker)
export HDFS_DATANODE_USER=root
export YARN_NODEMANAGER_USER=root
EOF
source /root/.bashrc

cat > $HADOOP_CONF_DIR/core-site.xml <<'EOF'
<configuration>
  <property>
    <name>fs.defaultFS</name>
    <value>hdfs://main:9000</value>
  </property>
</configuration>
EOF

cat > $HADOOP_CONF_DIR/hdfs-site.xml <<'EOF'
<configuration>
  <property>
    <name>dfs.datanode.data.dir</name>
    <value>file:/usr/local/hadoop/dfs/data</value>
  </property>
</configuration>
EOF

cat >> $HADOOP_CONF_DIR/hadoop-env.sh <<'EOF'
export JAVA_HOME=/usr/local/openjdk-8
export HDFS_DATANODE_USER=root
export YARN_NODEMANAGER_USER=root
EOF

cat >> /root/.bashrc <<'EOF'
export SPARK_HOME=/usr/local/spark
export PATH=$PATH:$SPARK_HOME/bin:$SPARK_HOME/sbin
EOF
source /root/.bashrc

cat > $SPARK_HOME/conf/spark-env.sh <<'EOF'
export JAVA_HOME=/usr/local/openjdk-8
EOF
