[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../Unidad3/factorizacionDoolittle.sci");
cd(ruta);
exec("../utils.sci");

function x = metodoIterativoGeneral(A, x0, b, N, iteraciones, tolerancia)
    i = 0;
    x = x0
    e = errorCuadrado(A*x, b);
    I = N - A;
    while i < iteraciones && e >= tolerancia
        x = metodoDoolittle(N, I*x+b);
        i = i+1;
        e = errorCuadrado(A*x, b);
    end
endfunction
