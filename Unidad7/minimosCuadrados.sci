[path, name] = get_absolute_file_path();
cd(path);
exec("../Unidad4/factorizacionGramSchmidt.sci");
cd(path);
exec("../Unidad4/factorizacionDoolittle.sci");
cd(path);
exec("../utils.sci");


function M = matrizDePuntos(f, x)
    p = size(f);
    M = f(1)(x);
    for i = 2:p
        M = [M, f(i)(x)]
    end
endfunction


function a = minimosCuadradosQR(f, x, y)
    M = matrizDePuntos(f, x);
    [Q, R] = factorizacionGramSchmidt(M);
    b = Q' * y;
    a = sustitucionRegresiva(R, Q'*y);
endfunction


function a = minimosCuadrados(f, x, y)
    M = matrizDePuntos(f, x);
    a = metodoDoolittle(M'*M, M'*y);
endfunction


function y = aproximacionMinimosCuadrados(a, f, x)
    p = size(f);
    y = 0;
    for i = 1:p
        y = y + a(i) * f(i)(x);
    end
endfunction


function y = x1(x)
    y = x;
endfunction


function y = x2(x)
    y = x.^2;
endfunction


function y = x3(x)
    y = x.^3;
endfunction


function y = x4(x)
    y = x.^4;
endfunction


f = list(x1, x2, x3, x4);
x = ([1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5, 5.5, 6, 6.5, 7])'
disp(x);
y = sin(x);
a = minimosCuadrados(f, x, y);
graficarFuncion(#(x) -> (aproximacionMinimosCuadrados(a, f, x)), 0, 2*%pi, 1000);


