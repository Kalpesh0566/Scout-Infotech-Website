import 'package:flutter/material.dart';

import '../utilis/styles.dart';

class ContactHomePage extends StatefulWidget {
  const ContactHomePage({super.key});

  @override
  State<ContactHomePage> createState() => _ContactHomePageState();
}

class _ContactHomePageState extends State<ContactHomePage> {
  final _nameController = TextEditingController();
  final _companyController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;

          return Column(
            children: [
              // Row 1: Name + Company
              isDesktop
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _fieldWrapper(
                    isDesktop,
                    _textField("Name", controller: _nameController),
                  ),
                  const SizedBox(width: 15),
                  _fieldWrapper(
                    isDesktop,
                    _textField("Company Name",
                        controller: _companyController),
                  ),
                ],
              )
                  : Column(
                children: [
                  _textField("Name", controller: _nameController),
                  const SizedBox(height: 15),
                  _textField("Company Name",
                      controller: _companyController),
                ],
              ),
              const SizedBox(height: 15),

              // Row 2: Phone + Email
              isDesktop
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _fieldWrapper(
                    isDesktop,
                    _textField("Phone Number",
                        controller: _phoneController),
                  ),
                  const SizedBox(width: 15),
                  _fieldWrapper(
                    isDesktop,
                    _textField("Email Address",
                        controller: _emailController),
                  ),
                ],
              )
                  : Column(
                children: [
                  _textField("Phone Number",
                      controller: _phoneController),
                  const SizedBox(height: 15),
                  _textField("Email Address",
                      controller: _emailController),
                ],
              ),
              const SizedBox(height: 15),

              // ✅ Message Box (full width & bigger height)
              SizedBox(
                width: isDesktop ? 720 : double.infinity,
                child: _textField(
                  "Please enter your message here",
                  maxLines: 8,
                  controller: _messageController,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _submitForm,
                child: const Text("Send Message"),
              ),
            ],
          );
        },
      ),
    );
  }

  // ================== Reusable Wrapper ==================
  Widget _fieldWrapper(bool isDesktop, Widget child) {
    return isDesktop
        ? SizedBox(width: 350, child: child) // Desktop: fixed width
        : child;
  }

  // ================= REUSABLE TEXTFIELD =================
  Widget _textField(String label,
      {int maxLines = 1, TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: textColors,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.white, width: 1),
            ),
          ),
        ),
      ],
    );
  }

  // ================= FORM SUBMIT =================
  void _submitForm() {
    final name = _nameController.text.trim();
    final company = _companyController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill required fields (*)")),
      );
      return;
    }

    if (phone.isNotEmpty && !RegExp(r'^[0-9]+$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid phone number")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Message Sent!")),
    );

    _nameController.clear();
    _companyController.clear();
    _phoneController.clear();
    _emailController.clear();
    _messageController.clear();
  }
}
