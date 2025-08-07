import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grow_plantation3/model/plant_user.dart';
import 'package:grow_plantation3/view/admin/admin_dashboard_screen.dart';
import 'package:grow_plantation3/view/home_screen.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var accessToken = ''.obs;

  bool isChecked = false;

  loading(bool v) {
    isLoading.value = v;
    update();
  }

  Rx<PlantUser?> myUser = Rx(null);

  getUserFromFirestore({String? uid}) async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .where('uid', isEqualTo: uid ?? FirebaseAuth.instance.currentUser!.uid)
        .get();
    if (doc.docs.first.exists) {
      log('User found!', name: 'success');
      myUser.value = PlantUser.fromMap(doc.docs.first.data());
      update();
    } else {}
  }

  Future createUser(
      {required String firstname,
      required String lastname,
      required String email,
      required String password}) async {
    try {
      loading(true);
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await FirebaseFirestore.instance.collection('users').add({
        "uid": userCredential.user?.uid,
        "firstName": firstname,
        "lastName": lastname,
        "email": email,
        "role": "user",
      });
      loading(false);
      Get.offAll(HomePage());
    } on FirebaseAuthException catch (e) {
      loading(false);
      Get.closeAllSnackbars();
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      loading(false);
    }
  }

  Future loginUser({required String email, required String password}) async {
    try {
      loading(true);
      var user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      await getUserFromFirestore(uid: user.user?.uid);
      loading(false);
      if (myUser.value?.role == 'admin') {
        Get.offAll(AdminDashboard());
      } else {
        Get.offAll(HomePage());
      }
    } on FirebaseAuthException catch (e) {
      loading(false);
      Get.closeAllSnackbars();
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      loading(false);
    }
  }

  updateUser({
    required String firstName,
    required String lastName,
  }) async {
    loading(true);
    var doc = await FirebaseFirestore.instance
        .collection('users')
        .where('uid', isEqualTo: myUser.value!.uid)
        .get();
    await FirebaseFirestore.instance
        .collection('users')
        .doc(doc.docs.first.id)
        .update({
      'firstName': firstName,
      'lastName': lastName,
    });
    loading(false);
    Get.closeAllSnackbars();
    Get.snackbar(
      "Success",
      "Profile Data Updated Successfully",
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  forgotPassword({required String email}) async {
    try {
      loading(true);
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      loading(false);
      Get.snackbar(
        "Success",
        "Password reset link has been sent to you! Check your email",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } on FirebaseAuthException catch (e) {
      loading(false);
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void toggleCheckbox(bool? value) {
    isChecked = value ?? false;
    update(); // Updates the UI
  }

  @override
  void onInit() {
    if (FirebaseAuth.instance.currentUser != null) {
      getUserFromFirestore();
    }
    super.onInit();
  }
}
