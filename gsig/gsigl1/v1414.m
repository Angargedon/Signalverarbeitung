clear;
home;

function plotsq(s1,omg1,phi1,s2,omg2,phi2,p)
    t = 0:0.01:10;
    s_1=s1*sin(omg1*t+phi1);
    s_2=s2*sin(omg2*t+phi2);
    ss=s_1+s_2;
    sq=s_1.*s_2;

    figure(p)
    subplot(2,1,1);
    plot(t,ss);xlabel('t');ylabel('s(t)');title('Summe der Signale in Permutation ',num2str(p))
    subplot(2,1,2);
    plot(t,sq);xlabel('t');ylabel('s(t)');title('Summe der Signale in Permutation ',num2str(p))
end

P=1;
s11=1;
omg11=2*pi*1;
phi11=0;
s12=1;
omg12=2*pi*1;
phi12=0;
plotsq(s11, omg11, phi11, s12, omg12, phi12, P);

P=2;
s21=1;
omg21=2*pi*1;
phi21=pi/8;
s22=1;
omg22=2*pi*2;
phi22=0;
plotsq(s21, omg21, phi21, s22, omg22, phi22, P);

P=3;
s31=1;
omg31=2*pi*1;
phi31=pi/4;
s32=1/2;
omg32=2*pi*2;
phi32=0;
plotsq(s31, omg31, phi31, s32, omg32, phi32, P);

P=4;
s41=1;
omg41=2*pi*1;
phi41=pi;
s42=1;
omg42=2*pi*4;
phi42=0;
plotsq(s41, omg41, phi41, s42, omg42, phi42, P);