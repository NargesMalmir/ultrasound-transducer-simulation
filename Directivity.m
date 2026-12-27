clc; clear;

c  = 1540;           
f1 = 1e6;            
f2 = 3e6;           
lambda1 = c / f1;     
lambda2 = c / f2;
k1 = 2*pi / lambda1; 
k2 = 2*pi / lambda2;

D = 12.1e-3;         
a = D/2;            
theta = linspace(-pi/2, pi/2, 1000);   
u1 = k1 * a * sin(theta);        
J1_1 = besselj(1, u1);           
D1 = (2 * J1_1) ./ u1;           

u2 = k2 * a * sin(theta);
J1_2 = besselj(1, u2);
D2 = (2 * J1_2) ./ u2;

D1(u1==0) = 1;
D2(u2==0) = 1;

D1 = D1 / max(abs(D1));
D2 = D2 / max(abs(D2));

theta_deg = theta * 180/pi;

figure;
plot(theta_deg, abs(D1), 'LineWidth', 1.5); hold on;
plot(theta_deg, abs(D2), 'LineWidth', 1.5);
grid on;
xlabel('\theta (degrees)');
ylabel('Directivity function');
title('Directivity of SFP / MFP Transducers for D = 12.1 mm');
legend('1 MHz','3 MHz','Location','best');
