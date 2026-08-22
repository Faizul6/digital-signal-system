% Lab 4 - Problem 1(a)(ii)
% Single Echo FIR Filter: y[n] = x[n] + alpha*x[n-R]
% Parameters
R = 3;
alpha = 1/2;
Ts = 1;  % sampling period (normalised)
ws = 2*pi/Ts;  % sampling frequency

% Frequency axis from 0 to ws
omega = linspace(0, ws, 1000);

% Amplitude response squared
% |H(e^{jwTs})|^2 = 1 + alpha^2 + 2*alpha*cos(R*omega*Ts)
H_sq = 1 + alpha^2 + 2*alpha*cos(R*omega*Ts);

% Key points
omega_key = [0, ws/6, ws/3, ws/2, 2*ws/3, 5*ws/6, ws];
H_sq_key  = 1 + alpha^2 + 2*alpha*cos(R*omega_key*Ts);

% Plot
figure;
plot(omega/ws, H_sq, 'b-', 'LineWidth', 2);
hold on;

% Mark key points
scatter(omega_key/ws, H_sq_key, 100, 'r', 'filled');

% Label key points
labels = {'0', '\omega_s/6', '\omega_s/3', ...
          '\omega_s/2', '2\omega_s/3', '5\omega_s/6', '\omega_s'};
for i = 1:length(omega_key)
    text(omega_key(i)/ws, H_sq_key(i)+0.05, ...
         sprintf('%.2f', H_sq_key(i)), ...
         'HorizontalAlignment','center', 'FontSize', 10);
end

% Reference lines
yline(9/4, 'r--', 'Max = 9/4', 'LineWidth', 1.2);
yline(1/4, 'g--', 'Min = 1/4', 'LineWidth', 1.2);
yline(5/4, 'k--', 'Mean = 5/4', 'LineWidth', 1.0);

% Axis labels and formatting
xlabel('\omega / \omega_s', 'FontSize', 13);
ylabel('|H(e^{j\omegaT_s})|^2', 'FontSize', 13);
title(['Single Echo FIR Filter: R=', num2str(R), ...
       ', \alpha=', num2str(alpha)], 'FontSize', 14);
xticks(0:1/6:1);
xticklabels({'0','\omega_s/6','\omega_s/3','\omega_s/2',...
             '2\omega_s/3','5\omega_s/6','\omega_s'});
grid on;
ylim([0, 3]);