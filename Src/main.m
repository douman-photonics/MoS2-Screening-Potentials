
clc;
clear;
close all;

%% =========================================================
%  PROJECT PATH CONFIGURATION
% ==========================================================

project_dir = fileparts(fileparts(mfilename('fullpath')));

src_dir     = fullfile(project_dir, 'Src');
results_dir = fullfile(project_dir, 'Results');

addpath(src_dir);
addpath(fullfile(src_dir, 'potentials'));

if ~exist(results_dir, 'dir')
    mkdir(results_dir);
end

%% =========================================================
%  MONOLAYER MoS2 SCREENING POTENTIAL STUDY
% ==========================================================

fprintf('\n');
fprintf('============================================\n');
fprintf('     MoS2 SCREENING POTENTIAL SIMULATION\n');
fprintf('============================================\n');

%% Load parameters

p = parameters();

fprintf('\nMaterial: %s\n', p.material);
fprintf('Dielectric constant: %.3f\n', p.kappa);
fprintf('Radial range: %.3f - %.3f nm\n', ...
    p.r_min, p.r_max);

%% =========================================================
%  1. CALCULATE INTERACTION POTENTIALS
% ==========================================================

V_coulomb = coulomb_potential( ...
    p.r, p.kappa, p.coulomb_constant);

V_keldysh = keldysh_potential( ...
    p.r, p.kappa, p.r0, p.coulomb_constant);

V_TF = thomas_fermi_potential( ...
    p.r, p.kappa, p.qTF, p.coulomb_constant);

%% =========================================================
%  2. COULOMB vs RYTOVA-KELDYSH POTENTIAL
% ==========================================================

figure('Color','w','Position',[100 100 1000 650]);

ax_main = axes;
hold(ax_main, 'on');

plot(ax_main, p.r, V_coulomb, ...
    'k-', 'LineWidth', 2, ...
    'DisplayName', 'Coulomb');

plot(ax_main, p.r, V_keldysh, ...
    'r--', 'LineWidth', 2, ...
    'DisplayName', 'Rytova-Keldysh');

xlabel(ax_main, 'Electron-hole separation, r (nm)');
ylabel(ax_main, 'Potential energy, V(r) (eV)');

title(ax_main, ...
    'Coulomb vs Rytova-Keldysh Potential in MoS_2');

legend(ax_main, 'Location','southoutside', ...
    'Orientation','horizontal');

grid(ax_main, 'on');
box(ax_main, 'on');

set(ax_main, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

% Inset: Short-range magnification

ax_inset = axes('Position',[0.54 0.48 0.32 0.32]);
hold(ax_inset, 'on');

plot(ax_inset, p.r, V_coulomb, ...
    'k-', 'LineWidth', 1.5);

plot(ax_inset, p.r, V_keldysh, ...
    'r--', 'LineWidth', 1.5);

xlim(ax_inset, [0 5]);
ylim(ax_inset, [-2.5 0]);

xlabel(ax_inset, 'r (nm)', 'FontSize',9);
ylabel(ax_inset, 'V(r) (eV)', 'FontSize',9);

title(ax_inset, 'Short-Range Magnification', ...
    'FontSize',10, 'FontWeight','bold');

grid(ax_inset, 'on');
box(ax_inset, 'on');

set(ax_inset, ...
    'FontName','Times New Roman', ...
    'FontSize',9, ...
    'LineWidth',1);

exportgraphics(gcf, ...
    fullfile(results_dir,'02_Coulomb_vs_Keldysh.png'), ...
    'Resolution',300);

%% =========================================================
%  3. THREE-MODEL POTENTIAL COMPARISON
% ==========================================================

figure('Color','w','Position',[100 100 1000 650]);

ax_main = axes;
hold(ax_main, 'on');

plot(ax_main, p.r, V_coulomb, ...
    'k-', 'LineWidth', 2, ...
    'DisplayName', 'Coulomb');

plot(ax_main, p.r, V_keldysh, ...
    'r--', 'LineWidth', 2, ...
    'DisplayName', 'Rytova-Keldysh');

plot(ax_main, p.r, V_TF, ...
    'b-.', 'LineWidth', 2, ...
    'DisplayName', 'Thomas-Fermi');

xlabel(ax_main, 'Electron-hole separation, r (nm)');
ylabel(ax_main, 'Potential energy, V(r) (eV)');

title(ax_main, ...
    'Comparison of Screening Models in Monolayer MoS_2');

legend(ax_main, 'Location','southoutside', ...
    'Orientation','horizontal');

grid(ax_main, 'on');
box(ax_main, 'on');

set(ax_main, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

% Inset: Short-range magnification

ax_inset = axes('Position',[0.54 0.48 0.32 0.32]);
hold(ax_inset, 'on');

plot(ax_inset, p.r, V_coulomb, ...
    'k-', 'LineWidth', 1.5);

plot(ax_inset, p.r, V_keldysh, ...
    'r--', 'LineWidth', 1.5);

plot(ax_inset, p.r, V_TF, ...
    'b-.', 'LineWidth', 1.5);

xlim(ax_inset, [0 6]);
ylim(ax_inset, [-2.5 0]);

xlabel(ax_inset, 'r (nm)', 'FontSize',9);
ylabel(ax_inset, 'V(r) (eV)', 'FontSize',9);

title(ax_inset, 'Short-Range Magnification', ...
    'FontSize',10, 'FontWeight','bold');

grid(ax_inset, 'on');
box(ax_inset, 'on');

set(ax_inset, ...
    'FontName','Times New Roman', ...
    'FontSize',9, ...
    'LineWidth',1);

exportgraphics(gcf, ...
    fullfile(results_dir,'06_Three_Model_Comparison.png'), ...
    'Resolution',300);

%% =========================================================
%  4. COULOMB POTENTIAL AND NUMERICAL VALUES
% ==========================================================

fprintf('\nPotential values (Coulomb model):\n');

r_eval_coulomb = [1, 2, 5];

for i = 1:length(r_eval_coulomb)

    V_eval = coulomb_potential( ...
        r_eval_coulomb(i), p.kappa, p.coulomb_constant);

    fprintf('V(%.0f nm) = %.6f eV\n', ...
        r_eval_coulomb(i), V_eval);
end

figure('Color','w','Position',[100 100 850 550]);

plot(p.r, V_coulomb, 'k-', 'LineWidth', 2);

xlabel('Electron-hole separation, r (nm)');
ylabel('Potential energy, V(r) (eV)');

title('Coulomb Interaction Potential in Monolayer MoS_2');

grid on;
box on;

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

exportgraphics(gcf, ...
    fullfile(results_dir,'01_Coulomb_Potential.png'), ...
    'Resolution',300);

% Save Coulomb numerical data

coulomb_data = table(p.r(:), V_coulomb(:), ...
    'VariableNames', {'Distance_nm','Potential_eV'});

writetable(coulomb_data, ...
    fullfile(results_dir,'01_Coulomb_Data.csv'));

%% =========================================================
%  5. KELDYSH LONG-RANGE VALIDATION
% ==========================================================

r_test = 1000;

V_RK_long = keldysh_potential( ...
    r_test, p.kappa, p.r0, p.coulomb_constant);

V_C_long = coulomb_potential( ...
    r_test, p.kappa, p.coulomb_constant);

relative_error = abs(V_RK_long - V_C_long) / abs(V_C_long);

fprintf('\nKELDYSH LONG-RANGE VALIDATION\n');
fprintf('--------------------------------------------\n');
fprintf('Rytova-Keldysh potential : %.8e eV\n', V_RK_long);
fprintf('Coulomb potential        : %.8e eV\n', V_C_long);
fprintf('Relative error           : %.8e\n', relative_error);

%% =========================================================
%  6. SHORT-RANGE POTENTIAL ANALYSIS
% ==========================================================

r_zoom = logspace(-3, 0, 500);

V_K_zoom = keldysh_potential( ...
    r_zoom, p.kappa, p.r0, p.coulomb_constant);

V_C_zoom = coulomb_potential( ...
    r_zoom, p.kappa, p.coulomb_constant);

% Rytova-Keldysh short-range plot

figure('Color','w','Position',[100 100 850 550]);

semilogx(r_zoom, V_K_zoom, 'r-', 'LineWidth', 2);

xlabel('Electron-hole separation, r (nm)');
ylabel('V_{RK}(r) (eV)');

title('Short-Range Rytova-Keldysh Potential');

grid on;
box on;

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

exportgraphics(gcf, ...
    fullfile(results_dir,'04_Keldysh_Short_Range.png'), ...
    'Resolution',300);

% Coulomb short-range plot

figure('Color','w','Position',[100 100 850 550]);

semilogx(r_zoom, V_C_zoom, 'k-', 'LineWidth', 2);

xlabel('Electron-hole separation, r (nm)');
ylabel('V_C(r) (eV)');

title('Short-Range Coulomb Potential');

grid on;
box on;

set(gca, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

exportgraphics(gcf, ...
    fullfile(results_dir,'05_Coulomb_Short_Range.png'), ...
    'Resolution',300);

%% =========================================================
%  7. KELDYSH SHORT-RANGE ASYMPTOTIC VALIDATION
% ==========================================================

gamma_E = 0.5772156649;

r_short = [0.02, 0.01, 0.005, 0.002];

V_RK_short = keldysh_potential( ...
    r_short, p.kappa, p.r0, p.coulomb_constant);

x_short = p.kappa .* r_short ./ p.r0;

V_asymptotic = -(p.coulomb_constant/p.r0) .* ...
    (log(2 ./ x_short) - gamma_E);

fprintf('\nKELDYSH SHORT-RANGE VALIDATION\n');
fprintf('--------------------------------------------------\n');
fprintf(' r (nm)       Numerical (eV)      Asymptotic (eV)\n');
fprintf('--------------------------------------------------\n');

for i = 1:length(r_short)

    fprintf('%8.4f     %14.8f      %14.8f\n', ...
        r_short(i), V_RK_short(i), V_asymptotic(i));
end

fprintf('--------------------------------------------------\n');

%% =========================================================
%  8. THOMAS-FERMI ZERO-SCREENING VALIDATION
% ==========================================================

V_TF_zero = thomas_fermi_potential( ...
    p.r, p.kappa, 0, p.coulomb_constant);

TF_error = max(abs(V_TF_zero - V_coulomb));

fprintf('\nTHOMAS-FERMI VALIDATION\n');
fprintf('--------------------------------------------\n');
fprintf('Maximum absolute error: %.8e eV\n', TF_error);
fprintf('--------------------------------------------\n');

%% =========================================================
%  9. THOMAS-FERMI SCREENING PARAMETER SWEEP
% ==========================================================

qTF_values = [0.05, 0.10, 0.30, 0.50, 1.00];

figure('Color','w','Position',[100 100 1000 650]);

ax_main = axes;
hold(ax_main, 'on');

V_TF_sweep = zeros(length(qTF_values), length(p.r));

for i = 1:length(qTF_values)

    V_TF_sweep(i,:) = thomas_fermi_potential( ...
        p.r, p.kappa, qTF_values(i), p.coulomb_constant);

    plot(ax_main, p.r, V_TF_sweep(i,:), ...
        'LineWidth',1.8, ...
        'DisplayName',sprintf('q_{TF} = %.2f nm^{-1}', ...
        qTF_values(i)));
end

xlabel(ax_main, 'Electron-hole separation, r (nm)');
ylabel(ax_main, 'Potential energy, V(r) (eV)');

title(ax_main, 'Effect of Thomas-Fermi Screening Strength');

legend(ax_main, 'Location','southoutside', ...
    'Orientation','horizontal');

grid(ax_main, 'on');
box(ax_main, 'on');

set(ax_main, ...
    'FontName','Times New Roman', ...
    'FontSize',13, ...
    'LineWidth',1.1);

% Inset: Short-range magnification

ax_inset = axes('Position',[0.54 0.48 0.32 0.32]);
hold(ax_inset, 'on');

for i = 1:length(qTF_values)

    plot(ax_inset, p.r, V_TF_sweep(i,:), ...
        'LineWidth',1.5, ...
        'HandleVisibility','off');
end

xlim(ax_inset, [0 2.5]);
ylim(ax_inset, [-4 0]);

xlabel(ax_inset, 'r (nm)', 'FontSize',9);
ylabel(ax_inset, 'V(r) (eV)', 'FontSize',9);

title(ax_inset, 'Short-Range Magnification', ...
    'FontSize',10, 'FontWeight','bold');

grid(ax_inset, 'on');
box(ax_inset, 'on');

set(ax_inset, ...
    'FontName','Times New Roman', ...
    'FontSize',9, ...
    'LineWidth',1);

exportgraphics(gcf, ...
    fullfile(results_dir,'07_Thomas_Fermi_Parameter_Sweep.png'), ...
    'Resolution',300);

%% =========================================================
%  10. THOMAS-FERMI NUMERICAL PARAMETER ANALYSIS
% ==========================================================

r_eval = [1, 2, 5];

fprintf('\nTHOMAS-FERMI PARAMETER ANALYSIS\n');
fprintf('-----------------------------------------------\n');
fprintf('qTF (nm^-1)     V(1nm)       V(2nm)       V(5nm)\n');
fprintf('-----------------------------------------------\n');

for i = 1:length(qTF_values)

    V_eval = thomas_fermi_potential( ...
        r_eval, p.kappa, qTF_values(i), p.coulomb_constant);

    fprintf('%8.2f      %10.6f   %10.6f   %10.6f\n', ...
        qTF_values(i), V_eval(1), V_eval(2), V_eval(3));
end

fprintf('-----------------------------------------------\n');

%% =========================================================
%  11. SAVE COMBINED NUMERICAL DATA
% ==========================================================

all_data = table( ...
    p.r(:), ...
    V_coulomb(:), ...
    V_keldysh(:), ...
    V_TF(:), ...
    'VariableNames', { ...
    'Distance_nm', ...
    'Coulomb_eV', ...
    'Keldysh_eV', ...
    'ThomasFermi_eV'});

writetable(all_data, ...
    fullfile(results_dir,'06_Three_Model_Data.csv'));

%% =========================================================
%  12. FINAL STATUS
% ==========================================================

fprintf('\n');
fprintf('============================================\n');
fprintf('       SIMULATION COMPLETED SUCCESSFULLY\n');
fprintf('============================================\n');
fprintf('Results saved in:\n%s\n', results_dir);
fprintf('============================================\n');
