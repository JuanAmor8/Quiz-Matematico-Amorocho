#!/bin/bash

# Script para problemas de multiplicación
# Primer factor: 0-100
# Segundo factor: 0-10

echo ""
echo "=== PROBLEMAS DE MULTIPLICACIÓN ==="
echo ""

# Generar dos números aleatorios
# Primer factor entre 0 y 100
factor1=$((RANDOM % 101))
# Segundo factor entre 0 y 10
factor2=$((RANDOM % 11))

respuesta_correcta=$((factor1 * factor2))

echo "¿Cuánto es $factor1 × $factor2?"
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

