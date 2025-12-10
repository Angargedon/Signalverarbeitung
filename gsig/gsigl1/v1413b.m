%b)
function plotstst(omgx,Tx,phix,omgy,Ty,phiy,no)
    t=0:0.1:10;
    sx=cos(omgx*(t-Tx)+phix);
    sy=sin(omgy*(t-Ty)+phiy);
    figure(no)
    plot(t,sx)
    hold on;
    plot(t,sy,'--')
    xlabel('t');
    ylabel('s(t)');
    title('Fall ',num2str(no))
    legend('s(t)1','s(t)2')
end

%Fall1:
omgx1=pi/3;
Tx1=0;
phix1=2*pi;
omgy1=pi/3;
Ty1=1;
phiy1=(-7*pi)/6;
plotstst(omgx1, Tx1, phix1, omgy1, Ty1, phiy1, 1)

%Fall2:
omgx2=(3*pi)/4;
Tx2=1/2;
phix2=pi/4;
omgy2=(11*pi)/4;
Ty2=1;
phiy2=(3*pi)/8;
plotstst(omgx2,Tx2,phix2,omgy2,Ty2,phiy2,2)

%Fall3:
omgx3=3/4;
Tx3=1/2;
phix3=1/4;
omgy3=3/4;
Ty3=1;
phiy3=13/8;
plotstst(omgx3,Tx3,phix3,omgy3,Ty3,phiy3,3)


%Fall1:
omgx1=pi/3;
Tx1=0;
phix1=2*pi;
omgy1=pi/3;
Ty1=1;
phiy1=(-7*pi)/6;
plotstst(omgx1, Tx1, phix1, omgy1, Ty1, phiy1, 1)

%Fall2:
omgx2=(3*pi)/4;
Tx2=1/2;
phix2=pi/4;
omgy2=(11*pi)/4;
Ty2=1;
phiy2=(3*pi)/8;
plotstst(omgx2,Tx2,phix2,omgy2,Ty2,phiy2,2)

%Fall3:
omgx3=3/4;
Tx3=1/2;
phix3=1/4;
omgy3=3/4;
Ty3=1;
phiy3=13/8;
plotstst(omgx3,Tx3,phix3,omgy3,Ty3,phiy3,3)