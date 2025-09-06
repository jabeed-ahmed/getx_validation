import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'form_controller.dart';
import 'custom_text_form_field.dart'; // add this import

class MyFormPage extends StatelessWidget {
  final FormController controller = Get.put(FormController());

  MyFormPage({super.key});

  bool hasError(String? value) => value == null || value.isEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetBuilder Form Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GetBuilder<FormController>(
          builder: (_) {
            // Determine error states for filling
            bool field1Error = hasError(controller.field1Controller.text);
            bool field2Error = hasError(controller.field2Controller.text);
            bool field3Error = hasError(controller.field3Controller.text);
            bool field4Error = hasError(controller.field4Controller.text);
            bool dropdown1Error = controller.dropdownValue1 == null;
            bool dropdown2Error = controller.dropdownValue2 == null;

            return SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                autovalidateMode: AutovalidateMode.disabled,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: controller.field1Controller,
                      label: 'Field 1',
                      hasError: field1Error,
                      validator:
                          (value) =>
                              hasError(value) ? 'Please enter Field 1' : null,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: controller.field2Controller,
                      label: 'Field 2',
                      hasError: field2Error,
                      validator:
                          (value) =>
                              hasError(value) ? 'Please enter Field 2' : null,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: controller.field3Controller,
                      label: 'Field 3',
                      hasError: field3Error,
                      validator:
                          (value) =>
                              hasError(value) ? 'Please enter Field 3' : null,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: controller.field4Controller,
                      label: 'Field 4',
                      hasError: field4Error,
                      validator:
                          (value) =>
                              hasError(value) ? 'Please enter Field 4' : null,
                    ),
                    const SizedBox(height: 24),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Dropdown 1',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.deepPurple,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor:
                            dropdown1Error
                                ? Colors.red.shade50
                                : Colors.transparent,
                        errorStyle: const TextStyle(color: Colors.red),
                      ),
                      value: controller.dropdownValue1,
                      validator:
                          (value) =>
                              value == null ? 'Please select an option' : null,
                      items:
                          controller.dropdownOptions1
                              .map(
                                (option) => DropdownMenuItem(
                                  value: option,
                                  child: Text(option),
                                ),
                              )
                              .toList(),
                      onChanged: controller.updateDropdown1,
                    ),
                    const SizedBox(height: 24),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Dropdown 2',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.deepPurple,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor:
                            dropdown2Error
                                ? Colors.red.shade50
                                : Colors.transparent,
                        errorStyle: const TextStyle(color: Colors.red),
                      ),
                      value: controller.dropdownValue2,
                      validator:
                          (value) =>
                              value == null ? 'Please select an option' : null,
                      items:
                          controller.dropdownOptions2
                              .map(
                                (option) => DropdownMenuItem(
                                  value: option,
                                  child: Text(option),
                                ),
                              )
                              .toList(),
                      onChanged: controller.updateDropdown2,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            controller.resetForm();
                          },
                          child: const Text('Reset'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (controller.formKey.currentState?.validate() ??
                                false) {
                              // submission logic here
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Form Submitted')),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please complete the form'),
                                ),
                              );
                            }
                          },
                          child: const Text('Submit'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
