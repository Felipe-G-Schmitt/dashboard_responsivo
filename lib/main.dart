import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Responsivo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    List<Widget> cards = const [
      DashboardCard(
        titulo: 'Usuários',
        valor: '12.987',
        icone: Icons.person,
        corFundo: Colors.blue,
      ),
      DashboardCard(
        titulo: 'Receita',
        valor: 'R\$ 35.000',
        icone: Icons.attach_money,
        corFundo: Colors.green,
      ),
      DashboardCard(
        titulo: 'Pedidos',
        valor: '754',
        icone: Icons.shopping_cart,
        corFundo: Colors.orange,
      ),
      DashboardCard(
        titulo: 'Mensagens',
        valor: '200',
        icone: Icons.message,
        corFundo: Colors.purple,
      ),
    ];

    Widget layoutResponsivo;

    if (width < 600) {
      layoutResponsivo = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: cards,
      );
    } else if (width < 900) {
      layoutResponsivo = Center(
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: cards,
        ),
      );
    } else {
      layoutResponsivo = Row(
        children: cards.map((card) => Expanded(child: card)).toList(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Responsivo'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: layoutResponsivo,
        ),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;
  final Color corFundo;

  const DashboardCard({
    required this.titulo,
    required this.valor,
    required this.icone,
    required this.corFundo,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, 
      margin: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: corFundo.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: corFundo.withOpacity(0.5), width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icone, size: 48, color: corFundo),
                const SizedBox(height: 12),
                Text(
                  titulo,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  valor,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: corFundo),
                ),
              ],
            ),
          ),

          Positioned(
            top: 12,
            right: 12,
            child: Icon(Icons.info, color: corFundo.withOpacity(0.4), size: 20),
          ),
        ],
      ),
    );
  }
}