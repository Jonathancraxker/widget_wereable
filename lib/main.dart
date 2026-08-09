import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'widgets/watch_container.dart';
import 'screens/login_screen.dart';
import 'screens/news_screen.dart';

void main() {
  runApp(const MyWearableWidgetApp());
}

class MyWearableWidgetApp extends StatelessWidget {
  const MyWearableWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DorigaNews Wearable Widget',
      theme: ThemeData.dark(),
      home: const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: WatchAppCore()),
      ),
    );
  }
}

class WatchAppCore extends StatefulWidget {
  const WatchAppCore({super.key});

  @override
  State<WatchAppCore> createState() => _WatchAppCoreState();
}

class _WatchAppCoreState extends State<WatchAppCore> {
  bool _isAutenticado = false;
  String _token = "";
  bool _loadingNoticias = false;
  List<dynamic> _listaNoticias = [];

  Future<void> _cargarNoticias() async {
    setState(() => _loadingNoticias = true);
    try {
      final url = Uri.parse('https://api-doriga.onrender.com/api/noticias');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> noticias = jsonDecode(response.body);
        setState(() {
          _listaNoticias = noticias;
        });
      }
    } catch (e) {
      setState(() {
        _listaNoticias = [
          {
            "titulo": "Error de conexión con el servidor",
            "categoria": "Error"
          }
        ];
      });
    } finally {
      setState(() => _loadingNoticias = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WatchContainer(
      isAutenticado: _isAutenticado,
      child: _isAutenticado
          ? (_loadingNoticias 
              ? const CircularProgressIndicator(strokeWidth: 2)
              : NewsScreen(
                  noticias: _listaNoticias,
                  onLogout: () {
                    setState(() {
                      _isAutenticado = false;
                      _token = "";
                      _listaNoticias = [];
                    });
                  },
                ))
          : LoginScreen(
              onLoginSuccess: (token) {
                setState(() {
                  _token = token;
                  _isAutenticado = true;
                });
                _cargarNoticias();
              },
            ),
    );
  }
}