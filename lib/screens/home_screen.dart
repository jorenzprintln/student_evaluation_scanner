import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'camera_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faculty Evaluation Scanner')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // Get available cameras
            final cameras = await availableCameras();
            if (cameras.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No camera available')),
              );
              return;
            }
            
            // Navigate to camera screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CameraScreen(camera: cameras.first),
              ),
            );
          },
          child: const Text('Scan Evaluation Form'),
        ),
      ),
    );
  }
}