% load handel.mat
% 
% N   = 20000;
% x   = y(1:N);
% x2  = x(1: 2: N);
% x3  = x(1: 3: N);
% x4  = x(1: 4: N);
% 
% ft_x2 = fft(x2); %Even
% Nx2   = length(ft_x2);
% K = 1;
% 
% up_ftx2 = [ft_x2(1:Nx2/2);
%            ft_x2(Nx2/2 + 1)/2;
%            zeros(K*Nx2 - 1, 1);
%            ft_x2(Nx2/2 + 1)/2;
%            ft_x2(Nx2/2 + 2 : Nx2)];
% 
% N_upftx2 = (K+1)*Nx2; % length of upsampled DFT
% x2_up    = ifft(up_ftx2) * (K+1);
% 
% len = (Nx2 - 1)*(K+1) + 1;
% if (len <= length(x2_up))
%     x2_up = x2_up(1:len);
% end
% 
% 
% minlength = min(length(x2_up), N);
% 
% difference = norm(x2_up(1:minlength) - x(1:minlength),2);
% fprintf('2-norm difference between interpolated x2 and original x (over %d samples): %g\n', minlength, difference);
% 
% figure;
% plot_len = 50;
% stem(0:plot_len-1, x(1:plot_len), '-o'); hold on;
% stem(0:plot_len-1, x2_up(1:plot_len), '-x'); hold off;
% legend('original x','interpolated x2 (K=1)');
% xlabel('sample index n');
% ylabel('amplitude');
% title(sprintf('First %d samples: original x vs interpolated x2 (K=%d)', plot_len, K));
% grid on;
% 
% % --- Part (b): Interpolate x3 ---
% K = 2;
% ft_x3 = fft(x3);
% Nx3   = length(ft_x3);
% 
% % Zero insertion (Nx3 is even, so use Eqn (8))
% up_ftx3 = [ft_x3(1:(Nx3+1)/2);
%                zeros(K*Nx3, 1);
%                ft_x3((Nx3+1)/2 + 1 : Nx3)];
% 
% 
% % Inverse DFT and scale
% x3_up = ifft(up_ftx3) * (K+1);
% 
% % Truncate
% len3 = (Nx3 - 1)*(K+1) + 1;
% if (len3 <= length(x3_up))
%     x3_up = x3_up(1:len3);
% end
% 
% % Compare with original
% minlength3 = min(length(x3_up), N);
% difference3 = norm(x3_up(1:minlength3) - x(1:minlength3), 2);
% fprintf('2-norm difference (x3 vs x) over %d samples: %g\n', minlength3, difference3);
% 
% % Plot
% figure;
% plot_len = 50;
% plot(0:plot_len-1, x(1:plot_len), '-o'); hold on;
% plot(0:plot_len-1, x3_up(1:plot_len), '-x');
% legend('original x','interpolated x3 (K=2)');
% xlabel('sample index n'); ylabel('amplitude');
% title(sprintf('First %d samples: original vs interpolated x3 (K=%d)', plot_len, K));
% grid on;
% 
% 
% % --- Part (c): Interpolate x4 ---
% K = 3;
% ft_x4 = fft(x4);
% Nx4   = length(ft_x4);
% 
% % Zero insertion (Nx4 is even, so use Eqn (8))
% up_ftx4 = [ft_x4(1:Nx4/2);
%            ft_x4(Nx4/2 + 1)/2;
%            zeros(K*Nx4 - 1, 1);
%            ft_x4(Nx4/2 + 1)/2;
%            ft_x4(Nx4/2 + 2 : Nx4)];
% 
% % Inverse DFT and scale
% x4_up = ifft(up_ftx4) * (K+1);
% 
% % Truncate
% len4 = (Nx4 - 1)*(K+1) + 1;
% if (len4 <= length(x4_up))
%     x4_up = x4_up(1:len4);
% end
% 
% % Compare with original
% minlength4 = min(length(x4_up), N);
% difference4 = norm(x4_up(1:minlength4) - x(1:minlength4), 2);
% fprintf('2-norm difference (x4 vs x) over %d samples: %g\n', minlength4, difference4);
% 
% % Plot
% figure;
% plot_len = 50;
% plot(0:plot_len-1, x(1:plot_len), '-o'); hold on;
% plot(0:plot_len-1, x4_up(1:plot_len), '-x');
% legend('original x','interpolated x4 (K=3)');
% xlabel('sample index n'); ylabel('amplitude');
% title(sprintf('First %d samples: original vs interpolated x4 (K=%d)', plot_len, K));
% grid on;
% 
% 



load handel.mat

N   = 20000;
x   = y(1:N);
x2  = x(1: 2: N);
x3  = x(1: 3: N);
x4  = x(1: 4: N);

%% --- Part (a): Interpolate x2 ---
ft_x2 = fft(x2); %Even
Nx2   = length(ft_x2);
K = 1;

up_ftx2 = [ft_x2(1:Nx2/2);
           ft_x2(Nx2/2 + 1)/2;
           zeros(K*Nx2 - 1, 1);
           ft_x2(Nx2/2 + 1)/2;
           ft_x2(Nx2/2 + 2 : Nx2)];

x2_up = ifft(up_ftx2) * (K+1);

len = (Nx2 - 1)*(K+1) + 1;
if (len <= length(x2_up))
    x2_up = x2_up(1:len);
end

minlength = min(length(x2_up), N);
difference = norm(x2_up(1:minlength) - x(1:minlength),2);

fprintf('x2_up length = %d, 2-norm difference = %g\n', length(x2_up), difference);

figure;
plot_len = 50;
stem(0:plot_len-1, x(1:plot_len), '-o'); hold on;
stem(0:plot_len-1, x2_up(1:plot_len), '-x'); hold off;
legend('original x','interpolated x2 (K=1)');
xlabel('sample index n');
ylabel('amplitude');
title(sprintf('First %d samples: original x vs interpolated x2 (K=%d)', plot_len, K));
grid on;


%% --- Part (b): Interpolate x3 ---
K = 2;
ft_x3 = fft(x3);
Nx3   = length(ft_x3);

% Zero insertion (Nx3 is odd, so use Eqn (9))
up_ftx3 = [ft_x3(1:(Nx3+1)/2);
           zeros(K*Nx3, 1);
           ft_x3((Nx3+1)/2 + 1 : Nx3)];

x3_up = ifft(up_ftx3) * (K+1);

len3 = (Nx3 - 1)*(K+1) + 1;
if (len3 <= length(x3_up))
    x3_up = x3_up(1:len3);
end

minlength3 = min(length(x3_up), N);
difference3 = norm(x3_up(1:minlength3) - x(1:minlength3), 2);

fprintf('x3_up length = %d, 2-norm difference = %g\n', length(x3_up), difference3);

figure;
plot_len = 50;
plot(0:plot_len-1, x(1:plot_len), '-o'); hold on;
plot(0:plot_len-1, x3_up(1:plot_len), '-x');
legend('original x','interpolated x3 (K=2)');
xlabel('sample index n'); ylabel('amplitude');
title(sprintf('First %d samples: original vs interpolated x3 (K=%d)', plot_len, K));
grid on;


%% --- Part (c): Interpolate x4 ---
K = 3;
ft_x4 = fft(x4);
Nx4   = length(ft_x4);

% Zero insertion (Nx4 is even, so use Eqn (8))
up_ftx4 = [ft_x4(1:Nx4/2);
           ft_x4(Nx4/2 + 1)/2;
           zeros(K*Nx4 - 1, 1);
           ft_x4(Nx4/2 + 1)/2;
           ft_x4(Nx4/2 + 2 : Nx4)];

x4_up = ifft(up_ftx4) * (K+1);

len4 = (Nx4 - 1)*(K+1) + 1;
if (len4 <= length(x4_up))
    x4_up = x4_up(1:len4);
end

minlength4 = min(length(x4_up), N);
difference4 = norm(x4_up(1:minlength4) - x(1:minlength4), 2);

fprintf('x4_up length = %d, 2-norm difference = %g\n', length(x4_up), difference4);

figure;
plot_len = 50;
plot(0:plot_len-1, x(1:plot_len), '-o'); hold on;
plot(0:plot_len-1, x4_up(1:plot_len), '-x');
legend('original x','interpolated x4 (K=3)');
xlabel('sample index n'); ylabel('amplitude');
title(sprintf('First %d samples: original vs interpolated x4 (K=%d)', plot_len, K));
grid on;

