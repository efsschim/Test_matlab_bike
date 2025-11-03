# Test_matlab_bike

This repository contains MATLAB helpers for simulating the linearized Whipple
model of a bicycle.

## Inhalte

- `matlab/bicycle_linear_model.m`: Stellt die Differentialgleichungen des
  linearen Fahrradmodells bereit. Der Zustandsvektor lautet
  \(x = [\phi, \delta, \dot{\phi}, \dot{\delta}]^T\), wobei \(\phi\) der
  Nickwinkel (Lean) und \(\delta\) der Lenkwinkel ist.
- `matlab/run_bicycle_simulation.m`: Komfortfunktion, die das Modell mit ODE45
  integriert.

## Verwendung

```matlab
params = default_bicycle_params();
params.speed = 5;            % Vorwärtsgeschwindigkeit in m/s
params.inputTorque = 0.2;    % Lenkdrehmoment in N*m
x0 = deg2rad([5; 0; 0; 0]);  % Anfangsneigung 5°
[t, x] = run_bicycle_simulation(4, params, x0);
plot(t, rad2deg(x(:, 1)));
xlabel('Zeit [s]'); ylabel('Neigungswinkel [deg]');
```

Die Standardparameter stammen aus dem Delft Benchmark Fahrradmodell nach
Meijaard et al. (2007).
