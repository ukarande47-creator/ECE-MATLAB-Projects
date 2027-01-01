clc;
clear;
close all;

A = 5;
f = 50;
t = 0:0.001:0.1;

x = A*sin(2*pi*f*t);

plot(t,x,'b','LineWidth',2);
title('Sine Wave Generation');
xlabel('Time (Seconds)');
ylabel('Amplitude');
grid on;