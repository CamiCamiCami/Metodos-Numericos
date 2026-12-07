epsilonDerivada = 1e-8;
function y = DerivadaNumerica(f, x, fx)
    y = (f(x + epsilonDerivada) - fx)/epsilonDerivada;
endfunction


function x = MetodoNewton(f, x0, iter)
    x = x0;
    for i=1:iter
        fx = f(x);
        ffx = DerivadaNumerica(f, x, fx);
        if ffx == 0
            disp("df/dx(" + string(x) + ") = 0. Terminando prematuramente.");
            return;
        end
        x = x - fx/ffx;
    end
endfunction
