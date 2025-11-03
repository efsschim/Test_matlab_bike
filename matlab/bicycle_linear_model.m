function dx = bicycle_linear_model(~, x, params)
%BICYCLE_LINEAR_MODEL Linearized Whipple bicycle model dynamics.
%   dx = BICYCLE_LINEAR_MODEL(t, x, params) returns the time derivative of the
%   state vector x = [phi; delta; phi_dot; delta_dot] where phi is the lean
%   angle and delta is the steer angle. The dynamics are based on the
%   canonical linearized Whipple bicycle model described by Meijaard et al.
%
%   params is a structure that must contain the following fields:
%       M           - 2x2 mass matrix (kg*m^2)
%       C1          - 2x2 damping-like matrix (kg*m^2/s)
%       K0          - 2x2 stiffness matrix independent of speed (N*m/rad)
%       K2          - 2x2 stiffness matrix proportional to v^2 (N*s^2/m)
%       speed       - Forward speed of the bicycle in m/s
%       inputTorque - Steering torque input (N*m)
%
%   If params is omitted or empty, default benchmark parameters for the Delft
%   bicycle are used (as published in the "Benchmark Data Set for Bicycle
%   Dynamics" report).
%
%   Example:
%       params = default_bicycle_params();
%       params.speed = 5;            % 5 m/s forward speed
%       params.inputTorque = 0.2;    % 0.2 N*m constant steering torque
%       x0 = deg2rad([5; 0; 0; 0]);  % initial lean 5 degrees
%       [t, x] = ode45(@(t, x) bicycle_linear_model(t, x, params), [0 4], x0);
%
%   See also DEFAULT_BICYCLE_PARAMS.

if nargin < 3 || isempty(params)
    params = default_bicycle_params();
end

phi = x(1);
delta = x(2);
phi_dot = x(3);
delta_dot = x(4);

v = params.speed;

% Assemble the right-hand side of the linearized equations of motion.
rhs = -params.C1 * v * [phi_dot; delta_dot] ...
      - (params.K0 + params.K2 * v^2) * [phi; delta] ...
      + [0; params.inputTorque];

% Solve for the generalized accelerations.
accelerations = params.M \ rhs;

% The state derivative concatenates rates and accelerations.
dx = [phi_dot;
      delta_dot;
      accelerations(1);
      accelerations(2)];
end
