void main() {
  
  emitNumber().listen( (value) {
    print('Stream value:$value');
  });
    
  
}

//Se debe especificar el tipo de stream que quiere recibir, en este caso un numbero ( int )
  Stream<int> emitNumber() {
    
    return Stream.periodic( const Duration(seconds: 1), (value) {
//       print('Desde periocidc $value');
      return value;
      //el take le dice que solo tomara 5 emisiones y luego serrará la funcion
    }).take(5);
  }

//Los Streams son un flujo de dato que puede ser un valor o serie de valores a lo largo del tiempo