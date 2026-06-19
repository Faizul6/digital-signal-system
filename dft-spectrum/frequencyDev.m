%% Part (b)(iv) — Effect of increasing sampling frequency fs

T_pulse = 2e-3;
N = 32;                    % keep N fixed

fs_values = [8000, 16000, 32000];

figure;

for i = 1:3
    fs = fs_values(i);
    Ts = 1/fs;
    
    % Time axis and signal
    t = (0:N-1) * Ts;
    x = zeros(1, N);
    x(t <= T_pulse) = 1;
    
    % FFT
    X = fft(x, N);
    k = 0:N/2;
    f = k * fs/N;
    X_mag = abs(X(1:N/2+1)) / fs;
    
    subplot(3,1,i);
    stem(f, X_mag, 'b', 'filled', 'LineWidth', 1.5);
    hold on;
    
    % Theoretical sinc over full visible range
    f_cont = linspace(0, fs/2, 100000);
    X_theory = T_pulse * abs(sinc(f_cont * T_pulse));
    plot(f_cont, X_theory, 'r--', 'LineWidth', 1.5);
    
    % Mark theoretical zeros in visible range
    f_zeros = 500:500:fs/2;
    plot(f_zeros, zeros(size(f_zeros)), 'kx', ...
        'MarkerSize', 10, 'LineWidth', 2);
    
    xlabel('Frequency (Hz)');
    ylabel('|X(f)|');
    title(sprintf('fs=%dHz, visible range: 0 to %dHz, \\Deltaf=%.0fHz', ...
        fs, fs/2, fs/N));
    legend('DFT', 'Theoretical sinc', 'Zeros');
    grid on;
end