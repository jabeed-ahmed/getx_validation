import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormController extends GetxController {
  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Form field controllers
  final TextEditingController field1Controller = TextEditingController();
  final TextEditingController field2Controller = TextEditingController();
  final TextEditingController field3Controller = TextEditingController();
  final TextEditingController field4Controller = TextEditingController();

  // Dropdown selected values
  String? dropdownValue1;
  String? dropdownValue2;

  // Dropdown options
  final List<String> dropdownOptions1 = ['Option 1', 'Option 2', 'Option 3'];
  final List<String> dropdownOptions2 = ['Choice A', 'Choice B', 'Choice C'];

  // Update dropdown 1 selection
  void updateDropdown1(String? value) {
    dropdownValue1 = value;
    update(); // triggers GetBuilder to rebuild
  }

  // Update dropdown 2 selection
  void updateDropdown2(String? value) {
    dropdownValue2 = value;
    update();
  }

  // Form validation method
  bool validateForm() {
    final form = formKey.currentState;
    if (form == null) return false;
    if (!form.validate()) {
      return false;
    }
    // Additional dropdown validation if needed
    if (dropdownValue1 == null || dropdownValue2 == null) {
      Get.snackbar('Error', 'Please select both dropdown options');
      return false;
    }
    form.save();
    return true;
  }

  void resetForm() {
    formKey.currentState
        ?.reset(); // Clears validation errors and resets form state
    field1Controller.clear();
    field2Controller.clear();
    field3Controller.clear();
    field4Controller.clear();
    dropdownValue1 = null;
    dropdownValue2 = null;
    update(); // Refresh UI
  }
}
