%% Part (d) — Amplitude spectrum of the full signal

[x, fs] = audioread('touchtone1.wav');
N = length(x);

% Compute FFT — same as Lab 2
X = fft(x, N);

% Frequency axis
f = (0:N-1) * fs/N;        % f_k = k * fs/N

% Amplitude spectrum (only 0 to fs/2)
X_mag = abs(X) / N;
half = floor(N/2) + 1;

%% Plot 1 — Full range
figure;
subplot(2,1,1);
plot(f(1:half), X_mag(1:half), 'b', 'LineWidth', 1);
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Amplitude Spectrum — Full Range (0 to fs/2)');
grid on;

%% Plot 2 — Zoomed to DTMF range
subplot(2,1,2);
plot(f(1:half), X_mag(1:half), 'b', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Amplitude Spectrum — Zoomed to DTMF Range');
xlim([600 1600]);           % DTMF frequencies: 697-1477 Hz

% Mark expected DTMF frequencies
row_freqs = [697, 770, 852, 941];
col_freqs = [1209, 1336, 1477];
all_freqs = [row_freqs, col_freqs];

hold on;
for i = 1:length(all_freqs)
    xline(all_freqs(i), '--r', sprintf('%dHz', all_freqs(i)), ...
        'LineWidth', 1.2);
end
grid on;