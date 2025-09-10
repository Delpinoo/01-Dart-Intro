void main() {
  emitNumber().listen((value) {
    print('Stream values: $value');
  });
}

Stream emitNumber() async* {
  final valuesToEmit = [1, 2, 3, 4, 5];
  for (int i in valuesToEmit) {
    await Future.delayed(const Duration(seconds: 1));
    //el yield es como el i++ ¿, es incrementable
    yield i;
  }
}
