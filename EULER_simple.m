syms t y
disp('Metodo de Euler')

f = input('Ingrese la ecuación diferencial dy/dt: ');
intervalo=input('Ingrese el intervalo [a,b]:');
y0=input('Ingrese el valor inicial:');
F=input('Ingrese la solucion de la ecuacion diferencial:');
h=input('Ingrese el valor de h:');

a=intervalo(1); % obteniendo el limite inferior del intervalo
b=intervalo(2); % obteniendo el limite superior del intervalo

n=int16((b-a)/h); % Numero de subintervalos entre [a,b]

T=[a:h:b]; % Vector con los valores de t

Y(1)=y0; % La primera posicion del arreglo de aproximaciones es el valor inicial

fprintf('t\t\t\t || f(ti,yi)\t\t || Yi\t\t\t || F(ti)\t\t || error\n');

fprintf('%.15f\t || %.9f\t || %.15f\t || %.15f\t || %e\n', ...
    T(1),0,double(Y(1)),double(Y(1)),0);

for i=1:n

    fi=subs(f,[t,y],[T(i),Y(i)]);

    Y(i+1)=Y(i)+h*fi;

    exacta=subs(F,T(i+1));

    error=abs(exacta-Y(i+1));

    fprintf('%.15f\t || %.9f\t || %.15f\t || %.15f\t || %e\n', ...
        T(i+1),double(fi),double(Y(i+1)),double(exacta),double(error));

end

fprintf('Valor aproximado y(%.15f)= %.15f \n',b,double(Y(n+1)));

fprintf('Valor exacto y(%.15f)= %.15f \n',b,double(exacta));

fprintf('Error= %e \n',double(error));