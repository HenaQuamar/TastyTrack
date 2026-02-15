import 'package:flutter/material.dart';

/* -------------------------------------------------------
   ✅ Theme Controller (NO main.dart needed)
------------------------------------------------------- */
class AppThemeController {
  static final ValueNotifier<bool> isDark = ValueNotifier<bool>(false);
}

/* -------------------------------------------------------
   ✅ PROFILE SCREEN (Premium)
------------------------------------------------------- */
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    cardColor: Colors.white,
  );

  ThemeData get _darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),
    cardColor: const Color(0xFF171A21),
  );

  @override
  Widget build(BuildContext context) {
    const headerHeight = 290.0;

    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDark,
      builder: (context, isDarkMode, _) {
        return Theme(
          data: isDarkMode ? _darkTheme : _lightTheme,
          child: Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              final emailColor = isDark ? Colors.white70 : Colors.black54;

              return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                body: Stack(
                  children: [
                    ClipPath(
                      clipper: PremiumWaveClipper(),
                      child: Container(
                        height: headerHeight,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                            child: Row(
                              children: [
                                const Text(
                                  "Profile",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const Spacer(),
                                _headerIcon(icon: Icons.notifications_none, onTap: () {}),
                                const SizedBox(width: 10),
                                _headerIcon(icon: Icons.qr_code_scanner, onTap: () {}),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SafeArea(
                      top: false,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Column(
                          children: [
                            const SizedBox(height: headerHeight - 72),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: _premiumCard(
                                context,
                                child: Row(
                                  children: [
                                    _profileAvatar(),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "Hena Quamar",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "henaquamar@email.com",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: emailColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    _smallGradientButton(icon: Icons.edit, onTap: () {}),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  Expanded(child: _statChip(context, "Orders", "5")),
                                  const SizedBox(width: 12),
                                  Expanded(child: _statChip(context, "Favourites", "12")),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                children: [
                                  _premiumTile(
                                    context,
                                    icon: Icons.shopping_cart_outlined,
                                    title: "Orders",
                                    subtitle: "Track & re-order",
                                    iconColors: const [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                                    screen: const OrdersScreenStatic(),
                                  ),
                                  const SizedBox(height: 12),
                                  _premiumTile(
                                    context,
                                    icon: Icons.favorite_border,
                                    title: "Favourites",
                                    subtitle: "Saved items & restaurants",
                                    iconColors: const [Color(0xFFFF3D54), Color(0xFFFF8A00)],
                                    screen: const FavouritesScreenStatic(),
                                  ),
                                  const SizedBox(height: 12),
                                  _premiumTile(
                                    context,
                                    icon: Icons.location_on_outlined,
                                    title: "Address",
                                    subtitle: "Manage delivery addresses",
                                    iconColors: const [Color(0xFF2ECC71), Color(0xFF16A085)],
                                    screen: const AddressScreenStatic(),
                                  ),
                                  const SizedBox(height: 12),
                                  _premiumTile(
                                    context,
                                    icon: Icons.settings_outlined,
                                    title: "Settings",
                                    subtitle: "Theme & preferences",
                                    iconColors: const [Color(0xFF6C5CE7), Color(0xFF00B894)],
                                    screen: const SettingsScreenStatic(),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: SizedBox(
                                width: double.infinity,
                                height: 54,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    elevation: 12,
                                    shadowColor: const Color(0x22000000),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    backgroundColor: Colors.transparent,
                                  ),
                                  onPressed: () {},
                                  child: Ink(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)],
                                      ),
                                      borderRadius: BorderRadius.all(Radius.circular(16)),
                                    ),
                                    child: const Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.logout, color: Colors.white, size: 18),
                                          SizedBox(width: 10),
                                          Text(
                                            "Logout",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  static Widget _premiumTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required List<Color> iconColors,
        required Widget screen,
      }) {
    final subColor = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;
    final arrowColor = Theme.of(context).brightness == Brightness.dark ? Colors.white54 : Colors.black45;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: _premiumCard(
        context,
        child: Row(
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: iconColors),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: subColor, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: arrowColor),
          ],
        ),
      ),
    );
  }

  static Widget _premiumCard(BuildContext context, {required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
        ],
      ),
      child: child,
    );
  }

  static Widget _headerIcon({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.22)),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  static Widget _profileAvatar() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)]),
        borderRadius: BorderRadius.circular(22),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          "https://i.pravatar.cc/300",
          height: 75,
          width: 75,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  static Widget _smallGradientButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)]),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  static Widget _statChip(BuildContext context, String title, String value) {
    final tColor = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;

    return _premiumCard(
      context,
      child: Row(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFFFF3D54),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: FontWeight.w800, color: tColor),
            ),
          ),
        ],
      ),
    );
  }
}

/* -------------------------------------------------------
   ✅ Premium Wave Clipper
------------------------------------------------------- */
class PremiumWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 70);
    path.cubicTo(
      size.width * 0.20,
      size.height - 20,
      size.width * 0.42,
      size.height - 120,
      size.width * 0.65,
      size.height - 70,
    );
    path.cubicTo(
      size.width * 0.82,
      size.height - 35,
      size.width * 0.92,
      size.height - 55,
      size.width,
      size.height - 85,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/* -------------------------------------------------------
   ✅ SETTINGS SCREEN (Premium + Toggle works globally)
------------------------------------------------------- */
class SettingsScreenStatic extends StatefulWidget {
  const SettingsScreenStatic({super.key});

  @override
  State<SettingsScreenStatic> createState() => _SettingsScreenStaticState();
}

class _SettingsScreenStaticState extends State<SettingsScreenStatic> {
  bool notifications = true;
  bool locationAccess = true;
  bool soundVibration = true;
  String language = "English";

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    cardColor: Colors.white,
  );

  ThemeData get _darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),
    cardColor: const Color(0xFF171A21),
  );

  void _toast(String t) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));
  }

  void _pickLanguage() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        final langs = ["English", "Hindi", "Urdu"];
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Choose Language", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              const SizedBox(height: 12),
              ...langs.map((l) {
                final selected = l == language;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l,
                    style: TextStyle(fontWeight: selected ? FontWeight.w900 : FontWeight.w700),
                  ),
                  trailing: selected
                      ? const Icon(Icons.check_circle, color: Color(0xFFFF3D54))
                      : const Icon(Icons.circle_outlined),
                  onTap: () {
                    setState(() => language = l);
                    Navigator.pop(context);
                    _toast("Language set: $l (static)");
                  },
                );
              }),
              const SizedBox(height: 6),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDark,
      builder: (context, isDarkMode, _) {
        return Theme(
          data: isDarkMode ? _darkTheme : _lightTheme,
          child: Builder(
            builder: (context) {
              final hint = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;

              return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                appBar: AppBar(
                  elevation: 0,
                  backgroundColor: Theme.of(context).cardColor,
                  surfaceTintColor: Theme.of(context).cardColor,
                  title: const Text("Settings", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
                body: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _sectionTitle(context, "Preferences"),
                    const SizedBox(height: 10),
                    _SwitchPremiumTile(
                      icon: isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      iconGradient: const [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                      title: "Theme",
                      subtitle: isDarkMode ? "Dark Mode" : "Light Mode",
                      value: isDarkMode,
                      onChanged: (v) {
                        AppThemeController.isDark.value = v;
                        _toast(v ? "Dark Mode ON" : "Light Mode ON");
                      },
                    ),
                    const SizedBox(height: 12),
                    _SwitchPremiumTile(
                      icon: Icons.notifications_outlined,
                      iconGradient: const [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                      title: "Notifications",
                      subtitle: "Offers & order updates",
                      value: notifications,
                      onChanged: (v) => setState(() => notifications = v),
                    ),
                    const SizedBox(height: 12),
                    _SwitchPremiumTile(
                      icon: Icons.location_on_outlined,
                      iconGradient: const [Color(0xFF2ECC71), Color(0xFF16A085)],
                      title: "Location Access",
                      subtitle: "Auto detect your area",
                      value: locationAccess,
                      onChanged: (v) => setState(() => locationAccess = v),
                    ),
                    const SizedBox(height: 12),
                    _SwitchPremiumTile(
                      icon: Icons.volume_up_outlined,
                      iconGradient: const [Color(0xFF6C5CE7), Color(0xFF00B894)],
                      title: "Sound & Vibration",
                      subtitle: "App alerts & haptics",
                      value: soundVibration,
                      onChanged: (v) => setState(() => soundVibration = v),
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(context, "App"),
                    const SizedBox(height: 10),
                    _SimplePremiumTile(
                      icon: Icons.language_outlined,
                      iconGradient: const [Color(0xFF00B894), Color(0xFF6C5CE7)],
                      title: "Language",
                      subtitle: "Selected: $language",
                      onTap: _pickLanguage,
                    ),
                    const SizedBox(height: 12),
                    _SimplePremiumTile(
                      icon: Icons.star_border,
                      iconGradient: const [Color(0xFFFF3D54), Color(0xFFFF8A00)],
                      title: "Rate this app",
                      subtitle: "Tell us what you think",
                      onTap: () => _toast("Rate App tapped (static)"),
                    ),
                    const SizedBox(height: 12),
                    _SimplePremiumTile(
                      icon: Icons.privacy_tip_outlined,
                      iconGradient: const [Color(0xFF2ECC71), Color(0xFF16A085)],
                      title: "Terms & Privacy",
                      subtitle: "Read policies",
                      onTap: () => _toast("Terms tapped (static)"),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          elevation: 12,
                          shadowColor: const Color(0x22000000),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          backgroundColor: Colors.transparent,
                        ),
                        onPressed: () => _toast("Logged out (static)"),
                        child: Ink(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)]),
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout, color: Colors.white, size: 18),
                                SizedBox(width: 10),
                                Text("Logout",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                    )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text("Tip: Theme only applies to this module (no main.dart).",
                        style: TextStyle(color: hint, fontWeight: FontWeight.w600)),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _sectionTitle(BuildContext context, String text) {
    final c = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontWeight: FontWeight.w900,
        letterSpacing: 1,
        fontSize: 12,
        color: c,
      ),
    );
  }
}

class _SwitchPremiumTile extends StatelessWidget {
  final IconData icon;
  final List<Color> iconGradient;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchPremiumTile({
    required this.icon,
    required this.iconGradient,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final subColor = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: iconGradient),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: subColor, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _SimplePremiumTile extends StatelessWidget {
  final IconData icon;
  final List<Color> iconGradient;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SimplePremiumTile({
    required this.icon,
    required this.iconGradient,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final subColor = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;
    final arrowColor = Theme.of(context).brightness == Brightness.dark ? Colors.white54 : Colors.black45;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.black.withOpacity(0.06)),
          boxShadow: const [
            BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: iconGradient),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: subColor, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: arrowColor),
          ],
        ),
      ),
    );
  }
}

/* -------------------------------------------------------
   ✅ ORDERS SCREEN (Premium + Static Data)
------------------------------------------------------- */
class OrdersScreenStatic extends StatelessWidget {
  const OrdersScreenStatic({super.key});

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    cardColor: Colors.white,
  );

  ThemeData get _darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),
    cardColor: const Color(0xFF171A21),
  );

  @override
  Widget build(BuildContext context) {
    final orders = <_OrderStatic>[
      _OrderStatic(
        id: "#TT-1024",
        restaurant: "Zayka Palace",
        items: "Butter Chicken, Naan x2",
        amount: "₹349",
        date: "12 Feb 2026",
        status: "Delivered",
      ),
      _OrderStatic(
        id: "#TT-1019",
        restaurant: "Burger Hub",
        items: "Cheese Burger, Fries",
        amount: "₹219",
        date: "10 Feb 2026",
        status: "Delivered",
      ),
      _OrderStatic(
        id: "#TT-1011",
        restaurant: "Pizza Town",
        items: "Farmhouse Pizza (M)",
        amount: "₹399",
        date: "06 Feb 2026",
        status: "Cancelled",
      ),
      _OrderStatic(
        id: "#TT-1008",
        restaurant: "Biryani Express",
        items: "Chicken Biryani, Raita",
        amount: "₹289",
        date: "03 Feb 2026",
        status: "Delivered",
      ),
    ];

    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDark,
      builder: (context, isDarkMode, _) {
        return Theme(
          data: isDarkMode ? _darkTheme : _lightTheme,
          child: Builder(
            builder: (context) {
              final hint = Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54;

              return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                appBar: AppBar(
                  elevation: 0,
                  backgroundColor: Theme.of(context).cardColor,
                  surfaceTintColor: Theme.of(context).cardColor,
                  title: const Text("My Orders", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
                body: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text("Recent Orders", style: TextStyle(color: hint, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 12),
                    ...orders.map((o) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _OrderCard(order: o),
                    )),
                    const SizedBox(height: 6),
                    Text("Static demo data", style: TextStyle(color: hint, fontWeight: FontWeight.w600)),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _OrderStatic {
  final String id;
  final String restaurant;
  final String items;
  final String amount;
  final String date;
  final String status;

  _OrderStatic({
    required this.id,
    required this.restaurant,
    required this.items,
    required this.amount,
    required this.date,
    required this.status,
  });
}

class _OrderCard extends StatelessWidget {
  final _OrderStatic order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sub = isDark ? Colors.white70 : Colors.black54;

    final statusColor = order.status == "Delivered"
        ? const Color(0xFF2ECC71)
        : order.status == "Cancelled"
        ? const Color(0xFFFF3D54)
        : const Color(0xFFFF8A00);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)]),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.receipt_long, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.restaurant,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(order.items, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: sub, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Text(order.amount, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(order.id, style: TextStyle(color: sub, fontWeight: FontWeight.w700)),
              const Spacer(),
              Text(order.date, style: TextStyle(color: sub, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(isDark ? 0.18 : 0.12),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: statusColor.withOpacity(0.35)),
              ),
              child: Text(order.status, style: TextStyle(color: statusColor, fontWeight: FontWeight.w900)),
            ),
          ),
        ],
      ),
    );
  }
}


/* -------------------------------------------------------
   ✅ FAVOURITES SCREEN (UI #2 - Premium List + Click Details)
------------------------------------------------------- */
class FavouritesScreenStatic extends StatefulWidget {
  const FavouritesScreenStatic({super.key});

  @override
  State<FavouritesScreenStatic> createState() => _FavouritesScreenStaticState();
}

class _FavouritesScreenStaticState extends State<FavouritesScreenStatic> {
  final TextEditingController _search = TextEditingController();

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    cardColor: Colors.white,
  );

  ThemeData get _darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),
    cardColor: const Color(0xFF171A21),
  );

  final List<_FavStatic> _favs = const [
    _FavStatic(
      item: "Paneer Tikka",
      restaurant: "Spice Villa",
      price: "₹199",
      rating: "4.5",
      time: "25-30 min",
      off: "20% OFF",
      image:
      "https://images.unsplash.com/photo-1604908554162-45f2a3e2a0a1?auto=format&fit=crop&w=800&q=60",
    ),
    _FavStatic(
      item: "Chicken Biryani",
      restaurant: "Biryani Express",
      price: "₹289",
      rating: "4.6",
      time: "30-35 min",
      off: "₹60 OFF",
      image:
      "https://images.unsplash.com/photo-1604908176997-125f25cc500b?auto=format&fit=crop&w=800&q=60",
    ),
    _FavStatic(
      item: "Cheese Burger",
      restaurant: "Burger Hub",
      price: "₹149",
      rating: "4.3",
      time: "20-25 min",
      off: "Buy 1 Get 1",
      image:
      "https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=60",
    ),
    _FavStatic(
      item: "Farmhouse Pizza",
      restaurant: "Pizza Town",
      price: "₹399",
      rating: "4.4",
      time: "35-40 min",
      off: "15% OFF",
      image:
      "https://images.unsplash.com/photo-1548365328-9f547d7d5d0a?auto=format&fit=crop&w=800&q=60",
    ),
    _FavStatic(
      item: "Cold Coffee",
      restaurant: "Cafe Delight",
      price: "₹129",
      rating: "4.2",
      time: "15-20 min",
      off: "Free Add-on",
      image:
      "https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=800&q=60",
    ),
    _FavStatic(
      item: "Chowmein",
      restaurant: "Chinese Corner",
      price: "₹159",
      rating: "4.1",
      time: "25-30 min",
      off: "10% OFF",
      image:
      "https://images.unsplash.com/photo-1607330289024-1535c6b4e1c7?auto=format&fit=crop&w=800&q=60",
    ),
  ];

  late final List<bool> _liked = List<bool>.filled(_favs.length, true);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_FavStatic> get _filtered {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return _favs;
    return _favs
        .where((e) =>
    e.item.toLowerCase().contains(q) ||
        e.restaurant.toLowerCase().contains(q) ||
        e.off.toLowerCase().contains(q))
        .toList();
  }

  void _openDetails(_FavStatic item, bool isLiked) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final sub = isDark ? Colors.white70 : Colors.black54;

        return DraggableScrollableSheet(
          initialChildSize: 0.72,
          minChildSize: 0.50,
          maxChildSize: 0.92,
          builder: (context, controller) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border.all(color: Colors.black.withOpacity(0.06)),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 22,
                    offset: Offset(0, -12),
                    color: Color(0x22000000),
                  )
                ],
              ),
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                children: [
                  Center(
                    child: Container(
                      height: 5,
                      width: 52,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.18)
                            : Colors.black.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Stack(
                      children: [
                        Image.network(
                          item.image,
                          height: 190,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 190,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                              ),
                            ),
                            child: const Center(
                              child: Icon(Icons.fastfood,
                                  color: Colors.white, size: 48),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withOpacity(0.35),
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.25),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          top: 12,
                          child: _badge(item.off),
                        ),
                        Positioned(
                          right: 12,
                          top: 12,
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.92),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color: const Color(0xFFFF3D54),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.item,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        item.price,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(item.restaurant,
                      style: TextStyle(color: sub, fontWeight: FontWeight.w700)),

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _pill(
                        icon: Icons.star,
                        iconColor: const Color(0xFF2ECC71),
                        text: item.rating,
                        isDark: isDark,
                      ),
                      _pill(
                        icon: Icons.timer_outlined,
                        iconColor: sub,
                        text: item.time,
                        isDark: isDark,
                      ),
                      _pill(
                        icon: Icons.local_offer_outlined,
                        iconColor: const Color(0xFFFF8A00),
                        text: "Best deal",
                        isDark: isDark,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _info(
                    title: "Description",
                    sub: sub,
                    text:
                    "Tasty ${item.item} made fresh with premium ingredients. Perfect for cravings & quick meals.",
                  ),
                  const SizedBox(height: 10),
                  _info(
                    title: "Delivery",
                    sub: sub,
                    text: "Fast delivery • Hygienic packing • Live tracking",
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, size: 18),
                          label: const Text("Close",
                              style: TextStyle(fontWeight: FontWeight.w900)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              elevation: 10,
                              shadowColor: const Color(0x22000000),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)),
                              backgroundColor: Colors.transparent,
                            ),
                            onPressed: () {},
                            child: Ink(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  Color(0xFFFF3D54),
                                  Color(0xFFFF8A00)
                                ]),
                                borderRadius:
                                BorderRadius.all(Radius.circular(14)),
                              ),
                              child: const Center(
                                child: Text("Add to Cart",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // NOTE: Using your same AppThemeController
    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDark,
      builder: (context, isDarkMode, _) {
        return Theme(
          data: isDarkMode ? _darkTheme : _lightTheme,
          child: Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              final sub = isDark ? Colors.white70 : Colors.black54;

              final list = _filtered;

              return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                appBar: AppBar(
                  elevation: 0,
                  backgroundColor: Theme.of(context).cardColor,
                  surfaceTintColor: Theme.of(context).cardColor,
                  title: const Text("Favourites",
                      style: TextStyle(fontWeight: FontWeight.w900)),
                ),
                body: Column(
                  children: [

                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(18),
                          border:
                          Border.all(color: Colors.black.withOpacity(0.06)),
                          boxShadow: const [
                            BoxShadow(
                                blurRadius: 16,
                                offset: Offset(0, 10),
                                color: Color(0x14000000))
                          ],
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: sub),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: _search,
                                onChanged: (_) => setState(() {}),
                                decoration: InputDecoration(
                                  hintText: "Search favourites...",
                                  hintStyle: TextStyle(
                                      color: sub, fontWeight: FontWeight.w600),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              height: 36,
                              width: 36,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [
                                    Color(0xFFFF3D54),
                                    Color(0xFFFF8A00)
                                  ]),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Center(
                                  child: Icon(Icons.tune,
                                      color: Colors.white, size: 18),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),


                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                        itemCount: list.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final fav = list[i];
                          final realIndex = _favs.indexOf(fav);

                          return _FavListCard(
                            item: fav,
                            sub: sub,
                            liked: _liked[realIndex],
                            onLike: () => setState(
                                    () => _liked[realIndex] = !_liked[realIndex]),
                            onTap: () => _openDetails(fav, _liked[realIndex]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}


class _FavStatic {
  final String item;
  final String restaurant;
  final String price;
  final String rating;
  final String time;
  final String off;
  final String image;

  const _FavStatic({
    required this.item,
    required this.restaurant,
    required this.price,
    required this.rating,
    required this.time,
    required this.off,
    required this.image,
  });
}


class _FavListCard extends StatelessWidget {
  final _FavStatic item;
  final Color sub;
  final bool liked;
  final VoidCallback onLike;
  final VoidCallback onTap;

  const _FavListCard({
    required this.item,
    required this.sub,
    required this.liked,
    required this.onLike,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final border = Colors.black.withOpacity(0.06);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: border),
          boxShadow: const [
            BoxShadow(
                blurRadius: 16, offset: Offset(0, 10), color:Colors.redAccent)
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Image.network(
                    item.image,
                    height: 92,
                    width: 92,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 92,
                      width: 92,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)]),
                      ),
                      child: const Center(
                        child: Icon(Icons.fastfood,
                            color: Colors.white, size: 32),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 8,
                    right: 8,
                    child: _badge(item.off),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.item,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.restaurant,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: sub, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _miniChip(
                        child: Row(
                          children: const [
                            Icon(Icons.star,
                                size: 14, color: Color(0xFF2ECC71)),
                            // SizedBox(width: 4),
                            Text("4+",
                                style: TextStyle(fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      _miniChip(
                        child: Row(
                          children: [
                            Icon(Icons.timer_outlined, size: 14, color: sub),
                            // const SizedBox(width: 4),
                            Text(item.time,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // Right side
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                InkWell(
                  onTap: onLike,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: border),
                    ),
                    child: Icon(
                      liked ? Icons.favorite : Icons.favorite_border,
                      color: const Color(0xFFFF3D54),
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(item.price,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _miniChip({required Widget child}) {
    return

       Container(
         height: 30,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
        ),
        child: child,

    );
  }
}


Widget _badge(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8,),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.92),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 10,
        color: Color(0xFFFF3D54),
      ),
    ),
  );
}

Widget _pill({
  required IconData icon,
  required Color iconColor,
  required String text,
  required bool isDark,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: Colors.black.withOpacity(0.06)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: iconColor),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontWeight: FontWeight.w900)),
      ],
    ),
  );
}

Widget _info({
  required String title,
  required Color sub,
  required String text,
}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.black.withOpacity(0.06)),
      boxShadow: const [
        BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        Text(text, style: TextStyle(color: sub, fontWeight: FontWeight.w600)),
      ],
    ),
  );
}



/* -------------------------------------------------------
   ✅ ADDRESS SCREEN (Premium + Static)
------------------------------------------------------- */
class AddressScreenStatic extends StatelessWidget {
  const AddressScreenStatic({super.key});

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF6F7FB),
    cardColor: Colors.white,
  );

  ThemeData get _darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F1115),
    cardColor: const Color(0xFF171A21),
  );

  @override
  Widget build(BuildContext context) {
    final addresses = <_AddressStatic>[
      _AddressStatic(
        label: "Home",
        name: "Hena Quamar",
        phone: "+91 9XXXXXXXXX",
        address: "House 12, Street 5, Near Market, Delhi - 1100XX",
        isDefault: true,
      ),
      _AddressStatic(
        label: "Work",
        name: "Nagma Khatoon",
        phone: "+91 9XXXXXXXXX",
        address: "Office 3rd Floor, Tech Park, Noida - 2013XX",
        isDefault: false,
      ),
      _AddressStatic(
        label: "Other",
        name: "Hena Quamar",
        phone: "+91 9XXXXXXXXX",
        address: "Sector 18, Metro Gate, Noida - 2013XX",
        isDefault: false,
      ),
    ];

    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDark,
      builder: (context, isDarkMode, _) {
        return Theme(
          data: isDarkMode ? _darkTheme : _lightTheme,
          child: Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              final sub = isDark ? Colors.white70 : Colors.black54;

              return Scaffold(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                appBar: AppBar(
                  elevation: 0,
                  backgroundColor: Theme.of(context).cardColor,
                  surfaceTintColor: Theme.of(context).cardColor,
                  title: const Text("My Addresses", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
                body: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    ...addresses.map((a) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _AddressCard(a: a, sub: sub),
                    )),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          elevation: 12,
                          shadowColor: const Color(0x22000000),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          backgroundColor: Colors.transparent,
                        ),
                        onPressed: () {},
                        child: Ink(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)]),
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add, color: Colors.white, size: 18),
                                SizedBox(width: 10),
                                Text("Add New Address",
                                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _AddressStatic {
  final String label;
  final String name;
  final String phone;
  final String address;
  final bool isDefault;

  _AddressStatic({
    required this.label,
    required this.name,
    required this.phone,
    required this.address,
    required this.isDefault,
  });
}

class _AddressCard extends StatelessWidget {
  final _AddressStatic a;
  final Color sub;
  const _AddressCard({required this.a, required this.sub});

  @override
  Widget build(BuildContext context) {
    final badgeColor = a.isDefault ? const Color(0xFF2ECC71) : const Color(0xFFFF8A00);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(blurRadius: 16, offset: Offset(0, 10), color: Color(0x14000000))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF2ECC71), Color(0xFF16A085)]),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.location_on, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text("${a.name} • ${a.phone}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: sub, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: badgeColor.withOpacity(0.35)),
                ),
                child: Text(a.isDefault ? "Default" : "Saved", style: TextStyle(color: badgeColor, fontWeight: FontWeight.w900)),
              )
            ],
          ),
          const SizedBox(height: 12),
          Text(a.address, style: TextStyle(color: sub, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text("Edit", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text("Delete", style: TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
