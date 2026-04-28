clear; clc; close all;

[x, fs] = audioread('voz.wav');
x = mean(x, 2);

r = 0.75;
N = 1024;
y = pvoc(x, r, N);

% Reproducir
disp('Reproduciendo original...');
soundsc(x, fs);
pause(length(x)/fs + 1);

disp('Reproduciendo estirado...');
soundsc(y, fs);
pause(length(y)/fs + 1);

%  Graficar formas de onda
t1 = (0:length(x)-1)/fs;
t2 = (0:length(y)-1)/fs;

figure;
subplot(2,1,1); plot(t1, x); title('Original'); xlabel('Tiempo [s]');
subplot(2,1,2); plot(t2, y); title('Estirado'); xlabel('Tiempo [s]');

%  Espectrogramas
figure;
subplot(2,1,1); spectrogram(x, 512, 256, 1024, fs, 'yaxis'); title('Original');
subplot(2,1,2); spectrogram(y, 512, 256, 1024, fs, 'yaxis'); title('Estirado');
