#!/bin/bash

SERVEUR=$1 # IP ou hostname à vérifier


if [[ -z $1 ]]; then
	echo "Valeur manquante, usage : <./check-dns> <value>"
	exit 1

else
	ping -c 2 "$SERVEUR" > /dev/null # ping silencieux, on veut juste le code retout
	
	if [[ $? -ne 0 ]]; then
		echo "❌ Erreur - le serveur n'a pas répondu au ping"
		exit 1
	else
		echo "✅ le serveur $SERVEUR est en ligne"
		exit 0
	fi
fi
