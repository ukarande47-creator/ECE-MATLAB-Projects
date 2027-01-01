clc;
clear;
close all;

Ac = 2;
fc = 100;
fm = 10;
beta = 5;

t = 0:0.0001:0.2;

message = cos(2*pi*fm*t);

carrier = Ac*cos(2*pi*fc*t);

FM = Ac*cos(2*pi*fc*t ...
    + beta*sin(2*pi*fm*t));

subplot(3,1,1);
plot(t,message);
title('Message Signal');
grid on;

subplot(3,1,2);
plot(t,carrier);
title('Carrier Signal');
grid on;

subplot(3,1,3);
plot(t,FM);
title('FM Modulated Signal');
grid on;

xlabel('Time (Seconds)');