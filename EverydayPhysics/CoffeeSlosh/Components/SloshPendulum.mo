within EverydayPhysics.CoffeeSlosh.Components;
model SloshPendulum "First slosh mode of liquid in a cylindrical cup, reduced to an equivalent pendulum"
  import SI = Modelica.Units.SI;

  parameter SI.Length R = 0.04 "Inner radius of the cup at the liquid surface (source: to measure with ruler/caliper; assumed placeholder, not a measurement)";
  parameter SI.Length h = 0.08 "Still-liquid depth, bottom to surface (source: to measure; assumed placeholder, not a measurement)";
  parameter SI.Length freeboard = 0.03 "Height from still surface to rim, the spill threshold (source: to measure; assumed placeholder, not a measurement)";
  parameter Real zeta = 0.02 "Damping ratio of the first slosh mode, dimensionless (source: to measure from observed decay; assumed placeholder)";
  parameter Real xi1 = 1.841183781 "First root of J1'(xi) = 0 for a circular cylinder, dimensionless (source: computed from the Bessel-function series and checked)";
  parameter SI.Acceleration g = Modelica.Constants.g_n "Standard gravity (source: Modelica.Constants.g_n)";

  parameter SI.AngularVelocity omega1 = sqrt(g*xi1/R*Modelica.Math.tanh(xi1*h/R)) "First-mode circular frequency, omega1^2 = (g*xi1/R)*tanh(xi1*h/R) (derived)";
  parameter SI.Length Leq = g/omega1^2 "Equivalent pendulum length, Leq = g/omega1^2 (derived)";
  parameter SI.Frequency f1 = omega1/(2*Modelica.Constants.pi) "First-mode natural frequency (derived)";

  Modelica.Blocks.Interfaces.RealInput ax(unit = "m/s2") "Horizontal fore-aft acceleration of the cup";
  Modelica.Blocks.Interfaces.RealOutput thetaOut(unit = "rad") "Equivalent pendulum angle, small-angle surface tilt";
  Modelica.Blocks.Interfaces.RealOutput runUpOut(unit = "m") "Approximate surface rise at the cup wall in the direction of motion";
  Modelica.Blocks.Interfaces.BooleanOutput exceedsFreeboard "True when |runUp| exceeds the freeboard (spill predicted)";

  SI.Angle theta(start = 0, fixed = true) "Equivalent pendulum angle, starting from rest";
  SI.Length runUp "Approximate surface rise at the wall, R*theta (tilted-plane approximation)";

protected
  SI.AngularVelocity thetaDot(start = 0, fixed = true) "Time derivative of theta, starting from rest";

equation
  der(theta) = thetaDot;
  der(thetaDot) = -2*zeta*omega1*thetaDot - omega1^2*theta - ax/Leq;
  runUp = R*theta;
  thetaOut = theta;
  runUpOut = runUp;
  exceedsFreeboard = abs(runUp) > freeboard;

  annotation(
    Documentation(info = "<html>
<p>First antisymmetric slosh mode of a liquid in a cylindrical cup, reduced
to an equivalent pendulum. Circular frequency
omega1^2 = (g*xi1/R)*tanh(xi1*h/R) with xi1 = 1.841183781, the first root
of J1'(xi) = 0. Driven by the horizontal fore-aft cup acceleration ax(t):
theta'' + 2*zeta*omega1*theta' + omega1^2*theta = -ax/Leq, Leq = g/omega1^2.</p>
<p>Numerical defaults for R, h, freeboard and zeta are assumed placeholders
so the example can be simulated. They are NOT measurements: replace them
with the home-test values in docs/specs/01-coffee-slosh.md.</p>
</html>"));
end SloshPendulum;
