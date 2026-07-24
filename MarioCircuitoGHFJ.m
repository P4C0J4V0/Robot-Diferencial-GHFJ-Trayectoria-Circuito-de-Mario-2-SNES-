%% ------------------------------------------------------------------------
% PRÁCTICA DE ROBÓTICA MÓVIL
% Alumno: Francisco Javier Gonzalez Hernandez
% Número de Control: 22020626
% Docente: Paulina Gutierrez Leon
% Archivo: MarioCircuitoGHFJ.m
% Descripción: Simulación de Cinemática Directa de Robot Diferencial
% Trayectoria: Circuito de Mario 2
%%-------------------------------------------------------------------------

clear all;
clc;
close all;

% CÁLCULO CINEMÁTICO DEL ROBOT  

% Condiciones iniciales
t(1) = 0;
x(1) = 0; 
y(1) = 0; 
theta(1) = pi/2; % Orientacion Nortr

ts = 35; % tiempo total de simulacion
ti = 0.01; % tiempo de integracion

% Parametros físicos
L = 0.20; % distancia entre ruedas [m]
r = 0.05; % radio de las ruedas [m]

% CIRCUITO DE MARIO 2 (SNES)

for k= 1: ts/ti
    
    if t(k) < 3
        % Inicio de circuito
        dot_theta_RD = 10;
        dot_theta_RI = 10;
        
    elseif t(k) < 4
        % Curva a la izquierda
        dot_theta_RD = 13.14;
        dot_theta_RI = 6.86;
        
    elseif t(k) < 5
        % Avance hacia la izquierda
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 6
        % Giro a la derecha
        dot_theta_RD = 6.86;
        dot_theta_RI = 13.14;

    elseif t(k) < 7
        % Avance hacia arriba
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 8
        % Giro a la izuierda
        dot_theta_RD = 13.14;
        dot_theta_RI = 6.86;

    elseif t(k) < 11
        % Linea recta a izquierda
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 12
        % Giro a izquierda apuntando a sur
        dot_theta_RD = 13.14;
        dot_theta_RI = 6.86;
        
    elseif t(k) < 15.5
        % Avance line recta
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 17
        % Giro hacia izquierda suave
        dot_theta_RD = 12;
        dot_theta_RI = 6.86;

    elseif t(k) < 20
        % Avance linea recta
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 21.5
        %Giro Suave a la izquierda vista a sur
        dot_theta_RD = 6.86;
        dot_theta_RI = 12;

    elseif t(k) < 24
        % Avance linea recta
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 25
        % Giro a la derecha
        dot_theta_RD = 6.86;
        dot_theta_RI = 13.14;

    elseif t(k) < 27
        % Avance a la izquierda
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 29
        % Giro a la derecha
        dot_theta_RD = 6.86;
        dot_theta_RI = 13.14;

    elseif t(k) < 32.80
        % Avance a la derecha
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    elseif t(k) < 33.80
        % Giro a izquierda apuntando a norte
        dot_theta_RD = 13.14;
        dot_theta_RI = 6.86;

    elseif t(k) < 35
        % Avance a la linea de meta
        dot_theta_RD = 10;
        dot_theta_RI = 10;

    else 
        % LLEGADA LINEA DE METAAA
        dot_theta_RD = 0; 
        dot_theta_RI = 0;
    end
    
    VRD = dot_theta_RD * r;
    VRI = dot_theta_RI * r;
    u = (VRD + VRI) / 2; % velocidad lineal [m/s]
    w = (VRD - VRI) / L; % velocidad angular [rad/s]
    
    x(k+1) = x(k) + ti*( u*cos(theta(k)) );
    y(k+1) = y(k) + ti*( u*sin(theta(k)) );
    theta(k+1) = theta(k) + ti*(w) ;
    t(k+1) = t(k) + ti;
end

z = zeros(1,length(t)); % Eje Z requerido para plot3

figure(1)
plot3(x,y,z,'LineWidth',5); 
hold on
% Punto de partida
plot3(x(1),y(1),z(1),'o', 'MarkerSize',12, 'LineWidth',3, 'MarkerFaceColor','g');
% Punto final
plot3(x(end),y(end),z(end),'s', 'MarkerSize',12, 'LineWidth',3, 'MarkerFaceColor','r');

xlabel("POSICION EN X [m]")
ylabel("POSICION EN Y [m]")
zlabel("Z [m]")
title("Circuito de Mario 2")
grid on
axis equal
set(gca, 'FontSize', 23);

figure(2)
subplot(3,1,1)
plot(t,x,'LineWidth',5); grid on;
ylabel("posicion x (m)"); xlabel("tiempo (s)");
subplot(3,1,2)
plot(t,y,'LineWidth',5); grid on;
ylabel("posicion y (m)"); xlabel("tiempo (s)");
subplot(3,1,3)
plot(t,theta,'LineWidth',5); grid on;
ylabel("orientacion (rad)"); xlabel("tiempo (s)");

%ANIMACIÓN FLUIDA DEL ROBOT

figure(3)
clf;
hold on
grid on
axis equal

% Configuración del escenario
xlabel("POSICION EN X [m]")
ylabel("POSICION EN Y [m]")
title("Circuito de Mario 2")
set(gca, 'FontSize', 15);

% Límites de la cámara
xlim([min(x)-0.5 max(x)+0.5])
ylim([min(y)-0.5 max(y)+0.5])

% Dibujar la línea de rastro completa en gris tenue como guía
plot(x, y, '--', 'Color', [0.8 0.8 0.8], 'LineWidth', 1.5);

% Escala visual del chasis
L_robot = 0.25; 
W_robot = 0.16; 
robot_shape = [ L_robot/2, W_robot/2; L_robot/2, -W_robot/2; -L_robot/2, -W_robot/2; -L_robot/2, W_robot/2 ]';
wheel_L = [ -0.06, 0.02; 0.06, 0.02; 0.06, -0.02; -0.06, -0.02 ]';
wheel_R = wheel_L;
pos_wheel_L = [0; L/2];
pos_wheel_R = [0; -L/2];

% Variables vacías para actualizar en el bucle
h_trayectoria = plot(nan, nan, 'b', 'LineWidth', 3);
h_chasis = []; h_ruedaL = []; h_ruedaR = []; h_frente = [];

for k = 1:15:length(t) 
    
    set(h_trayectoria, 'XData', x(1:k), 'YData', y(1:k));
    
    delete(h_chasis); delete(h_ruedaL); delete(h_ruedaR); delete(h_frente);
    
    R = [cos(theta(k)) -sin(theta(k)); sin(theta(k)) cos(theta(k))];
    p = [x(k); y(k)];
    
    robot_global = R*robot_shape + p;
    wheel_L_global = R*(wheel_L + pos_wheel_L) + p;
    wheel_R_global = R*(wheel_R + pos_wheel_R) + p;
    frente = R*[L_robot/2 + 0.1; 0] + p;
    
    h_chasis = fill(robot_global(1,:), robot_global(2,:), [0.3 0.6 0.9]);
    h_ruedaL = fill(wheel_L_global(1,:), wheel_L_global(2,:), [0.1 0.1 0.1]);
    h_ruedaR = fill(wheel_R_global(1,:), wheel_R_global(2,:), [0.1 0.1 0.1]);
    h_frente = plot([p(1), frente(1)], [p(2), frente(2)], 'k-', 'LineWidth', 2);
    
    drawnow; 
 
    %GIF
    frame = getframe(gcf);
    im = frame2im(frame);
    [imind,cm] = rgb2ind(im,256);

    nombre_archivo = 'CircuitoMario.gif';

    if k == 1
        imwrite(imind,cm,nombre_archivo,'gif', 'Loopcount',inf,'DelayTime',0.1);
    else
        imwrite(imind,cm,nombre_archivo,'gif','WriteMode','append','DelayTime',0.1);
    end
  
end