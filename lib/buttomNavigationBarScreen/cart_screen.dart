
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'buttomNavigationBar_screen.dart';


class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<_CartItemUI> _items = [
    _CartItemUI(
      title: "Chicken Biryani",
      restaurant: "Biryani Express",
      price: 289,
      image:
      "https://images.unsplash.com/photo-1604908176997-125f25cc500b?auto=format&fit=crop&w=800&q=60",
      qty: 1,
    ),
    _CartItemUI(
      title: "Cheese Burger",
      restaurant: "Burger Hub",
      price: 149,
      image:
      "https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=60",
      qty: 2,
    ),
    _CartItemUI(
      title: "Paneer Tikka",
      restaurant: "Spice Villa",
      price: 199,
      image:
      "https://images.unsplash.com/photo-1604908554162-45f2a3e2a0a1?auto=format&fit=crop&w=800&q=60",
      qty: 1,
    ),
  ];

  double get _subtotal {
    double s = 0;
    for (final i in _items) {
      s += (i.price * i.qty);
    }
    return s;
  }

  double get _deliveryFee => _items.isEmpty ? 0 : 0; // demo
  double get _total => _subtotal + _deliveryFee;

  void _inc(int index) => setState(() => _items[index].qty++);
  void _dec(int index) => setState(() {
    if (_items[index].qty > 1) _items[index].qty--;
  });

  void _remove(int index) => setState(() => _items.removeAt(index));

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6F7FB);

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Container(
            height: 210,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  child: Row(
                    children: [
                      _glassIcon(
                        icon: Icons.arrow_back_ios_new,
                        onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder:(context) => ButtomnavigationbarScreen() )),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "My Cart",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      _glassIcon(icon: Icons.local_offer_outlined, onTap: () {}),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: bg,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(26)),
                    ),
                    child: _items.isEmpty
                        ? _emptyCart()
                        : ListView(
                      padding:
                      const EdgeInsets.fromLTRB(16, 14, 16, 120),
                      children: [
                        Text(
                          "Items (${_items.length})",
                          style: TextStyle(
                            color: Colors.black.withOpacity(0.55),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...List.generate(_items.length, (index) {
                          final item = _items[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _cartCard(
                              item: item,
                              onInc: () => _inc(index),
                              onDec: () => _dec(index),
                              onDelete: () => _remove(index),
                            ),
                          );
                        }),
                        const SizedBox(height: 10),
                        _summaryCard(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_items.isNotEmpty) _checkoutBar(),
        ],
      ),
    );
  }

  Widget _emptyCart() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)],
              ),
              borderRadius: BorderRadius.circular(26),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 20,
                  offset: Offset(0, 12),
                  color: Color(0x22000000),
                ),
              ],
            ),
            child: const Icon(Icons.shopping_cart_outlined,
                color: Colors.white, size: 44),
          ),
          const SizedBox(height: 14),
          const Text(
            "Your cart is empty",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            "Add delicious items to checkout.",
            style: TextStyle(
              color: Colors.black.withOpacity(0.55),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartCard({
    required _CartItemUI item,
    required VoidCallback onInc,
    required VoidCallback onDec,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
              blurRadius: 16,
              offset: Offset(0, 10),
              color: Color(0x14000000)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              item.image,
              height: 86,
              width: 86,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 86,
                width: 86,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                  ),
                ),
                child: const Icon(Icons.fastfood, color: Colors.white, size: 34),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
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
                  style: TextStyle(
                      color: Colors.black.withOpacity(0.55),
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      "₹${item.price}",
                      style: const TextStyle(
                          fontWeight: FontWeight.w900, fontSize: 14),
                    ),
                    const Spacer(),
                    _qtyBox(onDec: onDec, onInc: onInc, qty: item.qty),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: onDelete,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFFF3D54).withOpacity(0.10),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: const Color(0xFFFF3D54).withOpacity(0.22)),
              ),
              child:
              const Icon(Icons.delete_outline, color: Color(0xFFFF3D54)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyBox(
      {required VoidCallback onDec,
        required VoidCallback onInc,
        required int qty}) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onDec,
            icon: const Icon(Icons.remove, size: 18),
            splashRadius: 18,
          ),
          Text(
            "$qty",
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          IconButton(
            onPressed: onInc,
            icon: const Icon(Icons.add, size: 18),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
              blurRadius: 16,
              offset: Offset(0, 10),
              color: Color(0x14000000)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Bill Details",
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
          const SizedBox(height: 12),
          _billRow("Subtotal", "₹${_subtotal.toInt()}"),
          const SizedBox(height: 8),
          _billRow(
              "Delivery",
              _deliveryFee == 0
                  ? "Free"
                  : "₹${_deliveryFee.toInt()}"),
          const SizedBox(height: 8),
          Divider(color: Colors.black.withOpacity(0.08)),
          const SizedBox(height: 6),
          _billRow("Total", "₹${_total.toInt()}", isBold: true),
        ],
      ),
    );
  }

  Widget _billRow(String left, String right, {bool isBold = false}) {
    return Row(
      children: [
        Text(
          left,
          style: TextStyle(
            color: Colors.black.withOpacity(0.60),
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Text(
          right,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w800,
            fontSize: isBold ? 16 : 14,
          ),
        ),
      ],
    );
  }

  Widget _checkoutBar() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: Colors.black.withOpacity(0.06)),
            boxShadow: const [
              BoxShadow(
                blurRadius: 18,
                offset: Offset(0, -10),
                color: Color(0x22000000),
              ),
            ],
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Total",
                      style: TextStyle(
                          color: Colors.black.withOpacity(0.55),
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(
                    "₹${_total.toInt()}",
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 18),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      elevation: 12,
                      shadowColor: const Color(0x22000000),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      backgroundColor: Colors.transparent,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PaymentMethodScreen(
                            totalAmount: _total,
                          ),
                        ),
                      );
                    },
                    child: Ink(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)]),
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      child: const Center(
                        child: Text(
                          "Checkout",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 16),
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
    );
  }

  static Widget _glassIcon(
      {required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.22)),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _CartItemUI {
  final String title;
  final String restaurant;
  final int price;
  final String image;
  int qty;

  _CartItemUI({
    required this.title,
    required this.restaurant,
    required this.price,
    required this.image,
    this.qty = 1,
  });
}

// ------------------- PAYMENT METHOD SCREEN -------------------

class PaymentMethodScreen extends StatefulWidget {
  final double totalAmount;

  const PaymentMethodScreen({super.key, required this.totalAmount});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selected = "UPI";

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6F7FB);

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Container(
            height: 210,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  child: Row(
                    children: [
                      _glassIcon(
                        icon: Icons.arrow_back_ios_new,
                        onTap: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Payment Method",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: bg,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(26)),
                    ),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                      children: [
                        _amountCard(),
                        const SizedBox(height: 12),
                        _methodTile(
                          title: "UPI",
                          subtitle: "Pay using UPI apps",
                          icon: Icons.qr_code_2_rounded,
                          value: "UPI",
                        ),
                        _methodTile(
                          title: "Card",
                          subtitle: "Debit / Credit Card",
                          icon: Icons.credit_card_rounded,
                          value: "CARD",
                        ),
                        _methodTile(
                          title: "Cash on Delivery",
                          subtitle: "Pay when you receive",
                          icon: Icons.payments_rounded,
                          value: "COD",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          _payBar(),
        ],
      ),
    );
  }

  Widget _amountCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(
              blurRadius: 16,
              offset: Offset(0, 10),
              color: Color(0x14000000)),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)],
              ),
            ),
            child: const Icon(Icons.receipt_long_rounded, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payable Amount",
                  style: TextStyle(
                    color: Colors.black.withOpacity(0.6),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "₹${widget.totalAmount.toInt()}",
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _methodTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
  }) {
    final selected = _selected == value;

    return InkWell(
      onTap: () => setState(() => _selected = value),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? const Color(0xFFFF3D54).withOpacity(0.45)
                : Colors.black.withOpacity(0.06),
            width: selected ? 1.4 : 1,
          ),
          boxShadow: const [
            BoxShadow(
                blurRadius: 14,
                offset: Offset(0, 8),
                color: Color(0x12000000)),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFFF3D54).withOpacity(0.12)
                    : Colors.black.withOpacity(0.05),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon,
                  color: selected
                      ? const Color(0xFFFF3D54)
                      : Colors.black87),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.black.withOpacity(0.55),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v ?? "UPI"),
              activeColor: const Color(0xFFFF3D54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _payBar() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: Colors.black.withOpacity(0.06)),
            boxShadow: const [
              BoxShadow(
                  blurRadius: 18,
                  offset: Offset(0, -10),
                  color: Color(0x22000000)),
            ],
          ),
          child: SizedBox(
            height: 54,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                elevation: 12,
                shadowColor: const Color(0x22000000),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                backgroundColor: Colors.transparent,
              ),
              onPressed: () {
                // ✅ Premium Processing animation screen (No package)
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentProcessingScreen(
                      amount: widget.totalAmount,
                      method: _selected,
                    ),
                  ),
                );
              },
              child: Ink(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)]),
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: Center(
                  child: Text(
                    "Pay ₹${widget.totalAmount.toInt()}",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget _glassIcon({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.22)),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

// ------------------- PREMIUM PROCESSING SCREEN (NO PACKAGE) -------------------

class PaymentProcessingScreen extends StatefulWidget {
  final double amount;
  final String method;

  const PaymentProcessingScreen({
    super.key,
    required this.amount,
    required this.method,
  });

  @override
  State<PaymentProcessingScreen> createState() => _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen>
    with TickerProviderStateMixin {
  late final AnimationController _spinCtrl;
  late final AnimationController _popCtrl;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  int _dot = 0;
  Timer? _dotTimer;

  @override
  void initState() {
    super.initState();

    _spinCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _popCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );

    _scale = CurvedAnimation(parent: _popCtrl, curve: Curves.easeOutBack);
    _fade = CurvedAnimation(parent: _popCtrl, curve: Curves.easeOut);

    _popCtrl.forward();

    _dotTimer = Timer.periodic(const Duration(milliseconds: 300), (_) {
      if (!mounted) return;
      setState(() => _dot = (_dot + 1) % 4);
    });

    // ✅ 2 sec ke baad success screen
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 450),
          pageBuilder: (_, __, ___) => PaymentSuccessScreen(
            amount: widget.amount,
            method: widget.method,
          ),
          transitionsBuilder: (_, anim, __, child) {
            final slide = Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
            final fade = Tween<double>(begin: 0, end: 1).animate(
              CurvedAnimation(parent: anim, curve: Curves.easeOut),
            );
            return FadeTransition(
              opacity: fade,
              child: SlideTransition(position: slide, child: child),
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _dotTimer?.cancel();
    _spinCtrl.dispose();
    _popCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6F7FB);

    String dots = "." * _dot;

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  child: Container(
                    margin: const EdgeInsets.all(18),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: Colors.black.withOpacity(0.06)),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 18,
                          offset: Offset(0, 10),
                          color: Color(0x14000000),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ✅ Premium rotating ring
                        SizedBox(
                          height: 120,
                          width: 120,
                          child: AnimatedBuilder(
                            animation: _spinCtrl,
                            builder: (_, __) {
                              return Transform.rotate(
                                angle: _spinCtrl.value * 2 * math.pi,
                                child: CustomPaint(
                                  painter: _GradientRingPainter(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          "Processing Payment$dots",
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Please wait... Do not press back",
                          style: TextStyle(
                            color: Colors.black.withOpacity(0.60),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(16),
                            border:
                            Border.all(color: Colors.black.withOpacity(0.06)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.lock_rounded, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                "Pay ₹${widget.amount.toInt()}  •  ${widget.method}",
                                style: const TextStyle(fontWeight: FontWeight.w900),
                              ),
                            ],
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
    );
  }
}

// ✅ custom painter for premium gradient ring
class _GradientRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;

    final stroke = 10.0;
    final radius = (size.width / 2) - stroke;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [
          Color(0x00FF3D54),
          Color(0xFFFF3D54),
          Color(0xFFFF8A00),
          Color(0x00FF8A00),
        ],
        stops: [0.0, 0.35, 0.7, 1.0],
      ).createShader(rect);

    // arc looks premium (not full circle)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 1.6,
      false,
      paint,
    );

    // small inner dot
    final dotPaint = Paint()..color = const Color(0xFFFF3D54).withOpacity(0.12);
    canvas.drawCircle(center, radius - 18, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ------------------- PAYMENT SUCCESS SCREEN -------------------

class PaymentSuccessScreen extends StatelessWidget {
  final double amount;
  final String method;

  const PaymentSuccessScreen({
    super.key,
    required this.amount,
    required this.method,
  });

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF6F7FB);

    final isCOD = method == "COD";
    final title = isCOD ? "Order Placed!" : "Payment Successful!";
    final sub = isCOD
        ? "COD selected. Pay when you receive the order."
        : "Your payment was completed successfully.";

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A00), Color(0xFFFF3D54)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _glassIcon(
                        icon: Icons.close_rounded,
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => const CartScreen()),
                                (route) => false,
                          );
                        },
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Status",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: Colors.black.withOpacity(0.06)),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 18,
                            offset: Offset(0, 10),
                            color: Color(0x14000000),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 84,
                            width: 84,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)],
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 18,
                                  offset: Offset(0, 10),
                                  color: Color(0x22000000),
                                ),
                              ],
                            ),
                            child: Icon(
                              isCOD
                                  ? Icons.check_circle_outline_rounded
                                  : Icons.verified_rounded,
                              color: Colors.white,
                              size: 46,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            title,
                            style: const TextStyle(
                                fontWeight: FontWeight.w900, fontSize: 18),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sub,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black.withOpacity(0.60),
                                fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 18),
                          Divider(color: Colors.black.withOpacity(0.08)),
                          const SizedBox(height: 12),
                          _infoRow("Method", method),
                          const SizedBox(height: 8),
                          _infoRow("Amount", "₹${amount.toInt()}"),
                          const SizedBox(height: 8),
                          _infoRow("Status", isCOD ? "Placed" : "Success"),
                          const SizedBox(height: 22),
                          SizedBox(
                            height: 52,
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                elevation: 10,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                                backgroundColor: Colors.transparent,
                              ),
                              onPressed: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (_) => const CartScreen()),
                                      (route) => false,
                                );
                              },
                              child: Ink(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      colors: [Color(0xFFFF3D54), Color(0xFFFF8A00)]),
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                ),
                                child: const Center(
                                  child: Text(
                                    "Continue Shopping",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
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
            ),
          )
        ],
      ),
    );
  }

  Widget _infoRow(String left, String right) {
    return Row(
      children: [
        Text(
          left,
          style: TextStyle(
            color: Colors.black.withOpacity(0.60),
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Text(
          right,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  static Widget _glassIcon({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.22)),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
