#!/bin/bash

# - boucle for (méthode 1)
for i in {1..5}; do
	echo "Elément numéro $i"
done

# - boucle for (méthode 2)

for ((i=6;i<=10;i++)); do
	echo "Elément numéro $i"
done

