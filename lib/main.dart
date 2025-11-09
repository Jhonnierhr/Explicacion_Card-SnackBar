import 'package:flutter/material.dart'; // Importa el paquete principal de Flutter con widgets Material (botones, Scaffold, Theme, etc).

void main() => runApp(const MyApp()); // Punto de entrada de la app: ejecuta runApp con el widget raíz MyApp (constante).

class MyApp extends StatelessWidget { // Declaración de la clase MyApp que extiende StatelessWidget (widget inmutable).
    const MyApp({super.key}); // Constructor constante que pasa la key al padre (super.key) para la gestión de árbol de widgets.

    @override
    Widget build(BuildContext context) { // Método build que describe la UI de este widget.
        return MaterialApp( // Devuelve un MaterialApp: contenedor principal que configura navegación, tema y home.
            title: 'Card & SnackBar Demo', // Título de la aplicación (usado por el sistema en algunas plataformas).
            theme: ThemeData(useMaterial3: true), // Define el tema de la app; aquí activa Material 3.
            home: const HomePage(), // Pantalla principal (home) de la app: instancia constante de HomePage.
        );
    }
}

class HomePage extends StatelessWidget { // Declaración de HomePage, también un widget inmutable.
    const HomePage({super.key}); // Constructor constante con key opcional.

    @override
    Widget build(BuildContext context) { // build de HomePage: construye la interfaz de la página.
        return Scaffold( // Scaffold proporciona la estructura básica: AppBar, body, etc.
            appBar: AppBar(title: const Text('Card y SnackBar')), // Barra superior con un título fijo.
            body: Center( // Body centrado horizontal y verticalmente.
                child: Card( // Widget Card: contenedor con elevación y forma para representar contenido.
                    elevation: 6, // Elevación (sombra) del card.
                    margin: const EdgeInsets.all(16), // Margen externo alrededor del card de 16 píxeles en todos los lados.
                    shape: RoundedRectangleBorder( // Forma del card: bordes redondeados.
                        borderRadius: BorderRadius.circular(12), // Radio de esquina 12.
                    ),
                    child: Padding( // Padding interno alrededor del contenido del card.
                        padding: const EdgeInsets.all(16), // Padding de 16 píxeles en todos los lados.
                        child: Column( // Organiza hijos verticalmente.
                            mainAxisSize: MainAxisSize.min, // La columna ocupa sólo el espacio necesario (no máximo vertical).
                            children: [ // Lista de widgets hijos dentro de la columna.
                                ClipRRect( // ClipRRect recorta su hijo a un rectángulo con esquinas redondeadas.
                                    borderRadius: BorderRadius.circular(8), // Radio de recorte 8.
                                    child: Image.network( // Muestra una imagen desde una URL.
                                        'https://images.unsplash.com/photo-1510228957367-be4a85ea7509?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGJteHxlbnwwfHwwfHx8MA%3D%3D&fm=jpg&q=60&w=3000', // URL de la imagen.
                                        width: 300, // Ancho fijo 300 px.
                                        height: 200, // Alto fijo 200 px.
                                        fit: BoxFit.cover, // Ajusta la imagen para cubrir el área (puede recortar partes).
                                        errorBuilder: (context, error, stackTrace) { // Callback que se ejecuta si falla la carga de la imagen.
                                            return Container( // Devuelve un contenedor alternativo si hay error.
                                                width: 300, // Coincide con ancho del image para mantener layout.
                                                height: 200, // Coincide con alto del image.
                                                color: Colors.grey[300], // Fondo gris claro.
                                                child: const Center( // Centra el texto en el contenedor.
                                                    child: Text('No se pudo cargar la imagen'), // Mensaje que indica el fallo.
                                                ),
                                            );
                                        },
                                    ),
                                ),
                                const SizedBox(height: 12), // Espacio vertical fijo de 12 px.
                                const ListTile( // ListTile que muestra icono, título y subtítulo de forma estandarizada.
                                    leading: Icon(Icons.info, size: 40), // Icono a la izquierda con tamaño 40.
                                    title: Text('Card + imagen + snackback'), // Texto principal del ListTile.
                                    subtitle: Text('Pulsa el botón para mostrar un SnackBar'), // Texto secundario explicativo.
                                ),
                                const SizedBox(height: 8), // Espacio vertical fijo de 8 px.
                                Row( // Fila para colocar botones en horizontal.
                                    mainAxisAlignment: MainAxisAlignment.end, // Alinea los hijos al final (derecha).
                                    children: [
                                        ElevatedButton( // Botón elevado (con background).
                                            onPressed: () { // Callback que se ejecuta al pulsar el botón.
                                                // Usamos ScaffoldMessenger para mostrar el SnackBar
                                                ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Oculta cualquier SnackBar actualmente visible.
                                                ScaffoldMessenger.of(context).showSnackBar( // Muestra un nuevo SnackBar.
                                                    SnackBar(
                                                        content: const Text('Botón pulsado: SnackBar mostrado'), // Contenido de texto del SnackBar.
                                                        action: SnackBarAction( // Acción que aparece en el SnackBar (botón "Deshacer").
                                                            label: 'Deshacer', // Texto del botón de acción.
                                                            onPressed: () { // Callback cuando se pulsa "Deshacer".
                                                                // Acción opcional al pulsar "Deshacer" (aquí vacío).
                                                            },
                                                        ),
                                                    ),
                                                );
                                            },
                                            child: const Text('Mostrar SnackBar'), // Texto que aparece dentro del ElevatedButton.
                                        ),
                                    ],
                                ),
                            ],
                        ),
                    ),
                ),
            ),
        );
    }
}