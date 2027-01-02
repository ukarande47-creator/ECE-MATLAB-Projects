# ECE-MATLAB-Projects
My MATLAB ECE Projects
## MATLAB Project Outputs

### 1. Sine Wave 
![Sine Wave Output](./Sine_Wave_output%20%281%29.png)
```matalab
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
```
### 2. AM Modulation
![AM Modulation](AM_Output.png)
```matalab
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
```
### 3. FM Modulation
![FM Modulation Output](Fm_Output.png)
```matalab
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
```
### 4. FFT Analysis
![FFT Analysis](FFT_Output.png)
```matlab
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
```
### 5. Digital Filter Design
![Digital Filter Output](./Digital_Filter_output.png)
```matlab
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
```
