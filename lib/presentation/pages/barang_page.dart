import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflite_ex/presentation/controller/barang_controller.dart';

import '../../model/barang.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

  void _showFormDialog(BuildContext context, BarangController controller, {Barang? barang}) {
    final namaController = TextEditingController(text: barang?.nama ?? "");
    final hargaController = TextEditingController(text: barang?.harga.toString() ?? "");
    final stokController = TextEditingController(text: barang?.stok.toString() ?? "");

    Get.defaultDialog(
      title: barang == null ? "Tambah Barang" : "Edit Barang",
      content: Column(
        children: [
          TextField(
            controller: namaController,
            decoration: InputDecoration(labelText: "Nama Barang"),
          ),
          TextField(
            controller: hargaController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: "Harga"),
          ),
          TextField(
            controller: stokController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: "Stok"),
          ),
        ],
      ),
      textConfirm: "Simpan",
      textCancel: "Batal",
      onConfirm: () {
        final data = Barang(
          id: barang?.id,
          nama: namaController.text,
          harga: int.tryParse(hargaController.text) ?? 0,
          stok: int.tryParse(stokController.text) ?? 0,
        );

        if (barang == null) {
          controller.tambahBarang(data);
        } else {
          controller.updateBarang(data);
        }
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();
    return Scaffold(
      appBar: AppBar(title: Text("Barang Home")),
      body: Column(
        children: [
          Text("Daftar Barang"),
          Expanded(
            child: Obx(() {
              if (controller.listBarang.isEmpty) {
                return Center(child: Text("Belum ada data"));
              }

              return ListView.builder(
                itemCount: controller.listBarang.length,
                itemBuilder: (context, index) {
                  final item = controller.listBarang[index];
                  return Card(
                    child: ListTile(
                      title: Text(item.nama),
                      subtitle: Text("Harga: ${item.harga} | Stok: ${item.stok}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => _showFormDialog(context, controller, barang: item),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              if (item.id != null) {
                                controller.hapusBarang(item.id!);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormDialog(context, controller),
        child: Icon(Icons.add),
      ),
    );
  }
}