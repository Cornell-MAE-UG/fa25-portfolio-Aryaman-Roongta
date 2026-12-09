%% MAE 3270: 4340 handle sizing and drive screening
clear
T = 600;                         % in-lbf
a = 0.04; Y = 1.12;              % in, course edge-crack approximation
% Granta EduPack: Low alloy steel, AISI 4340, quenched & tempered.
E = 30.5e6; Sy = 217e3;          % psi, upper E and lower yield strength
KIC = 71.9e3;                    % psi*sqrt(in), lower fracture toughness
density = 0.284;                 % lb/in^3, upper density
pricePerLb = [0.630,0.889];       % USD/lb, estimated material price
Sf = 104e3;                      % psi, approximate lower curve at 1e5 cycles, R=-1
SfHandle = 0.80*Sf;              % illustrative machining sensitivity, not measured
required = [1,2,2,1.5];          % deflection, static, crack, fatigue
h = 0.375; b = 0.625;
xTaperStart = 0.60; xTaperEnd = 1.80; rootWidth = 0.750;
lengthTrials = [16,20,22,23];
sectionX = linspace(0,xTaperEnd,2001);
taperFraction = max(0,(sectionX-xTaperStart)/(xTaperEnd-xTaperStart));
width = rootWidth + (h-rootWidth)*taperFraction;
IRoot = b*width.^3/12;
IMain = b*h^3/12;

fprintf('L (in) | delta (in) | stress (ksi) | Xstatic | Xcrack | Xfatigue | Handle pass\n');
for L = lengthTrials
    F = T/L;
    % Unit-load method: integral of M(x)*m(x)/(E*I(x)).
    delta = F/E*(trapz(sectionX,(L-sectionX).^2./IRoot) + ...
        (L-xTaperEnd)^3/(3*IMain));
    stressRoot = 6*F*(L-sectionX)./(b*width.^2);
    sigma = max(stressRoot);
    KI = Y*sigma*sqrt(pi*a);
    check = [delta,Sy/sigma,KIC/KI,SfHandle/sigma];
    fprintf('%6.1f | %10.3f | %12.2f | %7.2f | %6.2f | %8.2f | %d\n', ...
        L,delta,sigma/1000,check(2),check(3),check(4),all(check>=required));
end

fprintf('\nL = %.1f in matches the supplied STEP model.\n',L);
fprintf('Load %.3f lbf | Tip compliance %.6f in/(in-lbf)\n',F,delta/T);
sigmaUniform = T*(h/2)/IMain;
deltaUniform = F*L^3/(3*E*IMain);
fprintf('Same-length uniform handle: %.3f in | %.2f ksi\n',deltaUniform,sigmaUniform/1000);
fprintf('Granta lower fatigue curve ~%.0f ksi | With 20%% reduction %.1f ksi\n', ...
    Sf/1000,SfHandle/1000);
fprintf('Handle fatigue SF without and with reduction: %.2f, %.2f\n', ...
    Sf/sigma,SfHandle/sigma);
volumeCAD = 6.211790192;          % in^3, exported STEP at L = 23 in
weight = volumeCAD*density;
fprintf('CAD weight %.3f lb\n',weight);
netCost = weight*pricePerLb;
fprintf('Net material cost $%.2f to $%.2f\n',netCost(1),netCost(2));

% Saint-Venant uniform square drive estimate, away from discontinuities.
% Von Mises supports a static yield screen. Fatigue needs a torsional
% fatigue strength or a justified multiaxial fatigue model.
driveSide = 0.375;
tauDrive = T/(0.208*driveSide^3);
sigmaVMDrive = sqrt(3)*tauDrive;
fprintf('Nominal drive shear %.2f ksi | von Mises %.2f ksi | yield SF %.2f\n', ...
    tauDrive/1000,sigmaVMDrive/1000,Sy/sigmaVMDrive);
fprintf('Static allowable peak von Mises %.2f ksi\n',Sy/required(2)/1000);
fprintf('Unnotched fully reversed shear strength needed at drive >= %.2f ksi\n', ...
    required(4)*tauDrive/1000);
% Same square drive geometry, minimum yield strengths in ksi.
% 17-4 PH H1100 value from Alro Metals Guide.
% M42 uses ultimate tensile strength in the course brittle-failure model.
fprintf('Nominal static yield screen, 17-4 PH H1100 versus 4340: %.2f, %.2f\n', ...
    115e3/sigmaVMDrive,Sy/sigmaVMDrive);
fprintf('Drive fatigue SF using axial S-N and von Mises as a proxy: %.2f\n',Sf/sigmaVMDrive);
