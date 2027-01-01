clc;
clear;
close all;

Am = 1;
Ac = 2;
fm = 10;
fc = 100;
mu = 0.5;

t = 0:0.0001:0.2;

message = Am*cos(2*pi*fm*t);
carrier = Ac*cos(2*pi*fc*t);

AM = Ac*(1+mu*cos(2*pi*fm*t)) ...
    .*cos(2*pi*fc*t);

subplot(3,1,1);
plot(t,message);
title('Message Signal');
grid on;

subplot(3,1,2);
plot(t,carrier);
title('Carrier Signal');
grid on;

subplot(3,1,3);
plot(t,AM);
title('AM Modulated Signal');
grid on;

xlabel('Time (Seconds)');