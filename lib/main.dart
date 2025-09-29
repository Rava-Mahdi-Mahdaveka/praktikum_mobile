import 'package:flutter/material.dart';

void main() {
  runApp(const RuangKelasWireframe());
}

class RuangKelasWireframe extends StatelessWidget {
  const RuangKelasWireframe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          color: Colors.white,
          child: Column(
            children: [
              const SizedBox(height: 30),
              
              Image.asset(
                "assets/logo.png",
                width: 120,
                height: 120,
              ),
              const SizedBox(height: 20),

              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _pageLogin(),
                    _pageDashboard(),
                    _pageJadwal(),
                    _pageFormPeminjaman(),
                    _pageRiwayat(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageLogin() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text("Halaman 1: Login"),
        _frame(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Center(child: Text("Login")),
              Container(
                width: 60,
                height: 60,
                margin: const EdgeInsets.symmetric(vertical: 5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey,
                ),
              ),
              _box(),
              _box(),
              _button(text: "Login"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pageDashboard() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text("Halaman 2: Dashboard Utama"),
        _frame(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Center(child: Text("Dashboard")),
              _box(),
              _box(),
              _box(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pageJadwal() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text("Halaman 3: Jadwal Ruang Kelas"),
        _frame(
          child: Column(
            children: [
              const Center(child: Text("Jadwal Ruang Kelas")),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 3.5,
                  children: List.generate(6, (index) {
                    return _box();
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pageFormPeminjaman() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text("Halaman 4: Form Peminjaman"),
        _frame(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Center(child: Text("Form Peminjaman")),
              _box(),
              _box(),
              _button(text: "Submit"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pageRiwayat() {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text("Halaman 5: Riwayat Peminjaman"),
        _frame(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Center(child: Text("Riwayat Peminjaman")),
              _box(),
              _box(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _button(text: "Hapus"),
                  _button(text: "Edit"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _frame({required Widget child}) {
    return Container(
      width: 220,
      height: 391,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _box() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _button({String text = ""}) {
    return Container(
      height: 40,
      width: 80,
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(child: Text(text)),
    );
  }
}
