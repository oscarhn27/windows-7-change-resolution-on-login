# Cambio de resolución al iniciar Windows 7

## Instalación

1. Copiar los ficheros `screen` y `QRes` a la carpeta `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`
2. Fin.

## Test
Para probar si el script funciona correctamente se puede ejecutar el fichero `screen` desde la carpeta `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup` con CMD sin permisos de administrador. Si todo va bien, se cambiará la resolución de pantalla a 1280x720 (o la que se haya configurado).

## Por defecto

### Resolucion

Se cambia la resolución a 1280 de ancho y el máximo de altura, pero se puede cambiar editando el fichero `screen` y modificando la línea:

```cmd
QRes.exe /x 1024 /y 768
```
Para comprobar los tipos de resoluciones disponibles, se puede ejecutar el comando: `QRes.exe /l` desde la línea de comandos en la carpeta antes mencionada.

### Tiempo de retardo
El script espera 2 segundos antes de cambiar la resolución, pero se puede cambiar editando el fichero `screen` y modificando la línea:

```cmd
timeout /T 2 /NOBREAK >nul
```

## Comprobación de errores 

En la carpeta `%TEMP%` se crea un fichero `set-resolution.log` donde se guardan los logs que puedan ocurrir al cambiar la resolución.

## DOCS
Para más información sobre QRes, se puede consultar el htm que se encuentra en esta misma carpeta `qres.htm`.