import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/expense_model.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Inisialisasi Hive
  await Hive.initFlutter();

  // 2. Buka Box Database
  var box = await Hive.openBox('expense_box');

  // 3. FITUR DUMMY OTOMATIS: Jika database kosong, isi dengan data contoh mahasiswa
  if (box.isEmpty) {
    print("=== DATABASE KOSONG: Menyuntikkan Data Dummy Otomatis ===");

    // List Data Dummy Realistis Sesuai Kategori
    List<ExpenseModel> dummyExpenses = [
      ExpenseModel(
        id: "dummy1",
        title: "Nasi Goreng Kantin & Es Teh",
        amount: 20000,
        date: DateTime.now().subtract(const Duration(days: 1)),
        category: "Makanan",
      ),
      ExpenseModel(
        id: "dummy2",
        title: "Bensin Pertalite Motor",
        amount: 30000,
        date: DateTime.now(),
        category: "Transportasi",
      ),
      ExpenseModel(
        id: "dummy3",
        title: "Top-up Game / Nongkrong Kafe",
        amount: 50000,
        date: DateTime.now(),
        category: "Hiburan",
      ),
      ExpenseModel(
        id: "dummy4",
        title: "Kuota Internet Bulanan 50GB",
        amount: 85000,
        date: DateTime.now().subtract(const Duration(days: 2)),
        category: "Belanja",
      ),
    ];

    // Simpan semua data dummy ke dalam Hive Box
    for (var expense in dummyExpenses) {
      await box.put(expense.id, expense.toMap());
    }

    print("=== Sukses Menyuntikkan ${box.length} Data Dummy ===");
  } else {
    print("=== DATABASE TERDETEKSI: Jumlah data aktif = ${box.length} ===");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pengeluaran',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: false),
      home: const SplashScreen(),
    );
  }
}
