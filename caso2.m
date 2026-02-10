z2 = @(t) 0.05*sin(20*pi*t);

[t2, x2] = ode45(@(t,x) suspension(t,x,z2), tspan, x0);

figure
plot(t2, x2(:,1), 'b', t2, x2(:,2), 'r')
grid on
xlabel('Tiempo [s]')
ylabel('Desplazamiento [m]')
legend('x_1 (carrocería)', 'x_2 (rueda)')
title('Respuesta del sistema con z_2(t)')
