function c = MetodoRegulaFalsi(f, a, b, iter)
    fa = f(a)
    fb = f(b)
    for i = 1:iter
        if fb == fa
            disp("f evaluada en los dos ultimos puntos da lo mismo. Terminando prematuramente");
            return;
        end
        c = b - fb * ((b- a)/(fb - fa));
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
