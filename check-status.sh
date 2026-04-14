#!/bin/bash

export $(grep -v '^#' .env | xargs)

CONTAINER_NAME="mongo_blog"

USER_INTERNAL=$(docker exec $CONTAINER_NAME whoami)
if [ "$USER_INTERNAL" != "root" ]; then
    echo "Utilisateur non-root : $USER_INTERNAL"
else
    echo "ERREUR : Le service tourne en ROOT"
    exit 1
fi

docker exec $CONTAINER_NAME mongosh -u $MONGO_INITDB_ROOT_USERNAME -p $MONGO_INITDB_ROOT_PASSWORD --quiet --eval "db.getSiblingDB('blog_db').posts.findOne()" > /dev/null

if [ $? -eq 0 ]; then
    echo "SUCCÈS : MongoDB répond et les données sont accessibles"
else
    echo "ERREUR : Impossible d'accéder aux données"
    exit 1
fi

#doit échouer
ERROR_TEST=$(docker exec $CONTAINER_NAME mongosh -u $MONGO_INITDB_ROOT_USERNAME -p $MONGO_INITDB_ROOT_PASSWORD --quiet --eval "db.getSiblingDB('blog_db').posts.insertOne({titre: 'fail', auteur: 'test', vues: 'beaucoup'})" 2>&1)

if [[ $ERROR_TEST == *"Document failed validation"* ]]; then
    echo "SUCCÈS : Le validateur rejette bien les types incorrects"
else
    echo "ERREUR : Le validateur n'a pas bloqué l'insertion invalide"
fi

echo "MongoDB fonctionne et les données sont accessibles"