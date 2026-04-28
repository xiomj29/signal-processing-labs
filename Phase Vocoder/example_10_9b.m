clear; clc; close all;

[x, fs] = audioread('voz.wav');
x = mean(x, 2);

r = 0.8;
N = 1024;
y = pvoc(x, r, N);
z = resample(y, 5, 4);

% Reproducir
disp('Reproduciendo original...');
soundsc(x, fs);
pause(length(x)/fs + 1);

disp('Reproduciendo con pitch aumentado...');
soundsc(z, fs);
pause(length(z)/fs + 1);

% Forma de onda
t1 = (0:length(x)-1)/fs;
t2 = (0:length(z)-1)/fs;

figure;
subplot(2,1,1); plot(t1, x); title('Original'); xlabel('Tiempo [s]');
subplot(2,1,2); plot(t2, z); title('Con pitch shift'); xlabel('Tiempo [s]');

% Espectrogramas
figure;
subplot(2,1,1); spectrogram(x, 512, 256, 1024, fs, 'yaxis'); title('Original');
subplot(2,1,2); spectrogram(z, 512, 256, 1024, fs, 'yaxis'); title('Con pitch shift');
