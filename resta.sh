#!/bin/bash

# Script para problemas de resta
# Genera dos números aleatorios entre 0 y 100
# Intercambia los números si es necesario para que el resultado sea positivo

echo ""
echo "=== PROBLEMAS DE RESTA ==="
echo ""

# Generar dos números aleatorios entre 0 y 100
num1=$((RANDOM % 101))
num2=$((RANDOM % 101))

# Intercambiar si el primero es menor que el segundo
if [ $num1 -lt $num2 ]; then
    temp=$num1
    num1=$num2
    num2=$temp
fi

respuesta_correcta=$((num1 - num2))

echo "¿Cuánto es $num1 - $num2?"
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

