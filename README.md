# FCA LIA SO Lab 3

## Pre-requisitos
  - Tener instalado Docker
  - Acceso a internet


## Configuración.

Los pasos son los siguientes
1. Crear las carpetas y archivos requeridos
2. Modificar la página web (index.html)
3. Correr los comandos Docker en la terminal de Windows o Mac segun sea el caso.
4. Confirmar que se puede visualizar la página web


## 1 Crear las carpetas y los archivos requeridos
1. Crear las carpetas requeridas.  
    1. Crear la carpeta: C:\so-labs (ya existe de la práctica pasada)
    1. Crear la carpeta: C:\so-labs\lab3\
    1. Crear la carpeta: C:\so-labs\lab3\src
2. Copiar los archivos con el código del [Repositorio de GitHub](https://github.com/adanestrada/fca-lia-so-labs)
1. Copiar los archivos a la carpeta: C:\so-labs\lab3\
    1. el archivo Dockerfile
    1. el archivo so_host_commands.sh
    1. el archivo startup.sh
1. Copiar los archivos a la carpeta: C:\so-labs\lab3\src
    1. el archivo index.html
    
 
## 2 Modificar la página web (index.html)

1. Abrir el archivo con un editor de textos (Notepad o VSC): C:\so-labs\lab2\src\index.html
1. Modificar su contenido a partir de las linea 13, poner los nombre de los integrantes del equipo o dejar solo una linea de código en caso de trabajar individual. 
por ejemplo
```
      <li>Adan Estrada</li>
```

## 3. Correr los comandos Docker en la terminal de Windows

1. Abrir la aplicación de Docker (puede demorar algunos minutos, tener un poco de paciencia y no abrir dos veces, solo esperar a que se presente la pantalla de inicio).
1. Abrir la terminal para ingresar los comandos.
1. Abrir el archivo de apoyo: ```so_host_commands.sh```, de donde vamos a copiar y pegar los comandos en la terminal del sistema operativo anfitrión, es decir, Windows o Mac. 
```
      cd C:\so-labs\lab3
      docker build -t lia-so-lab3-image .
      ...
```
o Mac. 
```
      # Mac - Cambiar la ruta donde estén los archivos
      cd so-labs/lab3
      docker build -t lia-so-lab3-image .
      ...
```
1. Seguir el resto de las instrucciones en el archivo ```so_host_commands.sh```. 



## 4. Confirmar que se puede visualizar la página web
1. Confirmar en su navegador que es posible visualizar la [página web](http://localhost:8090/).
2. Crear un docuemnto pdf con las capturas de pantalla de cada salida de los comandos ejecutados del archivo de apoyo: ```so_host_commands.sh``` 
3. Agregar la captura de pantalla de la visualización de la página web en el navegador.
4. Agregar las respuestas a las preguntas del archivo: ```so_host_commands.sh```.


## Felicidades haz concluido tu laboratorio #2
Felicidades, con este laboratorio tienes las bases para poder ejecutar los laboratorios siguiente.

