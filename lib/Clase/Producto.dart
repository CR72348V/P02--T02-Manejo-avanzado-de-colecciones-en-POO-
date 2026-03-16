
class Producto{
  String nombre;
  double precio;
  int cantidad;
  int inventario;

  Producto(this.nombre, this.precio, this.cantidad, this.inventario);


   void mostrarProducto() {
    print("Nombre del Producto: $nombre");
    print("Precio del Producto: $precio pesos");
    print("Unidades disponibles: Se tiene en existencia $inventario unidades");
  }

  void agregarCantidad(int cantidadNueva){
  if(cantidad <=0){
    print('Hay un error la cantidad tiene que ser mayor a 0');
   } else {
    inventario += cantidadNueva;
    print('Se agregaron mas unidades');
    print('Se tienen en existencia: $inventario unidades');
   }
  }

  void cambiarPrecio(double nuevoPrecio) {
    if (nuevoPrecio <= 0) {
      print("El precio tiene que ser mayor que 0");
    } else {
      precio = nuevoPrecio;
      print('El precio se actualizo correctamente, el $nombre actualmente lo tenemos a $nuevoPrecio pesos');
    }
  }

  void venderProducto(int cantidad){
    if (cantidad<=0){
      print('No se puede vender un producto que no existe');
    } else if(cantidad > inventario){
      print('No hay sufucientes unidades');
    } else {
      inventario-=cantidad;
      print('La venta fue exitosa, disfrute sus $cantidad $nombre, gracias por su compra :)');
      print('Estamos para servirle');
    }

  }

}


 
