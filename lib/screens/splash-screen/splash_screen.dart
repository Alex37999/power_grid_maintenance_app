import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:practice_one/screens/first-screen/first_page.dart';
import 'package:practice_one/widgets/custom_textfield.dart';

import '../../widgets/common_button.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin  {

  late AnimationController _sheetController;


  late Animation<double> _sheetAnimation;


  @override
  void initState() {
    super.initState();

    _sheetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600), // 👈 slower
      reverseDuration: const Duration(milliseconds: 1600),
    );

    _sheetAnimation = CurvedAnimation(
      parent: _sheetController,
      curve: Curves.easeOutCubic,       // 👈 smooth opening
      reverseCurve: Curves.easeInCubic, // 👈 smooth closing
    );

    Future.delayed(const Duration(seconds: 2), () {
      ShowBookingAcceptedSheet(context);
    });
  }

  void ShowBookingAcceptedSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      barrierColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,

      transitionAnimationController: _sheetController,

      builder: (context) {
        return AnimatedBuilder(
          animation: _sheetAnimation,
          child: const ConfirmAddressHotelSheet(),
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                0,
                (1 - _sheetAnimation.value) * 400, // 👈 slide from bottom
              ),
              child: Opacity(
                opacity: _sheetAnimation.value,
                child: child,
              ),
            );
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromRGBO(0,150,252,1)
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0,0, 0 ,0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 96,),
              Image.asset('assets/images/logo.png', height: 100, width: 100),
              SizedBox(height: 16,),
              Text('SCUBE', style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w600
              ),),
              Text('Control & Monitoring System', style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600
              ),),
            ],
          ),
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
        height: 450,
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

            const SizedBox(height: 32),


            Text('Login', style: TextStyle(

                fontSize: 24,

                fontWeight: FontWeight.w700

            ),),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: CustomTextField(
                hint: 'Username',
                color1: Colors.black,
                color2: Color.fromRGBO(94, 94, 94, 1),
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
                  child: flag? Icon(Icons.visibility_off_outlined, color: Color.fromRGBO(130, 121, 122, 1,)) :
                  Icon(Icons.visibility_outlined, color: Color.fromRGBO(130, 121, 122, 1,))
                ),
                color1: Colors.black,
                color2: Color.fromRGBO(94, 94, 94, 1),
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

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text('Forgot Password?',style: TextStyle(
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color.fromRGBO(94, 94, 94, 1)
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
            SizedBox(height: 22),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GradientButton(
                text: 'Login',
                onPressed: () {
                  Get.to(()=>FirstPage());
                  //formOnSubmit();
                },
              ),
            ),

            SizedBox(height: 8),

            Row(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text("Don't have any account?", style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(154, 169, 188, 1),

                ),),
                SizedBox(width: 5,),
                TextButton(
                  onPressed: () {
                    //Get.to(()=> SelectRoleScreen());
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,          // 👈 removes gap
                    minimumSize: Size.zero,            // 👈 removes min size
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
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



