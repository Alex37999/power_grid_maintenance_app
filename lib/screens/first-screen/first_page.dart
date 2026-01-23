import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:practice_one/screens/second-screen/second_page.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {

  final now = DateTime.now();
  //print('${now.hour}:${now.minute}:${now.second}');
  late RxInt hour = now.hour.obs ;
  late RxInt min = now.minute.obs ;

  late Timer _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      hour.value = now.hour;
      min.value = now.minute;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: Text('1st Page'),
        // leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(),
            //IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Text('1st Page', style: TextStyle(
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
        decoration: BoxDecoration(
          //color: Colors.lightBlueAccent.shade100
          color: Color.fromRGBO(217,228,241,1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    backgroundColor: Color.fromRGBO(0,192,232,1),
                  ),
                  onPressed: (){
                    Get.to(()=> SecondPage());
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      //color: Colors.cyan.shade100
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('2nd Page Navigate  ', style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700
                        ),),
                        SizedBox(width: 10),
                        Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16,)
                      ],
                    )
                  ),
                ),
                SizedBox(height: 9,),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/green_thunder.png', height: 24, width: 24,),

                              SizedBox(width: 5,),

                              Column(
                                children: [
                                  SizedBox(height: 4,),
                                  Text('10000 kW', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Text('Live AC Power', style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade700
                                  ),),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                    SizedBox(width: 9,),
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/machine_three.png', height: 22, width: 22,),

                              SizedBox(width: 5,),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 4,),
                                  Text('82.58 %', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Text('Plant Generation', style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade700
                                  ),),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                    SizedBox(width: 9,),
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/purple_percent_twoo.png', height: 24, width: 24,),

                              SizedBox(width: 5,),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 4,),
                                  Text('85.61 %', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Text('Live PR', style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade700
                                  ),),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 9,),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/blue_percent_twoo.png', height: 24, width: 24,),

                              SizedBox(width: 5,),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 4,),
                                  Text('27.58 %', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Text('Cumulative PR', style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade700
                                  ),),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                    SizedBox(width: 9,),
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/amber_coin_twoo.png', height: 24, width: 24,),

                              SizedBox(width: 5,),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 4,),
                                  Text('10000 ৳', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Row(
                                    children: [
                                      Text('Return PV', style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey.shade700
                                      ),),
                                      Padding(
                                        padding: const EdgeInsets.only(top:6.0),
                                        child: Text('(Till Today)', style: TextStyle(
                                            fontSize: 6,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey.shade700
                                        ),),
                                      ),

                                    ],
                                  ),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                    SizedBox(width: 9,),
                    Expanded(
                      child: Container(
                          height: 45,
                          //width: 120,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 6,),

                              Image.asset('assets/images/pink_neutron_twoo.png', height: 24, width: 24,),

                              SizedBox(width: 5,),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 4,),
                                  Text('10000 kWh', style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600
                                  ),),
                                  Text('Total Energy', style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey.shade700
                                  ),),
                                ],
                              )
                            ],
                          )
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20,),

                Obx(()=> hour.value==11
                    ? Stack(
                  children: [
                    Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          //color: Colors.white
                            gradient: LinearGradient(

                                colors: [
                                  Color.fromRGBO(46, 99, 247, 1),
                                  Color.fromRGBO(185, 130, 217, 1),
                                ]
                            ),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        // child: Obx(()=>Align(
                        //     alignment: Alignment.center,
                        //     child: min.value==2 ? Text('1') : min.value==3? Text('2') : Text('3')
                        // ),)
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(width: 138,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8,),
                                  //Expanded(child: SizedBox()),
                                  Text('26 MPH / NW', style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),
                                  SizedBox(height: 1,),
                                  Text('Wind Speed & Direction', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.1,
                                  )),
                                  SizedBox(height: 5,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30.0),
                                    child: Image.asset('assets/images/Ellipse.png', scale: 4),
                                  ),

                                  SizedBox(height: 5,),

                                  Row(
                                    children: [
                                      Text('15.20', style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),
                                      SizedBox(width: 5,),
                                      Text('w/m²', style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),

                                    ],
                                  ),

                                  SizedBox(height: 3,),

                                  Text('Effective Irradiation', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),



                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5.0),
                              child: Image.asset('assets/images/cloud.png', scale: 8.5),
                            ),
                            SizedBox(width: 12),
                          ],
                        )

                    ),
                    Container(
                        height: 90,
                        width: 142,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white
                        ),
                        // child: Align(
                        //
                        //   child: Text("1", style: TextStyle(
                        //
                        //   ),),
                        // ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left:9.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 9,),
                                  Row(
                                    children: [
                                      Text('17', style: TextStyle(
                                          color: Color.fromRGBO(0, 150, 252, 1),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600

                                      )),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4.0),
                                        child: Text('°C', style: TextStyle(
                                            color: Color.fromRGBO(0, 150, 252, 1),
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400

                                        )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 9,),
                                  Text('Module', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                  SizedBox(height: 3,),
                                  Text('Temperature', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                ],
                              ),
                            ),
                            //Image.asset('assets/images/blue_meter.png', height: 80, width : 60,)
                            Padding(
                              padding: const EdgeInsets.only(right: 4.0),
                              child: SvgPicture.asset(
                                'assets/images/bluee_meter.svg',
                                height: 80,
                                width: 40,              // 👈 force smaller width
                                fit: BoxFit.fitHeight,  // 👈 important
                              ),
                            ),
                          ],
                        )
                    )
                  ],
                ) :  hour.value==12
                    ? Stack(
                  children: [
                    Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          //color: Colors.white
                            gradient: LinearGradient(

                                colors: [
                                  Color.fromRGBO(46, 99, 247, 1),
                                  Color.fromRGBO(185, 130, 217, 1),
                                ]
                            ),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        // child: Obx(()=>Align(
                        //     alignment: Alignment.center,
                        //     child: min.value==2 ? Text('1') : min.value==3? Text('2') : Text('3')
                        // ),)
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(width: 138,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8,),
                                  //Expanded(child: SizedBox()),
                                  Text('26 MPH / NW', style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),
                                  SizedBox(height: 1,),
                                  Text('Wind Speed & Direction', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.1,
                                  )),
                                  SizedBox(height: 5,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30.0),
                                    child: Image.asset('assets/images/Ellipse.png', scale: 4),
                                  ),

                                  SizedBox(height: 5,),

                                  Row(
                                    children: [
                                      Text('15.20', style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),
                                      SizedBox(width: 5,),
                                      Text('w/m²', style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),

                                    ],
                                  ),

                                  SizedBox(height: 3,),

                                  Text('Effective Irradiation', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),



                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 2.0),
                              child: Image.asset('assets/images/sun.png', scale: 8.5),
                            ),
                            SizedBox(width: 12),
                          ],
                        )

                    ),
                    Container(
                        height: 90,
                        width: 142,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white
                        ),
                        // child: Align(
                        //
                        //   child: Text("1", style: TextStyle(
                        //
                        //   ),),
                        // ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left:9.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 9,),
                                  Row(
                                    children: [
                                      Text('30', style: TextStyle(
                                          color: Color.fromRGBO(0, 150, 252, 1),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600

                                      )),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4.0),
                                        child: Text('°C', style: TextStyle(
                                            color: Color.fromRGBO(0, 150, 252, 1),
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400

                                        )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 9,),
                                  Text('Module', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                  SizedBox(height: 3,),
                                  Text('Temperature', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                ],
                              ),
                            ),
                            //Image.asset('assets/images/blue_meter.png', height: 80, width : 60,)
                            Padding(
                              padding: const EdgeInsets.only(right: 4.0),
                              child: SvgPicture.asset(
                                'assets/images/reed_meter.svg',
                                height: 80,
                                width: 40,              // 👈 force smaller width
                                fit: BoxFit.fitHeight,  // 👈 important
                              ),
                            ),
                          ],
                        )
                    )
                  ],
                ) :  hour.value==14 && min.value>=30 || hour.value == 15 && min.value<=30
                    ? Stack(
                  children: [
                    Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          //color: Colors.white
                            gradient: LinearGradient(

                                colors: [
                                  Color.fromRGBO(46, 99, 247, 1),
                                  Color.fromRGBO(185, 130, 217, 1),
                                ]
                            ),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        // child: Obx(()=>Align(
                        //     alignment: Alignment.center,
                        //     child: min.value==2 ? Text('1') : min.value==3? Text('2') : Text('3')
                        // ),)
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(width: 138,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8,),
                                  //Expanded(child: SizedBox()),
                                  Text('26 MPH / NW', style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),
                                  SizedBox(height: 1,),
                                  Text('Wind Speed & Direction', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.1,
                                  )),
                                  SizedBox(height: 5,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30.0),
                                    child: Image.asset('assets/images/Ellipse.png', scale: 4),
                                  ),

                                  SizedBox(height: 5,),

                                  Row(
                                    children: [
                                      Text('15.20', style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),
                                      SizedBox(width: 5,),
                                      Text('w/m²', style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),

                                    ],
                                  ),

                                  SizedBox(height: 3,),

                                  Text('Effective Irradiation', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),



                                ],
                              ),
                            ),
                            SizedBox(width: 22),
                            Padding(
                              padding: const EdgeInsets.only(top: 1.0),
                              child: Image.asset('assets/images/moon.png', height: 60, width :60),
                            ),
                            SizedBox(width: 6),
                          ],
                        )

                    ),
                    Container(
                        height: 90,
                        width: 142,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white
                        ),
                        // child: Align(
                        //
                        //   child: Text("1", style: TextStyle(
                        //
                        //   ),),
                        // ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left:9.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 9,),
                                  Row(
                                    children: [
                                      Text('19', style: TextStyle(
                                          color: Color.fromRGBO(0, 150, 252, 1),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600

                                      )),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4.0),
                                        child: Text('°C', style: TextStyle(
                                            color: Color.fromRGBO(0, 150, 252, 1),
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400

                                        )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 9,),
                                  Text('Module', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                  SizedBox(height: 3,),
                                  Text('Temperature', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                ],
                              ),
                            ),
                            //Image.asset('assets/images/blue_meter.png', height: 80, width : 60,)
                            Padding(
                              padding: const EdgeInsets.only(right: 4.0),
                              child: SvgPicture.asset(
                                'assets/images/greeen_meter.svg',
                                height: 80,
                                width: 40,              // 👈 force smaller width
                                fit: BoxFit.fitHeight,  // 👈 important
                              ),
                            ),
                          ],
                        )
                    )
                  ],
                ) : Stack(
                  children: [
                    Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          //color: Colors.white
                            gradient: LinearGradient(

                                colors: [
                                  Color.fromRGBO(46, 99, 247, 1),
                                  Color.fromRGBO(185, 130, 217, 1),
                                ]
                            ),
                            borderRadius: BorderRadius.circular(10)
                        ),
                        // child: Obx(()=>Align(
                        //     alignment: Alignment.center,
                        //     child: min.value==2 ? Text('1') : min.value==3? Text('2') : Text('3')
                        // ),)
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(width: 138,),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 8,),
                                  //Expanded(child: SizedBox()),
                                  Text('26 MPH / NW', style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),
                                  SizedBox(height: 1,),
                                  Text('Wind Speed & Direction', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.1,
                                  )),
                                  SizedBox(height: 5,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 30.0),
                                    child: Image.asset('assets/images/Ellipse.png', scale: 4),
                                  ),

                                  SizedBox(height: 5,),

                                  Row(
                                    children: [
                                      Text('15.20', style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),
                                      SizedBox(width: 5,),
                                      Text('w/m²', style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        height: 1.0,
                                      )),

                                    ],
                                  ),

                                  SizedBox(height: 3,),

                                  Text('Effective Irradiation', style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1.0,
                                  )),



                                ],
                              ),
                            ),
                            SizedBox(width: 22),
                            Padding(
                              padding: const EdgeInsets.only(top: 1.0),
                              child: Image.asset('assets/images/cloud.png', height: 60, width :60),
                            ),
                            SizedBox(width: 6),
                          ],
                        )

                    ),
                    Container(
                        height: 90,
                        width: 142,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white
                        ),
                        // child: Align(
                        //
                        //   child: Text("1", style: TextStyle(
                        //
                        //   ),),
                        // ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left:9.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 9,),
                                  Row(
                                    children: [
                                      Text('17', style: TextStyle(
                                          color: Color.fromRGBO(0, 150, 252, 1),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600

                                      )),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4.0),
                                        child: Text('°C', style: TextStyle(
                                            color: Color.fromRGBO(0, 150, 252, 1),
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400

                                        )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 9,),
                                  Text('Module', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                  SizedBox(height: 3,),
                                  Text('Temperature', style: TextStyle(
                                      color: Color.fromRGBO(94, 94, 94, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1

                                  )),
                                ],
                              ),
                            ),
                            //Image.asset('assets/images/blue_meter.png', height: 80, width : 60,)
                            Padding(
                              padding: const EdgeInsets.only(right: 4.0),
                              child: SvgPicture.asset(
                                'assets/images/bluee_meter.svg',
                                height: 80,
                                width: 40,              // 👈 force smaller width
                                fit: BoxFit.fitHeight,  // 👈 important
                              ),
                            ),
                          ],
                        )
                    )
                  ],
                ) ),

                // Stack(
                //   children: [
                //     Container(
                //         height: 90,
                //         width: double.infinity,
                //         decoration: BoxDecoration(
                //           //color: Colors.white
                //             gradient: LinearGradient(
                //
                //                 colors: [
                //                   Color.fromRGBO(46, 99, 247, 1),
                //                   Color.fromRGBO(185, 130, 217, 1),
                //                 ]
                //             ),
                //             borderRadius: BorderRadius.circular(10)
                //         ),
                //         // child: Obx(()=>Align(
                //         //     alignment: Alignment.center,
                //         //     child: min.value==2 ? Text('1') : min.value==3? Text('2') : Text('3')
                //         // ),)
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.end,
                //           children: [
                //             SizedBox(width: 138,),
                //             Padding(
                //               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                //               child: Column(
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   SizedBox(height: 8,),
                //                   //Expanded(child: SizedBox()),
                //                   Text('26 MPH / NW', style: TextStyle(
                //                     fontSize: 18,
                //                     fontWeight: FontWeight.w600,
                //                     color: Colors.white,
                //                     height: 1.0,
                //                   )),
                //                   SizedBox(height: 1,),
                //                   Text('Wind Speed & Direction', style: TextStyle(
                //                     fontSize: 11,
                //                     fontWeight: FontWeight.w400,
                //                     color: Colors.white,
                //                     height: 1.1,
                //                   )),
                //                   SizedBox(height: 5,),
                //                   Padding(
                //                     padding: const EdgeInsets.only(left: 30.0),
                //                     child: Image.asset('assets/images/Ellipse.png', scale: 4),
                //                   ),
                //
                //                   SizedBox(height: 5,),
                //
                //                   Row(
                //                     children: [
                //                       Text('15.20', style: TextStyle(
                //                         fontSize: 18,
                //                         fontWeight: FontWeight.w600,
                //                         color: Colors.white,
                //                         height: 1.0,
                //                       )),
                //                       SizedBox(width: 5,),
                //                       Text('w/m²', style: TextStyle(
                //                         fontSize: 14,
                //                         fontWeight: FontWeight.w500,
                //                         color: Colors.white,
                //                         height: 1.0,
                //                       )),
                //
                //                     ],
                //                   ),
                //
                //                   SizedBox(height: 3,),
                //
                //                   Text('Effective Irradiation', style: TextStyle(
                //                     fontSize: 11,
                //                     fontWeight: FontWeight.w400,
                //                     color: Colors.white,
                //                     height: 1.0,
                //                   )),
                //
                //
                //
                //                 ],
                //               ),
                //             ),
                //             SizedBox(width: 16),
                //             Padding(
                //               padding: const EdgeInsets.only(bottom: 5.0),
                //               child: Image.asset('assets/images/cloud.png', scale: 8.5),
                //             ),
                //             SizedBox(width: 12),
                //           ],
                //         )
                //
                //     ),
                //     Container(
                //         height: 90,
                //         width: 142,
                //         decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(10),
                //             color: Colors.white
                //         ),
                //         // child: Align(
                //         //
                //         //   child: Text("1", style: TextStyle(
                //         //
                //         //   ),),
                //         // ),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Padding(
                //               padding: const EdgeInsets.only(left:9.0),
                //               child: Column(
                //                 crossAxisAlignment: CrossAxisAlignment.start,
                //                 children: [
                //                   SizedBox(height: 9,),
                //                   Row(
                //                     children: [
                //                       Text('17', style: TextStyle(
                //                           color: Color.fromRGBO(0, 150, 252, 1),
                //                           fontSize: 24,
                //                           fontWeight: FontWeight.w600
                //
                //                       )),
                //                       Padding(
                //                         padding: const EdgeInsets.only(top: 4.0),
                //                         child: Text('°C', style: TextStyle(
                //                             color: Color.fromRGBO(0, 150, 252, 1),
                //                             fontSize: 18,
                //                             fontWeight: FontWeight.w400
                //
                //                         )),
                //                       ),
                //                     ],
                //                   ),
                //                   SizedBox(height: 9,),
                //                   Text('Module', style: TextStyle(
                //                       color: Color.fromRGBO(94, 94, 94, 1),
                //                       fontSize: 12,
                //                       fontWeight: FontWeight.w500,
                //                       height: 1
                //
                //                   )),
                //                   SizedBox(height: 3,),
                //                   Text('Temperature', style: TextStyle(
                //                       color: Color.fromRGBO(94, 94, 94, 1),
                //                       fontSize: 12,
                //                       fontWeight: FontWeight.w500,
                //                       height: 1
                //
                //                   )),
                //                 ],
                //               ),
                //             ),
                //             //Image.asset('assets/images/blue_meter.png', height: 80, width : 60,)
                //             Padding(
                //               padding: const EdgeInsets.only(right: 4.0),
                //               child: SvgPicture.asset(
                //                 'assets/images/bluee_meter.svg',
                //                 height: 80,
                //                 width: 40,              // 👈 force smaller width
                //                 fit: BoxFit.fitHeight,  // 👈 important
                //               ),
                //             ),
                //           ],
                //         )
                //     )
                //   ],
                // ),


                SizedBox(height: 20,),
                Container(
                  height: 218,
                  decoration: BoxDecoration(
                      color: Colors.white,
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(width: 90),
                            Text("Yesterday's Data"),
                            //SizedBox(width: 2),
                            Padding(
                              padding: const EdgeInsets.only(left:8.0),
                              child: Text("Today's Data"),
                            ),
                            //SizedBox(width: 2),
                          ],
                        ),
                      ),
                      Divider(
                        color: Colors.grey.shade400,
                        thickness: 1.4,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(width: 12,),
                            Text("AC Max Power"),
                            SizedBox(width: 30,),
                            Text("1636.50 kW", style: TextStyle(
                              fontWeight: FontWeight.w700
                            ),),
                            Spacer(),
                            Text("2121.88 kW", style: TextStyle(
                                fontWeight: FontWeight.w700
                            ),),
                            SizedBox(width: 14,),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(238,243,249,1)
                          ),
                          child: Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(width: 12,),
                              Text("Net Energy"),
                              SizedBox(width: 54,),
                              Text("6439.16 kWh", style: TextStyle(
                                  fontWeight: FontWeight.w700
                              ),),
                              Spacer(),
                              Text("4875.77 kWh", style: TextStyle(
                                  fontWeight: FontWeight.w700
                              ),),
                              SizedBox(width: 14,),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(width: 12,),
                            Text("Specific Yield"),
                            SizedBox(width: 37,),
                            Text("1.25 kWh/kWp", style: TextStyle(
                                fontWeight: FontWeight.w700
                            ),),
                            Spacer(),
                            Text("0.94 kWh/kWp", style: TextStyle(
                                fontWeight: FontWeight.w700
                            ),),
                            SizedBox(width: 14,),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Container(
                          height: 34,
                          decoration: BoxDecoration(
                              color: Color.fromRGBO(238,243,249,1)
                          ),
                          child: Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(width: 12,),
                              Text("Net Energy"),
                              SizedBox(width: 54,),
                              Text("6439.16 kWh", style: TextStyle(
                                  fontWeight: FontWeight.w700
                              ),),
                              Spacer(),
                              Text("4875.77 kWh", style: TextStyle(
                                  fontWeight: FontWeight.w700
                              ),),
                              SizedBox(width: 14,),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(width: 12,),
                            Text("Specific Yield"),
                            SizedBox(width: 37,),
                            Text("1.25 kWh/kWp", style: TextStyle(
                                fontWeight: FontWeight.w700
                            ),),
                            Spacer(),
                            Text("0.94 kWh/kWp", style: TextStyle(
                                fontWeight: FontWeight.w700
                            ),),
                            SizedBox(width: 14,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4)
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 5,),
                      Image.asset('assets/images/solar_panel_twoo.png', height: 25, width: 25,),
                      SizedBox(width: 10,),
                      Text('Total num of PV Module   :', style: TextStyle(
                        fontSize: 12
                      ),),
                      Text('  6372 pcs. (585 Wp each)', style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12
                      ),),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/ac_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Total AC Capacity', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('3000 KW', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/dc_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Total DC Capacity', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('3.727 MWp', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/calender_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Date of Commissioning', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('17/07/2024', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/computer_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Number of Inverter', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('30', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/ac_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Total AC Capacity', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('3000 KW', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 5,),
                              Image.asset('assets/images/dc_twoo.png', height: 25, width: 25,),
                              SizedBox(width: 5,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 3,),
                                  Text('Total DC Capacity', style: TextStyle(
                                      fontSize: 12
                                  ),),
                                  Text('3.727 MWp', style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12
                                  ),),
                                ],
                              )
                            ],
                          ),
                        )
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                Container(
                  height: 138,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.grey.shade400,
                      width: 1
                    )

                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Text('LT_01', style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800
                              ),),
                            ),
                            Row(

                              children: [
                                Image.asset('assets/images/circle_thunder_twoo.png', height: 20, width: 20,),
                                SizedBox(width: 3,),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text('495.505 kWp/440 kW', style: TextStyle(
                                    color: Color.fromRGBO(6, 132, 217, 1),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13
                                  ),),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                        child: Divider(
                          height: 1,
                          color: Colors.grey.shade300,
                          thickness: 1,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                               height: 50,
                               decoration: BoxDecoration(
                                color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_thunder.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Lifetime Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('352.96 MWh',style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_time.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Today Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('273.69 kWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_energy.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Prev. Meter Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('0.00 MWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_meter.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Live Power', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('352.96 MWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Container(
                  height: 138,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1
                      )

                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Text('LT_01', style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800
                              ),),
                            ),
                            Row(

                              children: [
                                Image.asset('assets/images/circle_thunder_twoo.png', height: 20, width: 20,),
                                SizedBox(width: 3,),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text('495.505 kWp/440 kW', style: TextStyle(
                                      color: Color.fromRGBO(6, 132, 217, 1),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13
                                  ),),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                        child: Divider(
                          height: 1,
                          color: Colors.grey.shade300,
                          thickness: 1,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_thunder.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Lifetime Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('352.96 MWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_time.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Today Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('273.69 kWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_energy.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Prev. Meter Energy', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('0.00 MWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  color: Colors.transparent
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 18,),
                                  Image.asset('assets/images/big_meter.png', height: 30, width: 30,),
                                  SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Text('Live Power', style: TextStyle(
                                        fontSize: 9,
                                      ),),
                                      SizedBox(height: 2,),
                                      Text('352.96 MWh',style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600
                                      ),),
                                    ],
                                  )
                                ],
                              ) ,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),


              ],
            ),
          ),
        ),

      )


    );
  }
}
