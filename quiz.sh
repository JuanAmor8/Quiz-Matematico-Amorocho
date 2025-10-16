#!/bin/bash

# Script principal del Quiz Matemático
# Despliega el menú y llama a los scripts correspondientes

while true; do
    clear
    echo "=================================="
    echo "       QUIZ MATEMÁTICO"
    echo "=================================="
    echo "1) Problemas de suma"
    echo "2) Problemas de resta"
    echo "3) Problemas de multiplicación"
    echo "4) Problemas de división"
    echo "9) Salir"
    echo "=================================="
    echo -n "Opción -> "
    read opcion
    
    # Validación de la opción ingresada
    case $opcion in
        1)
            ./suma.sh
            ;;
        2)
            ./resta.sh
            ;;
        3)
            ./multiplicacion.sh
            ;;
        4)
            ./division.sh
            ;;
        9)
            echo "¡Gracias por jugar! Hasta pronto."
            exit 0
            ;;
        *)
            echo "Opción inválida. Por favor selecciona una opción válida."
            sleep 2
            ;;
    esac
    
    # Pausa para ver el resultado antes de volver al menú
    echo ""
    echo "Presiona Enter para volver al menú principal..."
    read
done

