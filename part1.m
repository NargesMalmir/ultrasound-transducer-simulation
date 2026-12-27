c = 1540; 

f1 = 1e6; 
f2 = 3e6; 

lambda1 = c / f1; 
lambda2 = c / f2; 

k1 = 2*pi / lambda1; 
k2 = 2*pi / lambda2; 

fprintf('1 MHz: λ = %.4f mm, k = %.4f rad/mm\n', lambda1*1000, k1/1000);
fprintf('3 MHz: λ = %.4f mm, k = %.4f rad/mm\n', lambda2*1000, k2/1000);

% 7 ring sources
R_mfp = [20.00, 21.49, 22.97, 24.45, 25.92, 27.40, 28.87];
D_mfp = [4.60, 6.49, 7.94, 9.16, 10.24, 11.21, 12.10]; 


R_sfp = 24.4; 
D_sfp = 12.1
x = linspace(-15, 15, 100);
y = linspace(-15, 15, 100);
z = linspace(0, 35, 120);
[X, Y, Z] = meshgrid(x, y, z);


P_mfp_1MHz = zeros(size(X));
for i = 1:length(R_mfp)
    x0 = 0; y0 = 0; z0 = R_mfp(i);
    dist = sqrt((X-x0).^2 + (Y-y0).^2 + (Z-z0).^2);
    P_mfp_1MHz = P_mfp_1MHz + exp(-1j*k1/1000*dist)./dist;
end

P_sfp_1MHz = zeros(size(X));
for i = 1:length(R_sfp)
    x0 = 0; y0 = 0; z0 = R_sfp(i);
    dist = sqrt((X-x0).^2 + (Y-y0).^2 + (Z-z0).^2);
    P_sfp_1MHz = P_sfp_1MHz + exp(-1j*k1/1000*dist)./dist;
end

P_mfp_3MHz = zeros(size(X));
for i = 1:length(R_mfp)
    x0 = 0; y0 = 0; z0 = R_mfp(i);
    dist = sqrt((X-x0).^2 + (Y-y0).^2 + (Z-z0).^2);
    P_mfp_3MHz = P_mfp_3MHz + exp(-1j*k2/1000*dist)./dist;
end

P_sfp_3MHz = zeros(size(X));
for i = 1:length(R_sfp)
    x0 = 0; y0 = 0; z0 = R_sfp(i);
    dist = sqrt((X-x0).^2 + (Y-y0).^2 + (Z-z0).^2);
    P_sfp_3MHz = P_sfp_3MHz + exp(-1j*k2/1000*dist)./dist;
end


figure();

subplot(2,2,1)
imagesc(z, x, abs(squeeze(P_mfp_1MHz(:,50,:))))
title('MFP Transducer - 1 MHz', 'FontSize', 12, 'FontWeight', 'bold')
xlabel('z (mm)'); ylabel('x (mm)');
colorbar; axis xy;
clim([0 max(abs(P_mfp_1MHz(:)))*0.8]);

subplot(2,2,2)
imagesc(z, x, abs(squeeze(P_sfp_1MHz(:,50,:))))
title('SFP Transducer - 1 MHz', 'FontSize', 12, 'FontWeight', 'bold')
xlabel('z (mm)'); ylabel('x (mm)');
colorbar; axis xy;
clim([0 max(abs(P_sfp_1MHz(:)))*0.8]);

subplot(2,2,3)
imagesc(z, x, abs(squeeze(P_mfp_3MHz(:,50,:))))
title('MFP Transducer - 3 MHz', 'FontSize', 12, 'FontWeight', 'bold')
xlabel('z (mm)'); ylabel('x (mm)');
colorbar; axis xy;
clim([0 max(abs(P_mfp_3MHz(:)))*0.8]);

subplot(2,2,4)
imagesc(z, x, abs(squeeze(P_sfp_3MHz(:,50,:))))
title('SFP Transducer - 3 MHz', 'FontSize', 12, 'FontWeight', 'bold')
xlabel('z (mm)'); ylabel('x (mm)');
colorbar; axis xy;
clim([0 max(abs(P_sfp_3MHz(:)))*0.8]);

sgtitle('Comparison of Pressure Fields at 1 MHz and 3 MHz', 'FontSize', 14, 'FontWeight', 'bold');

