SELECT token, description, lexemes, dictionary
FROM ts_debug('portuguese', '5 exploradores estão viajando para uma galáxia distante');


show default_text_search_config;


select * from to_tsvector('portuguese', 'Os exploradores precisam salvar a frágil paz entre a Terra e os alienígenas.');


select * from to_tsvector('portuguese', 'Exploradores do Espaço' ||  'Os exploradores precisam salvar a frágil paz entre a Terra e os alienígenas.');

select * from to_tsvector('portuguese', 'Exploradores do Espaço') as title_lexemes,
              to_tsvector('portuguese', 'Os exploradores precisam salvar a frágil paz entre a Terra e os alienígenas.') as description_lexemes;



SELECT id, name, description, lexemes
FROM omdb.movies
WHERE name LIKE '%Space Odyssey%';


ALTER TABLE omdb.movies
    ADD COLUMN lexemes tsvector
        GENERATED ALWAYS AS (
            to_tsvector(
                    'english', coalesce(name, '') ||
                               ' ' ||
                               coalesce(description, ''))) STORED;

SELECT plainto_tsquery('a computer animated film');

SELECT id, name
FROM omdb.movies
WHERE lexemes @@ plainto_tsquery('a computer animated film');


SELECT id, name
FROM omdb.movies
WHERE lexemes @@ to_tsquery('computer & animated
      & (lion | clownfish | donkey)');


SELECT id, name
FROM omdb.movies
WHERE lexemes @@ to_tsquery('computer & animated
      & (lion | clownfish | donkey)');


SELECT id, name
FROM omdb.movies
WHERE lexemes @@ to_tsquery('lion & !''The Lion King''');


SELECT * FROM to_tsquery('lion & !''The Lion King''');

to_tsquery
---------------------------------
'lion' & !( 'lion' <-> 'king' ) //O que <3> significa

<N> quer dizer que o lexema da direita aparece exatamente N posições depois do da esquerda:

posição(king) = posição(return) + 3

Ou seja, existem duas palavras entre eles. O caso clássico:

The   Return   of   the   King
 1      2      3     4     5
(1 row)
king (posição 5) menos return (posição 2) dá 3, então bate. Essa consulta encontra The Lord of the Rings: The Return of the King.


SELECT id, name
FROM omdb.movies
WHERE lexemes @@ to_tsquery('return <3> king'); //king sendo o terceiro token apos a palavra return