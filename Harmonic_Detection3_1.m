% Harmonic Detection 3.1 
% 1.
load("Signals\signal511.mat", "xn_test");

size(xn_test);

figure;
plot(xn_test);
xlabel("Sample Index (n)");
ylabel("Amplitude");
title("Noisy Test Sample");
grid on;

% 2.
S1 = xn_test(1:128);
S2 = xn_test(1:256);
S3 = xn_test(1:512);
S4 = xn_test(1:1024);
S5 = xn_test(1:1792);

subsets = {S1, S2, S3, S4, S5};   % use cell array

% 3.
DFTs = cell(1, length(subsets));

for i = 1:length(subsets)
    x = subsets{i};              % extract subset
    N = length(x);
    DFTs{i} = fft(x);

    magX = abs(DFTs{i})/N;       % normalized magnitude
    f = (0:N-1)/N;               % normalized frequency axis

    figure;
    stem(f, magX, "filled");
    xlabel("Normalized Frequency");
    ylabel("|X(k)|");
    title(['Magnitude Spectrum of Subset S' num2str(i)]);
    grid on;
end


N = 1792;   % total samples
K = 128;    % basket size
L = N / K;  % number of baskets (should be 14)

% Split into baskets
l_baskets = cell(1, L);
j = 1;
for i = 1:K:N
    l_baskets{j} = xn_test(i:i+K-1);
    j = j + 1;
end

% DFT of each basket
dft_lbaskets = cell(1, L);
for i = 1:L
    dft_lbaskets{i} = fft(l_baskets{i});
end

% Compute mean basket (element-wise average of DFTs)
mean_basket = zeros(1, K);  % numeric vector

for k = 1:K
    total = 0;
    for l = 1:L
        total = total + dft_lbaskets{l}(k);
    end
    mean_basket(k) = total / L;
end

% Display magnitude spectrum of the mean basket
figure;
stem(0:K-1, abs(mean_basket), 'filled');
xlabel('Frequency index (k)');
ylabel('|X_{mean}(k)|');
title('Mean DFT Spectrum (averaged across 14 baskets)');
grid on;

