while ($true) {
    Clear-Host
    Write-Host "=================================================" -ForegroundColor Cyan
    Write-Host "   MENU DE PRUEBAS - TAREA 10 (CONTENEDORES)     " -ForegroundColor Yellow
    Write-Host "=================================================" -ForegroundColor Cyan
    Write-Host "1. Prueba 10.1 (Persistencia de BD)"
    Write-Host "2. Prueba 10.2 (Aislamiento de red)"
    Write-Host "3. Prueba 10.3 (Permisos FTP)"
    Write-Host "4. Prueba 10.4 (Limites de recursos)"
    Write-Host "5. Salir"
    Write-Host "-------------------------------------------------"

    $opcion = Read-Host "Selecciona el numero de la prueba que deseas ejecutar"

    switch ($opcion) {
        '1' {
            Write-Host "`n[Ejecutando Prueba 10.1: Persistencia de BD]" -ForegroundColor Green
            
            Write-Host "1. Eliminando el contenedor db_server..." -ForegroundColor Yellow
            docker rm -f db_server
            
            Write-Host "`n2. Levantando el contenedor nuevamente..." -ForegroundColor Yellow
            docker-compose up -d db
            
            Write-Host "`nEsperando 5 segundos a que el motor de BD inicie completamente..." -ForegroundColor Yellow
            Start-Sleep -Seconds 5
            
            Write-Host "`n3. Comprobando que la tabla 'alumnos' persiste:" -ForegroundColor Magenta
            docker exec -it db_server psql -U postgres -d app_db -c "\dt"
        }
        '2' {
            Write-Host "`n[Ejecutando Prueba 10.2: Aislamiento de red]" -ForegroundColor Green
            Write-Host "Haciendo ping desde el servidor web hacia el contenedor db_server..." -ForegroundColor Magenta
            docker exec -it web_server ping -c 4 db_server
        }
        '3' {
            Write-Host "`n[Ejecutando Prueba 10.3: Permisos FTP]" -ForegroundColor Green
            Write-Host "-------------------------------------------------" -ForegroundColor Cyan
            Write-Host "RECORDATORIO:" -ForegroundColor Yellow
            Write-Host "Asegurate de haber subido tu archivo 'evidencia.txt' (por curl o FileZilla)."
            Write-Host "-------------------------------------------------" -ForegroundColor Cyan
            
            Read-Host "Presiona ENTER para mostrar el listado del servidor web..."
            
            Write-Host "`n[Verificando que el servidor web puede visualizar el archivo:]" -ForegroundColor Magenta
            docker exec -it web_server ls -l /usr/share/nginx/html
        }
        '4' {
            Write-Host "`n[Ejecutando Prueba 10.4: Limites de recursos]" -ForegroundColor Green
            Write-Host "Extrayendo estadisticas de los contenedores (Toma captura de la columna MEM USAGE / LIMIT):" -ForegroundColor Magenta
            docker stats --no-stream
        }
        '5' {
            Write-Host "`nSaliendo del menu..." -ForegroundColor Yellow
            break
        }
        default {
            Write-Host "`nOpcion no valida. Por favor intenta con un numero del 1 al 5." -ForegroundColor Red
        }
    }
    
    if ($opcion -ne '5') {
        Write-Host "`n================================================="
        Read-Host "Presiona ENTER para volver al menu..."
    }
}