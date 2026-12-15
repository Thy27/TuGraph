CALL db.vertexLabels();

CALL db.edgeLabels();

MATCH (n)
RETURN label(n) AS nhan, count(*) AS so_dinh
ORDER BY nhan;

MATCH ()-[r]->()
RETURN type(r) AS loai, count(r) AS so_canh
ORDER BY so_canh DESC;
