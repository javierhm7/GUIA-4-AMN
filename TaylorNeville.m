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


xp = 1.147;

m = length(T);

Q = zeros(m,m);

Q(:,1)=Y(:);

for j = 2:m
    
    for i = 1:m-j+1
        
        Q(i,j)=((xp-T(i+j-1))*Q(i,j-1)-(xp-T(i))*Q(i+1,j-1))/(T(i)-T(i+j-1));
        
    end
    
end

Neville = Q(1,m);

exacto_xp = double(subs(F,t,xp));

errorNeville = abs(exacto_xp - Neville);

fprintf('\n')
fprintf('Aproximacion por Neville\n')
fprintf('y(1.147) = %.15f\n',double(Neville))
fprintf('y_exacta(1.147) = %.15f\n',double(exacto_xp))
fprintf('Error Neville = %.15f\n',double(errorNeville))
