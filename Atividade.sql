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
