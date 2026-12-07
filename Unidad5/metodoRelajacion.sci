[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function x = metodoRelajacion(A, x0, b, w, iteraciones, tolerancia)
    [n, nn] = size(A);
    L = zeros(n,n);
    U = zeros(n,n);
    for i = 1:n
        for j = i+1:n
            L(j,i) = A(j,i);
            U(i,j) = A(i,j);
        end
        D(i,i) = A(i, i);
    end
    i = 0;
    x = x0;
    e = errorCuadrado(A*x, b);
    N = (D + w*L);
    I = ((1-w)*D-w*U);
    while i < iteraciones && e >= tolerancia
        x = sustitucionProgresiva(N, I*x+w*b);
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

w = 1;
x = metodoRelajacion(A, [1;1;1], b, w, 1000, 1e-8);
disp(x);

w = 0.5;
x = metodoRelajacion(A, [1;1;1], b, w, 1000, 1e-8);
disp(x);

w = 1.5;
x = metodoRelajacion(A, [1;1;1], b, w, 1000, 1e-8);
disp(x);
    
