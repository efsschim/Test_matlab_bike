function params = default_bicycle_params()
%DEFAULT_BICYCLE_PARAMS Benchmark parameters for the Delft bicycle model.
%   PARAMS = DEFAULT_BICYCLE_PARAMS() returns a structure compatible with the
%   linear Whipple bicycle model implemented in BICYCLE_LINEAR_MODEL. The
%   numerical values are taken from the benchmark data set published by
%   Meijaard et al. (2007) and use SI units throughout.

params.M = [80.8172, 2.3195; ...
            2.3195, 0.29783];

params.C1 = [0, 33.866; ...
            -0.8508, 1.6855];

params.K0 = [-80.95, -2.5992; ...
            -2.5992, -0.80309];

params.K2 = [0, 76.957; ...
             0, 2.6541];

params.speed = 4.0;        % m/s default forward speed
params.inputTorque = 0.0;  % N*m steering torque input
end
