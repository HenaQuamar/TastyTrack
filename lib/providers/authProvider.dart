import 'package:flutter/cupertino.dart';

class Authprovider with ChangeNotifier {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();
}