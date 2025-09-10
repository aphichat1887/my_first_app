import 'package:http/http.dart' as http;
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/model/request/customer_login_post_req.dart';
import 'package:my_first_app/pages/register.dart';
import 'package:my_first_app/pages/showtrip.dart';

import '../model/response/customer_login_post_res.dart';

class loginPage extends StatefulWidget {
  loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  String text = '';
  int number = 0;
  String phone = '';
  var phoneCt = TextEditingController();
  var passwordCt = TextEditingController();

  String url = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Configuration.getConfig().then((config) {
      setState(() {
        url = config['apiEndpoint'];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page')),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/images/waaww.jpg'),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30, top: 20),
                    child: Text(
                      'หมายเลขโทรศัพท์',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 0, 30, 20),
                    child: TextField(
                      controller: phoneCt,
                      // onChanged: (value) {
                      //  phoneNo = value;
                      // },
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Text('รหัสผ่าน', style: TextStyle(fontSize: 20)),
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

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25, right: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: register,
                              child: const Text(
                                'ลงทะเบียนใหม่',
                                style: TextStyle(fontSize: 20),
                              ),
                            ),

                            FilledButton(
                              onPressed: () {
                                login(phoneCt.text, passwordCt.text);
                              },
                              child: const Text(
                                'เข้าสู่ระบบ',
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        text,
                        style: TextStyle(
                          fontSize: 20,
                          color: const Color.fromARGB(255, 48, 19, 212),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void register() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterPage()),
    );
  }

  void login(String phone, String password) {
    CustomerLoginPostRequest req = CustomerLoginPostRequest(
      phone: phoneCt.text,
      password: passwordCt.text,
    );
    http
        .post(
          Uri.parse("$url/customers/login"),
          headers: {"Content-Type": "application/json; charset=utf-8"},
          body: customerLoginPostRequestToJson(req),
        )
        .then((value) {
          log(value.body);
          var dataIn = customerLoginPostResponseFromJson(value.body);
          log(dataIn.customer.fullname);
          log(dataIn.customer.email);
          log(dataIn.customer.idx.toString());
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ShowTripPage(cid: dataIn.customer.idx),
            ),
          );
        })
        .catchError((error) {
          log('Error $error');
        });
    log("log");
  }
}
