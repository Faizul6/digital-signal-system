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

% Print info
fprintf('Number of ones (pulse samples): %d\n', sum(x));
fprintf('Number of zeros (padding): %d\n', sum(x==0));
fprintf('Total samples N: %d\n', N);
fprintf('Signal duration: %.1f ms\n', N*Ts*1000);

%% Plot

figure;

% --- Top plot: continuous rectangular signal ---
subplot(2,1,1);

% Build continuous version using fine time axis
t_cont = linspace(-0.5e-3, 4.5e-3, 100000);
x_cont = zeros(size(t_cont));
x_cont(t_cont >= 0 & t_cont <= T_pulse) = 1;

plot(t_cont*1000, x_cont, 'r', 'LineWidth', 2);
xlabel('Time (ms)');
ylabel('Amplitude');
title('Continuous Rectangular Signal x(t)');
ylim([-0.3, 1.5]);
xlim([-0.5, 4.5]);
grid on;

% Mark pulse boundaries
xline(0,      '--k', 't=0',    'LineWidth', 1.2);
xline(T_pulse*1000, '--k', 't=2ms', 'LineWidth', 1.2);

% Shade the pulse area
patch([0 2 2 0], [0 0 1 1], 'r', 'FaceAlpha', 0.15, 'EdgeColor', 'none');


% --- Bottom plot: sampled discrete signal ---
subplot(2,1,2);

stem(t*1000, x, 'b', 'filled', 'LineWidth', 1.5);
hold on;

% Overlay the continuous signal for reference
plot(t_cont*1000, x_cont, 'r--', 'LineWidth', 1.2);

xlabel('Time (ms)');
ylabel('Amplitude');
title('Sampled Signal x[n],  fs=8kHz,  N=32,  Ts=0.125ms');
ylim([-0.3, 1.5]);
xlim([-0.5, 4.5]);
grid on;

% Mark pulse boundary
xline(T_pulse*1000, '--k', 't=2ms', 'LineWidth', 1.2);

% Annotate regions
text(1.0,  1.3, '16 ones  (pulse)',  'HorizontalAlignment', 'center', 'Color', 'b', 'FontWeight', 'bold');
text(3.2,  1.3, '16 zeros (padding)','HorizontalAlignment', 'center', 'Color', [0.5 0.5 0.5]);

legend('Samples x[n]', 'Continuous x(t)', 'Location', 'northeast');