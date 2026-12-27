clear; clc;
c = 1540;              
freqs = [1e6, 3e6];    

mm = 1e-3;

F_sfp = 24.4*mm;
D_sfp = 12.1*mm;

F_mfp = 24.45*mm;
D_mfp = 9.16*mm;


lat_res_sfp = zeros(1,2);
lat_res_mfp = zeros(1,2);
dof_sfp = zeros(1,2);
dof_mfp = zeros(1,2);

for i = 1:2
    f = freqs(i);
    lambda = c / f;
    lat_res_sfp(i) = 1.22 * lambda * F_sfp / D_sfp;
    lat_res_mfp(i) = 1.22 * lambda * F_mfp / D_mfp;

    dof_sfp(i) = 2 * lambda * (F_sfp^2) / (D_sfp^2);
    dof_mfp(i) = 2 * lambda * (F_mfp^2) / (D_mfp^2);
end

fprintf('\n Lateral Resolution in mm\n');
fprintf('Freq\t SFP\t\t MFP\n');
for i = 1:2
    fprintf('%d MHz\t %.3f\t %.3f\n', freqs(i)/1e6, ...
        lat_res_sfp(i)/mm, lat_res_mfp(i)/mm);
end

fprintf('\n DOF in mm\n');
fprintf('Freq\t SFP\t\t MFP\n');
for i = 1:2
    fprintf('%d MHz\t %.3f\t %.3f\n', freqs(i)/1e6, ...
        dof_sfp(i)/mm, dof_mfp(i)/mm);
end
