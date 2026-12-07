function c = MetodoBiseccion(f, a, b, err, N)
    fa = f(a);
    fb = f(b);
    e = err;
    n = 0;
    while e >= err && n < N
        c = (a + b) / 2;
        n = n + 1; 
        e = b - c;
        fc = f(c);
        if fc*fa > 0
            a = c;
        else if fc*fb > 0
            b = c;
        else
            return;
        end 
        end
    end
endfunction
