function plot_non_optimized_layout()
    % Non-optimized parameters (worst-case scenario)
    gate_spacing = 200; % nm (max spacing = worst density)
    wire_width = 50;    % nm (min width = worst resistance)
    wire_length = 100;  % um (max length = worst delay)
    
    % Create figure
    figure('Name', 'Non-Optimized Layout', 'Color', 'white');
    hold on;
    axis equal;
    grid on;
    xlabel('X Position (nm)');
    ylabel('Y Position (nm)');
    title('Non-Optimized Transistor Layout');
    
    % --- Draw Transistor Gates ---
    num_gates = 3;
    gate_length = 100; % nm
    for i = 1:num_gates
        % Draw gate (black rectangle)
        rectangle('Position', ...
            [(i-1)*(gate_length + gate_spacing), 0, gate_length, 20], ...
            'FaceColor', [0.2 0.2 0.2], 'EdgeColor', 'none');
        
        % Label gates
        text((i-1)*(gate_length + gate_spacing) + gate_length/2, 30, ...
            sprintf('Gate %d', i), 'FontSize', 8, 'HorizontalAlignment', 'center');
    end
    
    % --- Draw Worst-Case Interconnect ---
    wire_y = -40; % nm (position below gates)
    plot([0, num_gates*(gate_length + gate_spacing)], [wire_y, wire_y], ...
        'Color', [1 0.5 0.5], 'LineWidth', wire_width/10); % Thin wire
    
    % Highlight poor characteristics
    text(mean(xlim), wire_y - 30, ...
        sprintf('Non-Optimized Wire (Width=%dnm, Length=%dum)', wire_width, wire_length), ...
        'Color', 'red', 'HorizontalAlignment', 'center');
    
    % --- Annotations ---
    text(mean(xlim), -100, ...
        'Key Issues: \newline1. Large gate spacing → Low density \newline2. Thin wire → High resistance \newline3. Long wire → High delay', ...
        'FontSize', 9, 'Color', 'red', 'HorizontalAlignment', 'center');
    
    hold off;
    set(gcf, 'Position', [100 100 800 400]);
end

% Run the function
plot_non_optimized_layout();