clear
home

L=10;
y=ones(L);
n=0:1:9;

figure(1)
stem(n,y);
title("Impulskamm")

sinn=sin(1.25 .* n);

figure(2),
stem(n, sinn);
title("Impulsfolge")

x=0:0.25:9;
io = interp1(n,sinn,x);
figure(3)
plot(n,sinn,'o',x,io,'*')
title('Interpolierter Sinus');

in = interp1(n,sinn,x,'nearest');
figure(4)
plot(n,sinn,'o',x,in,'*')
title('Interpolierter Sinus nearest')

il = interp1(n,sinn,x,"linear");
figure(5)
plot(n,sinn,'o',x,il,'*')
title('Interpolierter Sinus linear')

ip = interp1(n,sinn,x,"pchip");
figure(6)
plot(n,sinn,'o',x,ip,'*')
title('Interpolierter Sinus pchip')

is = interp1(n,sinn,x,"spline");
figure(7)
plot(n,sinn,'o',x,is,'*')
title('Interpolierter Sinus spline')