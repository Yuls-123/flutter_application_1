import 'package:flutter/material.dart';


void main() {
  runApp(const DecimalToBinaryApp());
}

class DecimalToBinaryApp extends StatelessWidget {
  const DecimalToBinaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Convertidor Decimal a Binario',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ConversionPage(),
    );
  }
}

class ConversionPage extends StatefulWidget {
  const ConversionPage({super.key});

  @override
  State<ConversionPage> createState() => _ConversionPageState();
}

class _ConversionPageState extends State<ConversionPage> {
  final TextEditingController _decimalController = TextEditingController();
  String _binaryResult = '';
  String _errorMessage = '';

  void _convertToBinary() {
    // Limpiar mensajes previos
    setState(() {
      _errorMessage = '';
      _binaryResult = '';
    });

    // Verificar si el campo está vacío
    if (_decimalController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Por favor, ingresa un número decimal';
      });
      return;
    }

    try {
      // Convertir a entero
      int decimalNumber = int.parse(_decimalController.text);
      
      // Validar que sea positivo o cero
      if (decimalNumber < 0) {
        setState(() {
          _errorMessage = 'Solo se permiten números positivos o cero';
        });
        return;
      }

      // Convertir a binario
      String binary = decimalNumber.toRadixString(2);
      
      setState(() {
        _binaryResult = binary;
      });
      
    } catch (e) {
      setState(() {
        _errorMessage = 'Por favor, ingresa un número válido';
      });
    }
  }

  void _clearFields() {
    setState(() {
      _decimalController.clear();
      _binaryResult = '';
      _errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Decimal a Binario'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título
            const Text(
              'Convertidor Decimal a Binario',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // Campo de entrada
            TextField(
              controller: _decimalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número Decimal',
                hintText: 'Ej: 10, 255, 1024',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 20),
            
            // Mensaje de error
            if (_errorMessage.isNotEmpty)
              Text(
                _errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            
            // Resultado
            if (_binaryResult.isNotEmpty)
              Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'Resultado en Binario:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Text(
                      _binaryResult,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            
            const SizedBox(height: 30),
            
            // Botones
            Row(
              children: [
                // Botón convertir
                Expanded(
                  child: ElevatedButton(
                    onPressed: _convertToBinary,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.autorenew),
                        SizedBox(width: 10),
                        Text('Convertir', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                
                // Botón limpiar
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clearFields,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.clear),
                        SizedBox(width: 10),
                        Text('Limpiar', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Información adicional
            const Card(
              child: Padding(
                padding: EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Información:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• Ingresa un número decimal entero (0 o positivo)\n'
                      '• El sistema convertirá automáticamente a binario\n'
                      '• Ejemplo: 10 decimal = 1010 binario',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _decimalController.dispose();
    super.dispose();
  }
}