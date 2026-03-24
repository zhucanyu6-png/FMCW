%% 北航中法 - 通感一体/雷达测距系统级仿真
clear; clc; close all;

%% 1. 系统参数
c = 3e8;                 % 光速 (m/s)
f0 = 2.4e9;              % 起始频率 2.4 GHz (WiFi/物联网频段)
B = 200e6;               % 带宽 200 MHz
T_sweep = 1e-3;          % 扫频时间 1 ms
slope = B / T_sweep;     % 调频斜率 (Hz/s)

Fs = 2e6;                % ADC 采样率 2 MHz
t = 0:1/Fs:T_sweep-1/Fs; % 采样时间点

%% 2. 目标设置（比如废墟下的人）
R_target = 15;           % 目标距离 15 米
tau = 2 * R_target / c;  % 电磁波往返时延 (电磁学概念)

%% 3. 产生发射波与接收波，并进行混频 (差频信号)
f_beat = slope * tau;    % 理论拍频 (数学分析/几何关系)
rx_signal = cos(2*pi*f_beat*t) + 0.5*randn(size(t)); % 含噪声的接收差频信号

%% 4. DSP 处理 - FFT 测距
Nfft = 1024;
frequencies = (0:Nfft/2-1) * (Fs / Nfft);
ranges = frequencies * c / (2 * slope); % 频率转距离

fft_res = fft(rx_signal, Nfft);
fft_abs = abs(fft_res(1:Nfft/2));

%% 5. 作图
figure;
plot(ranges, fft_abs, 'LineWidth', 1.5);
xlabel('距离 Distance (米)');
ylabel('频谱幅度 Magnitude');
title('通过 FFT 从差频信号中提取目标距离');
grid on;