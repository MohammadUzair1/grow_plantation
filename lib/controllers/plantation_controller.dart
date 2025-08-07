import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary/cloudinary.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/controllers/auth_controller.dart';

class PlantationController extends GetxController {
  RxDouble progress = 0.0.obs;
  var isLoading = false.obs;

  loading(bool v) {
    isLoading.value = v;
    update();
  }

  void updateProgress(int count, int total) {
    progress.value = count / total;
  }

  final cloudinary = Cloudinary.signedConfig(
    apiKey: '738239828382289',
    apiSecret: 'nhdY4whnfMLshA8QXKDAqrtzvFE',
    cloudName: 'dzylo6ksk',
  );
  Future<String?> uploadImageToBackend({required File file}) async {
    // Show a dialog once before upload starts
    Get.dialog(
      AlertDialog(
        title: Text('Uploading Image'),
        content: Obx(() {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LinearProgressIndicator(value: progress.value),
              SizedBox(height: 10),
              Text('${(progress.value * 100).toStringAsFixed(0)}%'),
            ],
          );
        }),
      ),
      barrierDismissible: false,
    );

    try {
      final response = await cloudinary.upload(
        file: file.path,
        fileBytes: await file.readAsBytes(), // Use async
        resourceType: CloudinaryResourceType.image,
        folder: 'plants',
        fileName: file.path.split('/').last,
        progressCallback: (count, total) {
          updateProgress(count, total);
          print('Uploading image with progress: $count/$total');
        },
      );

      Get.back(); // Close the dialog
      return response.url;
    } catch (e) {
      Get.back(); // Close the dialog on error too
      Get.snackbar("Upload Failed", e.toString());
      return null;
    }
  }

  plant(
      {required String plantSpecie,
      required String date,
      required File file,
      required String comments,
      required num latitude,
      required num longitude}) async {
    loading(true);
    AuthController controller = Get.put(AuthController());
    String? imgURL = await uploadImageToBackend(file: file);
    await FirebaseFirestore.instance.collection('pending_plants').add({
      'uid': FirebaseAuth.instance.currentUser!.uid,
      'specie': plantSpecie,
      'image': imgURL,
      'lat': latitude,
      'lng': longitude,
      'comments': comments,
      'date': date,
      'health_status': "Good",
      'growth_stage': 'Seedling',
      'last_updated_by': controller.myUser.value!.firstName,
      'status': 'pending', // pending, approved, declined
      'submitted_at': DateTime.now().toIso8601String(),
      'admin_comments': '', // For admin to add feedback
    });
    loading(false);
    Get.back();
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    Get.snackbar('Success', 'Plantation submitted for admin approval',
        backgroundColor: Colors.orange, colorText: Colors.white);
  }

  updatePlant(
      {required String id,
      required String plantSpecie,
      required String date,
      required File? file,
      required String comments,
      required num latitude,
      required String health,
      required String growthStage,
      required num longitude}) async {
    loading(true);
    AuthController controller = Get.put(AuthController());
    if (file == null) {
      await FirebaseFirestore.instance.collection('plants').doc(id).update({
        'uid': FirebaseAuth.instance.currentUser!.uid,
        'specie': plantSpecie,
        'lat': latitude,
        'lng': longitude,
        'comments': comments,
        'date': date,
        'health_status': health,
        'growth_stage': growthStage,
        'last_updated_by': controller.myUser.value!.firstName,
      });
    } else {
      String? imgURL = await uploadImageToBackend(file: file);
      await FirebaseFirestore.instance.collection('plants').doc(id).update({
        'uid': FirebaseAuth.instance.currentUser!.uid,
        'specie': plantSpecie,
        'image': imgURL,
        'lat': latitude,
        'lng': longitude,
        'comments': comments,
        'date': date,
        'health_status': health,
        'growth_stage': growthStage,
        'last_updated_by': controller.myUser.value!.firstName,
      });
    }

    loading(false);
    Get.back();
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    Get.snackbar('Success', 'Plantation updated successfully',
        backgroundColor: Colors.green, colorText: Colors.white);
  }

  // Admin methods for approving/declining plant submissions
  Future<void> approvePlantSubmission({
    required String pendingPlantId,
    String adminComments = '',
  }) async {
    loading(true);
    try {
      // Get the pending plant document
      DocumentSnapshot pendingDoc = await FirebaseFirestore.instance
          .collection('pending_plants')
          .doc(pendingPlantId)
          .get();

      if (pendingDoc.exists) {
        Map<String, dynamic> plantData =
            pendingDoc.data() as Map<String, dynamic>;

        // Remove pending-specific fields and add to plants collection
        plantData.remove('status');
        plantData.remove('submitted_at');
        plantData.remove('admin_comments');

        // Add to approved plants collection
        await FirebaseFirestore.instance.collection('plants').add(plantData);

        // Update pending document status
        await FirebaseFirestore.instance
            .collection('pending_plants')
            .doc(pendingPlantId)
            .update({
          'status': 'approved',
          'admin_comments': adminComments,
          'approved_at': DateTime.now().toIso8601String(),
        });

        loading(false);
        Get.snackbar('Success', 'Plant submission approved successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      loading(false);
      Get.snackbar('Error', 'Failed to approve submission: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> declinePlantSubmission({
    required String pendingPlantId,
    required String adminComments,
  }) async {
    loading(true);
    try {
      // Update pending document status
      await FirebaseFirestore.instance
          .collection('pending_plants')
          .doc(pendingPlantId)
          .update({
        'status': 'declined',
        'admin_comments': adminComments,
        'declined_at': DateTime.now().toIso8601String(),
      });

      loading(false);
      Get.snackbar('Success', 'Plant submission declined',
          backgroundColor: Colors.orange, colorText: Colors.white);
    } catch (e) {
      loading(false);
      Get.snackbar('Error', 'Failed to decline submission: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }
}
