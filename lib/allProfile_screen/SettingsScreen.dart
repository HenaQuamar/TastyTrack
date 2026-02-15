import 'package:flutter/material.dart';

class SettingsApp extends StatefulWidget {
  const SettingsApp({super.key});

  @override
  State<SettingsApp> createState() => _SettingsAppState();
}

class _SettingsAppState extends State<SettingsApp> {
  bool isDarkMode = false;

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: ProfileScreen(isDarkMode: isDarkMode, onThemeChanged: toggleTheme),
    );
  }
}

// 🔹 ProfileScreen
class ProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeChanged;

  const ProfileScreen({super.key, required this.isDarkMode, this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : Colors.grey[100],
      body: Stack(
        children: [
          // Top container
          ClipPath(
            clipper: BottomCutClipper(),
            child: Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDarkMode
                      ? [Colors.grey[800]!, Colors.grey[700]!]
                      : [Colors.orange, Colors.red],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/images/profile_pic.png"),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "Hena Quamar",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "henaquamar@email.com",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Cards & logout
          Padding(
            padding: const EdgeInsets.only(top: 200),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        clickableInfoCard(
                          context,
                          Icons.settings,
                          "Settings",
                          "Manage your account & preferences",
                          SettingsScreen(isDarkMode: isDarkMode, onThemeChanged: onThemeChanged),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Logged Out!")),
                          );
                        },
                        child: const Text(
                          "Logout",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget clickableInfoCard(BuildContext context, IconData icon, String title, String subtitle,
      Widget navigateToScreen) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => navigateToScreen));
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 4,
        child: ListTile(
          leading: Container(
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Colors.orange[800]),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
      ),
    );
  }
}

// Bottom cut clipper
class BottomCutClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height - 50);
    path.cubicTo(
      size.width * 0.75,
      size.height,
      size.width * 0.25,
      size.height - 100,
      0,
      size.height - 50,
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// 🔹 SettingsScreen
class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeChanged;

  const SettingsScreen({super.key, this.isDarkMode = false, this.onThemeChanged});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  late bool darkMode;

  @override
  void initState() {
    super.initState();
    darkMode = widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkMode ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: darkMode
                  ? [Colors.grey[800]!, Colors.grey[700]!]
                  : [Colors.orange, Colors.red],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildSwitchCard(
            icon: Icons.notifications,
            title: "Notifications",
            subtitle: "Enable or disable notifications",
            value: notifications,
            onChanged: (val) {
              setState(() {
                notifications = val;
              });
            },
          ),
          const SizedBox(height: 15),
          buildSwitchCard(
            icon: Icons.dark_mode,
            title: "Dark Mode",
            subtitle: "Enable dark theme",
            value: darkMode,
            onChanged: (val) {
              setState(() {
                darkMode = val;
              });
              if (widget.onThemeChanged != null) widget.onThemeChanged!(val);
            },
          ),
          const SizedBox(height: 15),
          buildClickableCard(
            icon: Icons.lock,
            title: "Privacy Settings",
            subtitle: "Manage your privacy preferences",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyScreen()));
            },
          ),
          const SizedBox(height: 15),
          buildClickableCard(
            icon: Icons.language,
            title: "Language",
            subtitle: "Change app language",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const LanguageScreen()));
            },
          ),
          const SizedBox(height: 15),
          buildClickableCard(
            icon: Icons.person,
            title: "Account Settings",
            subtitle: "Manage your account information",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AccountScreen()));
            },
          ),
        ],
      ),
    );
  }

  Widget buildSwitchCard(
      {required IconData icon,
        required String title,
        required String subtitle,
        required bool value,
        required Function(bool) onChanged}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: SwitchListTile(
        contentPadding: const EdgeInsets.all(15),
        secondary: Icon(icon, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget buildClickableCard(
      {required IconData icon,
        required String title,
        required String subtitle,
        required VoidCallback onTap}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// 🔹 Modern PrivacyScreen
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      "We respect your privacy.",
      "Your data is secure.",
      "You can delete your account anytime.",
      "Cookies are used to improve experience.",
      "Contact support for help."
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy Settings")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(items[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}

// 🔹 Modern LanguageScreen
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      "English - App language in English",
      "Hindi - App language in Hindi",
      "Spanish - App language in Spanish",
      "French - App language in French"
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Language")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(items[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}

// 🔹 Modern AccountScreen
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      "Name: Hena Quamar",
      "Email: henaquamar@email.com",
      "Phone: +91-1234567890",
      "Membership: Premium"
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Account Settings")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(items[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}
