function V = coulomb_potential(r, kappa, C)
% COULOMB_POTENTIAL
% Calculates the attractive electron-hole Coulomb potential.
%
% Inputs:
%   r     - Electron-hole separation (nm)
%   kappa - Effective environmental dielectric constant
%   C     - Coulomb constant (eV.nm)
%
% Output:
%   V     - Potential energy (eV)

    if any(r <= 0)
        error('Distance r must be strictly positive.');
    end

    if kappa <= 0
        error('Dielectric constant must be positive.');
    end

    V = -C ./ (kappa .* r);

end