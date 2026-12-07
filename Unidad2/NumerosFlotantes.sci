
largoMantissa = 3
base = 10


// Definicion de Tipo

function fl = nuevoFlotante(signo, mantisa, exponente)
    fl = tlist(["Flotante", "signo", "mantisa", "exponente"], signo, mantisa, exponente);
endfunction

// Utils

function y = logb(b, x)
    y = log(x) / log(b);
endfunction

function d = Digitos(x)
    d = floor(logb(base, abs(x))) + 1;
endfunction

function fln = NormalizarFlotante(fl)
    d = Digitos(fl.mantisa);
    m = round(abs(fl.mantisa) * base^(largoMantissa - d));
    e = fl.exponente + d;
    fln = nuevoFlotante(fl.signo, m, e)
endfunction

// Conversión

function fl = Numero2Flotante(num)
    if num == 0 then
        fl = nuevoFlotante(0, 0, 0);
        return;
    end
    fl = nuevoFlotante(sign(num), abs(num), 0);
    fl = NormalizarFlotante(fl);
endfunction


function num = Flotante2Numero(fl)
    num = fl.signo * fl.mantisa * base^(fl.exponente-largoMantissa);
endfunction

// Suma de Flotantes

function s = SumaFlotante(fl1, fl2)
    if(fl1.exponente < fl2.exponente) then
         s = SumaFlotante(fl2, fl1);
         return
    end
    
    s1 = fl1.signo * fl1.mantisa;
    s2 = fl2.signo * fl2.mantisa;
    s2 = s2 * base^(fl2.exponente - fl1.exponente);
    s2 = round(s2);
    suma = s1+s2;
    s = nuevoFlotante(sign(suma), suma, fl1.exponente-largoMantissa);
    s = NormalizarFlotante(s);
endfunction

function s = RestaFlotante(fl1, fl2)
    fl2.signo = fl2.signo * (-1);
    s = SumaFlotante(fl1, fl2);
endfunction

// Multiplicacion de Flotantes

function p = ProductoFlotante(fl1, fl2) 
    p = nuevoFlotante(fl1.signo*fl2.signo, fl1.mantisa*fl2.mantisa, fl1.exponente+fl2.exponente-2*largoMantissa);
    p = NormalizarFlotante(p);
endfunction


// Division de Flotantes

function d = DivisionFlotante(fl1, fl2) 
    d = nuevoFlotante(fl1.signo*fl2.signo, fl1.mantisa/fl2.mantisa, fl1.exponente-fl2.exponente);
    d = NormalizarFlotante(d);
endfunction

// Operaciones de Tipo

function s = %Flotante_a_Flotante(fl1, fl2)
    s = SumaFlotante(fl1, fl2);
endfunction

function p = %Flotante_m_Flotante(fl1, fl2)
    p = ProductoFlotante(fl1, fl2);
endfunction

function p = %Flotante_r_Flotante(fl1, fl2)
    p = DivisionFlotante(fl1, fl2);
endfunction

function p = %Flotante_s_Flotante(fl1, fl2)
    p = RestaFlotante(fl1, fl2);
endfunction

function s = %Flotante_string(fl)
    if fl.signo == -1 then
        signo = '-';
    else
        signo = '+';
    end
    s = signo + "0." + string(fl.mantisa) + " x " + string(base) + "^" + string(fl.exponente);
endfunction

function %Flotante_p(fl)
    disp(string(fl));
endfunction
