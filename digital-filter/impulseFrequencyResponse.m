%% Problem 1(b)(ii)
% Parameters
alpha = 1/2;
R = 3;
Ts = 1;          % normalised sampling period
fs = 1/Ts;       % sampling frequency

% Step 1: Create impulse input δ[n]
N = 512;         % length (power of 2 for FFT efficiency)
delta = [1, zeros(1, N-1)];    % δ[n]: 1 at n=0, zeros elsewhere

% Step 2: Apply echo filter → get impulse response h[n]
h = singleEcho(delta, alpha, R);

% Step 3: Compute frequency response as DFT of h[n]
H = fft(h, N);

% Frequency axis from 0 to fs
f = (0:N-1) * fs/N;

%% Plot magnitude and phase
figure;

% Magnitude
subplot(2,1,1);
plot(f, abs(H), 'b-', 'LineWidth', 2);
xlabel('Frequency (Hz)');
ylabel('|H(e^{j\omegaT_s})|');
title(['Magnitude Response: \alpha=', num2str(alpha), ', R=', num2str(R)]);
xline(fs/2, 'r--', 'f_s/2 (Nyquist)');
grid on;

% Phase
subplot(2,1,2);
plot(f, angle(H)*180/pi, 'r-', 'LineWidth', 2);
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Response');
xline(fs/2, 'r--', 'f_s/2 (Nyquist)');
grid on;

%% Now repeat with alpha = 1
figure;
alpha_new = 1;
h2 = singleEcho(delta, alpha_new, R);
H2 = fft(h2, N);

subplot(2,1,1);
plot(f, abs(H2), 'b-', 'LineWidth', 2);
xlabel('Frequency (Hz)');
ylabel('|H|');
title('Magnitude Response: \alpha=1, R=3');
grid on;

subplot(2,1,2);
plot(f, angle(H2)*180/pi, 'r-', 'LineWidth', 2);
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Phase Response: \alpha=1 (note the \pi jumps!)');
grid on;