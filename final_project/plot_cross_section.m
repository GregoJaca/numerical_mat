function plot_cross_section(r_vals, T_vals, title_text)
    n_theta = 100;
    n_r = length(r_vals);
    
    theta = linspace(0, 2*pi, n_theta);
    [R, Theta] = meshgrid(r_vals, theta);
    T_grid = repmat(T_vals, n_theta, 1);
    
    [X, Y] = pol2cart(Theta, R);
    
    figure('Position', [100, 100, 600, 550]);
    surf(X, Y, T_grid, 'EdgeColor', 'none');
    view(2);
    axis equal;
    colormap(jet);
    colorbar;
    xlabel('x (m)');
    ylabel('y (m)');
    title(title_text);
    set(gca, 'FontSize', 11);
    
    hold on;
    theta_circle = linspace(0, 2*pi, 100);
    plot3(cos(theta_circle), sin(theta_circle), max(T_vals)*ones(size(theta_circle)), 'k-', 'LineWidth', 2);
    plot3(2*cos(theta_circle), 2*sin(theta_circle), max(T_vals)*ones(size(theta_circle)), 'k-', 'LineWidth', 2);
    hold off;
end


