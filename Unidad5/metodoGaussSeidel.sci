[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function x = metodoGaussSeidel(A, x0, b, iteraciones, tolerancia)
    [n, nn] = size(A);
    L = zeros(n, n);
    for i = 1:n
        for j = i:n
            L(j,i) = A(j,i);
        end
    end
    i = 0;
    x = x0;
    e = errorCuadrado(A*x, b);
    I = L - A;
    while i < iteraciones && e >= tolerancia
        x = sustitucionProgresiva(L, I*x+b);
        i = i+1;
        e = errorCuadrado(A*x, b);
    end
endfunction


A = [
10 2  3
4  10 6
7  8  10
]

b = [
    -2
    1
    0
]

x = metodoGaussSeidel(A, [1;1;1], b, 100, 1e-8);
disp(x);
