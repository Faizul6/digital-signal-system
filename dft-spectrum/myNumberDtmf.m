%% Part (f) — Generate and analyse your own phone number

% Use your phone number — example: 0123456789
my_number = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
fs = 8000;

% Generate the signal
signal = generate_dtmf(my_number);

% Play it
soundsc(signal, fs);
fprintf('Playing your phone number...\n');

% Time axis
N = length(signal);
t = (0:N-1) / fs;

%% Time domain plot
figure;
subplot(2,1,1);
plot(t*1000, signal, 'b', 'LineWidth', 0.8);
xlabel('Time (ms)');
ylabel('Amplitude');
title('Your Phone Number — Time Domain');
grid on;

% Mark digit boundaries
samples_per_digit = round(fs * (0.075 + 0.030));
for i = 1:length(my_number)
    boundary = i * samples_per_digit / fs * 1000;
    xline(boundary, '--r', 'LineWidth', 0.8);
end

%% Frequency domain plot
subplot(2,1,2);
X = fft(signal, N);
f = (0:N-1) * fs/N;
X_mag = abs(X) / N;
half = floor(N/2) + 1;

plot(f(1:half), X_mag(1:half), 'b', 'LineWidth', 1.5);
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
title('Your Phone Number — Frequency Domain (DTMF range)');
xlim([600 1600]);
grid on;
hold on;

% Mark all 7 DTMF frequencies
all_dtmf = [697, 770, 852, 941, 1209, 1336, 1477];
for i = 1:length(all_dtmf)
    xline(all_dtmf(i), '--r', sprintf('%dHz', all_dtmf(i)), ...
        'LineWidth', 1.2);
end