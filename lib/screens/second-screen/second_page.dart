import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:practice_one/controllers/tab_controller.dart';

import '../../widgets/custom_container.dart';
import '../first-screen/first_page.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {

  final TabOneController controllerOne = Get.put(TabOneController());
  final TabTwoController controllerTwo = Get.put(TabTwoController());

  final ScrollController pageController = ScrollController();
  final ScrollController cardController = ScrollController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        // title: Text('1st Page'),
        // leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(),
            // IconButton(onPressed: (){
            //   Get.to(()=>FirstPage());
            // }, icon: Icon(Icons.arrow_back)),
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Text('2nd Page', style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20
              ),),
            ),
            //IconButton(onPressed: (){}, icon: Icon(Icons.notification_add)),
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Image.asset('assets/images/bell.png', height: 22, width: 22,),
            )

          ],
        ),
        backgroundColor: Colors.white,
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromRGBO(217,228,241,1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: SingleChildScrollView(
            controller: pageController,
            child: Column(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    backgroundColor: Color.fromRGBO(0,192,232,1),
                  ),
                  onPressed: (){
                    Get.to(()=> FirstPage());
                  },
                  child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        //color: Colors.cyan.shade100
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('1st Page Navigate  ', style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700
                          ),),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16,)
                        ],
                      )
                  ),
                ),

                SizedBox(height: 12,),


                Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        children: [
                          Container(
                            height: 600,
                            //constraints: BoxConstraints(minHeight: 600),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Color.fromRGBO(182, 184, 208, 1)
                              )
                            ),
                            child: Column(
                              children: [
                                // Stack(
                                //   children: [
                                //     Row(
                                //       mainAxisAlignment: MainAxisAlignment.spaceAround,
                                //       children: [
                                //         Text('Summary'),
                                //         Text('SLD'),
                                //         Text('Data'),
                                //
                                //       ],
                                //     ),
                                //   ],
                                // ),

                                buildAnimatedTabBarOne(controllerOne),

                                // Divider(
                                //   color: Colors.black,
                                //   thickness: 1.3,
                                // ),
                                SizedBox(height: 14,),

                                Text('Electricity', style: TextStyle(
                                  color: Color.fromRGBO(151, 151, 151, 1),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16
                                )),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Divider(
                                    color: Color.fromRGBO(151, 151, 151, 1),
                                    thickness: 1.3,
                                  ),
                                ),
                                //Icon(Icons.eighteen_mp, size: 200,),

                                SizedBox(height: 18,),

                                CircularPercentIndicator(
                                  circularStrokeCap: CircularStrokeCap.butt,
                                  backgroundColor: Color.fromRGBO(0, 150, 252, 0.2),
                                  radius: 70.0,
                                  lineWidth: 20.0,
                                  percent: 0.7,
                                  center: Column(
                                    children: [
                                      SizedBox(height: 40,),
                                      Text("Total Power", style: TextStyle(
                                          //fontWeight: FontWeight.w700,
                                          fontSize: 12
                                      )),
                                      Text("5.53 kW", style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16
                                      )),
                                    ],
                                  ),
                                  progressColor: Color.fromRGBO(0, 150, 252, 1),
                                ),


                                SizedBox(height: 20,),
                                // Stack(
                                //   children: [
                                //     Container(
                                //       width: 300,
                                //       height: 46,
                                //       decoration: BoxDecoration(
                                //         borderRadius: BorderRadius.circular(26),
                                //         color: Colors.grey.shade200
                                //       ),
                                //       child: Padding(
                                //         padding: const EdgeInsets.symmetric(horizontal: 18),
                                //         child: Row(
                                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //           children: [
                                //             Text('Source'),
                                //             Text('Load'),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                                  child: buildAnimatedTabBarTwo(controllerTwo),
                                ),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal : 8.0),
                                  child: Divider(
                                    color: Color.fromRGBO(165, 167, 185, 1),
                                    thickness: 2,
                                  ),
                                ),
                                // SingleChildScrollView(
                                //   child: Column(
                                //     children: [
                                //       DataCard(),
                                //       DataCard(),
                                //       DataCard(),
                                //     ],
                                //   ),
                                // ),

                                //SizedBox(height: 2,),
                                
                                Expanded(
                                  child: Stack(
                                    children: [
                                      // ListView.builder(
                                      //   controller: cardController,
                                      //   //primary: false, // 🔥 VERY IMPORTANT
                                      //   physics: const BouncingScrollPhysics(),
                                      //   itemCount: 5,
                                      //   itemBuilder: (_, index) => DataCard(),
                                      // ),
                                      SingleChildScrollView(
                                        controller: cardController,

                                        child: Column(

                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                    color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View  ', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                              color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/radio.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(251, 144, 46, 1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data Type 2', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/tower.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data Type 3', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Inactive)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(223, 34, 34, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View  ', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/radio.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(251, 144, 46, 1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data Type 2', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/tower.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data Type 3', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Inactive)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(223, 34, 34, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 80,
                                                decoration: BoxDecoration(
                                                    color: Color.fromRGBO(229, 244, 254, 1),
                                                    borderRadius: BorderRadius.circular(4),
                                                    border: Border.all(
                                                        color: Colors.grey,
                                                        width: 1
                                                    )
                                                ),
                                                child: Row(
                                                  children: [
                                                    SizedBox(width: 10),
                                                    Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
                                                    SizedBox(width: 14),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: 6.0),
                                                          child: Row(
                                                            children: [
                                                              // SizedBox(width: 50,),
                                                              Container(
                                                                height: 14,
                                                                width: 14,
                                                                decoration: BoxDecoration(
                                                                  color: Color.fromRGBO(120, 198, 255,1),
                                                                  borderRadius: BorderRadius.circular(2),
                                                                ),
                                                              ),
                                                              SizedBox(width: 8),
                                                              Text('Data View', style: TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight: FontWeight.w500
                                                              ),),
                                                              SizedBox(width: 8),
                                                              Text('(Active)', style: TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Color.fromRGBO(0, 150, 252, 1)
                                                              ),),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 1', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 55505.63'),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Text('Data 2', style: TextStyle(
                                                                color: Colors.grey.shade600
                                                            )),
                                                            SizedBox(width: 20),
                                                            Text(': 58805.63'),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                                                  ],
                                                ),
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),

                                      GradientScrollbar(
                                          controller: cardController,
                                        height: MediaQuery.of(context).size.height,
                                      ),

                                    ],
                                  ),
                                ),

                              ],

                            ),
                          )
                        ],
                      ),
                    ),

                SizedBox(height: 5,),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal : 6.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    border: Border.all(
                                      color: Colors.grey.shade400,
                                      width: 1
                                    )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/chart.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('Analysis Pro', style: TextStyle(
                                        color: Color.fromRGBO(100, 105, 132, 1),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                            SizedBox(width: 20,),
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1
                                      )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/generator.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('G. Generator', style: TextStyle(
                                          color: Color.fromRGBO(100, 105, 132, 1),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10,),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal : 6.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1
                                      )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/charge.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('Plant Summery', style: TextStyle(
                                          color: Color.fromRGBO(100, 105, 132, 1),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                            SizedBox(width: 20,),
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1
                                      )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/fire.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('Natural Gas', style: TextStyle(
                                          color: Color.fromRGBO(100, 105, 132, 1),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10,),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal : 6.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1
                                      )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/generator.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('D. Generator', style: TextStyle(
                                          color: Color.fromRGBO(100, 105, 132, 1),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                            SizedBox(width: 20,),
                            Expanded(
                              child: Container(
                                  height: 45,
                                  //width: 120,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1
                                      )
                                  ),
                                  child: Row(
                                    children: [
                                      //Icon(Icons.eighteen_mp),
                                      SizedBox(width: 8),
                                      Image.asset('assets/images/tap.png', height: 24, width: 24),
                                      SizedBox(width: 8),
                                      Text('Water Process', style: TextStyle(
                                          color: Color.fromRGBO(100, 105, 132, 1),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15
                                      ),)
                                    ],
                                  )
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )

              ],
            ),
          ),
        ),
      )
    );
  }

  Widget buildAnimatedTabBarOne(TabOneController controllerNoOne) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tabWidth = constraints.maxWidth / 3;

        return Container(
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            border: Border(
              bottom: BorderSide(
                color: Colors.grey,
                width: 1,
              ),
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
              ),
            ],
          ),
          child: Stack(
            children: [
              /// ✅ Animated indicator (SAFE)
              Obx(() {
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  left: tabWidth * controllerNoOne.selectedTabOne.value,
                  top: 0,
                  bottom: 0,
                  width: tabWidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(0, 150, 252, 1),
                      //borderRadius: BorderRadius.circular(6),
                      borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                    ),
                  ),
                );
              }),

              /// Tabs
              Row(
                children: const [
                  Expanded(child: _TabItemOne(title: 'Summery', index: 0)),
                  Expanded(child: _TabItemOne(title: 'SLD', index: 1)),
                  Expanded(child: _TabItemOne(title: 'Data', index: 2)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildAnimatedTabBarTwo(TabTwoController controllerNoTwo) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tabWidth = constraints.maxWidth / 2;

        return Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            //borderRadius: BorderRadius.circular(6),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
              ),
            ],
          ),
          child: Stack(
            children: [
              /// ✅ Animated indicator (SAFE)
              Obx(() {
                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  left: tabWidth * controllerNoTwo.selectedTabTwo.value,
                  top: 0,
                  bottom: 0,
                  width: tabWidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(0, 150, 252, 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              }),

              /// Tabs
              Row(
                children: const [
                  Expanded(child: _TabItemTwo(title: 'Source', index: 0)),
                  Expanded(child: _TabItemTwo(title: 'Load', index: 1)),
                  //Expanded(child: _TabItem(title: 'Monthly', index: 2)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


}



class _TabItemOne extends StatelessWidget {
  final String title;
  final int index;

  const _TabItemOne({
    required this.title,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TabOneController>();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => controller.changeTab(index),
      child: Obx(() {
        final isSelected = controller.selectedTabOne.value == index;

        return Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 15,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? Colors.white : Color.fromRGBO(100, 105, 132, 1,),
            ),
            child: Text(title),
          ),
        );
      }),
    );
  }
}

class _TabItemTwo extends StatelessWidget {
  final String title;
  final int index;

  const _TabItemTwo({
    required this.title,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TabTwoController>();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => controller.changeTab(index),
      child: Obx(() {
        final isSelected = controller.selectedTabTwo.value == index;

        return Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 15,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? Colors.white : Color.fromRGBO(100, 105, 132, 1),
            ),
            child: Text(title,),
          ),
        );
      }),
    );
  }
}



class DataCard extends StatelessWidget {
  const DataCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Color.fromRGBO(229, 244, 254, 1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
              color: Colors.grey,
            width: 1
          )
        ),
        child: Row(
          children: [
            SizedBox(width: 10),
            Image.asset('assets/images/solar_again.png', height: 24, width: 24,),
            SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // SizedBox(width: 50,),
                    Container(
                      height: 10,
                      width: 10,
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(120, 198, 255,1)
                      ),
                    ),
                    SizedBox(width: 8),
                    Text('Data View', style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500
                    ),),
                    SizedBox(width: 8),
                    Text('(Active)', style: TextStyle(
                        fontSize: 10,
                        color: Color.fromRGBO(0, 150, 252, 1)
                    ),),
                  ],
                ),
                Row(
                  children: [
                    Text('Data 1'),
                    Text(': 54637.97'),
                  ],
                ),
                Row(
                  children: [
                    Text('Data 2'),
                    Text(': 54637.97'),
                  ],
                ),
              ],
            ),
            Spacer(),
            IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
          ],
        ),
      ),
    );
  }
}


// class GradientScrollbar extends StatefulWidget {
//   final ScrollController controller;
//
//   const GradientScrollbar({super.key, required this.controller});
//
//   @override
//   State<GradientScrollbar> createState() => _GradientScrollbarState();
// }
//
// class _GradientScrollbarState extends State<GradientScrollbar> {
//   double _top = 0;
//   double _thumbHeight = 20;
//
//   @override
//   void initState() {
//     super.initState();
//     widget.controller.addListener(_updateThumb);
//   }
//
//   void _updateThumb() {
//     if (!widget.controller.hasClients) return;
//
//     final maxScroll = widget.controller.position.maxScrollExtent;
//     final viewHeight = widget.controller.position.viewportDimension;
//     final offset = widget.controller.offset;
//
//     setState(() {
//       _thumbHeight = (viewHeight / (viewHeight + maxScroll)) * viewHeight;
//       _top = (offset / maxScroll) * (viewHeight - _thumbHeight);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       right: 4,
//       top: _top,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         width: 6,
//         height: _thumbHeight,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           gradient: const LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color.fromRGBO(78, 145, 253, 1),
//               Color.fromRGBO(8, 11, 127, 1),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class GradientScrollbar extends StatefulWidget {
  final ScrollController controller;
  final double height;

  const GradientScrollbar({
    super.key,
    required this.controller,
    required this.height,
  });

  @override
  State<GradientScrollbar> createState() => _GradientScrollbarState();
}

class _GradientScrollbarState extends State<GradientScrollbar> {
  double _top = 0;
  double _thumbHeight = 30; // 👈 smaller default height

  static const double _minThumbHeight = 30;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_updateThumb);
  }

  void _updateThumb() {
    if (!widget.controller.hasClients) return;

    final maxScroll = widget.controller.position.maxScrollExtent;
    final viewHeight = widget.height;
    final offset = widget.controller.offset;

    final calculatedHeight =
        (viewHeight / (viewHeight + maxScroll)) * viewHeight;

    setState(() {
      // 👇 MAX height capped at 30
      _thumbHeight = calculatedHeight > 40 ? 40 : calculatedHeight;

      _top = maxScroll == 0
          ? 0
          : (offset / maxScroll) * (viewHeight - _thumbHeight);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: -1,
      top: 46,
      child: SizedBox(
        height: widget.height,
        width: 6,
        child: Stack(
          children: [
            // 👇 Scrollbar track (below thumb)
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: Color.fromRGBO(182, 184, 208, 1),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // 👇 Thumb (on top)
            Positioned(
              top: _top,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 6,
                height: _thumbHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color.fromRGBO(78, 145, 253, 1),
                      Color.fromRGBO(8, 11, 127, 1),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

