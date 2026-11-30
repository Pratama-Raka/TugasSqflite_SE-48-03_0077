import 'package:get/get.dart';
import 'package:sqflite_ex/data/dao/barang_dao.dart';
import 'package:sqflite_ex/data/database/db_helper.dart';
import 'package:sqflite_ex/data/repo/barang_repo.dart';
import 'package:sqflite_ex/presentation/controller/barang_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DbHelper>(() => DbHelper());
    Get.put<BarangDao>(BarangDao(Get.find<DbHelper>()));
    Get.put<BarangRepo>(BarangRepoImpl(dao: Get.find<BarangDao>()));
    Get.put(BarangController(repo: Get.find<BarangRepo>()));
  }
}