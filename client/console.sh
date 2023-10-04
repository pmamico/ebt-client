#!/bin/bash

# ---------------------------------------------------------------------------
# Startup script for EBT Client
#
# Environment Variable Prequisites
#
#   CLIENT_HOME      Must point at your EBT Client directory 
#
#   JAVA_HOME       Must point at your Java Development Kit installation.
#
#   JAVA_OPTS       (Optional) Java runtime options 
# ---------------------------------------------------------------------------

# if JAVA_HOME is not set we're not happy
if [ -z "$JAVA_HOME" ]; then
  echo "You must set the JAVA_HOME variable before running script."
  exit 1
fi

# if CLIENT_HOME is not set we're not happy
if [ -z "$CLIENT_HOME" ]; then
  echo "You must set the CLIENT_HOME variable before running script."
  exit 1
fi  

# set classpath
CLIENT_CLASSPATH="$CLIENT_HOME"
for f in lib/*.jar
do
  CLIENT_CLASSPATH="$CLIENT_CLASSPATH":$f
done

_RUNJAVA="$JAVA_HOME/bin/java"
$_RUNJAVA $JAVA_OPTS -cp "$CLIENT_CLASSPATH" hu.gov.nav.ebt.client.backend.run.Console $*
