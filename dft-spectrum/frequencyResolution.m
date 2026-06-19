%% Part (b)(iii) — Effect of increasing N on frequency resolution

fs = 8000;
Ts = 1/fs;
T_pulse = 2e-3;
N_pulse = 16;              % always 16 ones in the pulse
x_pulse = ones(1, N_pulse);

N_values = [32, 64, 256];
delta_f = fs ./ N_values;  % frequency resolution for each N

figure;

for i = 1:3
    N = N_values(i);
    
    % Zero pad signal to length N
    x_padded = [x_pulse, zeros(1, N - N_pulse)];
    
    % FFT
    X = fft(x_padded, N);
    
    % Frequency axis
    k = 0:N/2;
    f = k * fs/N;
    X_mag = abs(X(1:N/2+1)) / fs;
    
    subplot(3,1,i);
    stem(f, X_mag, 'b', 'filled', 'LineWidth', 1.2);
    hold on;
    
    % Theoretical sinc
    f_cont = linspace(0, fs/2, 10000);
    X_theory = T_pulse * abs(sinc(f_cont * T_pulse));
    plot(f_cont, X_theory, 'r--', 'LineWidth', 1.5);
    
    % Mark theoretical zeros
    f_zeros = 500:500:4000;
    plot(f_zeros, zeros(size(f_zeros)), 'kx', ...
        'MarkerSize', 10, 'LineWidth', 2);
    
    xlabel('Frequency (Hz)');
    ylabel('|X(f)|');
    title(sprintf('N=%d,  \\Deltaf = %.1f Hz', N, fs/N));
    legend('DFT', 'Theoretical sinc', 'Theoretical zeros');
    xticks(0:500:4000);
    grid on;
end