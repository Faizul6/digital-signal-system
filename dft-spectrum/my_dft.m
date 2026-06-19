function X = my_dft(y)
    N = length(y);
    n = 0:N-1;
    k = 0:N-1;
    W = exp(-1j * 2 * pi / N * k' * n);
    X = W * y(:);
end