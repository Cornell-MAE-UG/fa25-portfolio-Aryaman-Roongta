%% MAE 3270: M42 baseline hand calculations
clear
T = 600; L = 16; h = 0.45; b = 0.50;
E = 32e6; strength = 370e3; KIC = 15e3; fatigueStrength = 150e3;
density = 0.29; pricePerLb = 6;
a = 0.04; Y = 1.12;

F = T/L;
I = b*h^3/12;
sigma = T*(h/2)/I;
delta = F*L^3/(3*E*I);
KI = Y*sigma*sqrt(pi*a);
weight = density*L*b*h;
fprintf('Force: %.3f lbf\n',F);
fprintf('Load-point deflection: %.4f in\n',delta);
fprintf('Maximum nominal normal stress: %.3f ksi\n',sigma/1000);
fprintf('Safety factors [static, crack growth, fatigue]: %.3f, %.3f, %.3f\n', ...
    strength/sigma,KIC/KI,fatigueStrength/sigma);
fprintf('Handle weight: %.3f lb | Material cost: $%.2f\n',weight,weight*pricePerLb);

% ANSYS baseline screenshots. Use maximum tensile normal
% stress in the handle-axis direction and total deformation at the load point.
femNormalStressKsi = 96.156;
femTotalDeformationIn = 0.4667;
if all(isfinite([femNormalStressKsi,femTotalDeformationIn]))
    fprintf('FEA changes vs hand [stress, displacement]: %+.1f%%, %+.1f%%\n', ...
        100*(femNormalStressKsi/(sigma/1000)-1), ...
        100*(abs(femTotalDeformationIn)/delta-1));
end
