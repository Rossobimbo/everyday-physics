within EverydayPhysics.CoffeeSlosh.Components;
model WalkForcing "Assumed sinusoidal horizontal walking acceleration (illustrative)"
  import SI = Modelica.Units.SI;

  parameter SI.Acceleration amplitude = 0.8 "Amplitude of the assumed fore-aft walking acceleration (source: assumed example value)";
  parameter SI.Frequency frequency = 1.8 "Frequency of the assumed walking rhythm (source: assumed example value)";
  parameter Real phase = 0 "Phase of the assumed sinusoid at t = 0, in rad (source: assumed placeholder)";

  Modelica.Blocks.Interfaces.RealOutput ax(unit = "m/s2") "Assumed horizontal fore-aft acceleration of the cup";

equation
  ax = amplitude*sin(2*Modelica.Constants.pi*frequency*time + phase);

  annotation(
    Documentation(info = "<html>
<p>Illustrative sinusoidal cup acceleration with the assumed amplitude
and frequency above.</p>
</html>"));
end WalkForcing;
