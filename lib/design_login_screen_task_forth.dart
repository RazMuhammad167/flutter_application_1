// import 'package:flutter/material.dart';

// class DesignLoginScreenTaskForth extends StatelessWidget {
//   const DesignLoginScreenTaskForth({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.lightBlueAccent,
//       appBar: AppBar(
//         title: const Text(
//           "Login Screen ",
//           style: TextStyle(
//               fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: <Widget>[
//             Padding(
//               padding: const EdgeInsets.only(top: 110.0),
//               child: Center(
//                 child: Padding(
//                   padding: const EdgeInsets.all(30),
//                   child: Container(
//                       width: 200,
//                       height: 100,
//                       child: Image.asset('assets/img_login_screen.jpg')),
//                 ),
//               ),
//             ),
//             const Padding(
//               //padding: const EdgeInsets.only(left:15.0,right: 15.0,top:0,bottom: 0),
//               padding: EdgeInsets.symmetric(horizontal: 15),
//               child: TextField(
//                 decoration: InputDecoration(
//                     fillColor: Colors.white,
//                     filled: true,
//                     border: OutlineInputBorder(),
//                     labelText: 'Phone number, email or username',
//                     hintText: 'Enter valid email id as abc@gmail.com'),
//               ),
//             ),
//             const Padding(
//               padding:
//                   EdgeInsets.only(left: 15.0, right: 15.0, top: 15, bottom: 0),
//               //padding: EdgeInsets.symmetric(horizontal: 15),
//               child: TextField(
//                 obscureText: true,
//                 decoration: InputDecoration(
//                     fillColor: Colors.white,
//                     filled: true,
//                     border: OutlineInputBorder(),
//                     labelText: 'Password',
//                     hintText: 'Enter secure password'),
//               ),
//             ),
//             SizedBox(
//               height: 65,
//               width: 360,
//               child: Container(
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 20.0),
//                   child: ElevatedButton(
//                     child: const Text(
//                       'Log in ',
//                       style: TextStyle(color: Colors.black, fontSize: 20),
//                     ),
//                     onPressed: () {
//                       print('Successfully log in ');
//                     },
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 50,
//             ),
//             Container(
//                 child: Center(
//               child: Row(
//                 children: [
//                   const Padding(
//                     padding: EdgeInsets.only(left: 62),
//                     child: Text('Forgot your login details? '),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 1.0),
//                     child: InkWell(
//                         onTap: () {
//                           print('hello');
//                         },
//                         child: const Text(
//                           'Get help logging in.',
//                           style: TextStyle(fontSize: 14, color: Colors.blue),
//                         )),
//                   )
//                 ],
//               ),
//             ))
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class DesignLoginScreenTaskForth extends StatelessWidget {
  const DesignLoginScreenTaskForth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          margin: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset('assets/img_login_screen.jpg'),
              _header(context),
              _inputField(context),
              _forgotPassword(context),
              _signup(context),
            ],
          ),
        ),
      ),
    );
  }

  _header(context) {
    return const Column(
      children: [
        Text(
          "Welcome Back",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        Text("Enter your credential to login"),
      ],
    );
  }

  _inputField(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
                hintText: "Username",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none),
                fillColor: Colors.purple.withOpacity(0.1),
                filled: true,
                prefixIcon: const Icon(Icons.person)),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Password",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none),
              fillColor: Colors.purple.withOpacity(0.1),
              filled: true,
              prefixIcon: const Icon(Icons.password),
            ),
            obscureText: true,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.all(12),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Colors.purple,
            ),
            child: const Text(
              "Login",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        )
      ],
    );
  }

  _forgotPassword(context) {
    return TextButton(
      onPressed: () {},
      child: const Text(
        "Forgot password?",
        style: TextStyle(color: Colors.purple),
      ),
    );
  }

  _signup(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Dont have an account? "),
        TextButton(
            onPressed: () {},
            child: const Text(
              "Sign Up",
              style: TextStyle(color: Colors.purple),
            ))
      ],
    );
  }
}
