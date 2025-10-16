#!/bin/bash

# Script para problemas de suma
# Genera dos números aleatorios entre 0 y 100
# El usuario tiene 3 intentos para responder

echo ""
echo "=== PROBLEMAS DE SUMA ==="
echo ""

# Generar dos números aleatorios entre 0 y 100
num1=$((RANDOM % 101))
num2=$((RANDOM % 101))
respuesta_correcta=$((num1 + num2))

echo "¿Cuánto es $num1 + $num2?"
echo ""

# Dar 3 intentos al usuario
intentos=3

for ((i=1; i<=intentos; i++)); do
    echo -n "Intento $i de $intentos: "
    read respuesta_usuario
    
    # Validar que la entrada sea un número
    if ! [[ "$respuesta_usuario" =~ ^-?[0-9]+$ ]]; then
        echo "Por favor ingresa un número válido."
        continue
    fi
    
    if [ "$respuesta_usuario" -eq "$respuesta_correcta" ]; then
        echo "¡Correcto! ¡Excelente trabajo!"
        exit 0
    else
        if [ $i -lt $intentos ]; then
            echo "Incorrecto. Intenta de nuevo."
        fi
    fi
done

echo "Se acabaron los intentos. La respuesta correcta es: $respuesta_correcta"

