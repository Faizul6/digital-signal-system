%% Problem 1(b)(iii)
% Apply echo filter to a .wav file

% Step 1: Load audio file
[x, fs] = audioread('your_audio_file.wav');

% If stereo, take one channel
if size(x, 2) > 1
    x = x(:, 1);
end
x = x';    % make row vector

% Step 2: Choose R for Td ≈ 100ms
Td = 0.1;              % 100ms target delay
R = round(Td * fs);    % R = Td * fs
fprintf('Sampling rate: %d Hz\n', fs);
fprintf('R = %d samples (Td = %.1f ms)\n', R, R/fs*1000);

% Step 3: Apply echo with alpha = 0.5
alpha = 0.5;
y = single_echo(x, alpha, R);

% Step 4: Play original and filtered
disp('Playing original...');
soundsc(x, fs);
pause(length(x)/fs + 1);

disp('Playing with echo...');
soundsc(y, fs);

% Step 5: Save output
audiowrite('echo_output.wav', y/max(abs(y)), fs);

%% Experiment: Vary alpha and R
figure;
alphas = [0.3, 0.5, 0.8, 1.0];
R_values = [round(0.05*fs), round(0.1*fs), round(0.2*fs)];

for i = 1:length(alphas)
    y_test = single_echo(x, alphas(i), R);
    subplot(length(alphas), 1, i);
    plot((0:length(y_test)-1)/fs, y_test);
    title(['\alpha=', num2str(alphas(i)), ', R=', num2str(R)]);
    xlabel('Time (s)'); ylabel('Amplitude');
end
sgtitle('Effect of varying \alpha (R fixed at 100ms)');