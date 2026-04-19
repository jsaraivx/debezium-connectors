@echo off
echo Destroying environment and cleaning volumes...
docker compose down -v
echo Environment successfully removed.
pause
