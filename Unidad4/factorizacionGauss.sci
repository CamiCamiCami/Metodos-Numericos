[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");


function [L, U, P] = factorizacionGaussiana(A)
    [n, nn] = size(A);
    L = eye(n, n);
    U = eye(n, n);
    P = eye(n, n);
    assert_checktrue(n == nn);
    cambio = eye(n, n);
    maxim = 0;
    fila = 0;
    for fil = 1:n
        if maxim < abs(A(fil, 1))
            maxim = abs(A(fil, 1));
            fila = fil;
        end
    end
    if fila == 0 then
        disp("La matriz es singular");
        L = zeros(n, n);
        U = zeros(n, n);
        P = zeros(n, n);
        return;
    end
    cambio = cambioFila(1, fila, n);


    elementales = eye(n,n);
    for fil = 2:n
       resta = sumaFila(1, fil, -(A(fil, 1)/A(1,1)), n);
       L(fil, 1) = (A(fil, 1)/A(1,1));
       elementales = resta * elementales;
    end
    U = elementales * A;
    P = eye(n, n);
    if n > 1 then
        [L(2:n, 2:n), U(2:n, 2:n), P(2:n, 2:n)] = factorizacionGaussiana(U(2:n, 2:n));
    end
    A = cambio * A;
    P = P * cambio;
endfunction


function x = metodoFactorizacionLU(A, b)
    [L, U, P] = factorizacionGaussiana(A);
    b = P * b;
    xx = sustitucionProgresiva(L, b);
    x = sustitucionRegresiva(U, xx);
endfunction


A = [1 2  3
     5 6  8
     9 10 11];
     
b = [1
     2
     3];

[L, U, P] = factorizacionGaussiana(A);
x = metodoFactorizacionLU(A, b);
disp(A);
disp(b);
disp(L);
disp(U);
disp(P);
disp(x);

