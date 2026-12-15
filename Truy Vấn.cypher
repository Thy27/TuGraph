MATCH (p:Person {user_id: 'U01'})
RETURN p;

MATCH (a:Person {user_id: 'U01'})
      -[:FRIEND_OF]->
      (b:Person)
RETURN b;

MATCH (a:Person {user_id: 'U01'})
      -[:FRIEND_OF*2]->
      (b:Person)
RETURN DISTINCT b;

MATCH (p:Person)
WHERE p.age >= 20
RETURN p.name, p.age;

MATCH (p:Person)
RETURN count(p);

MATCH (p:Person)
RETURN p.city, count(p);
