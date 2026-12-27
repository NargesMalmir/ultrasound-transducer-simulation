clc; clear;
c = 1540; 
f1 = 1e6;  
f2 = 3e6;   

lambda1 = c / f1;  
lambda2 = c / f2;  

n = 1;   

AR_1MHz = (n * lambda1) / 2; 
AR_3MHz = (n * lambda2) / 2;   

AR_1MHz_mm = AR_1MHz * 1e3;
AR_3MHz_mm = AR_3MHz * 1e3;

fprintf("Axial Resolution for %d-cycle pulse:\n", n);
fprintf("  1 MHz : %.3f mm\n", AR_1MHz_mm);
fprintf("  3 MHz : %.3f mm\n", AR_3MHz_mm);

