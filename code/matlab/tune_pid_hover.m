% Nano225 hover-loop PID tuning starter
% Requires Control System Toolbox for pidtune.
clear; clc;

m = 0.225;          % kg, maximum takeoff mass
g = 9.80665;        % m/s^2
thrust_gain = 1.2 * m * g;  % extra thrust available around hover command

% Simplified vertical model: z_ddot = thrust_gain/m * u
s = tf('s');
plant = thrust_gain / m / s^2;

% Tune for a moderate bandwidth suitable for a small 2.5-inch quad.
target_bandwidth = 4.0; % rad/s
controller = pidtune(plant, 'PID', target_bandwidth);

fprintf('Suggested altitude PID gains:\n');
fprintf('Kp = %.4f\n', controller.Kp);
fprintf('Ki = %.4f\n', controller.Ki);
fprintf('Kd = %.4f\n', controller.Kd);

closed_loop = feedback(controller * plant, 1);
step(closed_loop);
grid on;
title('Nano225 altitude hold closed-loop response');
