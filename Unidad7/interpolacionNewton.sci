function p = interpolacionNewton(x, y)
    [n,nn] = size(x)
    M = precalculoDiferenciasDivididas(x, y);
    c = diag(M);
    p = poly([c(n)], "x", "coeff")
    for i=n-1:-1:1
        p = c(i) + poly([-x(i), 1], "x", "coeff") * p;
    end
endfunction

function M = precalculoDiferenciasDivididas(x, y)
    [n, nn] = size(x)
    if n == 1
        M(1,1) = y(1);
        return;
    end
    
    M = precalculoDiferenciasDivididas(x(1:n-1), y(1:n-1));
    e = [y($)]
    for i=2:n
        dif = (e($) - M($, i-1))/(x($) - x(n-i+1))
        e = [e dif]
    end
    M = [M, zeros(n-1,1); e];
endfunction


x = [
    0
    1
    1.5
    1.75
]

y = sin(x);

p = interpolacionNewton(x, y)
disp(p);
disp(y);
disp(horner(p, x));
