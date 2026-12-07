[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("./matricesElementales.sci");


// Para matrices triangulares superiores
function [x, I] = sustitucionRegresiva(U, b)
    [n, nn] = size(U);
    assert_checktrue(n == nn);
    x = b;
    I = eye(n,n);
    for dgn = n:-1:1
        elementales = eye(n,n);
        for fil = 1:dgn-1
            elementales = sumaFila(dgn, fil, -(U(fil,dgn)/U(dgn,dgn)), n) * elementales;
        end
        elementales = escala(dgn, 1/U(dgn,dgn), n) * elementales;
        U = elementales * U;
        x = elementales * x;
        I = elementales * I;
    end
endfunction


// Para matrices triangulares inferiores
function [x, I] = sustitucionProgresiva(L, b)
    [n, nn] = size(L);
    assert_checktrue(n == nn);
    x = b;
    I = eye(n,n);
    for dgn = 1:n
        elementales = eye(n,n);
        for fil = dgn+1:n
            elementales = sumaFila(dgn, fil, -(L(fil,dgn)/L(dgn,dgn)), n) * elementales;
        end
        elementales = escala(dgn, 1/L(dgn,dgn), n) * elementales;
        L = elementales * L;
        x = elementales * x;
        I = elementales * I;
    end
endfunction


// Para matrices diagonales
function x = sustitucionInmediata(D, b)
    [n, nn] = size(L);
    assert_checktrue(n == nn);
    x = b;
    for fil = 1:n
        x(fil) = b(fil)/D(fil, fil);
    end
endfunction
