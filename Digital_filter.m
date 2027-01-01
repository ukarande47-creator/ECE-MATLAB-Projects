clc;
clear;
close all;

Fs = 1000;

t = 0:1/Fs:1-1/Fs;

signal = sin(2*pi*10*t);

noise = 0.5*sin(2*pi*200*t);

noisy_signal = signal + noise;

N = 20;

b = ones(1,N)/N;

filtered_signal = filter(b,1,noisy_signal);

subplot(2,1,1);
plot(t,noisy_signal);
title('Noisy Signal');
xlabel('Time');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t,filtered_signal);
title('Filtered Signal');
xlabel('Time');
ylabel('Amplitude');
grid on;