within EverydayPhysics.CoffeeSlosh.Examples;
model WalkChocolate "Cup carried with an assumed sinusoidal walking acceleration, viscous fluid represented by larger damping (illustrative)"
  EverydayPhysics.CoffeeSlosh.Components.SloshPendulum slosh(
    R = 0.04,
    h = 0.08,
    freeboard = 0.03,
    zeta = 0.3) "Slosh pendulum with assumed cup values, zeta raised to represent a viscous fluid (source: assumed example values, see specs/01-coffee-slosh.md)";
  EverydayPhysics.CoffeeSlosh.Components.WalkForcing forcing(
    amplitude = 0.8,
    frequency = 1.8) "Assumed walking acceleration (source: assumed example values)";

equation
  connect(forcing.ax, slosh.ax);

  annotation(
    experiment(StopTime = 10),
    Documentation(info = "<html>
<p>Identical cup and forcing to Examples.Walk, except the damping ratio
zeta is larger (0.3 instead of 0.02). In this model a viscous fluid is
represented only through that lumped damping: no viscosity correlation is
assumed, and the zeta value is an illustrative assumption, not a property
claimed for chocolate. Comparing the two examples isolates the damping
effect: the natural frequency is unchanged, the start-up overshoot decays
faster, and any resonant run-up is much smaller. Plot slosh.runUpOut (and
slosh.f1, slosh.omega1) to see the response and the natural frequency of
the assumed cup.</p>
</html>"));
end WalkChocolate;
