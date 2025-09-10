void main() {
  print('Inicio del programa');

  httpGet('https://fernando-herrera.com/cursos')
      .then((values) {
        print(values);
      })
      .catchError((err) {
        print('Error: $err');
      });

  print('Fin del programa');
}

//Los future son una promesa que se le hace a una funcion que resivirá un dato para luegotirar un resultado y siempre estara esperano ese dato para poder responder al instante

//puede fallar por ende hay que manejar los errores con exception
Future<String> httpGet(String url) {
  return Future.delayed(const Duration(seconds: 1), () {
    throw 'Error en la peticion http';
    //return 'Respuessa de la peticion http';
  });
}
