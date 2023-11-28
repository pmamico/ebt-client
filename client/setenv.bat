rem ----------------------------------------------------------------------------
rem  Set Environment Script
rem   CLIENT_HOME   Home of EBT client installation.
rem   JAVA_HOME     Must point at your Java Development Kit installation.
rem -----------------------------------------------------------------------------

set JAVA_HOME=c:\Program Files\Java\jdk1.8.0_231
set CLIENT_HOME=c:\ebt\client

rem alternate logback configuration option
rem set JAVA_OPTS=-Dlogback.configurationFile=path/to/logback-config.xml
 
REM To debug SSL/TLS errors, see http://docs.oracle.com/javase/1.5.0/docs/guide/security/jsse/ReadDebug.html
REM and turn on the 
REM -Djavax.net.debug=all
REM option.

REM 
REM -Djava.security.debug=pkcs11
REM 

chcp 1252
