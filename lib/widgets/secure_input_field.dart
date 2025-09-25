import 'package:flutter/material.dart';

/// A secure text input field example using a TextEditingController with enhanced styling.
class SecureInputField extends StatefulWidget {
  const SecureInputField({super.key});

  @override
  State<SecureInputField> createState() => _SecureInputFieldState();
}

class _SecureInputFieldState extends State<SecureInputField> {
  final _inputController = TextEditingController();
  bool _isPasswordHidden = true;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _inputController,
          obscureText: _isPasswordHidden,
          decoration: InputDecoration(
            icon: const Icon(Icons.security, color: Colors.indigo),
            border: const OutlineInputBorder(),
            labelText: 'Enter your secure password',
            labelStyle: const TextStyle(color: Colors.indigo),
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordHidden ? Icons.visibility : Icons.visibility_off,
                color: Colors.indigo.shade600,
              ),
              onPressed: () =>
                  setState(() => _isPasswordHidden = !_isPasswordHidden),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () {
            final enteredValue = _inputController.text;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('You entered: $enteredValue'),
                backgroundColor: Colors.indigo.shade600,
              ),
            );
          },
          icon: const Icon(Icons.check),
          label: const Text('Verify Input'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo.shade600,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
