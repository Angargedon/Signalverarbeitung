clear 
close all
home

[s,fs]=audioread('ring.wav');
dauer=length(s)/fs;

stem(s)
axis([100 200 -0.8 0.8])
%sound(s,fs)