@echo off
REM Inventario UCO en http://localhost:8081
REM El Client ID y el secreto de la identidad de servicio se leen del archivo .env (ver README.md)
IF NOT EXIST ".env" ECHO [AVISO] Falta el archivo .env con MESSAGEUCOLAB_CLIENT_ID y MESSAGEUCOLAB_CLIENT_SECRET
IF EXIST "mvnw.cmd" (
    CALL mvnw.cmd spring-boot:run
) ELSE (
    mvn spring-boot:run
)
