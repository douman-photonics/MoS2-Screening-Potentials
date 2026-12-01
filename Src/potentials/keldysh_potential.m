
function V = keldysh_potential(r, kappa, r0, C)
% KELDYSH_POTENTIAL
% Rytova-Keldysh electron-hole interaction potential.
%
% V(r) = -pi*C/(2*r0) * [H0(x) - Y0(x)]
% x = kappa*r/r0
%
% Struve H0 is evaluated using numerical integration.
% No additional MATLAB toolbox is required.
%
% Inputs:
%   r     : Electron-hole separation (nm)
%   kappa : Effective environmental dielectric constant
%   r0    : Intrinsic screening length (nm)
%   C     : Coulomb constant (eV.nm)
%
% Output:
%   V     : Potential energy (eV)

    if any(r <= 0, 'all')
        error('Distance r must be strictly positive.');
    end

    if kappa <= 0 || r0 <= 0
        error('kappa and r0 must be positive.');
    end

    % Dimensionless argument
    x = kappa .* r ./ r0;

    % Calculate Struve function H0 numerically
    H0 = arrayfun(@struve_H0_numerical, x);

    % Bessel function of the second kind
    Y0 = bessely(0, x);

    % Rytova-Keldysh potential
    V = -(pi*C/(2*r0)) .* (H0 - Y0);

end


function H = struve_H0_numerical(x)
% Numerical evaluation of Struve function H0(x)
%
% H0(x) = (2/pi)*integral_0^(pi/2) sin(x*sin(theta)) dtheta

    integrand = @(theta) sin(x .* sin(theta));

    H = (2/pi) * integral(integrand, 0, pi/2, ...
        'RelTol', 1e-10, ...
        'AbsTol', 1e-12);

end
