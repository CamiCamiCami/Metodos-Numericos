[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function [Q, R] = factorizacionGramSchmidt(A)
    [m, n] = size(A);
    R(1,1) = norm(A(:, 1));
    Q(:,1) = A(:, 1) / R(1, 1);
    
    for col = 2:n
        Q(:, col) = A(:, col);
        for i = 1:col-1
            R(i, col) = A(:, col)'*Q(:, i);
            Q(:, col) =  Q(:, col) - R(i, col)*Q(:, i);
        end
        R(col, col) = norm(Q(:, col));
        Q(:, col) =  Q(:, col)/ R(col, col);
    end
endfunction

// Para matrices con columnas linealmente independientes
function x = metodoQR(A, b)  
    [Q, R] = factorizacionGramSchmidt(A);
    x = sustitucionRegresiva(R, (Q')*b);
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

[Q, R] = factorizacionGramSchmidt(A);
x = metodoQR(A, b);
disp(A);
disp(x);
disp(Q);
disp(R);
