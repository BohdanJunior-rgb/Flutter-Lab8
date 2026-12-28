import 'dart:convert';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Головний віджет застосунку
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Лабораторна робота №8',

      // Глобальне оформлення застосунку
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),

        scaffoldBackgroundColor: const Color(0xFFF0FDFA),

        // Оформлення тексту
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF115E59),
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Colors.black54,
          ),
        ),

        // Оформлення полів введення
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          prefixIconColor: Colors.teal,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Colors.teal,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Colors.teal,
              width: 2,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
          ),

          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
          ),

          errorStyle: const TextStyle(
            color: Colors.red,
            fontSize: 13,
          ),
          errorMaxLines: 2,
        ),

        // Оформлення основних кнопок
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F766E),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 55),
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),

        // Оформлення кнопок із рамкою
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.teal.shade800,
            minimumSize: const Size(double.infinity, 55),
            side: const BorderSide(
              color: Colors.teal,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),

        // Оформлення текстових кнопок
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.teal.shade800,
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),

      home: const AuthScreen(
        mode: AuthMode.login,
      ),
    );
  }
}

// Типи екранів
enum AuthMode {
  login,
  register,
  reset,
}

// Вбудоване зображення логотипа
final logoBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAMAAABEpIrGAAAABlBMVEUAAAD///+l2Z/dAAAAAXRSTlMAQObYZgAAAFNJREFUOMvt0bsBACAIA9Fk/6Utle8tICUvFhHpj0xucpOb3OQmN7mnttFr3eSlb/ZcuLhqvH0ye+jc+bts/VkPfhPzB5OHBJwHDyjtCWlPaJ/ODz9TANkKONakAAAAAElFTkSuQmCC',
);

// Екран авторизації, реєстрації та відновлення
class AuthScreen extends StatefulWidget {
  final AuthMode mode;

  const AuthScreen({
    super.key,
    required this.mode,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? nameError;
  String? emailError;
  String? passwordError;

  bool hidePassword = true;

  bool get isLogin => widget.mode == AuthMode.login;
  bool get isRegister => widget.mode == AuthMode.register;
  bool get isReset => widget.mode == AuthMode.reset;

  // Заголовок відповідного екрана
  String get screenTitle {
    if (isRegister) return 'Реєстрація';
    if (isReset) return 'Відновлення пароля';
    return 'Авторизація';
  }

  String get buttonTitle {
    if (isRegister) return 'Зареєструватися';
    if (isReset) return 'Відновити пароль';
    return 'Увійти';
  }

  // Валідація введених даних
  void validateData() {
    FocusScope.of(context).unfocus();

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    setState(() {
      nameError = null;
      emailError = null;
      passwordError = null;

      // Перевірка імені
      if (isRegister) {
        if (name.isEmpty) {
          nameError = 'Введіть ім’я користувача';
        } else if (name.length < 2) {
          nameError = 'Ім’я має містити мінімум 2 символи';
        }
      }

      // Перевірка електронної пошти
      if (email.isEmpty) {
        emailError = 'Введіть електронну пошту';
      } else if (!RegExp(
        r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
      ).hasMatch(email)) {
        emailError = 'Некоректна електронна пошта';
      }

      // Перевірка пароля
      if (!isReset) {
        if (password.trim().isEmpty) {
          passwordError = 'Введіть пароль';
        } else if (password.length < 6) {
          passwordError = 'Пароль має містити мінімум 6 символів';
        }
      }
    });

    // Відображення повідомлення після валідації
    if (nameError == null &&
        emailError == null &&
        passwordError == null) {

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Перевірку пройдено'),
          content: const Text(
            'Усі поля заповнені правильно. '
                'Застосунок працює в демонстраційному режимі.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  // Перехід між екранами
  void openScreen(AuthMode mode) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AuthScreen(mode: mode),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              child: Column(
                children: [

                  // Логотип через віджет Image
                  Container(
                    width: 85,
                    height: 85,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F766E),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Image.memory(logoBytes),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    screenTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    isRegister
                        ? 'Створіть новий обліковий запис'
                        : isReset
                        ? 'Введіть пошту для відновлення доступу'
                        : 'Увійдіть до свого облікового запису',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

                  // Ім’я користувача
                  if (isRegister) ...[
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Ім’я користувача',
                        prefixIcon: const Icon(Icons.person),
                        errorText: nameError,
                      ),
                      onChanged: (value) {
                        setState(() {
                          nameError = null;
                        });
                      },
                    ),

                    const SizedBox(height: 18),
                  ],

                  // Електронна пошта як логін
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Електронна пошта',
                      prefixIcon: const Icon(Icons.email),
                      errorText: emailError,
                    ),
                    onChanged: (value) {
                      setState(() {
                        emailError = null;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

                  // Поле пароля
                  if (!isReset) ...[
                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: 'Пароль',
                        prefixIcon: const Icon(Icons.lock),
                        errorText: passwordError,

                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          passwordError = null;
                        });
                      },
                    ),

                    const SizedBox(height: 20),
                  ],

                  // Основна кнопка
                  ElevatedButton(
                    onPressed: validateData,
                    child: Text(buttonTitle),
                  ),

                  const SizedBox(height: 15),

                  // Кнопки переходу між екранами
                  if (isLogin) ...[
                    OutlinedButton(
                      onPressed: () {
                        openScreen(AuthMode.register);
                      },
                      child: const Text(
                        'Створити акаунт',
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextButton(
                      onPressed: () {
                        openScreen(AuthMode.reset);
                      },
                      child: const Text(
                        'Забули пароль?',
                      ),
                    ),
                  ] else ...[
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Повернутися до входу',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}