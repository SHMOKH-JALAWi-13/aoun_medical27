import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  final void Function(AppUser user) onAuthenticated;

  const LoginScreen({super.key, required this.onAuthenticated});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  bool _isLogin = true;
  bool _loading = false;
  bool _hidePassword = true;
  String _role = AppUser.requester;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final user = _isLogin
          ? await AuthService.login(_phone.text.trim(), _password.text)
          : await AuthService.register(
              name: _name.text.trim(),
              phone: _phone.text.trim(),
              password: _password.text,
              role: _role,
            );
      widget.onAuthenticated(user);
    } on AuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Icon(Icons.medical_services, size: 64, color: scheme.primary),
                  const SizedBox(height: 8),
                  Text('عَوْن الطبي',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(_isLogin ? 'تسجيل الدخول' : 'إنشاء حساب جديد'),
                  const SizedBox(height: 24),
                  if (!_isLogin) ...[
                    TextFormField(
                      controller: _name,
                      decoration: const InputDecoration(
                          labelText: 'الاسم', border: OutlineInputBorder()),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'الاسم مطلوب'
                          : null,
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                        labelText: 'رقم الجوال',
                        hintText: '05xxxxxxxx',
                        border: OutlineInputBorder()),
                    validator: (v) =>
                        RegExp(r'^05\d{8}$').hasMatch((v ?? '').trim())
                            ? null
                            : 'أدخل رقمًا صحيحًا يبدأ بـ 05 (10 أرقام)',
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _password,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(_hidePassword
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () =>
                            setState(() => _hidePassword = !_hidePassword),
                      ),
                    ),
                    validator: (v) => (v == null || v.length < 6)
                        ? 'كلمة المرور 6 أحرف على الأقل'
                        : null,
                  ),
                  if (!_isLogin) ...[
                    const SizedBox(height: 16),
                    const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text('نوع الحساب')),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(
                            value: AppUser.requester,
                            label: Text('طالب مساعدة'),
                            icon: Icon(Icons.person)),
                        ButtonSegment(
                            value: AppUser.volunteer,
                            label: Text('متطوع'),
                            icon: Icon(Icons.volunteer_activism)),
                      ],
                      selected: {_role},
                      onSelectionChanged: (s) =>
                          setState(() => _role = s.first),
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _loading ? null : _submit,
                      child: _loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : Text(_isLogin ? 'دخول' : 'إنشاء الحساب'),
                    ),
                  ),
                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => setState(() => _isLogin = !_isLogin),
                    child: Text(_isLogin
                        ? 'ما عندك حساب؟ سجّل الآن'
                        : 'عندك حساب؟ سجّل الدخول'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
