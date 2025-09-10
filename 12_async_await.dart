void main() async {
  print('Inicio del programa');

  try{
    
      final value = await httpGet('https://fernando-herrera.com/cursos');
      print(value);

      print('Fin del programa');
    
  } catch (err) {
      print('tenemos un error: $err');
  }
}

//Los future son una promesa que se le hace a una funcion que resivirá un dato para luegotirar un resultado y siempre estara esperano ese dato para poder responder al instante

//puede fallar por ende hay que manejar los errores con exception
//El async obliga a que la funcion o metodo regrese un future(promesa)
//el await transforma los future como si fuera codigo asincrono o secuencia.
//solo se puede utilizar el await cuando la funcion es asincrona(aync)
Future<String> httpGet(String url) async {
  
  await Future.delayed(const Duration(seconds: 1));
  
    throw 'Error en la peticion';
    return 'Tenemos un valor de la petición';
}
