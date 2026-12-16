import 'package:material_ui/material_ui.dart';

import 'database/database.dart';
import 'screens/catalogo_screen.dart';
import 'screens/rutina_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/progreso_screen.dart';

// Variable global para acceder a la base de datos desde cualquier pantalla
late AppDatabase database;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  database = AppDatabase();
  await database.seedIfEmpty();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VOLU',
      theme: ThemeData(
        primaryColor: const Color(0xFF00796B),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final GlobalKey<NavigatorState> _catalogoNavKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _rutinaNavKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _registroNavKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _progresoNavKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildNavigator(_catalogoNavKey, const CatalogoScreen()),
          _buildNavigator(_rutinaNavKey, const RutinaScreen()),
          _buildNavigator(_registroNavKey, const RegistroScreen()),
          _buildNavigator(_progresoNavKey, const ProgresoScreen()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00796B),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: _currentIndex,
        onTap: (index) {
          if (_currentIndex == index) {
            switch (index) {
              case 0:
                _catalogoNavKey.currentState?.popUntil((route) => route.isFirst);
                break;
              case 1:
                _rutinaNavKey.currentState?.popUntil((route) => route.isFirst);
                break;
              case 2:
                _registroNavKey.currentState?.popUntil((route) => route.isFirst);
                break;
              case 3:
                _progresoNavKey.currentState?.popUntil((route) => route.isFirst);
                break;
            }
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Rutina'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Registro'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Progreso'),
        ],
      ),
    );
  }

  Widget _buildNavigator(GlobalKey<NavigatorState> key, Widget rootScreen) {
    return Navigator(
      key: key,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(builder: (context) => rootScreen);
      },
    );
  }
}