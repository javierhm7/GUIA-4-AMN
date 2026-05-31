syms t y

disp('Metodo de Runge Kutta-Fehlberg')

f = input('Dy/dt= ');

intervalo = input('Ingrese el intervalo [a,b]:');

y0 = input('Ingrese el valor inicial:');

h = input('Ingrese el valor de h:');

F = input('Ingrese la solucion de la ecuacion diferencial:');

orden = input('Ingrese el orden de la solucion (4-5):');

a = intervalo(1);
b = intervalo(2);

n = int16((b-a)/h);

T = a:h:b;

Y = zeros(1,n+1);

Y(1) = y0;

fprintf('n=%2.0f\n',1)
fprintf('t=%.15f\n',T(1))
fprintf('Y(t)=%.15f\n',Y(1))

exacta = double(subs(F,t,T(1)));

fprintf('F(t)=%.15f\n',exacta)
fprintf('Error=%e\n',double(abs(exacta-Y(1))))

for i=1:n

    fprintf('i=%2.0f\n',i+1)
    fprintf('t=%.15f\n',T(i+1))

    k1=double(subs(f,{t,y},{T(i),Y(i)}))
    k2=double(subs(f,{t,y},{T(i)+h/4,Y(i)+(k1*h)/4}))
    k3=double(subs(f,{t,y},{T(i)+3*h/8,Y(i)+3*h/32*k1+(9*k2*h)/32}))
    k4=double(subs(f,{t,y},{T(i)+12*h/13,Y(i)+1932*h/2197*k1-7200*h/2197*k2+7296*h/2197*k3}))
    k5=double(subs(f,{t,y},{T(i)+h,Y(i)+439*h/216*k1-8*h*k2+3680*h/513*k3-845*h/4104*k4}))

    if(orden == 5)

        k6=double(subs(f,{t,y},{T(i)+h/2,Y(i)-8*h/27*k1+2*h*k2-3544*h/2565*k3+1859*h/4104*k4-11/40*h*k5}));

        Y(i+1)=double(Y(i)+h*(16*k1/135+6656/12825*k3+28561/56430*k4-9/50*k5+2/55*k6));

    else

        Y(i+1)=double(Y(i)+h*(25*k1/216+1408/2565*k3+2197/4104*k4-1/5*k5));

    end

    fprintf('Y(t)=%.15f\n',Y(i+1))

    exacta=double(subs(F,t,T(i+1)));

    fprintf('F(t)=%.15f\n',exacta)
    fprintf('Error=%e\n',double(abs(exacta-Y(i+1))))

end