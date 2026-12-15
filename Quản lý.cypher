CREATE (:Person {
    user_id: 'U01',
    name: 'Nguyen Van An',
    age: 19,
    city: 'Ha Noi'
});

MATCH (a:Person {user_id: 'U01'}),
      (b:Person {user_id: 'U02'})
CREATE (a)-[:FRIEND_OF]->(b);

MATCH (p:Person {user_id: 'U01'})
SET p.city = 'TP.HCM';

MATCH (a:Person {user_id: 'U01'})
      -[r:FRIEND_OF]->
      (b:Person {user_id: 'U02'})
DELETE r;

MATCH (p:Person {user_id: 'U01'})
DETACH DELETE p;

MATCH (p:Person)
RETURN p;

MATCH (p:Person)
RETURN p.name, p.city;
