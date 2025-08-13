function [cost, c, ceq] = constraint_and_objective(x)
    % --- Unpack Variables ---
    gate_spacing = x(1); % nm
    wire_width   = x(2); % nm
    wire_length  = x(3); % um

    % --- Objective: Minimize Die Area ---
    cost = gate_spacing * wire_length; % Simplified proxy for area

    % --- Constraints ---
    min_gate_spacing = 45; % FreePDK45 minimum
    min_wire_width = 50;   % FreePDK45 minimum

    % Electrical constraints (simplified RC delay)
    R = 0.1 * (wire_length / wire_width); % Resistance
    C = 0.2 * wire_length * wire_width;   % Capacitance
    delay = R * C;                        % RC delay
    max_delay = 10e-12;                   % 10 ps target

    % Inequality constraints (c ≤ 0 required)
    c = [min_gate_spacing - gate_spacing; % Must be ≥ min spacing
         min_wire_width - wire_width;     % Must be ≥ min width
         delay - max_delay];              % Delay must be ≤ max

    ceq = []; % No equality constraints
end