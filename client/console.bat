@echo off

rem ---------------------------------------------------------------------------
rem Startup script for EBT Client
rem
rem Environment Variable Prequisites
rem
rem   CLIENT_HOME      Must point at your EBT Client directory 
rem
rem   JAVA_HOME       Must point at your Java Development Kit installation.
rem
rem   JAVA_OPTS       (Optional) Java runtime options 
rem ---------------------------------------------------------------------------

rem Make sure prerequisite environment variables are set
if not "%JAVA_HOME%" == "" goto gotJavaHome
echo The JAVA_HOME environment variable is not defined
echo This environment variable is needed to run this program
goto end
:gotJavaHome
if not exist "%JAVA_HOME%\bin\java.exe" goto noJavaHome
goto okJavaHome
:noJavaHome
echo The JAVA_HOME environment variable is not defined correctly
echo This environment variable is needed to run this program
echo NB: JAVA_HOME should point to a JDK/JRE
goto end
:okJavaHome

rem check the CLIENT_HOME environment variable
if not "%CLIENT_HOME%" == "" goto gotHome
echo The CLIENT_HOME environment variable is not defined correctly
echo This environment variable is needed to run this program
goto end

:gotHome
if EXIST "%CLIENT_HOME%" goto okHome
echo The CLIENT_HOME does not exists
goto end

:okHome
rem set the classes

setlocal EnableDelayedExpansion
set CLIENT_CLASS_PATH=%CLIENT_HOME%
FOR %%c in ("lib\*.jar") DO set CLIENT_CLASS_PATH=!CLIENT_CLASS_PATH!;%%c
rem echo "!CLIENT_CLASS_PATH!"

echo JAVA_HOME: %JAVA_HOME%
echo JAVA_OPTS: %JAVA_OPTS%

set _RUNJAVA="%JAVA_HOME%\bin\java"
%_RUNJAVA% %JAVA_OPTS% -cp "!CLIENT_CLASS_PATH!" hu.gov.nav.ebt.client.backend.run.Console %*
endlocal
echo Exit Code is %errorlevel%
exit /b %errorlevel%
:end
