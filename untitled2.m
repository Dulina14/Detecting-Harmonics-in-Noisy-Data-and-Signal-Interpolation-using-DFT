% Interpolation parts (a), (b), (c) for the assignment
clear; close all; clc;

load handel.mat   % provides y
N   = 20000;
x   = y(1:N);

% decimated signals
x2  = x(1:2:N);
x3  = x(1:3:N);
x4  = x(1:4:N);

%% helper: build expanded DFT Xz following assignment rules
% Inputs: X (Nx-by-1 DFT of decimated signal), K (interpolation param)
% Output: Xz (length (K+1)*Nx)
function Xz = expand_DFT_middle(X, K)
    Nx = length(X);
    KN = K * Nx;            % number of zeros to insert
    if mod(Nx,2) == 1
        % Nx odd -> use equation (7)
        N1 = (Nx + 1) / 2;              % integer
        Xz = [ X(1:N1); zeros(KN,1); X(N1+1 : Nx) ];
    else
        % Nx even -> use equation (8)
        N2 = Nx / 2;                    % integer
        mid_idx = N2 + 1;               % index of the "middle" bin
        % place half of the mid bin on both sides and KN-1 zeros between
        Xz = [ X(1:N2);
               X(mid_idx)/2;
               zeros(KN - 1, 1);
               X(mid_idx)/2;
               X(mid_idx+1 : Nx) ];
    end
end

%% Part (a): x2 interpolate with K = 1
K = 1;
ft_x2 = fft(x2);
Nx2   = length(ft_x2);

up_ftx2 = expand_DFT_middle(ft_x2, K);
% ensure expected length
N_upftx2 = (K+1)*Nx2;

% if something went wrong in length, throw an error so we see it
if length(up_ftx2) ~= N_upftx2
    error('Length mismatch for up_ftx2: expected %d but got %d', N_upftx2, length(up_ftx2));
end

x2_up = real(ifft(up_ftx2) * (K+1));   % scale by (K+1)

% truncate to (K+1)*(Nx2-1) + 1 as assignment requests
len2 = (Nx2 - 1)*(K+1) + 1;
if len2 <= length(x2_up)
    x2_up = x2_up(1:len2);
end

minlength2 = min(length(x2_up), N);
difference2 = norm(x2_up(1:minlength2) - x(1:minlength2), 2);
fprintf('Part (a) x2: 2-norm difference over %d samples: %g\n', minlength2, difference2);

figure;
plot_len = 50;
plot(0:plot_len-1, x(1:plot_len), '-o', 'LineWidth', 1); hold on;
plot(0:plot_len-1, x2_up(1:plot_len), '-x', 'LineWidth', 1);
hold off;
legend('original x','interpolated x2 (K=1)');
xlabel('sample index n'); ylabel('amplitude');
title(sprintf('Part (a) First %d samples: original x vs interpolated x2 (K=%d)', plot_len, K));
grid on;

%% Part (b): x3 interpolate with K = 2
K = 2;
ft_x3 = fft(x3);
Nx3   = length(ft_x3);

up_ftx3 = expand_DFT_middle(ft_x3, K);
N_upftx3 = (K+1)*Nx3;
if length(up_ftx3) ~= N_upftx3
    error('Length mismatch for up_ftx3: expected %d but got %d', N_upftx3, length(up_ftx3));
end

x3_up = real(ifft(up_ftx3) * (K+1));

len3 = (Nx3 - 1)*(K+1) + 1;
if len3 <= length(x3_up)
    x3_up = x3_up(1:len3);
end

minlength3 = min(length(x3_up), N);
difference3 = norm(x3_up(1:minlength3) - x(1:minlength3), 2);
fprintf('Part (b) x3: 2-norm difference over %d samples: %g\n', minlength3, difference3);

figure;
plot(0:plot_len-1, x(1:plot_len), '-o', 'LineWidth', 1); hold on;
plot(0:plot_len-1, x3_up(1:plot_len), '-x', 'LineWidth', 1);
hold off;
legend('original x','interpolated x3 (K=2)');
xlabel('sample index n'); ylabel('amplitude');
title(sprintf('Part (b) First %d samples: original x vs interpolated x3 (K=%d)', plot_len, K));
grid on;

%% Part (c): x4 interpolate with K = 3
K = 3;
ft_x4 = fft(x4);
Nx4   = length(ft_x4);

up_ftx4 = expand_DFT_middle(ft_x4, K);
N_upftx4 = (K+1)*Nx4;
if length(up_ftx4) ~= N_upftx4
    error('Length mismatch for up_ftx4: expected %d but got %d', N_upftx4, length(up_ftx4));
end

x4_up = real(ifft(up_ftx4) * (K+1));

len4 = (Nx4 - 1)*(K+1) + 1;
if len4 <= length(x4_up)
    x4_up = x4_up(1:len4);
end

minlength4 = min(length(x4_up), N);
difference4 = norm(x4_up(1:minlength4) - x(1:minlength4), 2);
fprintf('Part (c) x4: 2-norm difference over %d samples: %g\n', minlength4, difference4);

figure;
plot(0:plot_len-1, x(1:plot_len), '-o', 'LineWidth', 1); hold on;
plot(0:plot_len-1, x4_up(1:plot_len), '-x', 'LineWidth', 1);
hold off;
legend('original x','interpolated x4 (K=3)');
xlabel('sample index n'); ylabel('amplitude');
title(sprintf('Part (c) First %d samples: original x vs interpolated x4 (K=%d)', plot_len, K));
grid on;
