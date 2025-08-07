import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grow_plantation3/controllers/plantation_controller.dart';
import 'package:grow_plantation3/reusables/custom_button.dart';
import 'package:image_picker/image_picker.dart';

class UpdatePlantScreen extends StatefulWidget {
  final QueryDocumentSnapshot<Map<String, dynamic>> document;

  const UpdatePlantScreen({super.key, required this.document});
  @override
  _UpdatePlantScreenState createState() => _UpdatePlantScreenState();
}

class _UpdatePlantScreenState extends State<UpdatePlantScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _image;
  DateTime? _selectedDate = DateTime.now();
  Position? _position;

  PlantationController controller = Get.put(PlantationController());

  // Function to open the camera
  Future<void> _openCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _image = File(image.path);
      });
    }
  }

  Future<void> _openGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _image = File(image.path);
      });
    }
  }

  Future<void> _fetchLocation() async {
    final permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return;

    final pos = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
      accuracy: LocationAccuracy.high,
    ));
    setState(() => _position = pos);
  }

  getPlantDetails() async {
    controller.loading(true);
    var plant = widget.document;
    treeSpecieController.text = plant['specie'];
    dateController.text = plant['date'].toString().split(' ')[0];
    commentsController.text = plant['comments'];
    health = plant['health_status'];
    growthStage = plant['growth_stage'];
    controller.loading(false);
  }

  @override
  void initState() {
    // Initialize the plantation controller
    WidgetsBinding.instance.addPostFrameCallback((t) {
      getPlantDetails();
      _fetchLocation();
    });

    super.initState();
  }

  TextEditingController treeSpecieController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController commentsController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String health = 'Good';
  String growthStage = 'Seedling';

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: PlantationController(),
        builder: (controller) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              child: Stack(
                children: [
                  // 🌿 Background Image (Same as Dashboard)
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/bg-image.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🌟 Gradient AppBar (Same as Dashboard)
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF62825D),
                              Color(0xFF1F5D15),
                            ],
                            stops: [0.5, 1.0],
                          ),
                        ),
                        padding:
                            EdgeInsets.symmetric(vertical: 15, horizontal: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            BackButton(
                              color: Colors.white,
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Update Plantation",
                              style: GoogleFonts.poppins(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),
                      Form(
                        key: _formKey,
                        child: Center(
                          child: Container(
                            width: Get.width * 0.8,
                            height: Get.height * 0.7,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  const Color(0xFF2D5527).withOpacity(0.88),
                                  const Color(0xFF55A149).withOpacity(1.0),
                                  const Color(0xFF539D47).withOpacity(1.0),
                                  const Color(0xFF63BB55).withOpacity(0.64),
                                ],
                                stops: const [0.0, 0.5, 0.75, 1.0],
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    _buildLabel('Tree Species'),
                                    SizedBox(height: 10),
                                    _buildTextField(treeSpecieController,
                                        'Enter your Plant Specie', false),
                                    SizedBox(height: 20),
                                    _buildLabel('Plantation Date'),
                                    SizedBox(height: 10),
                                    GestureDetector(
                                      onTap: () async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate:
                                              _selectedDate ?? DateTime.now(),
                                          firstDate: DateTime(2000),
                                          lastDate: DateTime.now(),
                                        );
                                        if (picked != null) {
                                          setState(
                                              () => _selectedDate = picked);
                                          dateController.text = picked
                                              .toIso8601String()
                                              .split('T')[0];
                                        }
                                      },
                                      child: AbsorbPointer(
                                        child: _buildTextField(
                                          dateController,
                                          'Date',
                                          false,
                                          readOnly: true,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    _buildLabel('Upload photo'),
                                    SizedBox(height: 10),
                                    GestureDetector(
                                        onTap: () {
                                          showDialog(
                                              context: context,
                                              builder: (_) => AlertDialog(
                                                    title:
                                                        Text('Choose from..'),
                                                    content: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            ElevatedButton(
                                                              onPressed: () {
                                                                Get.back();

                                                                _openCamera();
                                                              },
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        8.0),
                                                                child: Column(
                                                                  children: [
                                                                    Icon(Icons
                                                                        .camera_alt),
                                                                    Text(
                                                                        'Camera'),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            ElevatedButton(
                                                              onPressed: () {
                                                                Get.back();
                                                                _openGallery();
                                                              },
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        8.0),
                                                                child: Column(
                                                                  children: [
                                                                    Icon(Icons
                                                                        .photo),
                                                                    Text(
                                                                        'Gallery'),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ));
                                        },
                                        child: _image == null
                                            ? Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      height: 90,
                                                      padding:
                                                          EdgeInsets.all(10),
                                                      width: Get.width * 0.25,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                          color: Colors.white,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      child: Image.network(
                                                        widget
                                                            .document['image'],
                                                        height: 70,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  UploadPhotoWidget(),
                                                ],
                                              )
                                            : Container(
                                                height: 90,
                                                width: Get.width,
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.white,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    image: DecorationImage(
                                                        fit: BoxFit.cover,
                                                        image: FileImage(
                                                            _image!))),
                                              )),
                                    SizedBox(height: 20),
                                    _buildLabel('Comments'),
                                    SizedBox(height: 10),
                                    _buildTextField(
                                        commentsController, 'Comments', false),
                                    SizedBox(height: 20),
                                    _buildLabel('Health'),
                                    SizedBox(height: 10),
                                    DropdownButton(
                                      dropdownColor: Colors.green,
                                      value: health,
                                      isExpanded: true,
                                      iconEnabledColor: Colors.white,
                                      items: [
                                        DropdownMenuItem(
                                          value: 'Good',
                                          child: Text(
                                            'Good',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Moderate',
                                          child: Text(
                                            'Moderate',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Poor',
                                          child: Text(
                                            'Poor',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                      onChanged: (v) {
                                        setState(() {
                                          health = v!;
                                        });
                                      },
                                    ),
                                    SizedBox(height: 20),
                                    _buildLabel('Growth Stage'),
                                    SizedBox(height: 10),
                                    DropdownButton(
                                      dropdownColor: Colors.green,
                                      value: growthStage,
                                      isExpanded: true,
                                      iconEnabledColor: Colors.white,
                                      items: [
                                        DropdownMenuItem(
                                          value: 'Seedling',
                                          child: Text(
                                            'Seedling',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Sapling',
                                          child: Text(
                                            'Sapling',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Mature',
                                          child: Text(
                                            'Mature',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                      onChanged: (v) {
                                        setState(() {
                                          growthStage = v!;
                                        });
                                      },
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: CustomButton(
                          text: 'Update',
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              controller.updatePlant(
                                  id: widget.document.id,
                                  health: health,
                                  growthStage: growthStage,
                                  plantSpecie: treeSpecieController.text,
                                  date: _selectedDate.toString(),
                                  file: _image,
                                  comments: commentsController.text,
                                  latitude: _position!.latitude,
                                  longitude: _position!.longitude);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  controller.isLoading.value
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          );
        });
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      textAlign: TextAlign.left,
      style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String hintText, bool obscure,
      {bool readOnly = false}) {
    return TextFormField(
      style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
      readOnly: readOnly,
      validator: (value) {
        if (value!.isEmpty) {
          return 'field required';
        }
        return null;
      },
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: hintText,
        labelStyle: const TextStyle(color: Color(0xffd9d9d9), fontSize: 10),
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xffd9d9d9)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xffD9D9D9), width: 1),
        ),
      ),
    );
  }
}

class UploadPhotoWidget extends StatelessWidget {
  const UploadPhotoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      width: Get.width * 0.25,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.camera_alt,
            color: Colors.white,
            size: 30,
          ),
          SizedBox(height: 10),
          Text(
            'Click To Upload Photo',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 10, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
