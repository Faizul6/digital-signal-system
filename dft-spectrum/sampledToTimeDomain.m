%% Part (c) — Plot signal in time domain

[x, fs] = audioread('touchtone1.wav');

% Time axis — same concept as Lab 2
% t = n * Ts = n/fs
N = length(x);
t = (0:N-1) / fs;          % time in seconds

figure;
plot(t, x, 'b', 'LineWidth', 0.8);
xlabel('Time (s)');
ylabel('Amplitude');
title('Dual Tone Signal — Time Domain');
grid on;

% Mark approximate digit boundaries
% Each digit = 75ms tone + 30ms break = 105ms total
fprintf('Expected digit duration: 75ms\n');
fprintf('Expected break duration: 30ms\n');
fprintf('Expected total per digit: 105ms\n');