[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function [x, I, P] = metodoJordan(A, b)
    [n, nn] = size(A);

    assert_checktrue(n == nn);
    I = eye(n, n);
    P = eye(n, n);

    for dgn = 1:n
        maxim = 0;
        fila = 0;

        for fil = dgn:n
            if maxim < abs(A(fil, dgn)) then
                maxim = abs(A(fil, dgn));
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

        // Intercambiar filas si hace falta
        cambio = cambioFila(dgn, fila, n);
        A = cambio * A;
        I = cambio * I;
        P = cambio * P;

        // Normalizar la fila del pivote
        elementales = escala(dgn, 1 / A(dgn, dgn), n);
        A = elementales * A;
        I = elementales * I;

        // Hacer ceros en el resto de la columna
        for fil = 1:n
            if fil == dgn then
                continue;
            end

            elementales = sumaFila(dgn, fil, -A(fil, dgn), n);
            A = elementales * A;
            I = elementales * I;
        end
    end

    x = I * b;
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

[x, I, P] = metodoJordan(A, b);
disp(A);
disp(x);
disp(I);
disp(P);
