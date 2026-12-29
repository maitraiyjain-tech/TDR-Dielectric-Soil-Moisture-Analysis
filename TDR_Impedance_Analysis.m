
clc;
clear;
close all;

% Basic parameters
Z0 = 50;             % Transmission line impedance
ZL = 100;             % Load impedance
Vin = 1;             % Input voltage
delay = 10e-9;       % One-way delay
rise_time = 0.5e-9;

% Calculate reflection coefficient
gamma = (ZL - Z0)/(ZL + Z0);

% Calculate reflected power
reflected_power = gamma^2 * 100;

% Time vector
t = linspace(-2e-9, 60e-9, 2000);

% Generate input waveform
Vin_wave = Vin/2 * (1 + tanh(t/rise_time));

% Generate reflected waveform at input
Vref = Vin*gamma/2 * ...
       (1 + tanh((t - 2*delay)/rise_time));

% Total input-side waveform
Vtotal = Vin_wave + Vref;

% Display results
fprintf('Reflection Coefficient = %.3f\n', gamma);
fprintf('Reflected Power = %.2f %%\n', reflected_power);

% Plot waveforms
figure;

plot(t*1e9, Vin_wave, 'b', 'LineWidth', 1.5);
hold on;

plot(t*1e9, Vref, 'r', 'LineWidth', 1.5);

plot(t*1e9, Vtotal, 'k', 'LineWidth', 1.5);

xlabel('Time (ns)');
ylabel('Voltage (V)');
title('TDR Input and Reflected Waveforms');

legend('Incident Signal', 'Reflected Signal', ...
       'Total Signal');

grid on;
hold off;

% Function to calculate reflection coefficient
function gamma = reflection(Z0, ZL)

    gamma = (ZL - Z0)/(ZL + Z0);

end
