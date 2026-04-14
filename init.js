db = db.getSiblingDB('blog_db');

db.createCollection("posts", {
   validator: {
      $jsonSchema: {
         bsonType: "object",
         required: ["titre", "auteur", "vues"],
         properties: {
            titre: { bsonType: "string", description: "doit être une chaîne" },
            auteur: { bsonType: "string", description: "doit être une chaîne" },
            vues: { bsonType: "int", description: "doit être un entier" }
         }
      }
   }
});

db.posts.insertMany([
   { titre: "test1", auteur: "Admin", vues: NumberInt(120) },
   { titre: "test2", auteur: "User1", vues: NumberInt(450) },
   { titre: "test3", auteur: "User2", vues: NumberInt(85) },
   { titre: "test4", auteur: "User3", vues: NumberInt(310) },
   { titre: "test5", auteur: "User4", vues: NumberInt(15) }
]);