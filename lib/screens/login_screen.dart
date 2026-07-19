import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginScreen extends StatefulWidget {
  final Function(String token) onLoginSuccess;

  const LoginScreen({super.key, required this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  String _pinIngresado = "";
  bool _solicitandoPin = false;
  bool _isLoading = false;
  String _mensajeError = "";

  Future<void> _autenticarUsuario() async {
    setState(() {
      _isLoading = true;
      _mensajeError = "";
    });

    try {
      final url = Uri.parse('http://192.168.1.100:4000/api/usuarios/login');
      
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "email": _emailController.text.trim(),
          "pin": _pinIngresado
        }),
      );

      if (response.statusCode == 200) {
        final resData = jsonDecode(response.body);
        widget.onLoginSuccess(resData['token']);
      } else {
        setState(() {
          _pinIngresado = "";
          _mensajeError = "Datos incorrectos";
        });
      }
    } catch (e) {
      setState(() {
        _pinIngresado = "";
        _mensajeError = "Error de conexión";
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _presionarNumero(String numero) {
    if (_pinIngresado.length < 4) {
      setState(() => _pinIngresado += numero);
      if (_pinIngresado.length == 4) {
        _autenticarUsuario();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _mensajeError.isNotEmpty ? _mensajeError : (_solicitandoPin ? "Ingrese PIN" : "Iniciar Sesión"),
          style: TextStyle(
            fontSize: 11, 
            fontWeight: FontWeight.bold, 
            color: _mensajeError.isNotEmpty ? Colors.red : Colors.white70
          ),
        ),
        const SizedBox(height: 4),

        if (!_solicitandoPin) ...[
          // Fase 1: Input de Correo Electrónico
          SizedBox(
            height: 30,
            width: 140,
            child: TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(fontSize: 10),
              decoration: const InputDecoration(
                hintText: "correo@ejemplo.com",
                hintStyle: TextStyle(fontSize: 9, color: Colors.white30),
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(height: 6),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              minimumSize: const Size(80, 24),
              padding: EdgeInsets.zero
            ),
            onPressed: () {
              if (_emailController.text.isNotEmpty) {
                setState(() => _solicitandoPin = true);
              }
            },
            child: const Text("Sig.", style: TextStyle(fontSize: 10, color: Colors.white)),
          ),
        ] else ...[
          // Fase 2: Teclado numérico circular para el PIN con Botón de Regreso
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Botón de regreso colocado a la izquierda de los círculos del PIN
              GestureDetector(
                onTap: () {
                  setState(() {
                    _solicitandoPin = false; // Regresa al input de correo
                    _pinIngresado = "";      // Limpia el PIN
                    _mensajeError = "";      // Quita el texto de "Datos incorrectos"
                  });
                },
                child: const Padding(
                  padding: EdgeInsets.only(right: 8.0),
                  child: Icon(
                    Icons.arrow_back, 
                    size: 13, 
                    color: Colors.white60
                  ),
                ),
              ),
              
              // Círculos que muestran la longitud del PIN actual
              ...List.generate(4, (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index < _pinIngresado.length ? Colors.redAccent : Colors.white24,
                ),
              )),
              
              // Separador invisible al final para compensar el tamaño del botón y mantener los puntos centrados
              const SizedBox(width: 21),
            ],
          ),
          const SizedBox(height: 4),
          _isLoading 
            ? const SizedBox(height: 15, width: 15, child: CircularProgressIndicator(strokeWidth: 2))
            : Expanded(
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, 
                    crossAxisSpacing: 3, 
                    mainAxisSpacing: 3, 
                    childAspectRatio: 1.6
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    final num = (index + 1).toString();
                    return InkWell(
                      onTap: () => _presionarNumero(num),
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05), 
                          borderRadius: BorderRadius.circular(6)
                        ),
                        alignment: Alignment.center,
                        child: Text(num, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    );
                  },
                ),
              ),
        ],
      ],
    );
  }
}