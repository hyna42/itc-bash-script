#!/bin/bash

SERVEUR=192.168.11.129

ping -c 2 "$SERVEUR" > /dev/null

if [[ $? -ne 0 ]]; then
	echo "Erreur - le serveur n'a pas répondu au ping"
	#exit 1
else
	echo "Ok le serveur $SERVEUR est en ligne"
	exit 0
fi

# - boucle for
for i in {1..5}; do
	echo "Elément numéro $i"
done

