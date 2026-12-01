
function V = thomas_fermi_potential(r, kappa, qTF, C)
% THOMAS_FERMI_POTENTIAL
% Two-dimensional Thomas-Fermi screened Coulomb potential.
%
% V(r) = -(C/kappa) * [1/r - pi*qTF/2*(H0-Y0)]
%
% Inputs:
%   r     : Separation (nm)
%   kappa : Environmental dielectric constant
%   qTF   : 2D Thomas-Fermi screening wavevector (nm^-1)
%   C     : Coulomb constant (eV.nm)
%
% Output:
%   V     : Potential energy (eV)

    if any(r <= 0, 'all')
        error('Distance r must be strictly positive.');
    end

    if kappa <= 0 || qTF < 0
        error('Invalid screening parameters.');
    end

    % Zero screening limit
    if qTF == 0
        V = -C ./ (kappa .* r);
        return;
    end

    x = qTF .* r;

    % Struve function H0
    H0 = arrayfun(@struve_H0, x);

    % Bessel function Y0
    Y0 = bessely(0, x);

    % 2D Thomas-Fermi potential
    V = -(C/kappa) .* ...
        (1./r - (pi*qTF/2).*(H0-Y0));

end


function H = struve_H0(x)
% Numerical Struve function H0(x)

    integrand = @(theta) sin(x.*sin(theta));

    H = (2/pi)*integral(integrand, 0, pi/2, ...
        'RelTol', 1e-10, ...
        'AbsTol', 1e-12);

end
