import 'dart:io';

void main() {
  // almacenar los product
  List<Map<String, dynamic>> productos = [];
  int numeroDeProductos = 3;

  print('--- Ingrese los datos de $numeroDeProductos productos ---');

  // datos de 3 producto
  for (int i = 0; i < numeroDeProductos; i++) {
    print('\n--- Producto ${i + 1} ---');

    // pedir npmbre
    stdout.write('Nombre del producto: ');
    String nombre = stdin.readLineSync() ?? 'sin nombre';

    // pedir existencia
    int existencia = 0;
    while (true) {
      stdout.write('Existencia: ');
      String? inputExistencia = stdin.readLineSync();
      if (inputExistencia != null && int.tryParse(inputExistencia) != null) {
        existencia = int.parse(inputExistencia);
        break;
      } else {
        print('Error: Por favor, ingrese un número entero válido para la existencia.');
      }
    }

    // pedir precio
    double precio = 0.0;
    while (true) {
      stdout.write('Precio: ');
      String? inputPrecio = stdin.readLineSync();
      if (inputPrecio != null && double.tryParse(inputPrecio) != null) {
        precio = double.parse(inputPrecio);
        break;
      } else {
        print('Error: Por favor, ingrese un número válido para el precio.');
      }
    }

    Map<String, dynamic> producto = {
      'nombre': nombre,
      'existencia': existencia,
      'precio': precio,
    };
    productos.add(producto);
  }

  //for
  print('\n\n--- Listado Completo de Productos ---');
  for (int i = 0; i < productos.length; i++) {
    print('Producto ${i + 1}:');
    print('  Nombre: ${productos[i]['nombre']}');
    print('  Existencia: ${productos[i]['existencia']}');
    print('  Precio: \$${productos[i]['precio']?.toStringAsFixed(2)}');
    print('------------------------------------');
  }

  // while
  if (productos.isNotEmpty) {
    double sumaDePrecios = 0.0;
    int contador = 0;
    while (contador < productos.length) {
      sumaDePrecios += productos[contador]['precio'];
      contador++;
    }
    double promedio = sumaDePrecios / productos.length;
    print('\nEl promedio de precios es: \$${promedio.toStringAsFixed(2)}');
  }  
  // porducto mas caro for-in 
  if (productos.isNotEmpty) {
    Map<String, dynamic> productoMasCaro = productos[0];
    for (var producto in productos) {
      if (producto['precio'] > productoMasCaro['precio']) {
        productoMasCaro = producto;
      }
    }
    print('\n--- Producto más caro ---');
    print('Nombre: ${productoMasCaro['nombre']}');
    print('Precio: \$${productoMasCaro['precio']?.toStringAsFixed(2)}');
  }
}
