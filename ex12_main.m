%% ex12_main.m
% FIR Low-Pass Filter design and analysis
clc; clear; close all;

%% Parameters
wc = 1;               % Cutoff frequency in radians
M_values = [20, 64];  % Filter orders
NFFT = 1024;          % FFT points

%% Colors for comparison plot
colors = ['b', 'r'];

%% Figure for comparison of frequency responses
figure; hold on; grid on;

for idx = 1:length(M_values)
    M = M_values(idx);
    n = 0:M;

    % Compute impulse response using direct formula
    h_LP = sin(wc*(n - M/2)) ./ (pi*(n - M/2));
    h_LP(n == M/2) = wc/pi;  % handle divide-by-zero

    % Plot impulse response
    figure;
    stem(n, h_LP, 'filled'); grid on;
    title(sprintf('Impulse Response h_{LP}(n), M = %d', M));
    xlabel('n'); ylabel('h_{LP}(n)');

    % Compute frequency response
    H_LP = fft(h_LP, NFFT);
    w = linspace(-pi, pi, NFFT);

    % Plot magnitude of frequency response
    figure;
    plot(w/pi, abs(fftshift(H_LP)), 'LineWidth', 1.2); grid on;
    title(sprintf('Magnitude Response |H_{LP}(e^{jω})|, M = %d', M));
    xlabel('ω/π'); ylabel('|H_{LP}|');

    % Add to comparison plot
    plot(w/pi, abs(fftshift(H_LP)), colors(idx), 'LineWidth', 1.5);
end

% Finalize comparison figure
title('Comparison of |H_{LP}(e^{jω})| for M=20 and M=64');
xlabel('ω/π'); ylabel('|H_{LP}|');
legend('M = 20', 'M = 64');
