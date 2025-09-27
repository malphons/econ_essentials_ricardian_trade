function demo_ricardo()
%% Ricardian Trade: Britain (UK) vs Portugal (PT)
clear; clc;

%--- Technology (unit labor requirements)
aLaborCost_UK = 1.0;  aLW_UK = 2.0;     % Britain
aLC_PT = 0.8;  aLW_PT = 1.1;     % Portugal (absolute advantage in both)

%--- Autarky real wages (in each good) = 1 / unit labor requirement
% UK
wC_aut_UK = 1/aLaborCost_UK;   % cloth units per labor
wW_aut_UK = 1/aLW_UK;   % wine  units per labor
% PT
wC_aut_PT = 1/aLC_PT;
wW_aut_PT = 1/aLW_PT;

%--- Admissible world price interval p = pC/pW (must lie between OCs)
p_min = aLaborCost_UK/aLW_UK;           % 0.5
p_max = aLC_PT/aLW_PT;           % ~0.72727
p_grid = linspace(p_min+1e-4, p_max-1e-4, 400);  % avoid endpoints

%--- Under specialization at each p in (p_min, p_max)
% Normalize pW = 1 => pC = p
% Wages equal price per unit labor of the good actually produced
% UK produces cloth => w_UK = pC / aLC_UK = p / aLC_UK
% PT produces wine  => w_PT = pW / aLW_PT = 1 / aLW_PT

w_UK = p_grid / aLaborCost_UK;          % nominal wage in UK
w_PT = 1 / aLW_PT * ones(size(p_grid));  % nominal wage in PT (constant across p)

% Real wages of interest:
% UK in wine: w_UK / pW = w_UK (since pW = 1)
wW_trade_UK = w_UK;              % increases linearly with p
% PT in cloth: w_PT / pC = (1/aLW_PT) / p
wC_trade_PT = (1 / aLW_PT) ./ p_grid;

%--- Pick an example price p=0.60
p0 = 0.60;
wW_trade_UK_p0 = (p0 / aLaborCost_UK);             % UK real wage in wine at p0
wC_trade_PT_p0 = (1 / aLW_PT) / p0;         % PT real wage in cloth at p0

%--- Plot
figure('Color','w'); 
tiledlayout(1,2,'Padding','compact','TileSpacing','compact');

% Panel 1: UK real wage in wine vs p
nexttile; 
plot(p_grid, wW_trade_UK, 'LineWidth', 2); hold on;
yline(wW_aut_UK, '--', 'Autarky (UK in wine)', 'LabelHorizontalAlignment','left');
plot(p0, wW_trade_UK_p0, 'o', 'MarkerSize', 7, 'LineWidth', 1.5);
xlabel('World relative price p = p_C/p_W');
ylabel('UK real wage in wine (units of W per labor)');
title('Britain: Gains in Wine Purchasing Power');
grid on;

% Panel 2: PT real wage in cloth vs p
nexttile;
plot(p_grid, wC_trade_PT, 'LineWidth', 2); hold on;
yline(wC_aut_PT, '--', 'Autarky (PT in cloth)', 'LabelHorizontalAlignment','left');
plot(p0, wC_trade_PT_p0, 'o', 'MarkerSize', 7, 'LineWidth', 1.5);
xlabel('World relative price p = p_C/p_W');
ylabel('Portugal real wage in cloth (units of C per labor)');
title('Portugal: Gains in Cloth Purchasing Power');
grid on;

sgtitle(sprintf('Ricardian Trade Sensitivities: p \\in (%.3f, %.3f)', p_min, p_max));

%--- Console validation
fprintf('Admissible p in (%.6f, %.6f)\n', p_min, p_max);
fprintf('At p = %.2f:\n', p0);
fprintf('  UK real wage in wine: trade = %.3f vs autarky = %.3f\n', wW_trade_UK_p0, wW_aut_UK);
fprintf('  PT real wage in cloth: trade = %.3f vs autarky = %.3f\n', wC_trade_PT_p0, wC_aut_PT);
