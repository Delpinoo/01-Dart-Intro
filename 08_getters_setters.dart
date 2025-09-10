void main() {
  final mySquare = Square(side: 10);

  mySquare.side = 5;
  print('área: ${mySquare.area}');
}

class Square {
  double _side; //side * side

  // Los assert sirven para las reglas de negocio.
  Square({required double side})
    : assert(side >= 0, 'Side must be >= 0'),
      _side = side;

  double get area {
    return _side * _side;
  }

  set side(double value) {
    print('setting new value $value');
    if (value < 0) throw 'Value must ne >=0';

    _side = value;
  }

  double calculateArea() {
    return _side * _side;
  }
}
