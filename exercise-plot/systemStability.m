gamma_values = [0.5, 1, 1.2, 1.25, 1.5];

for gamma = gamma_values
    a = [1, -gamma, 1/4];  % denominator coefficients
    poles = roots(a);
    fprintf('gamma = %.2f: poles = %s, max|pole| = %.4f\n', ...
        gamma, mat2str(poles,4), max(abs(poles)));
end

% Plot impulse response for a few gamma values
N = 50;
figure;
for gamma = [0.5, 1.2, 1.3]
    b = 1;
    a = [1, -gamma, 1/4];
    h = filter(b, a, [1, zeros(1,N-1)]);
    subplot(3,1,find(gamma==[0.5,1.2,1.3]));
    stem(0:N-1, h);
    title(['\gamma = ', num2str(gamma)]);
    xlabel('n'); ylabel('h[n]');
end