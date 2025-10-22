import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ps_software/Presentation/Showdata.dart';
import 'package:ps_software/Presentation/Widgets/ResTextField.dart';
import 'package:ps_software/Service/Rep/apicall.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final picker = ImagePicker();
  File? _image;

  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();

  String? _gender;

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  final UserRepository _userRepository = UserRepository();

  void _submitRegistration() async {
    if (_formKey.currentState!.validate()) {
      try {
        Response response = await _userRepository.registerUser(
          name: nameController.text.trim(),
          gender: _gender ?? '',
          mobile: mobileController.text.trim(),
          email: emailController.text.trim(),
          address: addressController.text.trim(),
          city: cityController.text.trim(),
          photo: _image,
        );

        if (response.statusCode == 200) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registered Successfully'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => UserListScreen()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to register: ${response.data}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isTablet = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(
            horizontal: size.height * 0.02, vertical: size.height * 0.02),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                ResponsiveTextField(
                    controller: nameController,
                    label: 'Name',
                    icon: Icons.person,
                    validator: (v) =>
                        v!.isEmpty ? 'Please enter your name' : null),
                SizedBox(
                  height: size.height * 0.02,
                ),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Gender',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  value: _gender,
                  onChanged: (value) => setState(() => _gender = value),
                  items: ['Male', 'Female', 'Other']
                      .map((gender) =>
                          DropdownMenuItem(value: gender, child: Text(gender)))
                      .toList(),
                  validator: (value) =>
                      value == null ? 'Please select gender' : null,
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                ResponsiveTextField(
                    controller: mobileController,
                    label: 'Mobile',
                    icon: Icons.phone,
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Please enter your mobile number';
                      }
                      if (v.length != 10) {
                        return 'Enter valid 10 digit mobile number';
                      }
                      return null;
                    }),
                SizedBox(
                  height: size.height * 0.02,
                ),
                ResponsiveTextField(
                    controller: emailController,
                    label: 'Email',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        v!.contains('@') ? null : 'Enter valid email address'),
                SizedBox(
                  height: size.height * 0.02,
                ),
                ResponsiveTextField(
                    controller: addressController,
                    label: 'Address',
                    icon: Icons.home,
                    validator: (v) =>
                        v!.isEmpty ? 'Please enter your address' : null),
                SizedBox(
                  height: size.height * 0.02,
                ),
                ResponsiveTextField(
                    controller: cityController,
                    label: 'City',
                    icon: Icons.location_city,
                    validator: (v) =>
                        v!.isEmpty ? 'Please enter your city' : null),
                SizedBox(
                  height: size.height * 0.02,
                ),
                const Align(
                    alignment: Alignment.centerLeft, child: Text('Photo')),
                SizedBox(
                  height: size.height * 0.02,
                ),
                GestureDetector(
                  onTap: _pickImage,
                  child: Center(
                    child: CircleAvatar(
                      radius: isTablet ? 70 : 50,
                      backgroundColor: Colors.grey[300],
                      backgroundImage:
                          _image != null ? FileImage(_image!) : null,
                      child: _image == null
                          ? Icon(Icons.camera_alt,
                              size: isTablet ? 50 : 35, color: Colors.grey[700])
                          : null,
                    ),
                  ),
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        backgroundColor: Colors.blueAccent),
                    onPressed: () {
                      _submitRegistration();
                    },
                    child: Text('Register',
                        style: TextStyle(
                            fontSize: isTablet ? 20 : 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
