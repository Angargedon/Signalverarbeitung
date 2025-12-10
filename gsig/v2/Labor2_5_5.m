clear
close all
home

data = load('RLC_Impulse_1.txt');
size(data)

t = data(:,1);      % Zeitvektor
s = data(:,2);      % Amplitudenvektor

% zu a)
% Impuls als gewichtete Impulsfolge darstellen
figure;
stem(t, s, 'filled');
xlabel('t / s');
ylabel('Amplitude');
title('RLC\_Impulse\_1 als gewichtete Impulsfolge');
grid on;

saveas(gcf, 'Figure_55a', 'epsc')

% zu b)
dt = diff(t);              % 1 . Abl -> Abstand zwischen den Zeitstempeln
dt_min = min(dt);
dt_max = max(dt);
dt_mean = mean(dt);

fprintf('dt_min  = %.12g\n', dt_min);
fprintf('dt_max  = %.12g\n', dt_max);
fprintf('dt_mean = %.12g\n', dt_mean);
fprintf('max. Abweichung von dt_mean: %.12g\n', max(abs(dt - dt_mean)));

% zu c) 
% Neuer aequidistanter Zeitvektor basierend auf mittlerem Zeitschritt
t_eq = (t(1):dt_mean:t(end)).';   % Spaltenvektor

% Amplituden auf das aequidistante Zeitraster interpolieren
s_eq = interp1(t, s, t_eq, 'linear');

% Darstellung als gewichtete aequidistante Impulsfolge
figure;
stem(t_eq, s_eq, 'filled');
xlabel('t / s');
ylabel('Amplitude');
title('Interpolierte aequidistante Impulsfolge');
grid on;

saveas(gcf, 'Figure_55c', 'epsc')