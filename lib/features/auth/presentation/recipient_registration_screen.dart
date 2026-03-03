import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class RecipientRegistrationScreen extends StatefulWidget {
  const RecipientRegistrationScreen({super.key});

  @override
  State<RecipientRegistrationScreen> createState() => _RecipientRegistrationScreenState();
}

class _RecipientRegistrationScreenState extends State<RecipientRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipient Profile', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Basic Details',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'These details will help donors identify and trust your request.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              _buildFieldLabel('Recipient Name'),
              TextFormField(
                decoration: const InputDecoration(hintText: "Enter patient's name"),
                validator: (value) => value!.isEmpty ? 'Please enter recipient name' : null,
              ),
              const SizedBox(height: 20),
              _buildFieldLabel('Attender Name'),
              TextFormField(
                decoration: const InputDecoration(hintText: "Enter caretaker's name"),
                validator: (value) => value!.isEmpty ? 'Please enter attender name' : null,
              ),
              const SizedBox(height: 20),
              _buildFieldLabel('Secondary Mobile (Optional)'),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(hintText: "Alternate contact number"),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.go('/recipient-dashboard');
                    }
                  },
                  child: const Text('SAVE & CONTINUE'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        label,
        style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    );
  }
}
