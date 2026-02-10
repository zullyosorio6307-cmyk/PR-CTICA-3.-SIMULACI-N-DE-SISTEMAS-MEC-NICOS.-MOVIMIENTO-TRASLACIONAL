function dx = suspension(t, x, z_fun)

% ===== PARAMETROS =====
m1 = 290;
m2 = 59;
b1 = 1000;
k1 = 16182;
k2 = 19000;

% ===== ENTRADAS =====
f = 0;              % fuerza del actuador
z = z_fun(t);       % perfil del camino

% ===== ECUACIONES =====
dx = zeros(4,1);

dx(1) = x(3);
dx(2) = x(4);

dx(3) = (1/m1)*(-b1*x(3) + b1*x(4) - k1*x(1) + k1*x(2) + f);

dx(4) = (1/m2)*( b1*x(3) - b1*x(4) + k1*x(1) ...
               - (k1+k2)*x(2) - f + k2*z);
end
