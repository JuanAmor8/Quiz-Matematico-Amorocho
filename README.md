# Quiz Matemático en BASH
#Realizado por Juan Camilo Amorocho Murillo A00399789

Este proyecto implementa un quiz matemático interactivo en BASH con diferentes tipos de operaciones.

## Archivos del proyecto

- `quiz.sh` - Script principal con el menú
- `suma.sh` - Problemas de suma
- `resta.sh` - Problemas de resta
- `multiplicacion.sh` - Problemas de multiplicación
- `division.sh` - Problemas de división

## Características

### Menú Principal
El script muestra un menú con las siguientes opciones:
1. Problemas de suma
2. Problemas de resta
3. Problemas de multiplicación
4. Problemas de división
9. Salir

### Descripción de cada opción

#### Opción 1: Suma
- Genera dos números aleatorios entre 0 y 100
- El usuario tiene 3 intentos para responder correctamente
- Si no acierta, muestra la respuesta correcta

#### Opción 2: Resta
- Genera dos números aleatorios entre 0 y 100
- Asegura que el resultado sea positivo (intercambia los números si es necesario)
- 3 intentos para responder

#### Opción 3: Multiplicación
- Primer factor: número aleatorio entre 0 y 100
- Segundo factor: número aleatorio entre 0 y 10
- 3 intentos para responder

#### Opción 4: División
- Genera divisiones que siempre dan resultado entero
- Método: toma dos números a y b (1-10), dividendo = a*b, divisor = b
- 3 intentos para responder

## Instalación y uso

### En Linux/Mac o WSL (Windows Subsystem for Linux):

1. Dar permisos de ejecución a los scripts:
```bash
chmod +x quiz.sh suma.sh resta.sh multiplicacion.sh division.sh
```

2. Ejecutar el script principal:
```bash
./quiz.sh
```

### En Windows con Git Bash:

1. Abrir Git Bash en la carpeta del proyecto

2. Ejecutar:
```bash
bash quiz.sh
```

## Validaciones

- El menú principal valida que se ingrese una opción válida
- Cada problema valida que la respuesta del usuario sea un número válido
- Se controla el número de intentos permitidos (3 por problema)

## Notas

- Los scripts utilizan `$RANDOM` para generar números aleatorios
- Cada operación está en un script separado para mejor organización
- El programa vuelve al menú principal después de cada problema

