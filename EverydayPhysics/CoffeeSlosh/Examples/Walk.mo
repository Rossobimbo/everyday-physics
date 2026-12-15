within EverydayPhysics.CoffeeSlosh.Examples;
model Walk "Cup carried with an assumed sinusoidal walking acceleration (illustrative)"
  EverydayPhysics.CoffeeSlosh.Components.SloshPendulum slosh(
    R = 0.04,
    h = 0.08,
    freeboard = 0.03,
    zeta = 0.02) "Slosh pendulum with assumed cup values (source: assumed example values, see specs/01-coffee-slosh.md)";
  EverydayPhysics.CoffeeSlosh.Components.WalkForcing forcing(
    amplitude = 0.8,
    frequency = 1.8) "Assumed walking acceleration (source: assumed example values)";

equation
  connect(forcing.ax, slosh.ax);

  annotation(
    experiment(StopTime = 10),
    Documentation(info = "<html>
<p>Illustrative example using the assumed values listed in
docs/specs/01-coffee-slosh.md. Plot slosh.runUpOut (and slosh.f1,
slosh.omega1) to see the response and the natural frequency of the
assumed cup.</p>
</html>"));
end Walk;
