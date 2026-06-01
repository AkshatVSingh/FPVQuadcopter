% Nano225 hover variance analysis from logged altitude CSV
% CSV format: time_s, altitude_m
clear; clc;

file = 'hover_log.csv';
if ~isfile(file)
    error('Place hover_log.csv in this folder with columns: time_s, altitude_m');
end

data = readtable(file);
t = data.time_s;
z = data.altitude_m;
steady_idx = t > max(t) * 0.35;
target_z = median(z(steady_idx));
error = z(steady_idx) - target_z;

peak_error_cm = max(abs(error)) * 100;
rms_error_cm = sqrt(mean(error.^2)) * 100;

fprintf('Peak steady hover error: %.2f cm\n', peak_error_cm);
fprintf('RMS steady hover error: %.2f cm\n', rms_error_cm);

figure;
plot(t, z, 'LineWidth', 1.2);
yline(target_z, '--');
xlabel('Time [s]'); ylabel('Altitude [m]');
title('Nano225 hover altitude log'); grid on;
