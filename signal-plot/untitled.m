% Plot y1, y2, y3: tri convolved with impulse train k_T0(t)
% Convolution with k_T0 = periodic replication with period T0

T0 = 1;           % set T0 = 1 (normalised); change as needed
dt = 0.001;
t  = -4*T0 : dt : 4*T0;

% --- tri helper (width parameter W: nonzero on |t| < W) ---
tri_fn = @(t, W) max(1 - abs(t)/W, 0);

% --- periodic tri: replicate by summing over shifted copies ---
% k_T0 * tri(t/W) = sum_n tri((t - n*T0) / W)
N = 20;   % enough copies to cover the plot window

function y = periodic_tri(t, T0, W, N)
    y = zeros(size(t));
    for n = -N:N
        y = y + max(1 - abs(t - n*T0)/W, 0);
    end
end

y1 = periodic_tri(t, T0, T0,       N);   % tri(t/T0)      * k_T0
y2 = periodic_tri(t, T0, 2*T0,     N);   % tri(t/(2*T0))  * k_T0
y3 = periodic_tri(t, T0, 1.1*T0,   N);   % tri(t/(1.1*T0))* k_T0

% --- plot ---
figure('Position', [100 100 900 700]);

subplot(3,1,1);
plot(t/T0, y1, 'Color', [0.18 0.45 0.78], 'LineWidth', 1.8);
ylabel('y_1(t)');
title('(i)  y_1(t) = \tri(t/T_0) * k_{T_0}(t)');
grid on; xlim([-3.5 3.5]); ylim([-0.15 1.25]);
xline(0,'--','Color',[0.5 0.5 0.5],'Alpha',0.4);
xticks(-3:1:3);
xticklabels({'-3T_0','-2T_0','-T_0','0','T_0','2T_0','3T_0'});

subplot(3,1,2);
plot(t/T0, y2, 'Color', [0.13 0.63 0.48], 'LineWidth', 1.8);
ylabel('y_2(t)');
title('(ii)  y_2(t) = \tri(t/(2T_0)) * k_{T_0}(t)');
grid on; xlim([-3.5 3.5]); ylim([-0.15 1.25]);
xline(0,'--','Color',[0.5 0.5 0.5],'Alpha',0.4);
xticks(-3:1:3);
xticklabels({'-3T_0','-2T_0','-T_0','0','T_0','2T_0','3T_0'});

subplot(3,1,3);
plot(t/T0, y3, 'Color', [0.78 0.35 0.18], 'LineWidth', 1.8);
ylabel('y_3(t)');
title('(iii)  y_3(t) = \tri(t/(1.1 \cdot T_0)) * k_{T_0}(t)');
xlabel('t / T_0');
grid on; xlim([-3.5 3.5]); ylim([-0.15 1.25]);
xline(0,'--','Color',[0.5 0.5 0.5],'Alpha',0.4);
xticks(-3:1:3);
xticklabels({'-3T_0','-2T_0','-T_0','0','T_0','2T_0','3T_0'});

sgtitle('Periodic tri signals: tri(\cdot) * k_{T_0}(t)', 'FontSize', 13);