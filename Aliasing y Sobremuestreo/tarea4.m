%% Demostración de aliasing en señal chirp
% Objetivo: Mostrar el efecto de aliasing al no cumplir el teorema de muestreo

%% 1. Configuración inicial
fl = 0;          % frecuencia inicial (Hz)
fh = 200;        % frecuencia final (Hz)
fs_original = 800; % frecuencia de muestreo original (cumple Nyquist)
fs_aliasing = 200; % frecuencia que causa aliasing
tiempo_total = 1;  % duración en segundos

%% 2. Generación de señales
% señal correctamente muestreada
n1 = 0:1/fs_original:tiempo_total;
phi1 = 2*pi*(fl*n1 + (fh-fl)*n1.^2/2);
y1 = 0.5*sin(phi1);

% señal con aliasing
n2 = 0:1/fs_aliasing:tiempo_total;
phi2 = 2*pi*(fl*n2 + (fh-fl)*n2.^2/2);
y2 = 0.5*sin(phi2);

%% 3. Visualización comparativa
figure('Name','Efecto de Aliasing','NumberTitle','off');

subplot(2,1,1);
plot(n1, y1, 'b');
title(['Señal chirp (fs = ',num2str(fs_original),' Hz) - Sin aliasing']);
xlabel('Tiempo (s)'); ylabel('Amplitud');
grid on;

subplot(2,1,2);
plot(n2, y2, 'r');
title(['Señal chirp (fs = ',num2str(fs_aliasing),' Hz) - Con aliasing']);
xlabel('Tiempo (s)'); ylabel('Amplitud');
grid on;

%% 4. Reproducción adaptada
fs_play = 44100; % Frecuencia estándar para reproducción

% normalización de amplitudes
y1_play = y1/max(abs(y1));
y2_play = y2/max(abs(y2));

% reproducción con mensajes
disp('Reproduciendo señal sin aliasing...');
sound(resample(y1_play, fs_play, fs_original), fs_play);
pause(tiempo_total + 0.5); % Pausa entre reproducciones

disp('Reproduciendo señal con aliasing...');
sound(resample(y2_play, fs_play, fs_aliasing), fs_play);
