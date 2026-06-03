function ss2_problem1(n)
% ss2_problem1 - Lab 1: Sampling Theorem
% Input:
%   n - controls the sampling frequency. Ts = T * n.
%       Larger n = lower sampling frequency.
%       Sampling theorem is satisfied for n < 25.
%       Sampling theorem is violated for n >= 25.
%
% Signal: x(t) = 4*sin(2*pi*t) + cos(pi/4 + 16*pi*t)
% Highest frequency: fmax = 8 Hz
% Nyquist condition: fs > 2*fmax = 16 Hz
% Since fs = 1/Ts = 1/(T*n) = 400/n, we need n < 25.

%% --- Parameters ---
T  = 0.0025;              % temporal resolution (also base sampling interval)
Ts = T * n;               % actual sampling interval controlled by n
t  = 0.0025 : T : 1;     % continuous time vector [0.0025, 1]

%% --- Define the signal x(t) ---
x = 4*sin(2*pi*t) + cos(pi/4 + 16*pi*t);

%% --- Sample the signal using downsample ---
% downsample picks every n-th sample from the original fine grid
xk = downsample(x, n);          % sampled values x_k
tk = downsample(t, n);          % corresponding time points k*Ts

%% --- Reconstruct x_tilde(t) using sinc interpolation ---
% Formula: x_tilde(t) = sum_k  xk * si( pi*(t - k*Ts) / Ts )
% MATLAB sinc(u) = sin(pi*u)/(pi*u), so si(pi*u/Ts) = sinc(u/Ts)
% Therefore: xk * si(pi*(t-kTs)/Ts) = xk * sinc((t - kTs)/Ts)

x_reconstructed = zeros(size(t));   % initialise reconstruction

for k = 1 : length(tk)
    % Each sample contributes a sinc pulse centred at tk(k), scaled by xk(k)
    x_reconstructed = x_reconstructed + xk(k) * sinc((t - tk(k)) / Ts);
end

%% --- Determine whether sampling theorem is satisfied ---
fs   = 1 / Ts;          % actual sampling frequency
fmax = 8;               % highest frequency in x(t)

if fs > 2 * fmax
    theorem_status = sprintf('SATISFIED  (fs = %.1f Hz > 2*fmax = %.1f Hz)', fs, 2*fmax);
else
    theorem_status = sprintf('VIOLATED   (fs = %.1f Hz <= 2*fmax = %.1f Hz)', fs, 2*fmax);
end

%% --- Plotting ---
figure('Name', sprintf('Lab 1 — Sampling Theorem  |  n = %d  |  %s', n, theorem_status), ...
       'NumberTitle', 'off');

% ---- Subplot 1: Original signal + sampled values ----
subplot(2, 1, 1);
hold on;

% Plot original continuous signal
plot(t, x, 'b-', 'LineWidth', 1.5, 'DisplayName', 'x(t) original');

% Plot sampled values as red stems
stem(tk, xk, 'r', 'LineWidth', 1.2, 'MarkerSize', 5, 'DisplayName', 'x_k sampled');

hold off;
xlabel('t (s)');
ylabel('Amplitude');
title(sprintf('Original signal and samples  |  n = %d  |  Ts = %.4f s  |  fs = %.1f Hz  |  %s', ...
      n, Ts, fs, theorem_status));
legend('Location', 'best');
grid on;

% ---- Subplot 2: Reconstructed signal ----
subplot(2, 1, 2);
hold on;

% Plot reconstructed signal
plot(t, x_reconstructed, 'r-', 'LineWidth', 1.5, 'DisplayName', '\tilde{x}(t) reconstructed');

% Also plot original for comparison
plot(t, x, 'b--', 'LineWidth', 1.0, 'DisplayName', 'x(t) original');

hold off;
xlabel('t (s)');
ylabel('Amplitude');
title('Reconstructed signal \tilde{x}(t) vs original x(t)');
legend('Location', 'best');
grid on;

% Link y-axes of both subplots for identical vertical scaling
linkaxes(findobj(gcf, 'Type', 'axes'), 'y');

% Print theorem status to console
fprintf('\n=== Sampling Theorem Status ===\n');
fprintf('n = %d\n', n);
fprintf('T = %.4f s,  Ts = %.4f s\n', T, Ts);
fprintf('fs = %.2f Hz,  fmax = %.1f Hz,  2*fmax = %.1f Hz\n', fs, fmax, 2*fmax);
fprintf('Status: %s\n\n', theorem_status);

