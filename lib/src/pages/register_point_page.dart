import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/geo_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPointPage extends StatefulWidget {
  const RegisterPointPage({super.key});

  @override
  State<RegisterPointPage> createState() => _RegisterPointPageState();
}

class _RegisterPointPageState extends State<RegisterPointPage> {
  bool _loading = false;
  String _message = '';

  final double workLat = -23.5629; // latitude do local de trabalho
  final double workLng = -46.6544; // longitude do local de trabalho

  Future<void> _registerPoint() async {
    setState(() {
      _loading = true;
      _message = '';
    });

    try {
      final pos = await GeoService.getCurrentPosition();
      double distance =
          GeoService.distanceBetween(workLat, workLng, pos.latitude, pos.longitude);

      if (distance > 100) {
        setState(() {
          _message = 'Você está fora do raio de 100 metros do trabalho.';
        });
        return;
      }

      await FirebaseFirestore.instance.collection('time_entries').add({
        'uid': FirebaseAuth.instance.currentUser!.uid,
        'timestamp': FieldValue.serverTimestamp(),
        'lat': pos.latitude,
        'lng': pos.longitude,
      });

      setState(() {
        _message = 'Ponto registrado com sucesso!';
      });
    } catch (e) {
      setState(() {
        _message = 'Erro ao registrar ponto: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Ponto')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _registerPoint,
                      child: const Text('Registrar Ponto'),
                    ),
              const SizedBox(height: 24),
              if (_message.isNotEmpty) Text(_message),
            ],
          ),
        ),
      ),
    );
  }
}
