
"%PRUNSRV%" install HSQLDB --DisplayName="HyperSQL Database" --Description="HyperSQL Database Service" --Startup=auto --StartMode=jvm --StopMode=jvm --StartPath="%CLIENT_HOME%" --Classpath="%CLASSPATH%" --StartClass=org.hsqldb.server.Server --StartParams=--props ++StartParams="%SERVER_PROPERTY_FILE%" --StopClass=org.hsqldb.cmdline.SqlToolSprayer --JvmOptions=-Dsqltoolsprayer.rcfile="%RCPATH%" --StopParams="%SQLTOOLSPRAYER_COMMAND%" --LogPath="%CLIENT_HOME%\log" --LogLevel=Debug  

