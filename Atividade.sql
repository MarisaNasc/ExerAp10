---- Atividade 1.1 -----

DO $$ 
DECLARE 
    i INT := 2; 
BEGIN 
    WHILE i <= 100 LOOP
        RAISE NOTICE '%', i;
        i := i + 2; 
    END LOOP;
END;
$$;

---- Atividade 2 -----

DO $$ 
DECLARE 
    valor INT;
    positivos INT := 0;
    contador INT := 1;
BEGIN 
    LOOP
        valor := fn_valor_aleatorio_entre(-50, 50);
        IF valor > 0 THEN
            positivos := positivos + 1;
        END IF;
        contador := contador + 1;
        EXIT WHEN contador > 6;
    END LOOP;
    RAISE NOTICE '% valores positivos', positivos;
END;
$$;
---- Atividade 3 -----

DO $$ 
DECLARE 
    x INT := fn_valor_aleatorio_entre(20, 50);
    y INT := fn_valor_aleatorio_entre(20, 50);
    inicio INT;
    fim INT;
    soma INT := 0;
BEGIN 
    inicio := LEAST(x, y) + 1;
    fim := GREATEST(x, y) - 1;
    WHILE inicio <= fim LOOP
        IF inicio % 2 <> 0 THEN
            soma := soma + inicio;
        END IF;
        inicio := inicio + 1;
    END LOOP;
    RAISE NOTICE '%', soma;
END;
$$;

---- Atividade 4 -----
DO $$ 
DECLARE 
    m INT := fn_valor_aleatorio_entre(1, 100);
    n INT := fn_valor_aleatorio_entre(1, 100);
    inicio INT := LEAST(m, n);
    fim INT := GREATEST(m, n);
    arr INT[] := '{}';
    i INT;
    soma INT := 0;
    texto TEXT := '';
BEGIN 
    FOR i IN inicio..fim LOOP
        arr := array_append(arr, i);
    END LOOP;

    FOREACH i IN ARRAY arr LOOP
        texto := texto || i || ' ';
        soma := soma + i;
    END LOOP;

    RAISE NOTICE '% Sum=%', texto, soma;
END;
$$;
