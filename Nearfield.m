clear; close all;
c = 1540;
f1 = 1e6; 
f2 = 3e6; 

k1 = 2*pi*f1/c;
k2 = 2*pi*f2/c;
R_mfp = [20.00, 21.49, 22.97, 24.45, 25.92, 27.40, 28.87]; % mm
D_mfp = [4.60, 6.49, 7.94, 9.16, 10.24, 11.21, 12.10]; % mm

R_sfp = 24.4; 
D_sfp = 12.1;

N_points = 20;
x = linspace(-10, 10, 150);
z = linspace(0, 35, 150);
[X, Z] = meshgrid(x, z);
P_mfp_1 = zeros(size(X));

for ring = 1:length(R_mfp)
    radius = D_mfp(ring) / 2;
    theta = linspace(0, 2*pi, N_points+1); 
    theta(end) = [];
    
    for i = 1:N_points
        x0 = radius * cos(theta(i));
        y0 = radius * sin(theta(i));
        z0 = R_mfp(ring);
        
        dist = sqrt((X-x0).^2 + (0-y0).^2 + (Z-z0).^2);
        P_mfp_1 = P_mfp_1 + exp(-1j*k1/1000*dist)./dist;
    end
end

P_mfp_3 = zeros(size(X));

for ring = 1:length(R_mfp)
    radius = D_mfp(ring) / 2;
    theta = linspace(0, 2*pi, N_points+1); 
    theta(end) = [];
    
    for i = 1:N_points
        x0 = radius * cos(theta(i));
        y0 = radius * sin(theta(i));
        z0 = R_mfp(ring);
        
        dist = sqrt((X-x0).^2 + (0-y0).^2 + (Z-z0).^2);
        P_mfp_3 = P_mfp_3 + exp(-1j*k2/1000*dist)./dist;
    end
end

P_sfp_1 = zeros(size(X));
radius = D_sfp / 2;
theta = linspace(0, 2*pi, N_points+1); 
theta(end) = [];

for i = 1:N_points
    x0 = radius * cos(theta(i));
    y0 = radius * sin(theta(i));
    z0 = R_sfp;
    
    dist = sqrt((X-x0).^2 + (0-y0).^2 + (Z-z0).^2);
    P_sfp_1 = P_sfp_1 + exp(-1j*k1/1000*dist)./dist;
end

P_sfp_3 = zeros(size(X));

for i = 1:N_points
    x0 = radius * cos(theta(i));
    y0 = radius * sin(theta(i));
    z0 = R_sfp;
    
    dist = sqrt((X-x0).^2 + (0-y0).^2 + (Z-z0).^2);
    P_sfp_3 = P_sfp_3 + exp(-1j*k2/1000*dist)./dist;
end

lambda1 = c / f1 * 1000;
lambda2 = c / f2 * 1000;


a_mfp = D_mfp(end) / 2;
NF_mfp_1 = a_mfp^2 / lambda1;
NF_mfp_3 = a_mfp^2 / lambda2;

a_sfp = D_sfp / 2;
NF_sfp_1 = a_sfp^2 / lambda1;
NF_sfp_3 = a_sfp^2 / lambda2;


fprintf('Near Field for Both Transducers:\n');
fprintf('MFP Transducer (D=%.2f mm):\n', D_mfp(end));
fprintf('  1 MHz: %.2f mm\n', NF_mfp_1);
fprintf('  3 MHz: %.2f mm\n', NF_mfp_3);
fprintf('SFP Transducer (D=%.2f mm):\n', D_sfp);
fprintf('  1 MHz: %.2f mm\n', NF_sfp_1);
fprintf('  3 MHz: %.2f mm\n', NF_sfp_3);



