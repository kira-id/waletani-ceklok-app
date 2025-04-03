import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/rbw.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<Rbw>> getRbws() async {
    final snapshot = await firestore.collection('rbws').get();
    return snapshot.docs.map((doc) {
      return Rbw(
        id: doc.id,
        name: doc['name'],
      );
    }).toList();
  }

  Future<void> addRbw(Rbw rbw) async {
    await firestore.collection('rbws').doc(rbw.id).set({
      'name': rbw.name,
    });
  }

  Future<Rbw> getRbw(String rbwId) async {
    final doc = await firestore.collection('rbws').doc(rbwId).get();
    return Rbw(
      id: doc.id,
      name: doc['name'],
    );
  }
}
