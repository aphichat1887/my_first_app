import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/model/request/customer_register_post_req.dart';
import 'package:my_first_app/pages/login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  var fullnameCt = TextEditingController();
  var phoneCt = TextEditingController();
  var emailCt = TextEditingController();
  var passwordCt = TextEditingController();
  var confirmPasswordCt = TextEditingController();
  String textError = '';

  String url = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Configuration.getConfig().then((config) {
      url = config['apiEndpoint'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ลงทะเบียนสมาชิกใหม่')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30, top: 20),
                  child: Text('ชื่อ-นามสกุล'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                  child: TextField(
                    controller: fullnameCt,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text('หมายเลขโทรศัพท์'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                  child: TextField(
                    controller: phoneCt,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text('อีเมล์'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                  child: TextField(
                    controller: emailCt,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text('รหัสผ่าน'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                  child: TextField(
                    controller: passwordCt,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text('ยืนยันรหัสผ่าน'),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                  child: TextField(
                    controller: confirmPasswordCt,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              width: 200,
              child: FilledButton(
                onPressed: () {
                  register(
                    fullnameCt.text,
                    phoneCt.text,
                    emailCt.text,
                    passwordCt.text,
                    confirmPasswordCt.text,
                  );
                },
                child: const Text('สมัครสมาชิก'),
              ),
            ),
            if (textError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  textError,
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('หากมีบัญชีอยู่แล้ว?'),
                TextButton(onPressed: () {}, child: const Text('เข้าสู่ระบบ')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void register(
    String fullname,
    String phone,
    String email,
    String password,
    String confirmPassword,
  ) {
    if (fullname.isEmpty ||
        phone.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      log('กรุณากรอกข้อมูลให้ครบถ้วน');
      textError = 'กรุณากรอกข้อมูลให้ครบถ้วน';
      setState(() {});
      return;
    }
    if (password != confirmPassword) {
      log('รหัสผ่านไม่ตรงกัน');
      textError = 'รหัสผ่านไม่ตรงกัน';
      setState(() {});
      return;
    }

    CustomerRegisterPostRequest req = CustomerRegisterPostRequest(
      fullname: fullnameCt.text,
      phone: phoneCt.text,
      email: emailCt.text,
      password: passwordCt.text,
      confirmPassword: confirmPasswordCt.text,
      image:
          "http://202.28.34.197:8888/contents/4a00cead-afb3-45db-a37a-c8bebe08fe0d.png",
    );

    http
        .post(
          Uri.parse("$url/customers"),
          headers: {"Content-Type": "application/json; charset=utf-8"},
          body: customerRegisterPostRequestToJson(req),
        )
        .then((value) {
          log(value.body);

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => loginPage()),
          );
        })
        .catchError((error) {
          log('Error $error');
        });
  }

  void checkPhone() {
    http
        .get(
          Uri.parse("$url/customers/phone/${phoneCt.text}"),
          headers: {"Content-Type": "application/json; charset=utf-8"},
        )
        .then((value) {
          log(value.body);

          // var dataIn = customerLoginPostResponseFromJson(value.body);
          // log(dataIn.customer.fullname);
          // log(dataIn.customer.email);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => loginPage()),
          );
        })
        .catchError((error) {
          log('Error $error');
        });
  }
}
