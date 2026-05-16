import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spinecodes_store/models/veg_model.dart';

class VegetableProvider extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  List<VegetableModel> _vegetables = [];
  List<VegetableModel> get vegetables => _vegetables;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ---------------- FETCH ----------------
  Future<void> fetchVegetables() async {
    try {
      _isLoading = true;
      notifyListeners();

      final snapshot =
          await firestore.collection('vegetables').get();

      _vegetables = snapshot.docs
          .map((e) => VegetableModel.fromJson(e.data(), e.id))
          .toList();

    } catch (e) {
      debugPrint("Fetch Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  // ---------------- ADD ----------------
Future<void> addVegetable(String name) async {
  await firestore.collection('vegetables').add({
    'name': name,
    'isAvailable': true,
  });

  await fetchVegetables();
}

  // ---------------- DELETE ----------------
  Future<void> deleteVegetable(String id) async {
    try {
      await firestore.collection('vegetables').doc(id).delete();

      _vegetables.removeWhere((e) => e.id == id);
      notifyListeners();

    } catch (e) {
      debugPrint("Delete Error: $e");
    }
  }

  // ---------------- UPDATE ----------------
  Future<void> updateVegetable(VegetableModel veg) async {
    try {
      await firestore
          .collection('vegetables')
          .doc(veg.id)
          .update(veg.toJson());

      final index = _vegetables.indexWhere((e) => e.id == veg.id);

      if (index != -1) {
        _vegetables[index] = veg;
        notifyListeners();
      }

    } catch (e) {
      debugPrint("Update Error: $e");
    }
  }

  // ---------------- TOGGLE STATUS ----------------
  Future<void> toggleStatus(VegetableModel veg) async {
    try {
      final updated = veg.copyWith(
        isAvailable: !veg.isAvailable,
      );

      await firestore
          .collection('vegetables')
          .doc(veg.id)
          .update(updated.toJson());

      final index = _vegetables.indexWhere((e) => e.id == veg.id);

      if (index != -1) {
        _vegetables[index] = updated;
        notifyListeners();
      }

    } catch (e) {
      debugPrint("Toggle Error: $e");
    }
  }

  // ---------------- STATS ----------------
  int get availableCount =>
      _vegetables.where((e) => e.isAvailable).length;

  int get unavailableCount =>
      _vegetables.where((e) => !e.isAvailable).length;
}