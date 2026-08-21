import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget { const LoginScreen({super.key}); @override State<LoginScreen> createState()=>_LoginScreenState(); }
class _LoginScreenState extends State<LoginScreen> {
  final phone=TextEditingController(); final otp=TextEditingController(); final auth=AuthService(); bool sent=false, busy=false;
  Future<void> send() async { setState(()=>busy=true); try { await auth.sendOtp(phone.text.trim(), codeSent: ()=>setState(()=>sent=true)); } catch(e){ if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))); } finally {if(mounted)setState(()=>busy=false);} }
  Future<void> verify() async { setState(()=>busy=true); try { await auth.verifyOtp(otp.text.trim()); await auth.ensureProfile(); if(mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder:(_)=>const HomeScreen())); } catch(e){ if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))); } finally {if(mounted)setState(()=>busy=false);} }
  @override Widget build(BuildContext c)=>Scaffold(body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children:[const Icon(Icons.phone_android, size:82, color: Color(0xFFD4AF37)), const SizedBox(height:12), const Text('Hatify',style:TextStyle(fontSize:40,fontWeight:FontWeight.w900)), const Text('سوق الهواتف في السودان',style:TextStyle(color:Colors.white60)), const SizedBox(height:36), TextField(controller:phone, keyboardType:TextInputType.phone, decoration:const InputDecoration(labelText:'رقم الهاتف',hintText:'+249...')), if(sent) ...[const SizedBox(height:14),TextField(controller:otp,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'رمز التحقق'))], const SizedBox(height:20), SizedBox(width:double.infinity,child:ElevatedButton(onPressed:busy?null:(sent?verify:send),child:Text(busy?'جارٍ التنفيذ...':sent?'تأكيد الرمز':'إرسال الرمز')))]))));
}
