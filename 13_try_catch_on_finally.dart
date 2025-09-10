void main() async {
  print('Inicio del programa');

  try{
    
      final value = await httpGet('https://fernando-herrera.com/cursos');
      print(value);
    
  //El on sirve para especifivar el tipo de manejo de error, en este caso es un exception  
  } on Exception catch(err){
    print('Tenemos una Exception $err');
  }
  catch (err) {
    
      print('OOP!! algo terrible pasó: $err');
    
  } finally {
    
    print('Fin del try y catch');
    
  }
  print('Fin del programa');
}

//Los future son una promesa que se le hace a una funcion que resivirá un dato para luegotirar un resultado y siempre estara esperano ese dato para poder responder al instante

//puede fallar por ende hay que manejar los errores con exception
//El async obliga a que la funcion o metodo regrese un future(promesa)
//el await transforma los future como si fuera codigo asincrono o secuencia.
//solo se puede utilizar el await cuando la funcion es asincrona(aync)
Future<String> httpGet(String url) async {
  
  await Future.delayed(const Duration(seconds: 1));
  
    throw Exception('No hay parametros en el URL');
//     return 'Tenemos un valor de la petición';
}
