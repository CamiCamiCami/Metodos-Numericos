[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function [L, U] = factorizacionDoolittle(A)
    [n, nn] = size(A);
    assert_checktrue(n == nn);
    
    U = A(1, :);
    L = (1/U(1,1)) * A(:, 1);
    for i = 2:n
        uj = A(i, :) - L(i, :) * U(1:i-1, :);
        U = [U; uj];
        lj = (1/U(i,i)) * (A(:, i) - (L(:, 1:i-1) * U(1:i-1, i)));
        L = [L, lj];
    end
endfunction


function x = metodoDoolittle(A, b)
    [L, U] = factorizacionDoolittle(A);
    xx = sustitucionProgresiva(L, b);
    x = sustitucionRegresiva(U, xx);
endfunction

A = [1 2  3
     5 6  8
     9 10 11];
     
b = [1
     2
     3];

[L, U] = factorizacionDoolittle(A);
x = metodoDoolittle(A, b);
disp(A);
disp(b);
disp(L);
disp(U);
disp(x);
