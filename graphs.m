clear
clc
close all
%%
yx=[0.741349282	0.059898142
0.746891457	0.076733794
0.729514825	0.012270093
0.728653869	0.035506688];
yx1=[0.668755727	0.035506688
0.668755727	0.080969063
0.668145878	0.148845628
0.575364145	0.012270093];
yx15=[0.6887	0.0355
0.678755727	0.090969063
0.7181528	0.128845628
0.6487976	0.022270093];
yxref=[0.7	-0.3
0.58	-0.2
0.43	-0.1
0.33	0
0.36	0.1
0.455	0.2
0.54	0.3
0.62	0.4];
%%
yx2=[0.508575904	0.011173301
0.467190688	0.011173301
0.521998924	-0.011299555
0.550046337	-0.022472856];
yx3=[0.48117693	0.033152207
0.521998924	0.011173301
0.567190688	-0.011299555];
yxref1=[0.7	-0.3
0.58	-0.2
0.43	-0.1
0.33	0
0.36	0.1
0.455	0.2
0.54	0.3
0.62	0.4];
%%
yx4=[0.628792867	0.110099861
0.619623983	0.075614123
0.657879042	0.038839833
0.595415692	0.039127694
0.663948026	0.007168489];
yx5=[0.711058107	0.080969063
0.707535918	0.105360516
0.747214402	0.012270093
0.723544658	0.059898142];
yxref2=[0.7	-0.3
0.58	-0.2
0.43	-0.1
0.33	0
0.36	0.1
0.455	0.2
0.54	0.3
0.62	0.4];
yx6=[0.668755727	0.035506688
0.705123372	0.011976191
0.668755727	0.080969063
0.575364145	0.012270093];
yx7=[0.508575904	0.011173301
0.467190688	0.011173301
0.550046337	0.045462374
0.550046337	0.062472856];
yx8=[0.01	0.36
0.016	0.38
0.036	0.39
0.051	0.4];
yxref3=[0.7	-0.3
0.58	-0.2
0.43	-0.1
0.33	0
0.36	0.1
0.455	0.2
0.54	0.3
0.62	0.4];
%% diameter
f = fit(yxref(:,2), yxref(:,1), 'poly3');
xhat   = linspace(min(yxref(:,2)), max(yxref(:,2)), 1000);
yhat = f(xhat);
%% feedrate
f = fit(yxref1(:,2), yxref1(:,1), 'poly3');
xhat1   = linspace(min(yxref1(:,2)), max(yxref1(:,2)), 1000);
yhat1 = f(xhat1);
%% spindle
f = fit(yxref2(:,2), yxref2(:,1), 'poly3');
xhat2   = linspace(min(yxref2(:,2)), max(yxref2(:,2)), 1000);
yhat2 = f(xhat2);
%% step size
f = fit(yxref3(:,2), yxref3(:,1), 'poly3');
xhat3   = linspace(min(yxref3(:,2)), max(yxref3(:,2)), 1000);
yhat3 = f(xhat3);
%%
figure('Color','w','Position',[100 100 1200 900]);
%% ========== SUBPLOT 1: Diameter ==========
subplot(2,2,1)
hold on; box on;

h1 = plot(yx(:,2), yx(:,1), 'rs', ...
    'MarkerFaceColor','r', 'MarkerSize',9);
h2 = plot(yx15(:,2), yx15(:,1), 'mo', ...
    'MarkerFaceColor','m', 'MarkerSize',9);
h3 = plot(yx1(:,2), yx1(:,1), 'bv', ...
    'MarkerFaceColor','b', 'MarkerSize',9);
h4 = plot(xhat, yhat, 'b-', 'LineWidth',2);
h5 = xline(0,'k','LineWidth',3);

grid minor
title('Effect of Diameter','FontSize',11,'FontWeight','bold')
xlabel('Minor Strain'); ylabel('Major Strain')
legend([h1 h2 h3 h4 h5], ...
    {'10 mm','15 mm','20 mm','Analytic','Zero Minor Strain'}, ...
    'Location','best','FontSize',8)
set(gca,'FontSize',9,'LineWidth',1.1)

%% ========== SUBPLOT 2: Feed Rate ==========
subplot(2,2,2)
hold on; box on;

h1 = plot(yx2(:,2), yx2(:,1), 'rs', ...
    'MarkerFaceColor','r', 'MarkerSize',9);
h2 = plot(yx3(:,2), yx3(:,1), 'mo', ...
    'MarkerFaceColor','m', 'MarkerSize',9);
h3 = plot(xhat1, yhat1, 'b-', 'LineWidth',2);
h4 = xline(0,'k','LineWidth',3);

grid minor
title('Effect of Feed Rate','FontSize',11,'FontWeight','bold')
xlabel('Minor Strain'); ylabel('Major Strain')
legend([h1 h2 h3 h4], ...
    {'500 mm/min','2000 mm/min','Analytic','Zero Minor Strain'}, ...
    'Location','best','FontSize',8)
set(gca,'FontSize',9,'LineWidth',1.1)

%% ========== SUBPLOT 3: Spindle Speed ==========
yx_3000=[0.741058107	0.082969063
0.737535918	0.105360516
0.79372144	0.012270093
0.762354466	0.039898142];
subplot(2,2,3)
hold on; box on;

h1 = plot(yx4(:,2), yx4(:,1), 'rs', ...
    'MarkerFaceColor','r', 'MarkerSize',9);
h2 = plot(yx5(:,2), yx5(:,1), 'mo', ...
    'MarkerFaceColor','m', 'MarkerSize',9);
h3 = plot(yx_3000(:,2), yx_3000(:,1), 'kp', ...
    'MarkerFaceColor','k', 'MarkerSize',9);
h4 = plot(xhat2, yhat2, 'b-', 'LineWidth',2);
h5 = xline(0,'k','LineWidth',3);

grid minor
title('Effect of Spindle Speed','FontSize',11,'FontWeight','bold')
xlabel('Minor Strain'); ylabel('Major Strain')
legend([h1 h2 h3 h4 h5], ...
    {'300 rpm','1650 rpm','3000 rpm','Analytic','Zero Minor Strain'}, ...
    'Location','best','FontSize',8)
set(gca,'FontSize',9,'LineWidth',1.1)

%% ========== SUBPLOT 4: Step Size ==========
subplot(2,2,4)
hold on; box on;

h1 = plot(yx6(:,2), yx6(:,1), 'rs', ...
    'MarkerFaceColor','r', 'MarkerSize',9);
h2 = plot(yx7(:,2), yx7(:,1), 'mo', ...
    'MarkerFaceColor','m', 'MarkerSize',9);
h3 = plot(yx8(:,1), yx8(:,2), 'kp', ...
    'MarkerFaceColor','k', 'MarkerSize',9);
h4 = plot(xhat3, yhat3, 'b-', 'LineWidth',2);
h5 = xline(0,'k','LineWidth',3);

grid minor
title('Effect of Step Size','FontSize',11,'FontWeight','bold')
xlabel('Minor Strain'); ylabel('Major Strain')
legend([h1 h2 h3 h4 h5], ...
    {'0.5 mm','0.75 mm','1 mm','Analytic','Zero Minor Strain'}, ...
    'Location','best','FontSize',8)
set(gca,'FontSize',9,'LineWidth',1.1)

%% ========== GLOBAL TITLE ==========
sgtitle('Forming Limit Diagram – Effect of Process Parameters', ...
    'FontSize',14,'FontWeight','bold');
