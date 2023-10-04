REM #########################
REM Megadando parameterek
REM #########################

REM A) DAEMON_HOME - A commons-daemon home konyvtara
REM A konyvtar vegen nem lehet \ jel!
set DAEMON_HOME=e:\Temp\Latest\commons-daemon-1.0.15

REM B) CLIENT_HOME - Az EBT kliens home konyvtara
REM A konyvtar vegen nem lehet \ jel!
set CLIENT_HOME=e:\Temp\Latest\dev17\client

REM C) Hasznalni kivant 32 bites (x86) Java futtatokornyezet home konyvtara 
REM A konyvtar vegen nem lehet \ jel!
SET JAVA_HOME=c:\Program Files (x86)\Java\jdk1.6.0_35

REM #########################
REM Tovabbi beallitasok
REM #########################

REM Futtathato prunsrv.exe 
SET PRUNSRV=%DAEMON_HOME%\prunsrv.exe 
