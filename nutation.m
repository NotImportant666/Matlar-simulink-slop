clear
clc
close all
A=[ 0 , 0.9360 , 0.8640 ;
-1.9325 , -0.0015 , 0.0015;
0 , 0.0200 , -0.0200]
B=[ 0 ;
-0.0147;
0.2000]
X_0=[1;1;0]
C=[1,0,0]
D = 0;
R = 0.625

Ts = 0.01;


sysc = ss(A,B,C,D);

sysd = c2d(sysc, Ts, 'zoh');


Ad = sysd.A;
Bd = sysd.B;
Cd = sysd.C;
Dd = sysd.D;



Qd = [2.5*Ts 0 0; 0 2.5*Ts 0; 0 0 0]
Rd = 0.625/(Ts^2)

% A=[ 0 , -11.1268 , 0.4652 ;
% 11.0703 , -0.0008 , 0.0008;
% 0 , 0.0200 , -0.0200];
% B=[ 0 ;
% -0.0077;
% 0.2000];

G=ss(A,B,C,0);
figure
rlocus(G )
axis([-0.05 0.05 -4 4 ])
j=sqrt(-1);
% Np1 = [ 1*(-0.0100 + 1.4000j) , 1*(-0.0100 - 1.4000j) , 1*(-0.0400 +
%0.0000j)]
Np1 = [ (-0.100 ) , (-0.100 ) , (-0.400 + 0.0000j)]
K1=acker(A,B,Np1)
G_cl1=ss(A-B*K1,B,C,0);
%%
Np2 = [ (-0.100 + 0.054000j) , (-0.100 - 0.054000j) , (-0.400 + 0.0000j)]
K2=acker(A,B,Np2)
G_cl2=ss(A-B*K2,B,C,0);
figure
subplot(211)
impulse(ss(A,B,C,0))
subplot(212)
impulse(G_cl1,G_cl2)
%%
t=[0:.01:250];
[y1,x1] = lsim(A-B*K1,B,C,0,0*t,t,[1;0;0]);
[y2,x2] = lsim(A-B*K2,B,C,0,0*t,t,[1;0;0]);
figure
subplot(311)
plot(t,x1(:,1))
hold on
plot(t,x2(:,1))
title('States')
subplot(312)
plot(t,x1(:,2))
hold on
plot(t,x2(:,2))
subplot(313)
plot(t,x1(:,3))
hold on
plot(t,x2(:,3))
figure
plot(t,-K1*x1')
hold on
plot(t,-K2*x2')
title('Input (u)')