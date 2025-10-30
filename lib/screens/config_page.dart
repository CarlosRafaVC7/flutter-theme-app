import 'package:flutter/material.dart';

/// ConfigPage simple con tema local
class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    
    // Tema local personalizado usando copyWith
    final localTheme = baseTheme.copyWith(
      appBarTheme: baseTheme.appBarTheme.copyWith(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      cardTheme: baseTheme.cardTheme.copyWith(
        color: Colors.orange.withValues(alpha: 0.1),
      ),
    );

    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Configuración'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'Tema Local Aplicado',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Esta página usa Theme.of(context).copyWith()',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'AppBar: Naranja\nCards: Fondo naranja claro',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.settings, color: Colors.orange),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text('Configuración de ejemplo'),
                      ),
                      Switch(
                        value: true,
                        onChanged: (value) {},
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Configuración guardada'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}