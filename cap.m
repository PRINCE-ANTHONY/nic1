%% Amplitude Modulation - Three Cases
clc; clear; close all;

% ─────────────────────────────────────────
% 1. Initialization
% ─────────────────────────────────────────

% Carrier signal parameters
Ac = 1.0;       % Carrier amplitude
fc = 100;       % Carrier frequency (Hz)
phi_c = 0;      % Carrier phase

% Message (modulating) signal parameters
Am = 1.0;       % Message amplitude
fm = 10;        % Message frequency (Hz)  — fm << fc
phi_m = 0;      % Message phase

% Simulation parameters
total_time = 0.2;               % Total duration (seconds)
fs = 10 * fc;                   % Sampling frequency >> 2×fc
t = 0 : 1/fs : total_time;     % Time vector

% ─────────────────────────────────────────
% 2. Generate message signal m(t)
% ─────────────────────────────────────────
m_t = Am * cos(2 * pi * fm * t + phi_m);

% ─────────────────────────────────────────
% 3. Generate carrier signal c(t)
% ─────────────────────────────────────────
c_t = Ac * cos(2 * pi * fc * t + phi_c);

% ─────────────────────────────────────────
% 4. Generate AM signals for three cases
% ─────────────────────────────────────────

% Case A: Under modulation (mu < 1)
mu_A = 0.5;
s1_t = Ac * (1 + mu_A * cos(2*pi*fm*t)) .* cos(2*pi*fc*t);

% Case B: Exact / critical modulation (mu = 1)
mu_B = 1.0;
s2_t = Ac * (1 + mu_B * cos(2*pi*fm*t)) .* cos(2*pi*fc*t);

% Case C: Over modulation (mu > 1)
mu_C = 2.5;
s3_t = Ac * (1 + mu_C * cos(2*pi*fm*t)) .* cos(2*pi*fc*t);

% ─────────────────────────────────────────
% 5. Plotting
% ─────────────────────────────────────────
figure('Name', 'Amplitude Modulation', 'NumberTitle', 'off', ...
       'Position', [100, 100, 1000, 800]);

% Message signal
subplot(5, 1, 1);
plot(t, m_t, 'b', 'LineWidth', 1.2);
title('Message Signal  m(t)');
ylabel('Amplitude');
grid on;

% Carrier signal
subplot(5, 1, 2);
plot(t, c_t, 'Color', [1 0.5 0], 'LineWidth', 1.2);
title('Carrier Signal  c(t)');
ylabel('Amplitude');
grid on;

% Case A: Under modulation
subplot(5, 1, 3);
plot(t, s1_t, 'g', 'LineWidth', 1.2);
title(sprintf('Case A — Under Modulation  (\\mu = %.1f < 1)', mu_A));
ylabel('Amplitude');
grid on;

% Case B: Exact modulation
subplot(5, 1, 4);
plot(t, s2_t, 'm', 'LineWidth', 1.2);
title(sprintf('Case B — Exact / Critical Modulation  (\\mu = %.1f)', mu_B));
ylabel('Amplitude');
grid on;

% Case C: Over modulation
subplot(5, 1, 5);
plot(t, s3_t, 'r', 'LineWidth', 1.2);
title(sprintf('Case C — Over Modulation  (\\mu = %.1f > 1)', mu_C));
ylabel('Amplitude');
xlabel('Time (s)');
grid on;

sgtitle('Amplitude Modulation — Three Cases', 'FontSize', 14, 'FontWeight', 'bold');