[ruta, nombre] = get_absolute_file_path();
cd(ruta);
exec("./interpolacionNewton.sci");

function p = polinomioChebyshev(n)
    T(1) = poly([0, 1], "x", "coeff"); 
    T(2) = poly([-1, 0, 2], "x", "coeff"); 
    for i = 3:n
        T(i) = 2 * poly([0, 1], "x", "coeff") * T(i-1) - T(i-2); 
    end
    p = T(n);
endfunction

function p = interpolacionMinMax(f, n)
    r = roots(polinomioChebyshev(n));
    p = interpolacionNewton(r, f(r));
endfunction


