function [r, T, dTdr] = solve_bvp5c(n_points, bc_type, params)
    r_mesh = linspace(1, 2, n_points);
    
    solinit = bvpinit(r_mesh, [50; 0]);
    
    if nargin < 2 || strcmp(bc_type, 'fixed')
        sol = bvp5c(@ode_func, @bc_fixed, solinit);
    else
        k = params.k;
        h = params.h;
        T_a = params.T_a;
        sol = bvp5c(@ode_func, @(ya, yb) bc_convection(ya, yb, k, h, T_a), solinit);
    end
    
    r = sol.x;
    T = sol.y(1, :);
    dTdr = sol.y(2, :);
end

function dydr = ode_func(r, y)
    dydr = [y(2); -y(2)/r];
end

function res = bc_fixed(ya, yb)
    res = [ya(1) - 100; yb(1) - 0];
end

function res = bc_convection(ya, yb, k, h, T_a)
    res = [ya(1) - 100; yb(2) + (h/k)*(yb(1) - T_a)];
end


