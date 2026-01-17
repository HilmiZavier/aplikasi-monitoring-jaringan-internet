import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _autoSelectServer = true;
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF7C3AED), Color(0xFF0F172A)],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _header(),
              const SizedBox(height: 24),

              _section(
                'Server',
                SwitchListTile(
                  title: const Text(
                    'Auto Select Server',
                    style: TextStyle(color: Colors.white),
                  ),
                  value: _autoSelectServer,
                  onChanged: (value) {
                    setState(() {
                      _autoSelectServer = value;
                    });
                  },
                  activeColor: Colors.purple,
                ),
              ),

              const SizedBox(height: 16),

              _section(
                'Notifikasi',
                SwitchListTile(
                  title: const Text(
                    'Notifikasi Tes Selesai',
                    style: TextStyle(color: Colors.white),
                  ),
                  value: _notifications,
                  onChanged: (value) {
                    setState(() {
                      _notifications = value;
                    });
                  },
                  activeColor: Colors.purple,
                ),
              ),

              const SizedBox(height: 16),

              _section(
                'Tentang Aplikasi',
                const ListTile(
                  title: Text(
                    'Versi Aplikasi',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text('1.0.0', style: TextStyle(color: Colors.grey)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Text(
          'Pengaturan',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _section(String title, Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
