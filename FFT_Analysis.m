clc;
clear;
close all;

Fs = 1000;
t = 0:1/Fs:1-1/Fs;

x = sin(2*pi*50*t) ...
    + 0.5*sin(2*pi*120*t);

N = length(x);

X = fft(x);

P2 = abs(X/N);

P1 = P2(1:N/2+1);

P1(2:end-1) = 2*P1(2:end-1);

f = Fs*(0:N/2)/N;

plot(f,P1,'LineWidth',2);

title('FFT Frequency Analysis');
xlabel('Frequency (Hz)');
ylabel('Amplitude');
grid on;