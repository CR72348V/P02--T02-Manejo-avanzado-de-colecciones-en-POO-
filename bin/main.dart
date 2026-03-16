import 'package:aplicacion_poo_con_control_de_flujo/Clase/Producto.dart';
import 'dart:io';

void main(){
  String nombre = '';
 String matricula = '';

 while (matricula.isEmpty || nombre.isEmpty){

 print('\n BIENVENIDO');

 stdout.write('Ingrese su nombre: $nombre');
 nombre = stdin.readLineSync()??'';
 stdout.write('ingrese su matricula: $matricula');
 matricula = stdin.readLineSync()??'';

 if(nombre.isEmpty||matricula.isEmpty){
 print('Error');
 print('Ingrese su nombre y su matricula correctamente');
  }
 }

 print('Hola: $nombre es un gusto tenerte con nosotros');
 print('Gracias por proporcionarnos tu matricula: $matricula, nos es de mucha utilidad ');


 Producto producto = Producto('Iphone 17', 25000, 2, 15);
   int opcion = 0;

  while (opcion != 5) {
    print("\n Inicio");
    print("1. Mostrar producto");
    print("2. Agregar Unidades");
    print("3. Cambiar el Precio del Producto");
    print("4. Vender Producto");
    print("5. Salir"); 
    stdout.write("\n Seleccione una opción: ");
    

    opcion = int.parse(stdin.readLineSync()!);

    switch (opcion){

      case 1: 
      producto.mostrarProducto();
      break;

      case 2:
      stdout.write('ingrese la cantidad que quieres agregar: ');
      int cantidad = int.parse(stdin.readLineSync()!);
      producto.agregarCantidad(cantidad);
      break;

      case 3:
      stdout.write('Escriba el nuevo precio del Producto: ');
      double precio = double.parse(stdin.readLineSync()!);
      producto.cambiarPrecio(precio);
      break;

      case 4:
      stdout.write('Elija la cantidad de unidades que quiere: ');
      int cantidad = int.parse(stdin.readLineSync()!);
      producto.venderProducto(cantidad);


      case 5:
      print("Gracias por su tiempo, hasta la proxima");

      default:
      print("Opción inválida");

    
    }
 }
}
