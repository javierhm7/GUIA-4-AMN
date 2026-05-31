syms t y
disp('Metodo de Runge Kutta de cuarto orden (RK4)')
f = input('Dy/dt= ');
intervalo = input('Ingrese el intervalo [a,b]:');
y0 = input('Ingrese el valor inicial:');
F = input('Ingrese la solucion de la ecuacion diferencial:');
h = input('Ingrese el valor de h:');
a = intervalo(1);
b = intervalo(2);
T = a:h:b; 
n = round((b-a)/h); 
Y(1) = y0; 
% Encabezado de la tabla
fprintf('\n ti \t\t || k1 \t\t || k2 \t\t || k3 \t\t || k4 \t\t || Yi \t\t\t\t || F(ti) \t\t\t || error \n');
for i = 1:n+1
    exacta = double(subs(F, t, T(i)));
    error = double(abs(exacta - Y(i)));    
    % Se evalúan las constantes en el paso actual
    k1 = double(subs(f,{t,y},{T(i), Y(i)}));
    k2 = double(subs(f,{t,y},{T(i)+h/2, Y(i)+(k1*h)/2}));
    k3 = double(subs(f,{t,y},{T(i)+h/2, Y(i)+(k2*h)/2}));
    k4 = double(subs(f,{t,y},{T(i)+h, Y(i)+k3*h}));
    % Se imprime TODA la fila sincronizada
    fprintf('%.9f || %.9f || %.9f || %.9f || %.9f || %.15f || %.15f || %e\n', T(i), k1, k2, k3, k4, Y(i), exacta, error);   
    % Se calcula la Y del futuro (solo si no es la última iteración)
    if i <= n
        Y(i+1) = double(Y(i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4));
    end
end
fprintf('Valor aproximado y(%.15f) = %.15f \n', b,double(Y(n+1)));
fprintf('Valor exacto F(%.15f) = %.15f \n',b,double(exacta));
fprintf('Error= %e \n', double(error));