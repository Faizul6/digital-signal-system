%% Main script — run this

fs = 8000;
my_number = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];

% Generate signal
signal = generate_dtmf(my_number);

% Play
soundsc(signal, fs);

% Time plot
N = length(signal);
t = (0:N-1) / fs;

figure;
plot(t*1000, signal, 'b', 'LineWidth', 0.8);
xlabel('Time (ms)');
ylabel('Amplitude');
title('DTMF Signal — Time Domain');
grid on;