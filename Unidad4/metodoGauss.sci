[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function [U, bb, I, P] = eliminacionGaussiana(A, b)
    [n, nn] = size(A);
    assert_checktrue(n == nn);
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
        x = 0;
        I = zeros(n, n);
        P = eye(n, n);
        return;
    end
    cambio = cambioFila(1, fila, n);
    

    elementales = escala(1, (1/A(1,1)), n);
    for fil = 2:n
       resta = sumaFila(1, fil, -A(fil, 1), n);
       elementales = resta * elementales;
    end
    U = elementales * A;
    bb = elementales * b;
    I = eye(n, n);
    P = eye(n, n);
    if n > 1 then
        [U(2:n, 2:n), bb(2:n, :), I(2:n, 2:n), P(2:n, 2:n)] = eliminacionGaussiana(U(2:n, 2:n), bb(2:n, :));
    end
    I = I * elementales * cambio;
    P = P * cambio;
    A = cambio * A;

endfunction


function [x, P] = metodoGauss(A, b)
    [U, bb, _, P] = eliminacionGaussiana(A, b);
    x = sustitucionRegresiva(U, bb);
endfunction

function I = inversaGauss(A)
    [n, nn] = size(A);
    [U, bb, I1, P] = eliminacionGaussiana(A, zeros(n, 1));
    [_, I2] = sustitucionRegresivaInversa(U, bb);
    I = I2 * I1;
endfunction


A = [
    1  2  3  4
    5  6  7  3
    9  10 6  2
    13 9  5  1
]

b = [
    -1
    -2
    -3
    -4
]

[x, P] = metodoGauss(A, b);
I = inversaGauss(A);
disp(A);
disp(x);
disp(I);
disp(P);

