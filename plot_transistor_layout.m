function plot_transistor_layout(gate_spacing, wire_width, wire_length)
    % Create figure with white background
    figure('Name', 'Optimized Transistor Layout', 'Color', 'white');
    hold on;
    axis equal;
    grid on;
    xlabel('X Position (nm)');
    ylabel('Y Position (nm)');
    title(sprintf('Optimized Layout (Spacing=%dnm, Wire=%dnm/%dum)', ...
        gate_spacing, wire_width, wire_length));
    
    %% --- Draw Transistor Gates ---
    num_gates = 3;
    gate_length = 100; % nm
    for i = 1:num_gates
        % Draw gate (dark gray rectangle)
        rectangle('Position', ...
            [(i-1)*(gate_length + gate_spacing), 0, gate_length, 20], ...
            'FaceColor', [0.3 0.3 0.3], 'EdgeColor', 'none');
        
        % Label gates
        text((i-1)*(gate_length + gate_spacing) + gate_length/2, 30, ...
            sprintf('Gate %d', i), 'FontSize', 9, 'HorizontalAlignment', 'center');
    end
    
    %% --- Draw Optimized Interconnect ---
    wire_y = -40; % nm (position below gates)
    plot([0, num_gates*(gate_length + gate_spacing)], [wire_y, wire_y], ...
        'Color', [0 0.7 0], 'LineWidth', max(1, wire_width/8)); % Scaled wire thickness
    
    %% --- Annotations ---
    % Wire specs
    text(mean(xlim), wire_y - 25, ...
        sprintf('Optimized Wire (Width=%dnm, Length=%dum)', wire_width, wire_length), ...
        'Color', [0 0.5 0], 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    
    % Performance gains
    text(mean(xlim), -100, ...
        {sprintf('Density Improvement: +%.0f%%', (200-gate_spacing)/200*100), ...
         sprintf('Resistance Reduction: %.0fΩ → %.0fΩ', ...
         0.1*(100/50), 0.1*(wire_length/wire_width))}, ...
        'FontSize', 9, 'Color', [0 0.5 0], 'HorizontalAlignment', 'center');
    
    %% --- Formatting ---
    set(gca, 'FontSize', 9);
    set(gcf, 'Position', [100 100 800 400]);
    hold off;
end