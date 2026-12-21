class SimpleinterestModel{
  final double principle;
  final double time;
  final double rate;

  SimpleinterestModel({
    required this.principle,
    required this.time,
    required this.rate,
  });

  double calculate() {
    return (principle * time * rate) / 100;
  }
}