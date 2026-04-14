# Activité 1 : Création d'un conteneur MongoDB sécurisé

Ce projet consiste à créer une image Docker personnalisée pour MongoDB, pré-configurée pour un moteur de blog. L'accent est mis sur la sécurité (utilisateur non-privilégié), l'intégrité des données (JSON Schema Validator) et l'automatisation.

## Structure du dépôt
```
conteneurisation/ 
│ 
├── Dockerfile 
├── init.js 
├── check-status.sh 
├── .env 
├── .env.example 
└── README.md
```

## Installation et Lancement

1. **Préparer les variables d'environnement :**
   Modifiez les identifiants si nécessaire.
   ```
   cp .env.example .env
   ```
   
   
2. **Construire l'image :**
   ```
   Bashdocker build -t cylliaa/mongo-blog:1.0.0 .
   ```
3. **Lancer le conteneur :**
   ```
   Bashdocker run -d --name mongo_blog --env-file .env cylliaa/mongo-blog:1.0.0
   ```
**Vérification et Tests**
1. **Script de viabilité**
   Lancez le script suivant pour vérifier que le conteneur respecte les critères (non-root et accès aux données):
   ```
   Bashchmod +x status.sh
   ./status.sh
   ```
2. **Test du validateur NoSQL**
   Pour prouver que le schéma rejette les données invalides (ex: un texte dans le champ vues), exécutez:
   ```
   Bashdocker exec -it mongo_blog mongosh -u admin -p password --eval "db.getSiblingDB('blog_db').posts.insertOne({titre: 'Test', auteur: 'Admin', vues: 'beaucoup'})"
   ```
  Le message Document failed validation doit apparaître.
