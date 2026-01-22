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
          padding: const EdgeInsets.all(16.0),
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

                SizedBox(height: 20,),


                Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        children: [
                          Container(
                            height: 600,
                            //constraints: BoxConstraints(minHeight: 600),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)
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

                                Divider(
                                  color: Colors.black,
                                  thickness: 1.3,
                                ),

                                Text('Electricity'),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Divider(
                                    color: Colors.black,
                                    thickness: 1.3,
                                  ),
                                ),
                                //Icon(Icons.eighteen_mp, size: 200,),

                                CircularPercentIndicator(
                                  radius: 60.0,
                                  lineWidth: 14.0,
                                  percent: 0.7,
                                  center: Column(
                                    children: [
                                      SizedBox(height: 40,),
                                      Text("Total Power"),
                                      Text("5.53 kW"),
                                    ],
                                  ),
                                  progressColor: Colors.lightBlueAccent,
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

                                buildAnimatedTabBarTwo(controllerTwo),

                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Divider(
                                    color: Colors.black,
                                    thickness: 1.3,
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
                                Expanded(
                                  child: Stack(
                                    children: [
                                      ListView.builder(
                                        controller: cardController,
                                        //primary: false, // 🔥 VERY IMPORTANT
                                        physics: const BouncingScrollPhysics(),
                                        itemCount: 10,
                                        itemBuilder: (_, index) => DataCard(),
                                      ),

                                      GradientScrollbar(controller: cardController),

                                    ],
                                  ),
                                ),

                              ],

                            ),
                          )
                        ],
                      ),
                    ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                          SizedBox(width: 8,),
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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 12,),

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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                          SizedBox(width: 8,),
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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 12,),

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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                          SizedBox(width: 8,),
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
                                    Icon(Icons.eighteen_mp),
                                    Text('Hello'),
                                  ],
                                )
                            ),
                          ),
                        ],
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
            borderRadius: BorderRadius.circular(6),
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
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                );
              }),

              /// Tabs
              Row(
                children: const [
                  Expanded(child: _TabItemOne(title: 'Today', index: 0)),
                  Expanded(child: _TabItemOne(title: 'Weekly', index: 1)),
                  Expanded(child: _TabItemOne(title: 'Monthly', index: 2)),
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
          height: 50,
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
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              }),

              /// Tabs
              Row(
                children: const [
                  Expanded(child: _TabItemTwo(title: 'Today', index: 0)),
                  Expanded(child: _TabItemTwo(title: 'Weekly', index: 1)),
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
              color: isSelected ? Colors.white : Colors.black,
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
              color: isSelected ? Colors.white : Colors.black,
            ),
            child: Text(title),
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
        height: 100,
        decoration: BoxDecoration(
          color: Colors.lightBlue.shade100,
        ),
        child: Row(
          children: [
            Icon(Icons.eighteen_mp),
            Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.eighteen_mp),
                    Text('Data View'),
                    Text('(Active)'),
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


class GradientScrollbar extends StatefulWidget {
  final ScrollController controller;

  const GradientScrollbar({super.key, required this.controller});

  @override
  State<GradientScrollbar> createState() => _GradientScrollbarState();
}

class _GradientScrollbarState extends State<GradientScrollbar> {
  double _top = 0;
  double _thumbHeight = 60;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_updateThumb);
  }

  void _updateThumb() {
    if (!widget.controller.hasClients) return;

    final maxScroll = widget.controller.position.maxScrollExtent;
    final viewHeight = widget.controller.position.viewportDimension;
    final offset = widget.controller.offset;

    setState(() {
      _thumbHeight = (viewHeight / (viewHeight + maxScroll)) * viewHeight;
      _top = (offset / maxScroll) * (viewHeight - _thumbHeight);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 4,
      top: _top,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 6,
        height: _thumbHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple,
              Colors.blue,
              Colors.cyan,
            ],
          ),
        ),
      ),
    );
  }
}


