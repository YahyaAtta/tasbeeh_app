import 'package:flutter/material.dart';
import 'package:tasbeeh_app/controller/app_logic.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "تطبيق التسبيح",
          style:
              TextStyle(letterSpacing: 1.6, fontFamily: 'ExpoArabic-SemiBold'),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        titleTextStyle: const TextStyle(fontSize: 26),
      ),
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue.shade900,
                Colors.black,
              ]),
        ),
        child: ListView(
          children: [
            Column(
              children: [
                Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.blue,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.blue.shade900,
                        Colors.blue,
                      ],
                    ),
                  ),
                  height: 313,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Tasbeeh.gettextButton == "إعادة"
                            ? null
                            : const Text('عدد التسبيحات',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5)),
                      ),
                      Center(
                        child: Tasbeeh.gettextButton == "إعادة"
                            ? null
                            : Container(
                                margin: const EdgeInsets.all(12),
                                alignment: Alignment.center,
                                height: 60,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.shade500,
                                      offset: const Offset(1, 1),
                                      blurRadius: 4,
                                    ),
                                  ],
                                  color: Colors.black45,
                                  shape: BoxShape.circle,
                                ),
                                width: 60,
                                child: Text("${Tasbeeh.getCount}",
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)),
                              ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          Tasbeeh.getText,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              alignment: Alignment.center,
                              margin: const EdgeInsets.all(20),
                              child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    alignment: Alignment.center,
                                    backgroundColor: Colors.blue.shade900,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.all(30),
                                    shape: const CircleBorder(),
                                  ),
                                  onPressed: Tasbeeh.gettextButton == "إعادة"
                                      ? () {
                                          setState(() {
                                            Tasbeeh.reset();
                                          });
                                        }
                                      : () {
                                          setState(() {
                                            Tasbeeh.init();
                                            Tasbeeh.incrementValue();
                                          });
                                        },
                                  child: Text(Tasbeeh.gettextButton)),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.blue,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.blue.shade900,
                        Colors.blue,
                      ],
                    ),
                  ),
                  height: 200,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: Text('الإحصائيات',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.6)),
                      ),
                      customText(label: "سبحان الله", value: Tasbeeh.get1),
                      customText(label: "الحمد لله", value: Tasbeeh.get2),
                      customText(label: "الله أكبر", value: Tasbeeh.get3),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget customText({required String label, required int value}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text("$value", style: const TextStyle(fontSize: 20)),
        const SizedBox(
          width: 10,
        ),
        Text(label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )),
      ],
    ),
  );
}
