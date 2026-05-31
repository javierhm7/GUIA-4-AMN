format long
syms t y

disp('Metodo de Taylor')

f = input('Ingrese la ecuacion diferencial dy/dt: ');
intervalo = input('Ingrese el intervalo [a,b]: ');
y0 = input('Ingrese el valor inicial: ');
F = input('Ingrese la solucion de la ecuacion diferencial: ');
h = input('Ingrese el valor de h: ');
orden = input('Ingrese el orden del metodo de Taylor: ');

a = intervalo(1);
b = intervalo(2);

T = [a:h:b];
n = length(T)-1;

Y(1) = y0;

% Calculo automatico de derivadas
D(1) = f;

for k = 2:orden
    D(k) = diff(D(k-1),t) + diff(D(k-1),y)*f;
end

disp('Derivadas utilizadas:')
for k = 1:orden
    fprintf('D%d = \n',k)
    disp(simplify(D(k)))
end

fprintf(' ti\t\t\t\t\t || Yi\t\t\t\t || F(ti)\t\t\t\t || error\n');

exacta = subs(F,t,T(1));
error = abs(exacta - Y(1));

fprintf('%.15f\t || %.15f\t || %.15f\t || %e\n', ...
    T(1), double(Y(1)), double(exacta), double(error));

for i = 1:n

    Y(i+1) = Y(i);

    for k = 1:orden

        valorDerivada = subs(D(k),[t y],[T(i) Y(i)]);

        Y(i+1) = Y(i+1) + ((h^k)/factorial(k))*valorDerivada;

    end

    exacta = subs(F,t,T(i+1));

    error = abs(exacta - Y(i+1));

    fprintf('%.15f\t || %.15f\t || %.15f\t || %e\n', ...
        T(i+1), double(Y(i+1)), double(exacta), double(error));

end

fprintf('\n')
fprintf('Valor aproximado y(%.15f)= %.15f \n',b,double(Y(n+1)));
fprintf('Valor exacto F(%.15f)= %.15f \n',b,double(exacta));
fprintf('Error= %e \n',double(error));


xp = 509/500;

P = 0;

m = length(T);

for i = 1:m
    
    L = 1;
    
    for j = 1:m
        
        if j == i
            L = L;
        else
            L = L*((xp - T(j))/(T(i) - T(j)));
        end
        
    end
    
    P = P + Y(i)*L;
    
end

exacto_xp = double(subs(F,t,xp));

errorLag = abs(exacto_xp - P);

fprintf('\n')
fprintf('Aproximacion por Lagrange\n')
fprintf('y(509/500) = %.15f\n',double(P))
fprintf('y_exacta(509/500) = %.15f\n',double(exacto_xp))
fprintf('Error Lagrange = %.15f\n',double(errorLag))