function V = matrizVandermonde(x)
    [n, nn] = size(x);
    V = ones(n, 1);
    for i = 1:n-1
        V = [V x.^i];
    end
endfunction


function p = interpolacionVandermonde(x, y)
    V = matrizVandermonde(x);
    a = V\y;
    p = poly(a, "x", "coeff");
endfunction

