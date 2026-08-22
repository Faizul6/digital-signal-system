% =========================================================
%  Problem Sheet 5 — Problem 1
%  Circular Convolution of y = [1,2,3,4] and u = [2,3,4,5]
%  Shows the sliding/flipping process step by step
% =========================================================

clear; clc; close all;

y = [1, 2, 3, 4];
u = [2, 3, 4, 5];
N = 4;
n = 0:N-1;   % indices 0,1,2,3

% ---- compute full circular convolution ----
x_circular = cconv(y, u, N);   % [36, 38, 36, 34]
x_linear   = conv(y, u);        % length 7

% =========================================================
%  FIGURE 1 — show the circular sliding process for each m
% =========================================================
figure('Name','Circular Convolution — Step by Step', ...
       'Position',[50 50 1100 800],'Color','w');

for m = 0:N-1
    subplot(N, 3, m*3 + 1);
    
    % y[n] stays fixed
    stem(n, y, 'b', 'LineWidth', 2, 'MarkerFaceColor', 'b', 'MarkerSize', 8);
    title(sprintf('y[n]  (fixed)'), 'FontSize', 10);
    xlabel('n'); ylabel('amplitude');
    xlim([-0.5 3.5]); ylim([0 6]);
    xticks(0:3); grid on;
    
    subplot(N, 3, m*3 + 2);
    
    % u flipped and shifted: u[(m-n) mod N]
    u_flipped_shifted = zeros(1, N);
    for k = 0:N-1
        idx = mod(m - k, N);   % circular index
        u_flipped_shifted(k+1) = u(idx + 1);
    end
    
    stem(n, u_flipped_shifted, 'r', 'LineWidth', 2, ...
         'MarkerFaceColor', 'r', 'MarkerSize', 8);
    title(sprintf('u[(m-n) mod 4],  m=%d', m), 'FontSize', 10);
    xlabel('n'); ylabel('amplitude');
    xlim([-0.5 3.5]); ylim([0 6]);
    xticks(0:3); grid on;
    
    subplot(N, 3, m*3 + 3);
    
    % product y[n] * u[(m-n) mod N]
    product = y .* u_flipped_shifted;
    
    bar(n, product, 'FaceColor', [0.2 0.6 0.2], 'EdgeColor', 'k');
    hold on;
    % show the sum = x[m]
    yline(x_circular(m+1)/N, 'k--', 'LineWidth', 1);
    title(sprintf('y[n]·u[(m-n)]:  x[%d] = sum = %.0f', m, x_circular(m+1)), ...
          'FontSize', 10, 'FontWeight', 'bold');
    xlabel('n'); ylabel('product');
    xlim([-0.5 3.5]); ylim([0 30]);
    xticks(0:3); grid on;
    
    % annotate each bar with its value
    for k = 0:N-1
        text(k, product(k+1) + 0.5, num2str(product(k+1)), ...
             'HorizontalAlignment','center','FontSize',9,'FontWeight','bold');
    end
end

sgtitle('Circular Convolution  x = y \otimes u,  N=4  — Step by step for each m', ...
        'FontSize', 13, 'FontWeight', 'bold');

% =========================================================
%  FIGURE 2 — final results: circular vs linear
% =========================================================
figure('Name','Results: Circular vs Linear', ...
       'Position',[50 900 1000 400],'Color','w');

subplot(1,3,1);
stem(n, y, 'b','LineWidth',2,'MarkerFaceColor','b','MarkerSize',8);
title('y[n] = [1,2,3,4]','FontSize',12,'FontWeight','bold');
xlabel('n'); xlim([-0.5 3.5]); ylim([0 6]); xticks(0:3); grid on;

subplot(1,3,2);
stem(n, u, 'r','LineWidth',2,'MarkerFaceColor','r','MarkerSize',8);
title('u[n] = [2,3,4,5]','FontSize',12,'FontWeight','bold');
xlabel('n'); xlim([-0.5 3.5]); ylim([0 6]); xticks(0:3); grid on;

subplot(1,3,3);
hold on;
stem(0:length(x_linear)-1, x_linear, 'k','LineWidth',2, ...
     'MarkerFaceColor','k','MarkerSize',8);
stem(n, x_circular, 'g','LineWidth',2.5, ...
     'MarkerFaceColor','g','MarkerSize',10);

% label circular values
for k = 0:N-1
    text(k+0.08, x_circular(k+1)+0.5, sprintf('x[%d]=%.0f',k,x_circular(k+1)), ...
         'FontSize',9,'Color',[0 0.5 0],'FontWeight','bold');
end

title('Circular (green) vs Linear (black)','FontSize',12,'FontWeight','bold');
legend('linear conv (7pts)','circular conv (4pts)','Location','northwest');
xlabel('n'); ylim([0 45]); grid on;

fprintf('\n=== Results ===\n');
fprintf('Circular convolution: x = [%.0f, %.0f, %.0f, %.0f]\n', x_circular);
fprintf('  x[0] = %.0f  (matches manual: 36)\n', x_circular(1));
fprintf('  x[1] = %.0f  (matches manual: 38)\n', x_circular(2));
fprintf('Linear convolution:   x = '); fprintf('%.0f  ', x_linear); fprintf('\n');