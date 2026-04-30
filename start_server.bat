@echo off
set JAVA_HOME=C:\Program Files\Java\jdk-1.8
set PATH=%JAVA_HOME%\bin;%PATH%
echo Running Spring Boot Backend using JDK 1.8...
call mvnw.cmd spring-boot:run
pause
