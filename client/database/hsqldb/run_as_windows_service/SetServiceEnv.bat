@ECHO OFF 
REM #########################
REM Megadando parameterek
REM #########################

REM A) DAEMON_HOME - A commons-daemon home konyvtara
REM A konyvtar vegen nem lehet \ jel!
set DAEMON_HOME=c:\Temp\EBT Teszt\Latest\commons-daemon-1.0.15

REM B) CLIENT_HOME - Az EBT kliens home konyvtara
REM A konyvtar vegen nem lehet \ jel!
set CLIENT_HOME=c:\Temp\EBT Teszt\Latest\dev11\client

REM C) Futtathato prunsrv.exe processzor architekturaja (konyvtara)

REM - x64 verzio
SET PRUNSRV=%DAEMON_HOME%\amd64\prunsrv.exe
REM - x86 verzio
REM SET PRUNSRV=%DAEMON_HOME%\prunsrv.exe 


REM D) sqltoolsprayer parameterek: 
REM  1. Futtatott leallito SQL parancs:	'shutdown;'
REM  2...N: a leallitando HSQLDB peldanyok azonositoi (urlid).
REM A peldanyok kapcsolati adatait a sqltool.rc fajlban kell megadni.
REM A parameterek kettoskereszttel vannak elvalasztva.

REM Pelda: A shutdown parancs es az alapertelmezett ebtdb urlid-val rendelkezo peldany leallitasa.
SET SQLTOOLSPRAYER_COMMAND='shutdown;'#ebtdb

REM Pelda: Ha tobb HSQLDB peldanyt kell leallitani, akkor fel kell sorolni a peldanyok urlid-jat. 
REM A peldaban az ebtdb es ebtdb99 peldanyok urlid-ja van megadva.
REM SET SQLTOOLSPRAYER_COMMAND='shutdown;'#ebtdb#ebtdb99


REM #########################
REM Tovabbi beallitasok
REM #########################
set CLASSPATH=%CLIENT_HOME%\lib\hsqldb.jar;%CLIENT_HOME%\lib\sqltool.jar
set RCPATH=%CLIENT_HOME%\database\hsqldb\run_as_windows_service\sqltool.rc
set SERVER_PROPERTY_FILE=%CLIENT_HOME%\database\hsqldb\server.properties 


