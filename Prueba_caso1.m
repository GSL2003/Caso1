% ==========================================================
%  PENDULO DE KAPITZA (Modelo con amortiguamiento)
%  Diagrama de fase con QUIVER + evolución temporal
% ==========================================================

tspan = [0 100];
x0 = [pi+0.1; 0];   % condición inicial cerca del invertido

theta = linspace(-10,10,25);
omega_grid = linspace(-10,10,25);
[TH,OM] = meshgrid(theta,omega_grid);

t0 = 0;   % tiempo fijo para visualizar campo

% ==========================================================
% CASO 1: Vibración moderada 
% ==========================================================

mu = 0.1;
omega = 5;   % frecuencia menor
k = 5;

f_acc = @(t) -omega^2 * sin(omega*k*t);

f = @(t,x) [
    x(2);
    -mu*x(2) - (1+f_acc(t))*sin(x(1))
];

[t1,x1] = ode45(f,tspan,x0);

% ----- Campo vectorial -----
f_acc0 = -omega^2 * sin(omega*k*t0);

dTH = OM;
dOM = -mu*OM - (1+f_acc0).*sin(TH);

figure;
quiver(TH,OM,dTH,dOM,'k')
hold on
plot(x1(:,1),x1(:,2),'r','LineWidth',2)
xlabel('\theta')
ylabel('\thetȧ dot(rad/s)')
title('Caso 1 - Diagrama de Fase')
xlim([-10 10])
ylim([-10 10])
grid on

% ----- Variables en el tiempo -----
figure;
title ('Prueba')
subplot(2,1,1)
plot(t1,x1(:,1),'LineWidth',1.5)
title('Caso 1 - \theta(t)')
xlabel('Tiempo')
ylabel('\theta (rad)')
grid on

subplot(2,1,2)
plot(t1,x1(:,2),'LineWidth',1.5)
title('Caso 1 - \thetȧ(t)')
xlabel('Tiempo')
ylabel('\thetȧ dot(rad/s)')
grid on

% ==========================================================
% NUEVO CASO (cambiando mu y omega)
% ==========================================================

mu2 = 0.3;      % mayor amortiguamiento
omega2 = 15;    % mayor frecuencia
k2 = 15;

f_acc2 = @(t) -omega2^2 * sin(omega2*k2*t);

f2 = @(t,x) [
    x(2);
    -mu2*x(2) - (1+f_acc2(t))*sin(x(1))
];

[t2,x2] = ode45(f2,tspan,x0);

% ==========================================================
% GRÁFICA: Velocidad Angular vs Tiempo
% ==========================================================

figure;
plot(t1, x1(:,2), 'r', 'LineWidth', 1.5)
hold on
plot(t2, x2(:,2), 'b', 'LineWidth', 1.5)

xlabel('Tiempo')
ylabel('\thetȧ')
title('Comparación de Velocidad Angular')
legend('Caso 1','Nuevo Caso')
grid on