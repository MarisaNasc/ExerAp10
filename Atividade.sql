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