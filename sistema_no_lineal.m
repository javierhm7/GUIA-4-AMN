% =========================================================================
% Script: Newton-Raphson para Sistemas de Ecuaciones No Lineales
% =========================================================================
clear; clc; close all;

fprintf('--- METODO DE NEWTON-RAPHSON (SISTEMAS NO LINEALES) ---\n\n');

% 1. Inicializar las variables que más se usan
syms x y z w real

disp('Nota: Las ecuaciones deben estar igualadas a CERO.');
disp('Pase todos los terminos a un solo lado de la igualdad.');
disp(' ');

% 2. Ingreso de datos 
vars_input = input('Ingrese el vector de variables (ej: [x, y, z]): ');
F_input = input('Ingrese el vector de funciones [f1; f2; f3]: ');
X0 = input('Ingrese el vector de valores iniciales X0: ');
tol = input('Ingrese la tolerancia de error (ej: 1e-11): ');

% Preparar vectores asegurando orientación correcta
vars = vars_input(:).'; % Vector fila para las variables
F_sym = F_input(:);     % Vector columna para las funciones
X = X0(:);              % Vector columna para los valores numéricos
n = length(vars);

% 3. Cálculo AUTOMÁTICO de la Matriz Jacobiana
fprintf('\nCalculando derivadas parciales para la Matriz Jacobiana...\n');
J_sym = jacobian(F_sym, vars);

% 4. Convertir a funciones evaluables de alto rendimiento
% Al forzar 'Vars', nos aseguramos de que acepte todas las variables siempre
F_fun = matlabFunction(F_sym, 'Vars', vars);
J_fun = matlabFunction(J_sym, 'Vars', vars);

% 5. Encabezado dinámico de la tabla
fprintf('\n======================= TABLA DE ITERACIONES =======================\n');
fprintf('%-5s', 'Iter');
for i = 1:n
    fprintf(' | %-16s', char(vars(i)));
end
fprintf(' | %-15s\n', 'Error ||dX||');
fprintf('%s\n', repmat('-', 1, 8 + 19*n + 18));

% Imprimir Fila 0 (Valores iniciales)
fprintf('%-5d', 0);
for i = 1:n
    fprintf(' | %16.12f', X(i));
end
fprintf(' | %-15s\n', '---');

% 6. Bucle del Método de Newton
max_iter = 50; % Límite de seguridad
for k = 1:max_iter
    % Convertir vector numérico a celdas para pasarlo como argumentos (x, y, z...)
    X_cell = num2cell(X);
    
    % Evaluar Función y Jacobiano en el punto actual
    F_val = F_fun(X_cell{:});
    J_val = J_fun(X_cell{:});
    
    % Resolver el sistema lineal J * dX = -F para encontrar el incremento
    % Usamos mldivide (\) que es más rápido y estable que inv(J)
    dX = - (J_val \ F_val);
    
    % Actualizar las variables
    X = X + dX;
    
    % Calcular la norma del error (máxima diferencia absoluta entre pasos)
    err = max(abs(dX));
    
    % Imprimir fila actual
    fprintf('%-5d', k);
    for i = 1:n
        fprintf(' | %16.12f', X(i));
    end
    fprintf(' | %15.3e\n', err);
    
    % Criterio de parada
    if err <= tol
        fprintf('\n>> Convergencia alcanzada exitosamente.\n');
        break;
    end
end

if k == max_iter
    fprintf('\n>> ADVERTENCIA: Se alcanzó el límite máximo de iteraciones sin converger.\n');
end

% 7. Resultados Finales
fprintf('\n======================= RESULTADO =======================\n');
for i = 1:n
    fprintf('%s = %.12f\n', char(vars(i)), X(i));
end