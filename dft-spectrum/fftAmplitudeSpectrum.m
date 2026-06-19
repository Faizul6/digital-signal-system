%% Part (b)(ii) — Amplitude spectrum using myDFT and fft
%% Plotted over (-fs/2, fs/2)

fs = 8000;
Ts = 1/fs;
N = 32;
T_pulse = 2e-3;
t = (0:N-1) * Ts;
x = zeros(1,N);
x(t <= T_pulse) = 1;

% --- Using myDFT ---
X_myDFT = my_dft(x);

% --- Using MATLAB fft ---
X_fft = fft(x, N);

% fftshift moves the zero frequency to center
% Before fftshift: [0, 1, 2, ..., N/2, -N/2+1, ..., -1]
% After fftshift:  [-N/2, ..., -1, 0, 1, ..., N/2]
X_myDFT_shifted = fftshift(X_myDFT);
X_fft_shifted   = fftshift(X_fft);

% Frequency axis centered at 0
k = -N/2 : N/2-1;
f = k * fs/N;              % goes from -fs/2 to fs/2

% Magnitudes
X_mag_myDFT = abs(X_myDFT_shifted) / fs;
X_mag_fft   = abs(X_fft_shifted)   / fs;

% Theoretical sinc over (-fs/2, fs/2)
f_cont   = linspace(-fs/2, fs/2, 10000);
X_theory = T_pulse * abs(sinc(f_cont * T_pulse));

%% Plot
figure;

subplot(2,1,1);
stem(f, X_mag_myDFT, 'b', 'filled', 'LineWidth', 1.5);
hold on;
plot(f_cont, X_theory, 'r--', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Amplitude Spectrum using myDFT  —  (-fs/2 to fs/2)');
legend('myDFT', 'Theoretical sinc');
xticks(-4000:500:4000);
xline(0, '--k', 'LineWidth', 0.8);   % mark zero frequency
grid on;

subplot(2,1,2);
stem(f, X_mag_fft, 'g', 'filled', 'LineWidth', 1.5);
hold on;
plot(f_cont, X_theory, 'r--', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Amplitude Spectrum using fft  —  (-fs/2 to fs/2)');
legend('fft', 'Theoretical sinc');
xticks(-4000:500:4000);
xline(0, '--k', 'LineWidth', 0.8);
grid on;