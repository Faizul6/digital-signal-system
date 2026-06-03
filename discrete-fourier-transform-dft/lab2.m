% Test correctness first on small signal
x_test = 1:4;
X_mine = my_dft(x_test);
X_matlab = fft(x_test);
disp('=== Correctness Check ===')
disp('My DFT:    '); disp(X_mine.')
disp('MATLAB fft:'); disp(X_matlab.')
disp('Match:'); disp(max(abs(X_mine.' - X_matlab)) < 1e-10)

% Runtime comparison on 10000 points
x_large = rand(1, 10000);

profile on;
tic; my_dft(x_large); t_mine = toc;
tic; fft(x_large);    t_fft  = toc;
profile viewer;

fprintf('\n=== Runtime Comparison (N=10000) ===\n')
fprintf('My DFT:     %.4f seconds\n', t_mine)
fprintf('MATLAB fft: %.6f seconds\n', t_fft)
fprintf('MATLAB fft is %.1fx faster\n', t_mine/t_fft)