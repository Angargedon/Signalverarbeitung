%4.1.3
%a)
function plotst(omg,T,phi,no)
    t=0:0.1:10;
    s=cos(omg*(t-T)+phi);
    figure(no)
    plot(t,s)
    xlabel('t');
    ylabel('s(t)');
    title('Fall ',num2str(no))
end

%Fall 1:
omg1=pi/3;
T1=0;
phi1=2*pi;
plotst(omg1,T1,phi1,1)

%Fall2:
omg2=(3*pi)/4;
T2=1/2;
phi2=pi/4;
plotst(omg2,T2,phi2,2)

%Fall3:
omg3=3/4;
T3=1/2;
phi3=1/4;
plotst(omg3,T3,phi3,3)