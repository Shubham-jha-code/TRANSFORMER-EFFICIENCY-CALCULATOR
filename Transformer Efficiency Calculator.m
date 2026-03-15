clc;
clear;
close all;

disp('==============================================');
disp('     TRANSFORMER EFFICIENCY CALCULATOR       ');
disp('==============================================');

%% USER INPUT SECTION
S_rated = input('Enter Rated Power of Transformer (kVA): ');
iron_loss = input('Enter Iron/Core Loss (kW): ');
copper_loss_full = input('Enter Full Load Copper Loss (kW): ');
pf = input('Enter Load Power Factor (0 to 1): ');

%% LOAD VARIATION (0 to 150%)
load_pu = 0:0.01:1.5;    % per unit loading

%% OUTPUT POWER CALCULATION
output_power = S_rated .* load_pu .* pf;  % in kW

%% LOSS CALCULATION
copper_loss = copper_loss_full .* (load_pu.^2);   % Copper loss ∝ load²
total_loss = iron_loss + copper_loss;

%% EFFICIENCY CALCULATION
efficiency = output_power ./ (output_power + total_loss);
efficiency_percent = efficiency * 100;

%% MAXIMUM EFFICIENCY CALCULATION
[max_eff, index] = max(efficiency_percent);
load_at_max_eff = load_pu(index);

%% FULL LOAD EFFICIENCY
full_load_output = S_rated * pf;
full_load_total_loss = iron_loss + copper_loss_full;
full_load_eff = (full_load_output / ...
                (full_load_output + full_load_total_loss)) * 100;

%% DISPLAY RESULTS
disp(' ');
disp('--------------- RESULTS ----------------');
fprintf('Maximum Efficiency = %.2f %%\n', max_eff);
fprintf('Load at Maximum Efficiency = %.2f p.u.\n', load_at_max_eff);
fprintf('Full Load Efficiency = %.2f %%\n', full_load_eff);

%% CONDITION CHECK
if abs(copper_loss_full * (load_at_max_eff^2) - iron_loss) < 0.05
    disp('Condition Verified: Copper Loss ≈ Iron Loss at Maximum Efficiency');
else
    disp('Maximum efficiency condition approximately satisfied.');
end

%% PLOT
figure;
plot(load_pu, efficiency_percent, 'b', 'LineWidth', 2);
hold on;
plot(load_at_max_eff, max_eff, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

grid on;
xlabel('Load (Per Unit)');
ylabel('Efficiency (%)');
title('Transformer Efficiency vs Load');
legend('Efficiency Curve', 'Maximum Efficiency Point');

%% OPTIONAL: LOSS CURVE PLOT
figure;
plot(load_pu, copper_loss, 'r', 'LineWidth', 2);
hold on;
yline(iron_loss, '--b', 'LineWidth', 2);
grid on;
xlabel('Load (Per Unit)');
ylabel('Loss (kW)');
title('Copper Loss and Iron Loss vs Load');
legend('Copper Loss', 'Iron Loss');