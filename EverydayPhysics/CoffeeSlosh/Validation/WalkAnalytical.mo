within EverydayPhysics.CoffeeSlosh.Validation;
model WalkAnalytical "Simulation vs independent analytical steady-state solution for the same assumed forcing"
  import SI = Modelica.Units.SI;

  parameter SI.Length R = 0.04 "Inner radius at the surface (source: to measure; assumed placeholder, identical in simulation and analytical solution)";
  parameter SI.Length h = 0.08 "Still-liquid depth (source: to measure; assumed placeholder)";
  parameter SI.Length freeboard = 0.03 "Surface to rim height (source: to measure; assumed placeholder)";
  parameter Real zeta = 0.02 "Damping ratio, dimensionless (source: to measure from decay; assumed placeholder)";
  parameter Real xi1 = 1.841183781 "First root of J1'(xi) = 0, dimensionless (source: computed and checked)";
  parameter SI.Acceleration g = Modelica.Constants.g_n "Standard gravity (source: Modelica.Constants.g_n)";
  parameter SI.Acceleration amplitude = 0.8 "Assumed walking-acceleration amplitude (source: to measure by phone; placeholder, not walking data)";
  parameter SI.Frequency frequency = 1.8 "Assumed walking frequency (source: to measure by phone; placeholder, not walking data)";

  parameter SI.AngularVelocity omega1 = sqrt(g*xi1/R*Modelica.Math.tanh(xi1*h/R)) "First-mode circular frequency (derived from the same spec formula)";
  parameter SI.Length Leq = g/omega1^2 "Equivalent pendulum length (derived)";
  parameter SI.AngularVelocity omegaDrive = 2*Modelica.Constants.pi*frequency "Driving circular frequency of the assumed forcing (derived)";

  EverydayPhysics.CoffeeSlosh.Components.SloshPendulum slosh(
    R = R,
    h = h,
    freeboard = freeboard,
    zeta = zeta,
    xi1 = xi1,
    g = g) "Simulated slosh pendulum";
  EverydayPhysics.CoffeeSlosh.Components.WalkForcing forcing(
    amplitude = amplitude,
    frequency = frequency) "Assumed sinusoidal forcing, shared by simulation and analytical solution";

  SI.Angle thetaSim "Simulated pendulum angle";
  SI.Angle thetaAnalytic "Analytical steady-state pendulum angle for ax = amplitude*sin(omegaDrive*time)";
  SI.Length runUpSim "Simulated surface rise at the wall";
  SI.Length runUpAnalytic "Analytical steady-state surface rise at the wall";
  SI.Angle thetaError "thetaSim - thetaAnalytic; expected to decay to about zero once the start-up transient dies away";

equation
  connect(forcing.ax, slosh.ax);

  thetaAnalytic = -(amplitude/Leq)/sqrt((omega1^2 - omegaDrive^2)^2 + (2*zeta*omega1*omegaDrive)^2)
    *sin(omegaDrive*time - atan2(2*zeta*omega1*omegaDrive, omega1^2 - omegaDrive^2));

  thetaSim = slosh.thetaOut;
  runUpSim = slosh.runUpOut;
  runUpAnalytic = R*thetaAnalytic;
  thetaError = thetaSim - thetaAnalytic;

  annotation(
    experiment(StopTime = 10),
    Documentation(info = "<html>
<p>Checks the simulated pendulum against the independent closed-form
steady-state response to the same sinusoidal forcing. Plot
runUpSim and runUpAnalytic on the same axes: they should coincide after
the start-up transient (the simulation starts from rest, the analytical
solution is the steady state). This validates the equations only. It is
NOT validation against measured walking data, which does not exist yet
(see docs/specs/01-coffee-slosh.md and data/coffee-slosh/README.md).</p>
</html>"));
end WalkAnalytical;
