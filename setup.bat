@echo off
echo Installing Root Dependencies...
call npm install
echo Installing Backend Dependencies...
cd backend
call npm install
cd ..
echo Installing Frontend Dependencies...
cd frontend
call npm install
cd ..
echo Setup Complete!
echo IMPORTANT: Make sure you have run schema.sql (and optionally seed.sql) in your PostgreSQL database.
echo You can now run start.bat
pause
