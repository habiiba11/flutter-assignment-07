import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color blue = Color(0xFF1877F2);
const Color gray = Color(0xFF898F9C);
const Color black = Color(0xFF242527);
const Color red = Color(0xFFEE403D);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Text(
                'facebook',
                style: TextStyle(
                  color: blue,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Text('From', style: TextStyle(color: gray)),
          Padding(
            padding: EdgeInsets.only(top: 4, bottom: 40),
            child: Text(
              'Meta',
              style: TextStyle(
                color: blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool hidePassword = true;
  String? emailError;
  String? passwordError;

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text;

    bool emailOk = email.contains('@') && email.contains('.');

    bool hasUpper = false;
    bool hasLower = false;
    bool hasDigit = false;
    bool hasSpecial = false;
    for (int i = 0; i < password.length; i++) {
      String c = password[i];
      if ('ABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains(c)) {
        hasUpper = true;
      } else if ('abcdefghijklmnopqrstuvwxyz'.contains(c)) {
        hasLower = true;
      } else if ('0123456789'.contains(c)) {
        hasDigit = true;
      } else {
        hasSpecial = true;
      }
    }
    bool passwordOk = hasUpper && hasLower && hasDigit && hasSpecial;

    setState(() {
      emailError = emailOk ? null : 'Invalid Email';
      passwordError = passwordOk ? null : 'Password Should Contain Special Characters';
    });

    if (emailOk && passwordOk) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  InputDecoration boxStyle(String hint, String? error, Widget? suffix) {
    return InputDecoration(
      hintText: hint,
      errorText: error,
      suffixIcon: suffix,
      contentPadding: const EdgeInsets.all(16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(width: 2, color: gray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(width: 2, color: blue),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(width: 2, color: red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(width: 2, color: red),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 48),
                      const Center(
                        child: Text(
                          'facebook',
                          style: TextStyle(
                            color: blue,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: boxStyle(
                          'Mobile Number or Email address',
                          emailError,
                          null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        decoration: boxStyle(
                          'Password',
                          passwordError,
                          IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: gray,
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text('Login', style: TextStyle(fontSize: 20)),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Forgotten Password ?',
                            style: TextStyle(color: gray, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: blue,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: blue, width: 2),
                  ),
                ),
                child: const Text('Create Account', style: TextStyle(fontSize: 20)),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Meta',
                  style: TextStyle(
                    color: blue,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text(
            'Facebook',
            style: TextStyle(color: blue, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          actions: const [
            CircleAvatar(
              radius: 18,
              backgroundColor: black,
              child: Icon(Icons.add, color: Colors.white, size: 20),
            ),
            SizedBox(width: 8),
            CircleAvatar(
              radius: 18,
              backgroundColor: black,
              child: Icon(Icons.search, color: Colors.white, size: 20),
            ),
            SizedBox(width: 8),
            CircleAvatar(
              radius: 18,
              backgroundColor: black,
              child: Icon(Icons.message, color: Colors.white, size: 20),
            ),
            SizedBox(width: 8),
          ],
          bottom: const TabBar(
            labelColor: blue,
            unselectedLabelColor: gray,
            indicatorColor: blue,
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.ondemand_video)),
              Tab(icon: Icon(Icons.storefront)),
              Tab(icon: Icon(Icons.person_outline)),
              Tab(icon: Icon(Icons.notifications_none)),
              Tab(
                icon: CircleAvatar(
                  radius: 14,
                  backgroundColor: gray,
                  child: Icon(Icons.person, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            HomeTab(),
            Center(child: Text('Coming soon')),
            Center(child: Text('Coming soon')),
            Center(child: Text('Coming soon')),
            Center(child: Text('Coming soon')),
            Center(child: Text('Coming soon')),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  bool liked = false;
  bool saved = false;

  Widget storyCard(Color color) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color,
      ),
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.all(8),
      child: const CircleAvatar(
        radius: 18,
        backgroundColor: blue,
        child: CircleAvatar(
          radius: 15,
          backgroundColor: gray,
          child: Icon(Icons.person, size: 16, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: gray,
                child: Icon(Icons.person, color: Colors.white),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "What's in Your Mind?",
                  style: TextStyle(color: gray, fontSize: 16),
                ),
              ),
              Icon(Icons.photo_library, color: Colors.green),
            ],
          ),
        ),
        const Divider(height: 24),
        SizedBox(
          height: 220,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 16),
            children: [
              Container(
                width: 120,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black12),
                  color: Colors.blueGrey.shade100,
                ),
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
                  ),
                  child: const Text(
                    'Create a\nStory',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              storyCard(Colors.teal.shade300),
              storyCard(Colors.orange.shade300),
              storyCard(Colors.purple.shade300),
            ],
          ),
        ),
        const Divider(height: 24),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: blue,
                child: Text('R', style: TextStyle(color: Colors.white)),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Route',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text('8h . ', style: TextStyle(color: gray, fontSize: 13)),
                      Icon(Icons.public, color: gray, size: 14),
                    ],
                  ),
                ],
              ),
              Spacer(),
              Icon(Icons.more_horiz),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 250,
          color: Colors.lightBlue.shade100,
          child: const Icon(Icons.image, size: 80, color: Colors.white),
        ),
        Row(
          children: [
            IconButton(
              icon: Icon(
                liked ? Icons.favorite : Icons.favorite_border,
                color: liked ? red : black,
              ),
              onPressed: () {
                setState(() {
                  liked = !liked;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send_outlined),
              onPressed: () {},
            ),
            const Spacer(),
            IconButton(
              icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
              onPressed: () {
                setState(() {
                  saved = !saved;
                });
              },
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Route',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
