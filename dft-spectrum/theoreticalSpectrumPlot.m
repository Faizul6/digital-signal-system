%% Part (a)(i) — Theoretical |X(jw)| of rectangular signal

T = 2e-3;                          % pulse duration = 2ms
w = linspace(-3*2*pi/T, 3*2*pi/T, 100000);  % omega axis

% Compute |X(jw)| = T * |sinc(wT/2)|
% Handle w=0 with limit
X_mag = zeros(size(w));
for i = 1:length(w)
    if abs(w(i)) < 1e-10
        X_mag(i) = T;              % limit as w->0
    else
        X_mag(i) = T * abs(sin(w(i)*T/2) / (w(i)*T/2));
    end
end

figure;
plot(w/(2*pi), X_mag, 'b', 'LineWidth', 2);
hold on;

% Mark zeros
n_zeros = [-3,-2,-1,1,2,3];
f_zeros = n_zeros / T;
plot(f_zeros, zeros(size(f_zeros)), 'ro', ...
    'MarkerSize', 8, 'MarkerFaceColor', 'r');

% Mark maximum
plot(0, T, 'g^', 'MarkerSize', 10, 'MarkerFaceColor', 'g');

xlabel('Frequency f (Hz)');
ylabel('|X(j\omega)|');
title('Theoretical Amplitude Spectrum of Rectangular Signal');
grid on;
xticks(-1500:500:1500);
legend('|X(j\omega)|', 'Zeros at f=n/T', 'Maximum at f=0');