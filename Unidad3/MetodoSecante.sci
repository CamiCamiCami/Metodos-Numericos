function x2 = MetodoSecante(f, x0, x1, iter)
    fx0 = f(x0)
    fx1 = f(x1)
    for i = 1:iter
        if fx1 == fx0
            disp("f evaluada en los dos ultimos puntos da lo mismo. Terminando prematuramente");
            return;
        end
        x2 = x1 - fx1 * ((x1- x0)/(fx1 - fx0));
        fx2 = f(x2);
        x0 = x1
        x1 = x2
        fx0 = fx1
        fx1 = fx2;
    end
endfunction
