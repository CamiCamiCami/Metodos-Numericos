function L = auxiliarLagrange(x, k)
    r = [x(1:k-1); x(k+1:$)]
    L = poly(r, "x")
endfunction


function p = interpolacionLagrange(x, y)
    [n, nn] = size(y);
    p = poly([0], "x", "coeff");
    for i=1:n
        L = auxiliarLagrange(x, i);
        p = p + L*y(i)/horner(L, x(i)); 
    end
endfunction



x = [
    0
    1
    1.5
    1.75
]

y = sin(x);

p = interpolacionLagrange(x, y)
disp(p);
disp(y);
disp(horner(p, x));
