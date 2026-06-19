%% Part (b) — Load and play touchtone1.wav

% Read the audio file
[x, fs] = audioread('touchtone1.wav');

% Print basic info
fprintf('Sampling frequency: %d Hz\n', fs);
fprintf('Number of samples: %d\n', length(x));
fprintf('Duration: %.3f seconds\n', length(x)/fs);
fprintf('Number of channels: %d\n', size(x,2));

% Play the signal
soundsc(x, fs);