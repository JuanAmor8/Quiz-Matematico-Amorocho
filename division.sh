#!/bin/bash

# Script para problemas de división
# Para que el resultado sea siempre entero:
# Se eligen dos números a y b entre 1 y 10
# DIVIDENDO = a * b
# DIVISOR = b
# Resultado = a

echo ""
echo "=== PROBLEMAS DE DIVISIÓN ==="
echo ""

# Generar dos números aleatorios entre 1 y 10
a=$((RANDOM % 10 + 1))
b=$((RANDOM % 10 + 1))

# Calcular dividendo y divisor
dividendo=$((a * b))
divisor=$b
respuesta_correcta=$a

echo "¿Cuánto es $dividendo ÷ $divisor?"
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

