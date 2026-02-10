x0 = [0 0 0 0];   % todas las condiciones iniciales en cero
tspan = [0 10];  % tiempo de simulación
z1 = @(t) 0.05*sin(0.5*pi*t);

[t1, x1] = ode45(@(t,x) suspension(t,x,z1), tspan, x0);

figure
plot(t1, x1(:,1), 'b', t1, x1(:,2), 'r')
grid on
xlabel('Tiempo [s]')
ylabel('Desplazamiento [m]')
legend('x_1 (carrocería)', 'x_2 (rueda)')
title('Respuesta del sistema con z_1(t)')
