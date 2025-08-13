% ===== MAIN GA OPTIMIZATION SCRIPT WITH LAYOUT PLOTTING =====
clearvars; close all; clc;

% --- Design Variables (Lower/Upper Bounds) ---
% [gate_spacing (nm), wire_width (nm), wire_length (um)]
lb = [45,  50,  1];   % FreePDK45 minimums
ub = [200, 200, 100]; % Practical maxima

% --- GA Options ---
opts = optimoptions('ga', ...
    'PopulationSize', 50, ...
    'MaxGenerations', 100, ...
    'FunctionTolerance', 1e-6, ...
    'PlotFcn', {@gaplotbestf, @gaplotdistance}, ...
    'Display', 'iter');

% --- Run GA Optimization ---
nvars = 3; % Number of variables
[x_opt, fval] = ga(@constraint_and_objective, nvars, [], [], [], [], lb, ub, [], opts);

% --- Display Results ---
disp('=== Optimal Design ===');
disp(['Gate Spacing: ', num2str(x_opt(1)), ' nm']);
disp(['Wire Width:   ', num2str(x_opt(2)), ' nm']);
disp(['Wire Length:  ', num2str(x_opt(3)), ' um']);
disp(['Die Area Cost: ', num2str(fval)]);

% --- Plot Transistor Layout in a New Figure Tab ---
plot_transistor_layout(x_opt(1), x_opt(2), x_opt(3));

% --- Save Results ---
save('optimal_design.mat', 'x_opt', 'fval');