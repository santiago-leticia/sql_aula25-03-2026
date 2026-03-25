set serveroutput on
set verify off

DECLARE 
tabuada_n number(12):=5;
v_conta number(12) :=0;
BEGIN
    WHILE v_conta<=150 
        LOOP
            DBMS_OUTPUT.PUT_LINE(tabuada_n||' X '||v_conta||' = '||tabuada_n *v_conta);
            v_conta :=v_conta+1;
    END LOOP;
    END;

DECLARE
    tabuada_n number(12):=&numero;
    v_conta number(12) :=0;
BEGIN
LOOP
    DBMS_OUTPUT.PUT_LINE(tabuada_n||' X '||v_conta||' = '||tabuada_n *v_conta);
    v_conta :=v_conta+1;
    EXIT WHEN v_conta>20;
END LOOP;
END;

DECLARE
    tabuada_n number(12):=&numero;
    v_conta number(12) :=0;
BEGIN
    FOR v_conta IN 0..10 LOOP
    DBMS_OUTPUT.PUT_LINE(tabuada_n||' X '||v_conta||' = '||tabuada_n *v_conta);
END LOOP;
END;

//ex2

DECLARE
    v_conta number(12):=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
BEGIN
    WHILE v_conta<20 LOOP
        v_conta := v_conta+1;
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros impare: '||total_impares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares: '||total_pares);
END;

DECLARE
    v_conta number(12) :=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
BEGIN
LOOP
    v_conta := v_conta+1;
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
        END IF;
    EXIT WHEN v_conta>20;
END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros impare: '||total_impares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares: '||total_pares);
END;
    
DECLARE
    v_conta number(12) :=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
BEGIN
    FOR v_conta IN 0..50 LOOP
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
        END IF;
END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros impare: '||total_impares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares: '||total_pares);
END;


//EX3

DECLARE
    v_conta number(12):=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
    v_pares number(12):=0;
    media_pares number(12):=0;
    soma_i number(12):=0;
BEGIN
    WHILE v_conta>5 AND v_conta<20 LOOP
        v_conta := v_conta+1;
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
            v_pares := v_pares+v_conta;
            media_pares := v_pares/total_pares;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
            soma_i:= soma_i+v_conta;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares é: '||total_pares||
    ', Media dos pares é: '||media_pares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros impares é: '||total_impares||
    ', Soma de todos os impares: '||soma_i);
END;
 
DECLARE
    v_conta number(12) :=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
    v_pares number(12):=0;
    media_pares number(12):=0;
    soma_i number(12):=0;
BEGIN
    FOR v_conta IN 15..20 LOOP
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
            v_pares := v_pares+v_conta;
            media_pares := v_pares/total_pares;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
            soma_i:= soma_i+v_conta;
        END IF;
END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares é: '||total_pares||
    ', Media dos pares é: '||media_pares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros impares é: '||total_impares||
    ', Soma de todos os impares: '||soma_i);
END;

DECLARE
    v_conta number(12) :=0;
    total_pares number(12):=0;
    total_impares number(12):=0;
    v_pares number(12):=0;
    media_pares number(12):=0;
    soma_i number(12):=0;
BEGIN
LOOP
    v_conta := v_conta+1;
        IF MOD(v_conta,2)=0 THEN
            DBMS_OUTPUT.PUT_LINE(v_conta||': é PAR');
            total_pares := total_pares+1;
            v_pares := v_pares+v_conta;
            media_pares := v_pares/total_pares;
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_conta||': é IMPAR');
            total_impares := total_impares+1;
            soma_i:= soma_i+v_conta;
        END IF;
    EXIT WHEN v_conta>5 AND v_conta=20;
END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total de numeros pares é: '||total_pares||
    ', Media dos pares é: '||media_pares);
    DBMS_OUTPUT.PUT_LINE('Total de numeros impares é: '||total_impares||
    ', Soma de todos os impares: '||soma_i);
END;
        
