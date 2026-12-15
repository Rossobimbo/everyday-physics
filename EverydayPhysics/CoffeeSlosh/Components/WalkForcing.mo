within EverydayPhysics.CoffeeSlosh.Components;
model WalkForcing "Assumed sinusoidal horizontal walking acceleration (illustrative placeholder, to be replaced by phone data)"
  import SI = Modelica.Units.SI;

  parameter SI.Acceleration amplitude = 0.8 "Amplitude of the assumed fore-aft walking acceleration (source: to measure with the phone accelerometer taped to the mug; assumed placeholder, not walking data)";
  parameter SI.Frequency frequency = 1.8 "Frequency of the assumed walking rhythm (source: to measure from the phone recording; assumed placeholder, not walking data)";
  parameter Real phase = 0 "Phase of the assumed sinusoid at t = 0, in rad (source: assumed placeholder)";

  Modelica.Blocks.Interfaces.RealOutput ax(unit = "m/s2") "Assumed horizontal fore-aft acceleration of the cup";

equation
  ax = amplitude*sin(2*Modelica.Constants.pi*frequency*time + phase);

  annotation(
    Documentation(info = "<html>
<p>Illustrative sinusoidal cup acceleration only. It stands in for the
phone-accelerometer recording described in docs/specs/01-coffee-slosh.md
(data/coffee-slosh/) and must be replaced by that measured ax(t) before
any claim about a real walk. Amplitude and frequency are assumed
placeholders, not measurements.</p>
</html>"));
end WalkForcing;
