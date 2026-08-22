% =========================================================
%  Periodic Convolution — h[n] circle appears fresh each step
%  x[n] = [1, -1, 2, 0]   h[n] = [2, -3, 1, -1]   N=4
% =========================================================

clear; clc; close all;

x = [1, -1, 2, 0];
h = [2, -3, 1, -1];
N = 4;

% circle positions: n=0 at top, clockwise
angles = pi/2 - (0:N-1) * 2*pi/N;
cx = cos(angles);
cy = sin(angles);

% compute full result
y = zeros(1, N);
for m = 0:N-1
    for k = 0:N-1
        y(m+1) = y(m+1) + x(k+1) * h(mod(m-k,N)+1);
    end
end
fprintf('y[n] = [%d, %d, %d, %d]\n', y(1),y(2),y(3),y(4));

% ==========================================================
%  ONE FIGURE — grows by one column each step
% ==========================================================
figure('Name','Periodic Convolution — h rotating', ...
       'Position',[50 50 1400 420], 'Color','w');

for m = 0:N-1

    % don't clear — just add a new subplot column
    % layout: N columns, 2 rows
    %   row 1: h circle at this rotation
    %   row 2: product bar + result so far

    % ── ROW 1: h flipped+rotated at step m ────────────────
    subplot(2, N, m+1);
    hold on; axis equal; axis off;

    h_rot = zeros(1,N);
    for k = 0:N-1
        h_rot(k+1) = h(mod(m-k,N)+1);
    end

    % draw circle
    theta = linspace(0,2*pi,200);
    plot(cos(theta), sin(theta), 'k-', 'LineWidth', 1.2);
    plot(0,0,'k.','MarkerSize',6);

    % spokes + dots + labels
    for k = 0:N-1
        v = h_rot(k+1);
        plot([0 cx(k+1)],[0 cy(k+1)],'-','Color',[0.75 0.75 0.75],'LineWidth',0.5);

        if v > 0
            scatter(cx(k+1),cy(k+1), 80+50*abs(v), 'r','filled', ...
                    'MarkerEdgeColor','k','LineWidth',0.8);
        elseif v < 0
            scatter(cx(k+1),cy(k+1), 80+50*abs(v), 'r', ...
                    'MarkerEdgeColor','r','LineWidth',2.5);
        else
            scatter(cx(k+1),cy(k+1), 70,'k','x','LineWidth',2);
        end

        text(1.5*cx(k+1), 1.5*cy(k+1), ...
             sprintf('n=%d\nh=%d', k, v), ...
             'HorizontalAlignment','center','FontSize',9, ...
             'FontWeight','bold','Color',[0.8 0.1 0.1]);
    end

    % rotation indicator in centre
    if m == 0
        text(0, 0.35, 'no', 'HorizontalAlignment','center', ...
             'FontSize',8,'Color',[0.5 0.5 0.5]);
        text(0, 0.15, 'rotation', 'HorizontalAlignment','center', ...
             'FontSize',8,'Color',[0.5 0.5 0.5]);
    else
        arc = linspace(pi/2, pi/2 - m*2*pi/N, 60);
        plot(0.38*cos(arc), 0.38*sin(arc), 'r-', 'LineWidth', 2);
        ah = annotation('arrow');   % just for look — MATLAB arc arrow
        text(0, 0.2, sprintf('%d×90°',m), 'HorizontalAlignment','center', ...
             'FontSize',9,'FontWeight','bold','Color','r');
    end

    title(sprintf('m = %d\nh[(m-n) mod 4]', m), ...
          'FontSize',11,'FontWeight','bold','Color','r');
    xlim([-2.1 2.1]); ylim([-2.1 2.1]);

    % ── ROW 2: products bar + running result ──────────────
    subplot(2, N, N+m+1);
    hold on;

    products = x .* h_rot;
    s = sum(products);

    % product bars
    for k = 0:N-1
        if products(k+1) >= 0
            bar(k, products(k+1), 0.5, 'FaceColor',[0.2 0.7 0.3],'EdgeColor','k');
        else
            bar(k, products(k+1), 0.5, 'FaceColor',[0.9 0.3 0.3],'EdgeColor','k');
        end
        text(k, products(k+1) + sign(products(k+1)+0.001)*0.5, ...
             sprintf('%d×%d\n=%d', x(k+1), h_rot(k+1), products(k+1)), ...
             'HorizontalAlignment','center','FontSize',7.5,'FontWeight','bold');
    end

    yline(0,'k-','LineWidth',1);
    title(sprintf('products   →   y[%d] = %d', m, s), ...
          'FontSize',10,'FontWeight','bold','Color',[0.1 0.5 0.1]);
    xlabel('n'); ylabel('x[n]·h[...]');
    xlim([-0.6 3.6]);
    ylim([min([products -1])-1.5  max([products 1])+2]);
    xticks(0:N-1);
    xticklabels({'n=0','n=1','n=2','n=3'});
    grid on; box on;

    % sum label at top
    text(1.5, max([products 1])+1.2, sprintf('Σ = y[%d] = %d', m, s), ...
         'HorizontalAlignment','center','FontSize',11, ...
         'FontWeight','bold','Color',[0 0.4 0], 'BackgroundColor',[0.9 1 0.9]);

    sgtitle(sprintf('Periodic Convolution  x ⊛ h   —   step %d of %d done', m+1, N), ...
            'FontSize',13,'FontWeight','bold');

    drawnow;
    pause(2.5);
end

% ==========================================================
%  FINAL FIGURE — all 4 h circles side by side + final result
% ==========================================================
figure('Name','All rotations + Final Result', ...
       'Position',[50 500 1400 350],'Color','w');

for m = 0:N-1
    subplot(1, N+1, m+1);
    hold on; axis equal; axis off;

    h_rot = zeros(1,N);
    for k = 0:N-1
        h_rot(k+1) = h(mod(m-k,N)+1);
    end

    theta = linspace(0,2*pi,200);
    plot(cos(theta),sin(theta),'k-','LineWidth',1);
    plot(0,0,'k.','MarkerSize',5);

    for k = 0:N-1
        v = h_rot(k+1);
        plot([0 cx(k+1)],[0 cy(k+1)],'-','Color',[0.8 0.8 0.8],'LineWidth',0.4);
        if v > 0
            scatter(cx(k+1),cy(k+1),70+40*abs(v),'r','filled','MarkerEdgeColor','k');
        elseif v < 0
            scatter(cx(k+1),cy(k+1),70+40*abs(v),'r','MarkerEdgeColor','r','LineWidth',2);
        else
            scatter(cx(k+1),cy(k+1),60,'k','x','LineWidth',2);
        end
        text(1.5*cx(k+1),1.5*cy(k+1),sprintf('%d',v), ...
             'HorizontalAlignment','center','FontSize',10,'FontWeight','bold','Color','r');
    end

    s = sum(x .* h_rot);
    text(0,-1.9,sprintf('y[%d] = %d',m,s),'HorizontalAlignment','center', ...
         'FontSize',11,'FontWeight','bold','Color',[0.1 0.5 0.1]);
    title(sprintf('m=%d  (rot %d)',m,m),'FontSize',10,'FontWeight','bold');
    xlim([-2 2]); ylim([-2.2 2]);
end

% final stem plot
subplot(1, N+1, N+1);
stem(0:N-1, y, 'k','LineWidth',2.5,'MarkerFaceColor','k','MarkerSize',10);
hold on;
for k = 0:N-1
    text(k, y(k+1)+sign(y(k+1))*0.4, sprintf('y[%d]=%d',k,y(k+1)), ...
         'HorizontalAlignment','center','FontSize',9,'FontWeight','bold');
end
yline(0,'k-'); grid on;
title('Final  y[n]','FontSize',11,'FontWeight','bold');
xlabel('n'); ylabel('y[n]');
xlim([-0.5 3.5]); ylim([min(y)-2 max(y)+2]);
xticks(0:N-1);

sgtitle('All 4 rotations of h  →  Final result y[n] = [5, -7, 8, -8]', ...
        'FontSize',12,'FontWeight','bold');