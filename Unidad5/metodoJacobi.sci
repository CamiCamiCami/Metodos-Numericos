[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function x = metodoJacobi(A, x0, b, iteraciones, tolerancia)
    [n, nn] = size(A);
    D = zeros(n, n);
    for i = 1:n
        D(i,i) = A(i,i);
    end
    
    i = 0;
    x = x0
    e = errorCuadrado(A*x, b);
    I = D - A;
    while i < iteraciones && e >= tolerancia
        x = sustitucionInmediata(D, I*x+b);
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

x = metodoJacobi(A, [1;1;1], b, 1000, 1e-8);
disp(x);
