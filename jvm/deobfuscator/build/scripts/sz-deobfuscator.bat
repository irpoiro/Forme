@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem
@rem SPDX-License-Identifier: Apache-2.0
@rem

@if "%DEBUG%"=="" @echo off
@rem ##########################################################################
@rem
@rem  sz-deobfuscator startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables, and ensure extensions are enabled
setlocal EnableExtensions

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
@rem This is normally unused
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%..

@rem Resolve any "." and ".." in APP_HOME to make it shorter.
for %%i in ("%APP_HOME%") do set APP_HOME=%%~fi

@rem Add default JVM options here. You can also use JAVA_OPTS and SZ_DEOBFUSCATOR_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS="-Xmx6g"

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if %ERRORLEVEL% equ 0 goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\lib\deobfuscator.jar;%APP_HOME%\lib\deobfuscator-impl-aec685c.jar;%APP_HOME%\lib\deobfuscator-transformers-aec685c.jar;%APP_HOME%\lib\vineflower-1.12.0.jar;%APP_HOME%\lib\deobfuscator-api-aec685c.jar;%APP_HOME%\lib\annotations-24.1.0.jar;%APP_HOME%\lib\ssvm-io-ca3c3ab713.jar;%APP_HOME%\lib\ssvm-invoke-ca3c3ab713.jar;%APP_HOME%\lib\ssvm-core-ca3c3ab713.jar;%APP_HOME%\lib\jlinker-205d8eaa1f.jar;%APP_HOME%\lib\mirrors-ca3c3ab713.jar;%APP_HOME%\lib\asm-commons-9.8.jar;%APP_HOME%\lib\asm-util-9.8.jar;%APP_HOME%\lib\asm-analysis-9.8.jar;%APP_HOME%\lib\asm-tree-9.8.jar;%APP_HOME%\lib\asm-9.8.jar;%APP_HOME%\lib\log4j-slf4j2-impl-2.23.1.jar;%APP_HOME%\lib\log4j-core-2.23.1.jar;%APP_HOME%\lib\log4j-api-2.23.1.jar;%APP_HOME%\lib\slf4j-api-2.0.16.jar;%APP_HOME%\lib\CAFED00D-2.2.0.jar;%APP_HOME%\lib\cafedude-tree-2.2.0.jar;%APP_HOME%\lib\cafedude-core-2.2.0.jar


@rem Execute sz-deobfuscator
@rem endlocal doesn't take effect until after the line is parsed and variables are expanded
@rem which allows us to clear the local environment before executing the java command
endlocal & "%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %SZ_DEOBFUSCATOR_OPTS%  -classpath "%CLASSPATH%" sz.deobfuscator.Main %* & call :exitWithErrorLevel & goto exitWithErrorLevel

@rem This label must not be changed. We rely on old scripts being able to jump to this point.
:exitWithErrorLevel
@rem Use "%COMSPEC%" /c exit to allow operators to work properly in scripts
"%COMSPEC%" /c exit %ERRORLEVEL%
