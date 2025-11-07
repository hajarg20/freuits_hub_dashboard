import 'package:cloud_firestore/cloud_firestore.dart';
import 'data_service.dart';

class FireStoreService implements DatabaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {
    try {
      if (documentId != null) {
        await firestore.collection(path).doc(documentId).set(data);
      } else {
        await firestore.collection(path).add(data);
      }
      print('✅ Data added successfully');
    } catch (e, s) {
      print('❌ Firestore addData ERROR: $e');
      print(s);
      rethrow;
    }
  }

  @override
  Future<dynamic> getData({
    required String path,
    String? documentId,
    Map<String, dynamic>? query,
  }) async {
    try {
      if (documentId != null) {
        var data = await firestore.collection(path).doc(documentId).get();
        return data.data();
      } else {
        var data = await firestore.collection(path).get();
        return data.docs.map((e) => e.data()).toList();
      }
    } catch (e, s) {
      print('❌ Firestore getData ERROR: $e');
      print(s);
      rethrow;
    }
  }

  @override
  Future<bool> checkIfDataExists({
    required String path,
    required String documentId,
  }) async {
    try {
      var data = await firestore.collection(path).doc(documentId).get();
      return data.exists;
    } catch (e, s) {
      print('❌ Firestore checkIfDataExists ERROR: $e');
      print(s);
      rethrow;
    }
  }

  @override
  Stream<List<Map<String, dynamic>>> streamData({
    required String path,
    Map<String, dynamic>? query,
  }) async* {
    Query<Map<String, dynamic>> collection = firestore.collection(path);

    if (query != null) {
      if (query['orderBy'] != null) {
        collection = collection.orderBy(
          query['orderBy'],
          descending: query['descending'] ?? false,
        );
      }
      if (query['limit'] != null) {
        collection = collection.limit(query['limit']);
      }
    }

    await for (var snapshot in collection.snapshots()) {
      yield snapshot.docs.map((e) => e.data()).toList();
    }
  }

  @override
  Future<void> updateData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {
    try {
      if (documentId == null || documentId.isEmpty) {
        throw Exception('Document ID must not be empty');
      }

      print(
        '📄 Trying to update document: path=$path, id=$documentId, data=$data',
      );

      await firestore.collection(path).doc(documentId).update(data);

      print('✅ Document updated successfully');
    } catch (e, s) {
      print('❌ Firestore updateData ERROR: $e');
      print(s);
      rethrow;
    }
  }
}
