%% Part (b)(i) — Generate rectangular signal x[n]

fs = 8000;              % sampling frequency = 8kHz
Ts = 1/fs;              % Ts = 0.125ms
N = 32;                 % power of 2, covers 32*0.125ms = 4ms >= 4ms
T_pulse = 2e-3;         % pulse duration = 2ms

% Time axis
t = (0:N-1) * Ts;

% Generate signal: 1 for t <= 2ms, 0 otherwise
x = zeros(1, N);
x(t <= T_pulse) = 1;

% Plot
figure;
stem(t*1000, x, 'b', 'filled', 'LineWidth', 1.5);
xlabel('Time (ms)');
ylabel('Amplitude');
title('Rectangular Signal x[n], fs=8kHz, N=32');
ylim([-0.2, 1.5]);
grid on;

% Print info
fprintf('Number of ones (pulse samples): %d\n', sum(x));
fprintf('Number of zeros (padding): %d\n', sum(x==0));
fprintf('Total samples N: %d\n', N);
fprintf('Signal duration: %.1f ms\n', N*Ts*1000);