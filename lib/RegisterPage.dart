import 'package:flutter/material.dart';
import 'package:stateful_widget/LoginForm.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController changePasswordController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController civilStatusController = TextEditingController();
  TextEditingController birthDateController = TextEditingController();
  late String errorMessage;
  late bool isError;

  @override
  void initState() {
    errorMessage = "This is an error message";
    isError = false;
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void checkRegister(
    name,
    username,
    password,
    changePassword,
    gender,
    civilStatus,
    birthDate,
  ) {
    setState(() {
      if (name == "") {
        errorMessage = "Please input your name!";
        isError = true;
      } else if (username == "") {
        errorMessage = "Please input your username!";
        isError = true;
      } else if (password == "") {
        errorMessage = "Please input your password!";
        isError = true;
      } else if (changePassword == "") {
        errorMessage = "Please re-enter your password!";
        isError = true;
      } else if (password != changePassword) {
        errorMessage = "Passwords do not match!";
        isError = true;
      } else if (gender == "") {
        errorMessage = "Please input your gender!";
        isError = true;
      } else if (civilStatus == "") {
        errorMessage = "Please input your civil status!";
        isError = true;
      } else if (birthDate == "") {
        errorMessage = "Please input your birth date!";
        isError = true;
      } else {
        isError = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),

      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('REGISTER PAGE', style: txtstyle),
                  SizedBox(height: 15),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Name',
                      prefixIcon: Icon(Icons.account_box),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Username',
                      prefixIcon: Icon(Icons.people),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: changePasswordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Re-Enter Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: genderController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Gender',
                      prefixIcon: Icon(Icons.female),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: civilStatusController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Civil Status',
                      prefixIcon: Icon(Icons.social_distance),
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    controller: birthDateController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Birth Date',
                      prefixIcon: Icon(Icons.date_range),
                    ),
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      checkRegister(
                        nameController.text,
                        usernameController.text,
                        passwordController.text,
                        changePasswordController.text,
                        genderController.text,
                        civilStatusController.text,
                        birthDateController.text,
                      );
                    },
                    child: Text('REGISTER', style: txtstyle2),
                  ),
                  const SizedBox(height: 15),
                  (isError)
                      ? Text(errorMessage, style: errortxtstyle)
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
