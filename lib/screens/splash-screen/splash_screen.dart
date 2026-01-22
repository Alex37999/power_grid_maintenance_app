import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:practice_one/widgets/custom_textfield.dart';

import '../../widgets/common_button.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin  {

  late AnimationController _sheetController;

  @override
  void initState() {
    super.initState();

    _sheetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      reverseDuration: const Duration(milliseconds: 400),
    );

    Future.delayed(const Duration(seconds: 3), () {
      ShowBookingAcceptedSheet(context);
    });
  }

  void ShowBookingAcceptedSheet (BuildContext context) {

    showModalBottomSheet(

      // 👇 IMPORTANT
      isDismissible: false, // disables tap outside
      enableDrag: false,    // disables swipe down
      context: context,
      barrierColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      //showDragHandle: true,
      useSafeArea: true,
      transitionAnimationController: _sheetController,
      builder: (context) => ConfirmAddressHotelSheet(),

    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.blueAccent
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(100,180, 0 ,0),
          child: Text('Demo Splash', style: TextStyle(
            color: Colors.white,
            fontSize: 32
          ),),
        ),
      ),
    );
  }
}


class ConfirmAddressHotelSheet extends StatefulWidget {
  const ConfirmAddressHotelSheet({super.key});

  @override
  State<ConfirmAddressHotelSheet> createState() => _ConfirmAddressHotelSheetState();
}

class _ConfirmAddressHotelSheetState extends State<ConfirmAddressHotelSheet> {

  late var flag = true ;

  @override
  Widget build(BuildContext context) {
    return Container(
        clipBehavior: Clip.none,
        height: 540,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),

        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // const SizedBox(height: 12),
            //
            // Container(
            //   width: 40,
            //   height: 4,
            //   decoration: BoxDecoration(
            //     color: Colors.grey.shade400,
            //     borderRadius: BorderRadius.circular(2),
            //   ),
            // ),

            const SizedBox(height: 16),


            Text('Login', style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.w500

            ),),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: CustomTextField(
                hint: 'Username',
                color1: Colors.black,
                color2: Colors.grey,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: CustomTextField(
                hint: 'Password',
                obscureText: flag? true : false,


                //isPassword: true,
                suffix: InkWell(
                  onTap: (){
                    flag = !flag ;
                    setState(() {

                    });
                  },
                  child: flag? Icon(Icons.visibility_off_outlined) :  Icon(Icons.visibility_outlined)
                ),
                color1: Colors.black,
                color2: Colors.grey,
              ),
            ),

            // GestureDetector(
            //   onTap: () {
            //
            //   },
            //   child: ShaderMask(
            //     shaderCallback: (bounds) =>
            //         const LinearGradient(
            //           colors: [
            //             Colors.black,
            //             Colors.black,
            //           ],
            //         ).createShader(bounds),
            //     child: Container(
            //       padding: const EdgeInsets.only(bottom: 0.3),
            //       decoration: const BoxDecoration(
            //         border: Border(
            //           bottom: BorderSide(
            //               color: Colors.white, width: 3),
            //         ),
            //       ),
            //       child: const Text(
            //         'Forgot Password?',
            //         style: TextStyle(
            //           color: Colors.white,
            //           fontSize: 16,
            //           fontWeight: FontWeight.w600,
            //
            //         ),
            //       ),
            //     ),
            //   ),
            // ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text('Forgot Password?',style: TextStyle(
                  decoration: TextDecoration.underline,
                ),),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(0),
            //   child: Divider(
            //     color: Colors.grey.shade300,
            //     thickness: 1,
            //   ),
            // ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GradientButton(
                text: 'Login',
                onPressed: () {
                  //Get.to(()=>UserNavBar());
                  //formOnSubmit();
                },
              ),
            ),

            Row(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text("Don't have an account?", style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),),
                //SizedBox(width: 2,),
                TextButton(
                  onPressed: () {
                    //Get.to(()=> SelectRoleScreen());
                  },
                  child: ShaderMask(
                    shaderCallback: (bounds) =>
                        const LinearGradient(
                          colors: [
                            Color.fromRGBO(0, 150, 252, 1),
                            Color.fromRGBO(0, 150, 252, 1),
                          ],
                        ).createShader(bounds),
                    child: const Text(
                      'Register Now',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16
                      ),
                    ),
                  ),)
              ],
            )



            //const SizedBox(height: 16),

            // Padding(
            //   padding: const EdgeInsets.fromLTRB(22,0,22,0),
            //   child: Divider(
            //     color: Colors.grey.shade300,
            //     thickness: 1,
            //   ),
            // ),


            // Padding(
            //   padding: const EdgeInsets.fromLTRB(22,6,22,6),
            //   child: Row(
            //
            //     children: [
            //
            //
            //       SizedBox(width: 8,),
            //
            //       Text('Hotel', style: TextStyle(
            //
            //         fontSize: 18,
            //         fontWeight: FontWeight.w500,
            //
            //
            //       ),),
            //       Spacer(),
            //
            //
            //     ],
            //
            //
            //   ),
            // ),

            // Text('1901 Thornridge Cir. Shiloh, Hawaii 81063 ', style: TextStyle(
            //     fontSize: 15,
            //     fontWeight: FontWeight.w600,
            //     color: Colors.grey
            // ),),

          ],
        )

    );
  }
}



