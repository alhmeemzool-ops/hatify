import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'theme.dart';
import 'services/auth_service.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

Future<void> main() async { WidgetsFlutterBinding.ensureInitialized(); await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform); runApp(const HatifyApp()); }
class HatifyApp extends StatelessWidget { const HatifyApp({super.key}); @override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,title:'Hatify',theme:HatifyTheme.dark(),locale:const Locale('ar'),home:StreamBuilder<User?>(stream:AuthService().authState,builder:(c,s)=>s.data==null?const LoginScreen():const HomeScreen())); }
