function p = parameters()
% PARAMETERS
% Physical and numerical parameters for screening simulations
% Material: Monolayer MoS2

    % Fundamental constants
    p.e = 1.602176634e-19;       % Elementary charge (C)
    p.epsilon0 = 8.8541878128e-12; % Vacuum permittivity (F/m)

    % Coulomb constant in convenient units
    p.coulomb_constant = 1.43996448; % eV.nm

    % Environmental dielectric constant
    p.kappa = 2.45;

    % Radial distance grid
    p.r_min = 0.02;              % nm
    p.r_max = 20.0;               % nm
    p.Nr = 500;

    p.r = linspace(p.r_min, p.r_max, p.Nr);

    % Material information
    p.material = 'Monolayer MoS2';

    % Output directory
    p.output_dir = 'Results';
    % Rytova-Keldysh screening parameters
    p.r0 = 4.50;     % Intrinsic screening length (nm)
        % 2D Thomas-Fermi screening parameter
    p.qTF = 0.30;   % Screening wavevector (nm^-1)
end