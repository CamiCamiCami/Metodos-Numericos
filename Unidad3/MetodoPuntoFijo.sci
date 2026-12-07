function x = MetodoPuntoFijo(f, x0, iter)
    x = x0;
    for i = 1:iter
        x = f(x);
    end
endfunction

