import 'package:flutter/material.dart';
// import 'package:superday_app/core/path.dart';
// import 'package:superday_app/views/add_task_page.dart';
// import 'package:superday_app/views/login_page.dart';
// import 'package:superday_app/views/stats_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime today = DateTime.now();

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      today = day;
    });
  }

  // Future<void> _selectDate(BuildContext context) async {
  //   DateTime? selected = await showDatePicker(
  //     context: context,
  //     initialDate: today,
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime(2050),
  //   );
  //   if (selected != null && selected != today) {
  //     setState(() {
  //       today = selected;
  //     });
  //   }
  // }

  // void _showCalendarModal(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Container(
  //         width: 378,
  //         height: 632,
  //         padding: const EdgeInsets.all(16.0),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             TableCalendar(
  //               headerStyle: const HeaderStyle(
  //                 formatButtonVisible: false,
  //                 titleCentered: true,
  //               ),
  //               availableGestures: AvailableGestures.all,
  //               selectedDayPredicate: (day) => isSameDay(day, today),
  //               firstDay: DateTime.utc(2000),
  //               lastDay: DateTime.utc(2050),
  //               focusedDay: today,
  //               onDaySelected: _onDaySelected,
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(15),
  //               child: SizedBox(
  // width: 330,
  // height: 48,
  // child: ElevatedButton(
  //   onPressed: () {
  //     Navigator.pop(context);
  //     // Additional action can be added here.
  //   },
  //   style: ElevatedButton.styleFrom(
  //     shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(2)),
  //     backgroundColor: Colors.yellow,
  //     padding: const EdgeInsets.symmetric(vertical: 12.0),
  //     textStyle: const TextStyle(color: Colors.yellow),
  //   ),
  //   child: Text(
  //     'Select ${DateFormat('d MMM, yyyy').format(today)}',
  //     style: const TextStyle(color: Colors.black),
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // String formattedDate = DateFormat('d MMM, yyyy').format(today);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    setState(() {
                      today = today.subtract(const Duration(days: 1));
                    });
                  },
                ),
                // Text(
                //   formattedDate,
                //   style: const TextStyle(fontSize: 18),
                // ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    setState(() {
                      today = today.add(const Duration(days: 1));
                    });
                  },
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.calendar_month),
              onPressed: () {
                // _showCalendarModal(context);
              },
            ),
          ],
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        splashColor: const Color.fromARGB(255, 56, 3, 66),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: SizedBox(
          height: 20,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.article_outlined),
                  onPressed: () {},
                ),
              ),
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.stacked_line_chart),
                  onPressed: () {
                    //  Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //       builder: (context) => const StatsPage()),
                    // );
                  },
                ),
              ),
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.bar_chart),
                  onPressed: () {},
                ),
              ),
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () {},
                ),
              )
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  height: 48,
                  width: 282,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white30, width: 1.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                            width: 86,
                            height: 16,
                            child: Text(
                              'Search task',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            )),
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Icon(
                            Icons.search,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                    width: 24, height: 24, child: Icon(Icons.info_outline))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: 330,
              height: 120,
              child: SingleChildScrollView(
                child: Card(
                  color: Colors.white10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 40,
                            child: Card(
                              shape: RoundedRectangleBorder(),
                              color: Colors.white54,
                              child: Icon(
                                Icons.change_history,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Do design.',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                              width: 20,
                              height: 20,
                              child: Icon(Icons.av_timer)),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    backgroundColor: const Color.fromARGB(
                                        255, 238, 175, 175),
                                    shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusDirectional.all(
                                                Radius.circular(2)))),
                                onPressed: () {},
                                label: const Text(
                                  'Work',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(
                                Icons.alarm,
                                color: Colors.white24,
                              ),
                            ),
                            const SizedBox(
                              width: 55,
                              height: 15,
                              child: Text(
                                '2:35 PM',
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(Icons.network_ping),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Text('5'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: 330,
              height: 120,
              child: SingleChildScrollView(
                child: Card(
                  color: Colors.white10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 40,
                            child: Card(
                              shape: RoundedRectangleBorder(),
                              color: Colors.white54,
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: Icon(
                                  Icons.cancel_outlined,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Exercise more',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                              width: 20,
                              height: 20,
                              child: Icon(Icons.av_timer)),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    backgroundColor: const Color.fromARGB(
                                        255, 238, 175, 175),
                                    shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusDirectional.all(
                                                Radius.circular(2)))),
                                onPressed: () {},
                                label: const Text(
                                  'Personal',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(
                                Icons.alarm,
                                color: Colors.white24,
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(Icons.network_ping),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Text('5'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: 330,
              height: 120,
              child: SingleChildScrollView(
                child: Card(
                  color: Colors.white10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 40,
                            child: Card(
                              shape: RoundedRectangleBorder(),
                              color: Colors.white54,
                              child: Icon(
                                Icons.brightness_1_outlined,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Review meet',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                              width: 20,
                              height: 20,
                              child: Icon(Icons.av_timer)),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    backgroundColor: const Color.fromARGB(
                                        255, 238, 175, 175),
                                    shape: const RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusDirectional.all(
                                                Radius.circular(2)))),
                                onPressed: () {},
                                label: const Text(
                                  'Work',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(
                                Icons.alarm,
                                color: Colors.white24,
                              ),
                            ),
                            const SizedBox(
                              width: 55,
                              height: 15,
                              child: Text(
                                '4:00 PM',
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(Icons.network_ping),
                            ),
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: Text('2'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: 330,
              height: 120,
              child: SingleChildScrollView(
                child: Card(
                  color: Colors.white10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0)),
                  child: const Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 40,
                            child: Card(
                              shape: RoundedRectangleBorder(),
                              color: Colors.white54,
                              child: Icon(
                                Icons.check_box_outline_blank,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Edit video',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                              width: 20,
                              height: 20,
                              child: Icon(Icons.av_timer)),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.label_outline_sharp),
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(
                                Icons.alarm,
                                color: Colors.white24,
                              ),
                            ),
                            SizedBox(
                              width: 55,
                              height: 15,
                              child: Text(
                                '2:35 PM',
                              ),
                            ),
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: Icon(Icons.network_ping),
                            ),
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: Text('3'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
