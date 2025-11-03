function [t, x] = run_bicycle_simulation(simTime, params, x0)
%RUN_BICYCLE_SIMULATION Integrate the linear bicycle model with ODE45.
%   [T, X] = RUN_BICYCLE_SIMULATION(simTime, params, x0) integrates the
%   linearized Whipple bicycle model over the time horizon [0 simTime].
%
%   simTime is the simulation duration in seconds. If omitted, 5 seconds is
%   used.
%
%   params is an optional parameter structure accepted by
%   BICYCLE_LINEAR_MODEL. The helper DEFAULT_BICYCLE_PARAMS can be used to
%   generate a valid structure.
%
%   x0 is the optional initial state vector [phi; delta; phi_dot; delta_dot].
%   If omitted, the simulation starts from a small lean perturbation of 5 deg.
%
%   The function returns the time samples T and state trajectories X as
%   produced by ODE45.
%
%   Example:
%       params = default_bicycle_params();
%       params.speed = 6;
%       params.inputTorque = 0.1;
%       [t, x] = run_bicycle_simulation(4, params);
%       plot(t, rad2deg(x(:, 1)));
%       xlabel('Time [s]'); ylabel('Lean angle [deg]');
%
%   See also BICYCLE_LINEAR_MODEL, DEFAULT_BICYCLE_PARAMS.

if nargin < 1 || isempty(simTime)
    simTime = 5.0;
end

if nargin < 2 || isempty(params)
    params = default_bicycle_params();
end

if nargin < 3 || isempty(x0)
    x0 = deg2rad([5; 0; 0; 0]);
end

odefun = @(t, x) bicycle_linear_model(t, x, params);
[t, x] = ode45(odefun, [0, simTime], x0);
end
