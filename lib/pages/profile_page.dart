import 'package:flutter/material.dart';
import '../widgets/text_field.dart';
import '../widgets/app_nav_bar.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Иванов Иван Иванович');
  final _emailController = TextEditingController(text: 'test123@mail.ru');
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,  // отключает стрелку назад!
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Аватарка
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://img.icons8.com/color/480/dog.png'),
              ),
              const SizedBox(height: 30),
              CustomTextFormField(
                inputType: InputFieldType.name,
                labelText: 'Имя',
                hintText: 'ФИО',
                prefixIcon: const Icon(Icons.person_outline),
                controller: _nameController,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                inputType: InputFieldType.email,
                labelText: 'Email',
                hintText: 'Email',
                prefixIcon: const Icon(Icons.email_outlined),
                controller: _emailController,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                inputType: InputFieldType.password,
                labelText: 'Пароль',
                hintText: 'Новый пароль',
                prefixIcon: const Icon(Icons.lock_outline),
                controller: _passwordController,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                inputType: InputFieldType.confirmPassword,
                labelText: 'Повторите пароль',
                hintText: 'Повторите пароль',
                prefixIcon: const Icon(Icons.lock_outline),
                controller: _confirmPasswordController,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Профиль сохранен!')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
                ),
                child: const Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppNavBar(currentIndex: 1),
    );
  }
}