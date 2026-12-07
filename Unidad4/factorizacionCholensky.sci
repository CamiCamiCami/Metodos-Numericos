[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("../utils.sci");

function U = factorizacionCholensky(A)
    [n, nn] = size(A);
    assert_checktrue(n == nn);
    U = zeros(n,n);
    
    U(1,1) = sqrt(A(1,1));
    U(1, 2:n) = (1/U(1,1))*A(1, 2:n);
    for i = 2:n
        U(i,i) = sqrt(A(i,i) - (U(1:i-1,i)')*U(1:i-1, i));
        uv = A(i, i+1:n) - (U(1:i-1, i)')*U(1:i-1, i+1:n);
        U(i, i+1:n) = uv/U(i,i);
    end
endfunction


// Para matrices simetricas y positivas definidas (todos autovalores positivos)
function x = metodoCholensky(A, b)
    U = factorizacionCholensky(A);
    xx = sustitucionProgresiva(U', b);
    x = sustitucionRegresiva(U, xx);
endfunction


A = [
    2 1 1 3
    1 2 1 0
    1 1 2 1
    3 0 1 6
]

b = [
    -1
    -1
    -1
    -1
]

U = factorizacionCholensky(A);
x = metodoCholensky(A, b);
disp(U);
disp(x);


