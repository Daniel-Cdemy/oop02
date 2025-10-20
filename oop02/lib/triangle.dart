import 'package:oop02/measurement_system.dart';

class Triangle {
  double height;
  double width;
  MeasurementSystem measurementSystem;

  factory Triangle(
    double width,
    double height,
    MeasurementSystem measurementSystem,
  ) {
    switch (measurementSystem) {
      case MeasurementSystem.mm:
        return Triangle._(width, height, measurementSystem);
      case MeasurementSystem.cm:
        return Triangle._(width, height, measurementSystem);
      case MeasurementSystem.dm:
        return Triangle._(width, height, measurementSystem);
      case MeasurementSystem.m:
        return Triangle._(width, height, measurementSystem);
      case MeasurementSystem.inch:
        return Triangle._(width, height, measurementSystem);
      case MeasurementSystem.feet:
        return Triangle._(width, height, measurementSystem);
    }
  }

  Triangle._(this.height, this.width, this.measurementSystem);

  Triangle.mm(this.height, this.width)
    : measurementSystem = MeasurementSystem.mm;

  factory Triangle.cm(double height, double width) =>
      Triangle._(width * 10, height * 10, MeasurementSystem.cm);

  factory Triangle.dm(double height, double width) =>
      Triangle._(width * 100, height * 100, MeasurementSystem.dm);

  factory Triangle.m(double height, double width) =>
      Triangle._(width * 1000, height * 1000, MeasurementSystem.m);

  factory Triangle.inch(double height, double width) =>
      Triangle._(width * 25.4, height * 25.4, MeasurementSystem.inch);

  factory Triangle.feet(double height, double width) =>
      Triangle._(width * 304.8, height * 304.8, MeasurementSystem.feet);
}
