function E = cambioFila(i, j, n)
    E = eye(n, n);
    v1 = E(i, :);
    E(i, :) = E(j, :);
    E(j, :) = v1;
endfunction


function E = escala(i, alfa, n)
    E = eye(n, n);
    E(i, i) = alfa;
endfunction


// i fila origen
// j fila destino
// alfa factor de escala
function E = sumaFila(i, j, alfa, n)
    E = eye(n, n);
    E(j, :) = E(j, :) + E(i, :) * alfa;
endfunction


function e = errorCuadrado(xm, xv)
    e = (xm-xv)'*(xm-xv);
endfunction


// Para matrices triangulares superiores, devuelve las matrices elementales usadas.
function [x, I] = sustitucionRegresivaInversa(U, b)
    [n, nn] = size(U);
    assert_checktrue(n == nn);
    x = b;
    I = eye(n,n);
    for dgn = n:-1:1
        elementales = eye(n,n);
        for fil = 1:dgn-1
            elementales = sumaFila(dgn, fil, -(U(fil,dgn)/U(dgn,dgn)), n) * elementales;
        end
        elementales = escala(dgn, 1/U(dgn,dgn), n) * elementales;
        U = elementales * U;
        x = elementales * x;
        I = elementales * I;
    end
endfunction


// Para matrices triangulares superiores.
function x = sustitucionRegresiva(U, b)
    [xx, _] = sustitucionRegresivaInversa(U, b)
    x = xx;
endfunction


// Para matrices triangulares inferiores.
function x = sustitucionProgresiva(L, b)
    [n, nn] = size(L);
    assert_checktrue(n == nn);
    x = b;
    for dgn = 1:n
        elementales = eye(n,n);
        for fil = dgn+1:n
            elementales = sumaFila(dgn, fil, -(L(fil,dgn)/L(dgn,dgn)), n) * elementales;
        end
        elementales = escala(dgn, 1/L(dgn,dgn), n) * elementales;
        L = elementales * L;
        x = elementales * x;
    end
endfunction


// Para matrices diagonales.
function x = sustitucionInmediata(D, b)
    [n, nn] = size(L);
    assert_checktrue(n == nn);
    x = b;
    for fil = 1:n
        x(fil) = b(fil)/D(fil, fil);
    end
endfunction


function a = normaEuclidia(z)
    a = sqrt(z'*z);
endfunction

function a = normaInfinito(z)
    a = max(abs(z));
endfunction

function a = normaP(z, p)
    z = abs(z).^p;
    a = nthroot(sum(z), p);
endfunction

function a = normaMatricialEspectral(A)
    a = sqrt(max(abs(spec(A'*A))));
endfunction

function a = normaMatricialInfinito(A)
    [n, nn] = size(A);
    A = abs(A)
    a = max(A*ones(n, 1));
endfunction

function a = normaMatricialCuadrada(A)
    a = normaInfinito(A');
endfunction


function graficarFuncion(f, d, h, puntos)
    x = linspace(d, h, puntos);
    y = f(x)
    plot(x, y);
    xgrid();
    xlabel("x");
    ylabel("y");
    title("Grafica de función");
endfunction


function graficarPolinomio(p, d, h, puntos)
    x = linspace(d, h, puntos);
    y = horner(p, x);
    plot(x, y);
    xgrid();
    xlabel("x");
    ylabel("y");
    title("Grafica de función");
endfunction
