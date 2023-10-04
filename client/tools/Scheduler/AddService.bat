REM 
setlocal EnableDelayedExpansion
set CLIENT_CLASS_PATH=%CLIENT_HOME%
FOR %%c in ("%CLIENT_HOME%\lib\*.jar") DO set CLIENT_CLASS_PATH=!CLIENT_CLASS_PATH!;%%c
"%PRUNSRV%" install EBT_CLIENT --DisplayName="EBT client" --Description="EBT client" --Startup=auto --StartMode=jvm --StopMode=jvm --StartPath="%CLIENT_HOME%" --Classpath="%CLIENT_CLASS_PATH%" --StartClass=hu.gov.nav.ebt.client.backend.run.ScheduledClient --StartMethod=start --StopClass=hu.gov.nav.ebt.client.backend.run.ScheduledClient --StopMethod=stop --LogPath="%CLIENT_HOME%\log" --LogLevel=Debug --JavaHome="%JAVA_HOME%" 
endlocal

