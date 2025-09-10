N  = 32;
fs = 1;
n  = 0:N-1;

x_n = cos(2*pi*5*n/32);
X_k = fft(x_n);

magnitude_X = abs(X_k);

figure;
stem(0:N-1,magnitude_X, "filled");
xlabel("k");
ylabel("|X[k]|");
title("Magnitude spectrum of x[n] = cos(2π.5n/32)");
grid on;