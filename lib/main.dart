import 'package:consulta_cep/pages/home_page.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Busca de CEP',
      home: HomePage()
    );
  }
}
