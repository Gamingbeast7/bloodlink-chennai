import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class DonorRegistrationScreen extends StatefulWidget {
  const DonorRegistrationScreen({super.key});

  @override
  State<DonorRegistrationScreen> createState() => _DonorRegistrationScreenState();
}

class _DonorRegistrationScreenState extends State<DonorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedBloodGroup;
  final List<String> _bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Donor Profile', style: TextStyle(color: Colors.black)),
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
                'Complete your profile',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),
              _buildFieldLabel('Full Name'),
              TextFormField(
                decoration: const InputDecoration(hintText: 'Enter your full name'),
                validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 20),
              _buildFieldLabel('Area in Chennai'),
              TextFormField(
                decoration: const InputDecoration(hintText: 'e.g. Adyar, T.Nagar, Velachery'),
                validator: (value) => value!.isEmpty ? 'Please enter your area' : null,
              ),
              const SizedBox(height: 20),
              _buildFieldLabel('Chennai Pincode'),
              TextFormField(
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(hintText: '600XXX', counterText: ''),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter pincode';
                  if (!value.startsWith('600')) return 'Only Chennai pincodes (600XXX) allowed';
                  if (value.length < 6) return 'Invalid pincode';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildFieldLabel('Blood Group'),
              DropdownButtonFormField<String>(
                value: _selectedBloodGroup,
                decoration: const InputDecoration(hintText: 'Select Blood Group'),
                items: _bloodGroups.map((group) {
                  return DropdownMenuItem(value: group, child: Text(group));
                }).toList(),
                onChanged: (value) => setState(() => _selectedBloodGroup = value),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.go('/donor-dashboard');
                    }
                  },
                  child: const Text('COMPLETE REGISTRATION'),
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
