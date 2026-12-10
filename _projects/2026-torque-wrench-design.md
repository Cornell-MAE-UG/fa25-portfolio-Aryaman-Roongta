---
layout: project
title: "600 in·lbf Torque Wrench"
description: "Sizing and finite element assessment of a 3/8-inch beam-type torque wrench"
technologies: [MATLAB, ANSYS Mechanical, Granta EduPack, Solid Modeling]
image: assets/wrench/wrench_dimensions.png
wide_project_image: true
imagealt: "Dimensioned drawing of the 23-inch torque wrench and its square drive"
---

**Aryaman Roongta · Cornell MAE 3270 · Fall 2026**

Project collaborator: **Katherine Collard**.

<div class="row g-3 my-3">
  <div class="col-12 col-md-4"><div class="border rounded p-3 h-100"><strong class="fs-4">600 in·lbf</strong><br>Rated torque</div></div>
  <div class="col-12 col-md-4"><div class="border rounded p-3 h-100"><strong class="fs-4">1.0106 in</strong><br>FEA load-point deflection</div></div>
  <div class="col-12 col-md-4"><div class="border rounded p-3 h-100"><strong class="fs-4">1.76 lb</strong><br>Calculated wrench weight</div></div>
</div>

I designed a horizontally indicating, non-ratcheting torque wrench with a 3/8-inch square drive. The handle bends under load, and its lateral movement relative to the head indicates the applied torque. I sized the handle for at least 1 inch of deflection at the rated torque while evaluating yield, fracture, and fatigue under fully reversed loading.

<div class="border rounded p-3 my-4">
<a href="#baseline">Baseline</a> · <a href="#design">Design and material</a> · <a href="#finite-element-results">Finite element results</a> · <a href="#matlab">MATLAB</a> · <a href="#reflection">Reflection</a>
</div>

## Baseline

The provided M42 tool-steel baseline uses a 16.00 in lever arm, a 0.450 in bending width, and a 0.500 in thickness. I modeled the handle as a rectangular cantilever with a rigid root. For applied torque $T$, force $F$, lever arm $L$, bending width $h$, and thickness $b$, the nominal beam equations are

$$
F=\frac{T}{L}, \qquad I=\frac{bh^3}{12}, \qquad
\sigma_{\max}=\frac{T(h/2)}{I}, \qquad
\delta_L=\frac{FL^3}{3EI}.
$$

| Result at 600 in·lbf | Hand calculation | ANSYS | Difference |
| --- | ---: | ---: | ---: |
| Maximum tensile handle-axis normal stress | 35.56 ksi | 96.16 ksi | +170.4% |
| Displacement at loaded end | 0.4214 in lateral | 0.4667 in total | +10.8% |

<div class="row g-3 my-2">
  <figure class="col-12"><img class="img-fluid" src="{{ '/assets/wrench/baseline_normalstress.webp' | relative_url }}" alt="Baseline Z normal stress contour with a 96.156 ksi tensile maximum near the drive"><figcaption class="small text-secondary">Baseline handle-axis normal stress. The baseline model uses global Z along the handle.</figcaption></figure>
  <figure class="col-12"><img class="img-fluid" src="{{ '/assets/wrench/baseline_displacement.webp' | relative_url }}" alt="Baseline total deformation with a 0.4667 inch maximum at the loaded end"><figcaption class="small text-secondary">Baseline total deformation at the loaded end.</figcaption></figure>
</div>

The ANSYS peak occurs near the drive-to-handle transition, where the three-dimensional load path and section change produce a local stress concentration. The hand model predicts nominal bending stress for the constant rectangular section. The baseline displacement is closer because it depends on compliance along the full handle. The two displacement quantities also differ: the hand result is lateral displacement and the saved FEM contour reports total displacement magnitude.

In the course hand model, M42 achieves static and fatigue factors of **10.41** and **4.22**, respectively. Its **1.06** crack-growth factor falls below **2.00**, and its deflection falls below **1.00 in**.

## Design

### CAD and geometry iteration

The final CAD uses a **23.00 in lever arm**, a **0.375 × 0.625 in main handle section**, and a **0.750 in wide head**. The head tapers from 0.60 to 1.80 in along the handle. A 0.050 in root fillet blends the 0.375 in square drive into the head. The end face lies 1.00 in beyond the load point, and the body extends 0.50 in behind the drive axis, giving a 24.50 in overall length.

[Download the STEP model]({{ '/assets/wrench/torque_wrench_4340.step' | relative_url }})

For the tapered section, I evaluated local stress using $M(x)=F(L-x)$ and integrated the unit-load expression to calculate deflection.

$$
\sigma(x)=\frac{6F(L-x)}{b h(x)^2}, \qquad
\delta_L=\frac{F}{E}\int_0^L \frac{(L-x)^2}{I(x)}\,dx .
$$

| Lever arm (in) | Deflection (in) | Nominal peak stress (ksi) | Deflection check |
| ---: | ---: | ---: | --- |
| 16 | 0.478 | 36.35 | Below target |
| 20 | 0.786 | 37.27 | Below target |
| 22 | 0.968 | 37.61 | Below target |
| **23** | **1.066** | **37.75** | **Pass** |

The 23 in configuration was the shortest tested length to reach the target. At that length, a uniform section would give 1.263 in of deflection and 40.96 ksi of nominal peak stress. Widening the head and tapering into the slender section brought nominal peak stress down to 37.75 ksi while retaining enough compliance.

### Material selection

AISI 4340 quenched and tempered offered a stronger fracture margin than M42 while retaining enough yield strength for the small drive. A nominal square-drive torsion calculation gives 94.74 ksi equivalent stress, requiring about 189.5 ksi yield strength for a factor of two. The 115 ksi minimum yield strength of 17-4 PH H1100 falls short of that screen. Granta's 217 ksi lower bound for 4340 gives a factor of 2.29 before local geometry is considered.

| 4340 Q&T input | Value used |
| --- | ---: |
| Young’s modulus | 30.5 Msi |
| Poisson’s ratio | 0.33 |
| Yield strength | 217 ksi |
| Fracture toughness | 71.9 ksi√in |
| Fatigue strength at $10^5$ cycles, $R=-1$ | Approximately 104 ksi from the lower Granta curve |
| Density | 0.284 lb/in³ |
| Estimated raw material price | USD 0.63–0.889/lb |

I used the upper modulus and density and the lower strength and toughness values for sizing. The lower fatigue curve is a graphical estimate. Using an assumed 0.040 in edge crack and the course approximation $K_I=1.12\sigma\sqrt{\pi a}$, the nominal handle factors are

| Hand-calculation criterion | Calculated | Required |
| --- | ---: | ---: |
| Yield factor | 5.75 | 2.00 |
| Crack-growth factor | 4.80 | 2.00 |
| Fully reversed fatigue stress factor | 2.75 | 1.50 |

The handle fatigue factor is the ratio of the fatigue strength to the nominal alternating bending stress. Substituting the ANSYS peak axial normal stress gives a factor of **2.33** for that comparison.

## Finite Element Results

<figure>
  <img class="img-fluid border rounded" src="{{ '/assets/wrench/loading_and_supports.png' | relative_url }}" alt="Top view showing clamped square drive and 26.087 pound-force lateral remote load 23 inches away">
  <figcaption class="small text-secondary">Boundary conditions and loading diagram. The upper 0.400 in of the drive is clamped. A deformable remote force scoped to the end face acts at the 23.00 in load station.</figcaption>
</figure>

A **26.087 lbf** force in global +Y at the **23.00 in** station applies **600 in·lbf** about the drive axis. Global X runs along the handle. I compared the axial normal stress with the beam prediction, used von Mises stress for ductile yielding, and evaluated directional deformation in Y at the load point.

| Result at rated torque | Hand calculation | ANSYS |
| --- | ---: | ---: |
| Maximum tensile handle-axis normal stress | 37.75 ksi | **44.615 ksi** |
| Lateral displacement at the load point | 1.066 in | **1.0106 in** |
| Peak equivalent stress | — | **105.83 ksi** |
| Static yield factor from peak equivalent stress | — | **2.05** |
| Load-point sensitivity | 0.001777 in per in·lbf | **0.001684 in per in·lbf** |

<figure>
  <img class="img-fluid border rounded" src="{{ '/assets/wrench/ansys_1_normal.webp' | relative_url }}" alt="4340 wrench X-axis normal stress contour with a peak of 44.615 ksi">
  <figcaption class="small text-secondary">Handle-axis normal stress. The tensile maximum is near the head-to-handle transition.</figcaption>
</figure>

<figure>
  <img class="img-fluid border rounded" src="{{ '/assets/wrench/max_deformation.webp' | relative_url }}" alt="ANSYS Y-directional deformation probe measuring 1.0106 inches at the 23-inch load station">
  <figcaption class="small text-secondary">Y-directional deformation at the load station. The displayed maximum and minimum coincide because the plot is scoped to the sampled location.</figcaption>
</figure>

<details class="border rounded p-3 my-3">
  <summary><strong>Equivalent stress and total deformation contours</strong></summary>
  <figure class="mt-3"><img class="img-fluid" src="{{ '/assets/wrench/ansys_1_equivalent.webp' | relative_url }}" alt="Nominal-mesh equivalent stress contour with a maximum of 105.83 ksi"><figcaption class="small text-secondary">Equivalent stress used for the static yield check.</figcaption></figure>
  <figure><img class="img-fluid" src="{{ '/assets/wrench/ansys_1_deformation.webp' | relative_url }}" alt="Total deformation contour with a maximum of 1.0584 inches at the free end"><figcaption class="small text-secondary">Total deformation peaks at the free end. Sensitivity uses the directional result at the load station.</figcaption></figure>
</details>

FEA gives a peak axial normal stress about **18% higher** than the tapered beam model and a lateral displacement about **5% lower** than the hand estimate. On the solved mesh, the wrench passes the deflection and static yield criteria, with margins of **0.0106 in** and **2.67 ksi**, respectively. The fatigue and fracture factors above characterize the handle. A whole-wrench fatigue pass would require validating the torsion-dominated region with a fatigue model and data appropriate to that stress state.

### Weight, cost, and manufacturing

The CAD solid volume is **6.212 in³**, giving an estimated weight of **1.76 lb**. The net alloy value is **USD 1.11–1.57** at Granta's estimated material rate. A manufactured part would also include stock allowance, machining, heat treatment, surface protection, and calibration. Granta lists 4340 as functionally recyclable and rates its fresh-water resistance as acceptable and salt-water use as limited. Its listed machining speed of **31 sfm** and the corrosion ratings are limits of the selected condition to consider in production.

## MATLAB

The baseline script reproduces the course reference and compares it with the saved ANSYS plots. The design script evaluates the tapered section, the length sweep, material cost, and a preliminary drive stress check.

<details class="border rounded p-3 my-3" markdown="1">
<summary><strong>Baseline hand calculations</strong></summary>

[Download MATLAB file]({{ '/assets/wrench/wrench_baseline.m' | relative_url }})

```matlab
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
```

</details>

<details class="border rounded p-3 my-3" markdown="1">
<summary><strong>Tapered handle design and screening</strong></summary>

[Download MATLAB file]({{ '/assets/wrench/wrench_design.m' | relative_url }})

```matlab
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
```

</details>

## Reflection

### 1. What would I consider before manufacturing and selling it?

The first thing I’d want to know is whether the 23-inch handle is actually comfortable to use. It gives us the deflection we wanted, but that length could be annoying if you’re trying to torque a bolt in a tight space. I’d also check whether the scale is easy to read from a normal working angle, what happens if someone pulls past the rated torque, and whether the finish holds up to greasy hands and a damp toolbox. On the cost side, I’d compare machining it from bar with forging closer to the final shape. The CAD weight tells me how much steel ends up in the wrench. I’d still need to account for the steel we cut away, the machining time, and the cost of calibrating each tool.

### 2. What else would I need to learn to design, cost, and manufacture it?

I know how to size the handle for a target deflection. I’d still need to learn how to turn that deflection into a reading I’d trust. That means designing the indicator, figuring out which tolerances affect the reading, and checking how much it changes depending on where someone grips the wrench. I’d also need to work out the machining and heat-treatment sequence. I’d want to know how much the part moves during heat treatment and which features need to be finished afterward. Once I had that process laid out, I could ask for quotes based on an actual drawing and process plan.

### 3. How would I get that information if my job depended on it?

I’d bring the drawing to a machinist and ask how they’d hold the part, which features would take the longest, and where they’d change the dimensions or tolerances. I’d talk to a calibration lab and ask to see a wrench go through a calibration so I could understand how the test is actually done. I’d also ask the material supplier for fatigue data for the specific heat-treated condition. For the questions that still matter after those conversations, I’d make a prototype, load it in both directions, and compare the readings with what I predicted.

### 4. Why is lifelong learning essential for engineers, and how would I approach it?

One thing I’ve noticed on Cornell Racing is that every time I take on more responsibility, I find out how much I still have to learn. I can be comfortable designing a part in CAD and still have no idea how a machinist would hold it or how we’d tell if it was starting to fail in testing. I expect that to keep happening as I work on bigger systems. The way I learn best is by having a real problem in front of me, taking a first pass at it, and bringing my reasoning to someone with more experience. I want to make a habit of asking *why* they would do it differently, so I can make a better call myself the next time.

## References

1. Cornell University, MAE 3270, *Fall 2026 Design Project* and supporting homeworks 11–13.
2. Ansys Granta EduPack, *Low alloy steel, AISI 4340, quenched & tempered*, material record.
3. Alro Steel, *Metals Guide*, 17-4 PH mechanical properties by heat-treatment condition. [Metals Guide](https://www.alro.com/Resources/WebResources/AlroCom/MetalsGuideCatalog/PDFs/Alro-Metals-Guide-FULL.pdf#page=135)
