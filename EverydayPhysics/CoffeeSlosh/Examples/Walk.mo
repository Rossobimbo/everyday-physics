within EverydayPhysics.CoffeeSlosh.Examples;
model Walk "Cup carried with an assumed sinusoidal walking acceleration (illustrative placeholders, to measure)"
  EverydayPhysics.CoffeeSlosh.Components.SloshPendulum slosh(
    R = 0.04,
    h = 0.08,
    freeboard = 0.03,
    zeta = 0.02) "Slosh pendulum with assumed placeholder cup values (source: to measure, see specs/01-coffee-slosh.md)";
  EverydayPhysics.CoffeeSlosh.Components.WalkForcing forcing(
    amplitude = 0.8,
    frequency = 1.8) "Assumed walking acceleration (source: to measure by phone accelerometer; placeholder, not walking data)";

equation
  connect(forcing.ax, slosh.ax);

  annotation(
    experiment(StopTime = 10),
    Documentation(info = "<html>
<p>Illustrative example only: every number here is an assumed placeholder
so the model can be run. R, h, freeboard, zeta, amplitude and frequency
must be replaced by the home-test measurements in
docs/specs/01-coffee-slosh.md before this says anything about a real walk.
Plot slosh.runUpOut (and slosh.f1, slosh.omega1) to see the response and
the natural frequency of the assumed cup.</p>
</html>"));
end Walk;
