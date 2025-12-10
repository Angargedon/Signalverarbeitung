clear
close all
clc

% a) Datei einlesen und Amplitudenvektor als Signal darstellen

[s, fs] = audioread('ring.wav');

dauer = length(s) / fs;

% Zeitvektor
t = (0:length(s)-1) / fs;

% Amplitudenvektor darstellen
figure;
stem(t, s, 'filled', 'MarkerSize', 3);
xlabel('t / s');
ylabel('Amplitude');
title('Klingelton ring.wav (Impulsdarstellung, Original)');
grid on;

saveas(gcf, 'Figure_56a', 'epsc')

% b) Abtastfrequenz fs

fprintf('Abtastfrequenz fs: %.2f Hz\n', fs);

% c) Interpolation auf hoehere Abtastrate

fs_neu = 2 * fs;
dt_neu = 1 / fs_neu;   % neues Abtastintervall

% Neuer Zeitvektor fuer das hochabgetastete Signal
t_neu = 0:dt_neu:dauer;

% Interpolation des Signals auf das neue Zeitraster
s_neu = interp1(t, s, t_neu, 'linear');

% Variante 1: hochabgetastetes Signal mit stem, aber zarter
figure;
stem(t_neu, s_neu, ...
     'Marker', '.', ...        % Punktmarker
     'MarkerSize', 2, ...      % sehr kleine Punkte
     'LineWidth', 0.5);        % duenne Linien
xlabel('t / s');
ylabel('Amplitude');
title('Klingelton ring.wav (Impulsdarstellung, f_s,neu = 2 f_s)');
grid on;

saveas(gcf, 'Figure_56c', 'epsc')
