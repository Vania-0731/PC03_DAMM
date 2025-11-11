import 'package:flutter/cupertino.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Demo 4 Pantallas',
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: CupertinoColors.activeBlue,
      ),
      home: Login(),
    );
  }
}

class Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemIndigo,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Login'),
        backgroundColor: CupertinoColors.systemIndigo.withOpacity(0.8),
      ),
      child: SafeArea(
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            constraints: BoxConstraints(maxWidth: 360),
            decoration: BoxDecoration(
              color: CupertinoColors.black.withOpacity(0.15),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Ingresar',
                  textAlign: TextAlign.center,
                  style: CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle,
                ),
                SizedBox(height: 24),
                CupertinoTextField(
                  placeholder: 'Correo electrónico',
                  padding: EdgeInsets.all(16),
                  style: TextStyle(color: CupertinoColors.white),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                SizedBox(height: 16),
                CupertinoTextField(
                  placeholder: 'Contraseña',
                  obscureText: true,
                  padding: EdgeInsets.all(16),
                  style: TextStyle(color: CupertinoColors.white),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                SizedBox(height: 24),
                CupertinoButton.filled(
                  onPressed: () => Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (_) => Menu()),
                  ),
                  child: Text('Entrar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Menu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemIndigo,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Menú'),
        backgroundColor: CupertinoColors.systemIndigo.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.black.withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  SizedBox(height: 8),
                  CupertinoButton.filled(
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (_) => Home()),
                    ),
                    child: Text('Preguntas frecuentes'),
                  ),
                  SizedBox(height: 16),
                  CupertinoButton(
                    color: const Color.fromARGB(255, 248, 248, 248),
                    borderRadius: BorderRadius.circular(20),
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (_) => ListaProductos()),
                    ),
                    child: Text('Lista de productos'),
                  ),
                  SizedBox(height: 16),
                  CupertinoButton(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                    onPressed: () => Navigator.push(
                      context,
                      CupertinoPageRoute(builder: (_) => RegistrarProducto()),
                    ),
                    child: Text('Registrar producto'),
                  ),
                  SizedBox(height: 16),
                  CupertinoButton(
                    color: CupertinoColors.systemRed,
                    borderRadius: BorderRadius.circular(20),
                    onPressed: () => Navigator.pop(context),
                    child: Text('Salir'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemIndigo,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Preguntas frecuentes'),
        previousPageTitle: 'Menú',
        backgroundColor: CupertinoColors.systemIndigo.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.black.withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pregunta 1',
                    style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Respuesta 1',
                    style: TextStyle(color: CupertinoColors.systemGrey4),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Pregunta 2',
                    style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Respuesta 2',
                    style: TextStyle(color: CupertinoColors.systemGrey4),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
            CupertinoButton(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(20),
              onPressed: () => Navigator.pop(context),
              child: Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}

class ListaProductos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final productos = ['Producto 1', 'Producto 2', 'Producto 3', 'Producto 4'];

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemIndigo,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Productos'),
        previousPageTitle: 'Menú',
        backgroundColor: CupertinoColors.systemIndigo.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          itemCount: productos.length + 1,
          itemBuilder: (context, index) {
            if (index < productos.length) {
              return Container(
                margin: EdgeInsets.only(bottom: 16),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: CupertinoColors.black.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  productos[index],
                  style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
                ),
              );
            }
            return CupertinoButton(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(20),
              onPressed: () => Navigator.pop(context),
              child: Text('Volver'),
            );
          },
        ),
      ),
    );
  }
}

class RegistrarProducto extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemIndigo,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Registrar producto'),
        previousPageTitle: 'Menú',
        backgroundColor: CupertinoColors.systemIndigo.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.black.withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  CupertinoTextField(
                    placeholder: 'Nombre del producto',
                    padding: EdgeInsets.all(16),
                    style: TextStyle(color: CupertinoColors.white),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  SizedBox(height: 16),
                  CupertinoTextField(
                    placeholder: 'Precio del producto',
                    keyboardType: TextInputType.number,
                    padding: EdgeInsets.all(16),
                    style: TextStyle(color: CupertinoColors.white),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  SizedBox(height: 24),
                  CupertinoButton(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                    onPressed: () {},
                    child: Text('Guardar'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
            CupertinoButton(
              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(20),
              onPressed: () => Navigator.pop(context),
              child: Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}
