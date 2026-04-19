@echo off
echo Starting Stream Guard environment...
docker compose up -d
echo.
echo Kafka UI: http://localhost:8080
echo pgAdmin: http://localhost:5050
pause
