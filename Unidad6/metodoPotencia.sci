[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function [autVal, autVec] = metodoPotencia(A, iteraciones, tolerancia)
    [n, nn] = size(A);
    z = ones(n, 1);
    w = zeros(n, 1);
    n = 0;
    while errorCuadrado(A*z, w) > tolerancia && n < iteraciones
        n = n+1;
        w = A*z;
        z = w./normaInfinito(w);
        disp(errorCuadrado(A*z, w));
    end
    w = A*z;
    autVec = w;
    autVal = max(w./z);
endfunction


A = [
    1 2 3
    4 5 6
    7 8 9
]

[h, v] = metodoPotencia(A, 100, 1e-8);
disp(A);
disp(h);
disp(v);
