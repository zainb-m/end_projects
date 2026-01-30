import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مسابقة الضغطة الأولى',
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.cyan,
          accentColor: Color(0xFFE1BEE7), // بنفسجي فاتح جداً
          backgroundColor: Color(0xFFFCE4EC), // وردي فاتح جداً
        ),
        fontFamily: null, // تم إزالة fontFamily لتجنب الأخطاء
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/admin': (context) => AdminPage(),
        '/players': (context) => PlayersPage(),
        '/results': (context) => ResultsPage(),
        '/about': (context) => AboutPage(),
      },
    );
  }
}

// قائمة الأسئلة الكاملة (نفسها بدون تغيير)
final List<Map<String, dynamic>> allQuestions = [
  {
    'id': 1,
    'question': 'ما هو نظام التشغيل مفتوح المصدر؟',
    'options': ['Windows', 'Linux', 'macOS', 'Android'],
    'correct': 1,
    'category': 'تقنية معلومات'
  },
  {
    'id': 2,
    'question': 'أي لغة برمجة تستخدم لتطوير تطبيقات Android؟',
    'options': ['Java', 'Python', 'C++', 'Swift'],
    'correct': 0,
    'category': 'برمجة'
  },
  {
    'id': 3,
    'question': 'ما هي لغة ترميز النصوص التشعبية؟',
    'options': ['HTML', 'CSS', 'JavaScript', 'PHP'],
    'correct': 0,
    'category': 'ويب'
  },
  {
    'id': 4,
    'question': 'أي من هذه ليست لغة برمجة؟',
    'options': ['Python', 'HTML', 'Java', 'C++'],
    'correct': 1,
    'category': 'برمجة'
  },
  {
    'id': 5,
    'question': 'ما هو بروتوكول نقل النص التشعبي؟',
    'options': ['HTTPS', 'FTP', 'HTTP', 'SMTP'],
    'correct': 2,
    'category': 'شبكات'
  },
  {
    'id': 6,
    'question': 'أي من هذه قواعد بيانات علائقية؟',
    'options': ['MongoDB', 'MySQL', 'Redis', 'Firebase'],
    'correct': 1,
    'category': 'قواعد بيانات'
  },
  {
    'id': 7,
    'question': 'ما هو الـ IP المعروف باسم localhost؟',
    'options': ['192.168.1.1', '10.0.0.1', '127.0.0.1', '172.16.0.1'],
    'correct': 2,
    'category': 'شبكات'
  },
  {
    'id': 8,
    'question': 'أي من هذه ليس نظام تشغيل للهواتف؟',
    'options': ['iOS', 'Android', 'Windows Phone', 'Linux Desktop'],
    'correct': 3,
    'category': 'أنظمة تشغيل'
  },
  {
    'id': 9,
    'question': 'ما هي لغة CSS تستخدم لـ？',
    'options': ['تصميم الواجهات', 'البرمجة المنطقية', 'قواعد البيانات', 'الذكاء الاصطناعي'],
    'correct': 0,
    'category': 'ويب'
  },
  {
    'id': 10,
    'question': 'أي من هذه ليس لغة برمجة نصية？',
    'options': ['JavaScript', 'Python', 'PHP', 'C#'],
    'correct': 3,
    'category': 'برمجة'
  },
  {
    'id': 11,
    'question': 'ما هو بروتوكول البريد الإلكتروني？',
    'options': ['SMTP', 'HTTP', 'FTP', 'TCP'],
    'correct': 0,
    'category': 'شبكات'
  },
  {
    'id': 12,
    'question': 'أي من هذه هو إطار عمل جافا سكريبت؟',
    'options': ['React', 'Django', 'Laravel', 'Spring'],
    'correct': 0,
    'category': 'ويب'
  },
  {
    'id': 13,
    'question': 'ما هي وحدة المعالجة المركزية؟',
    'options': ['الذاكرة', 'القرص الصلب', 'المعالج', 'كارت الشاشة'],
    'correct': 2,
    'category': 'هاردوير'
  },
  {
    'id': 14,
    'question': 'أي من هذه ليس نوع من الذاكرة？',
    'options': ['RAM', 'ROM', 'CPU', 'Cache'],
    'correct': 2,
    'category': 'هاردوير'
  },
  {
    'id': 15,
    'question': 'ما هو الـ DNS؟',
    'options': ['خادم أسماء النطاقات', 'بروتوكول نقل', 'لغة برمجة', 'نظام تشغيل'],
    'correct': 0,
    'category': 'شبكات'
  },
  {
    'id': 16,
    'question': 'أي من هذه يستخدم للتحكم بالإصدارات？',
    'options': ['Git', 'Docker', 'Kubernetes', 'Jenkins'],
    'correct': 0,
    'category': 'أدوات'
  },
  {
    'id': 17,
    'question': 'ما هو نظام التشغيل من Apple？',
    'options': ['Windows', 'Linux', 'macOS', 'Android'],
    'correct': 2,
    'category': 'أنظمة تشغيل'
  },
  {
    'id': 18,
    'question': 'أي من هذه ليس نوع من قواعد البيانات؟',
    'options': ['علائقية', 'وثائقية', 'بيانية', 'خطية'],
    'correct': 3,
    'category': 'قواعد بيانات'
  },
  {
    'id': 19,
    'question': 'ما هو الـ API؟',
    'options': ['واجهة برمجة التطبيقات', 'لغة برمجة', 'نظام تشغيل', 'خادم ويب'],
    'correct': 0,
    'category': 'برمجة'
  },
  {
    'id': 20,
    'question': 'أي من هذه هو نظام إدارة محتوى？',
    'options': ['WordPress', 'React', 'Angular', 'Node.js'],
    'correct': 0,
    'category': 'ويب'
  },
];

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF8BBD0), // وردي فاتح
              Color(0xFFB3E5FC), // سماوي فاتح
              Color(0xFFF8BBD0), // وردي فاتح (بدلاً من الأخضر الفاتح)
              Color(0xFFE1BEE7), // بنفسجي فاتح
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'مرحباً بك في مسابقة الضغطة الأولى للأفضل',
                style: TextStyle(
                  fontSize: 32,
                  color: Color(0xFF7B1FA2), // بنفسجي فاتح
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  HomeIconButton(
                    icon: Icons.admin_panel_settings,
                    label: 'الإدارة',
                    color: Color(0xFFF48FB1), // وردي فاتح
                    onPressed: () => Navigator.pushNamed(context, '/admin'),
                  ),
                  HomeIconButton(
                    icon: Icons.people,
                    label: 'اللاعبين',
                    color: Color(0xFF80DEEA), // سماوي فاتح
                    onPressed: () => Navigator.pushNamed(context, '/players'),
                  ),
                  HomeIconButton(
                    icon: Icons.leaderboard,
                    label: 'النتائج',
                    color: Color(0xFFF48FB1), // وردي فاتح (بدلاً من الأخضر الفاتح)
                    onPressed: () => Navigator.pushNamed(context, '/results'),
                  ),
                  HomeIconButton(
                    icon: Icons.info,
                    label: 'عن المسابقة',
                    color: Color(0xFFCE93D8), // بنفسجي فاتح
                    onPressed: () => Navigator.pushNamed(context, '/about'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  HomeIconButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: color.withOpacity(0.2),
          child: IconButton(
            icon: Icon(icon, size: 30, color: color),
            onPressed: onPressed,
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class AdminPage extends StatefulWidget {
  @override
  _AdminPageState createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  bool isRoundActive = false;
  bool buttonsEnabled = true;
  int currentQuestionIndex = 0;
  int totalQuestions = allQuestions.length;
  List<bool> playersEnabled = [true, true, true];
  String selectedAnswer = '';

  Future<void> sendBluetoothCommand(String command) async {
    print('📱 إرسال أمر بلوتوث: $command');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('جارٍ إرسال الأمر: $command'),
        duration: Duration(milliseconds: 800),
      ),
    );

    await Future.delayed(Duration(milliseconds: 300));
  }

  Future<void> sendToESP32(String command) async {
    const String esp32IP = '192.168.1.100';

    try {
      final socket = await Socket.connect(esp32IP, 80)
          .timeout(Duration(seconds: 3));

      socket.write('GET /$command HTTP/1.1\r\nHost: $esp32IP\r\n\r\n');
      await socket.flush();
      socket.destroy();
      print('✅ تم الإرسال لـ ESP32: $command');
    } catch (e) {
      print('❌ فشل الإرسال: $e');
    }
  }

  Map<String, dynamic> get currentQuestion {
    if (currentQuestionIndex < allQuestions.length) {
      return allQuestions[currentQuestionIndex];
    }
    return allQuestions[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لوحة تحكم الإدارة'),
        backgroundColor: Color(0xFFFCE4EC), // وردي فاتح جداً (كان فاتح)
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFEF4F8), // وردي فاتح جداً جداً (جديد)
              Color(0xFFFCE4EC), // وردي فاتح جداً جداً (كان فاتح جداً)
              Color(0xFFF8BBD0), // وردي فاتح جداً (كان فاتح)
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFEF4F8).withOpacity(0.9), // وردي فاتح جداً جداً
                        Color(0xFFFCE4EC).withOpacity(0.9), // وردي فاتح جداً جداً
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'حالة الجولة:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                              ),
                            ),
                            Switch(
                              value: isRoundActive,
                              onChanged: (value) {
                                setState(() {
                                  isRoundActive = value;
                                });
                              },
                              activeColor: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                              activeTrackColor: Color(0xFFFCE4EC), // وردي فاتح جداً جداً
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          'السؤال ${currentQuestionIndex + 1} من $totalQuestions',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          currentQuestion['question'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'التصنيف: ${currentQuestion['category']}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _buildControlButton(
                    'بدء الجولة',
                    Icons.play_arrow,
                    Color(0xFFF48FB1), // وردي فاتح (أفتح)
                        () {
                      setState(() => isRoundActive = true);
                      sendBluetoothCommand('start_round');
                    },
                  ),
                  _buildControlButton(
                    'إيقاف الجولة',
                    Icons.stop,
                    Color(0xFFF8BBD0), // وردي فاتح جداً (أفتح)
                        () {
                      setState(() => isRoundActive = false);
                      sendBluetoothCommand('stop_round');
                    },
                  ),
                  _buildControlButton(
                    'إعادة التهيئة',
                    Icons.refresh,
                    Color(0xFFFCE4EC), // وردي فاتح جداً جداً
                        () {
                      setState(() {
                        isRoundActive = false;
                        currentQuestionIndex = 0;
                        playersEnabled = [true, true, true];
                        selectedAnswer = '';
                        buttonsEnabled = true;
                      });
                      sendBluetoothCommand('reset');
                    },
                  ),
                  _buildControlButton(
                    'السؤال التالي',
                    Icons.arrow_forward,
                    Color(0xFFF48FB1), // وردي فاتح (أفتح)
                        () {
                      if (currentQuestionIndex < totalQuestions - 1) {
                        setState(() {
                          currentQuestionIndex++;
                          selectedAnswer = '';
                          buttonsEnabled = true;
                        });
                        sendBluetoothCommand('next_question');

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('تم الانتقال إلى السؤال ${currentQuestionIndex + 1}'),
                            duration: Duration(seconds: 1),
                            backgroundColor: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('هذا آخر سؤال في المسابقة'),
                            duration: Duration(seconds: 1),
                            backgroundColor: Color(0xFFF8BBD0), // وردي فاتح جداً (أفتح)
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),

              SizedBox(height: 20),

              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFEF4F8).withOpacity(0.9), // وردي فاتح جداً جداً
                        Color(0xFFFCE4EC).withOpacity(0.9), // وردي فاتح جداً جداً
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'إدارة اللاعبين',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                          ),
                        ),
                        SizedBox(height: 10),
                        ...List.generate(playersEnabled.length, (index) {
                          return SwitchListTile(
                            title: Text(
                              'اللاعب ${index + 1}',
                              style: TextStyle(
                                color: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                              ),
                            ),
                            value: playersEnabled[index],
                            onChanged: (value) {
                              setState(() => playersEnabled[index] = value);
                              String command = value ? 'enable_player_$index' : 'disable_player_$index';
                              sendBluetoothCommand(command);
                            },
                            activeColor: Color(0xFFF48FB1), // وردي فاتح (أفتح)
                            activeTrackColor: Color(0xFFFCE4EC), // وردي فاتح جداً جداً
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        child: Icon(Icons.home),
        backgroundColor: Color(0xFFFCE4EC), // وردي فاتح جداً جداً
      ),
    );
  }

  Widget _buildControlButton(String text, IconData icon, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(text),
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class PlayersPage extends StatefulWidget {
  @override
  _PlayersPageState createState() => _PlayersPageState();
}

class _PlayersPageState extends State<PlayersPage> {
  int currentQuestionIndex = 0;
  int timeLeft = 20;
  Timer? timer;
  bool buttonsLocked = false;
  String? selectedOption;
  bool showResult = false;
  bool isCorrect = false;
  List<bool> playerLocks = [false, false, false];
  List<int> playerScores = [0, 0, 0];

  Map<String, dynamic> get currentQuestion {
    if (currentQuestionIndex < allQuestions.length) {
      return allQuestions[currentQuestionIndex];
    }
    return allQuestions[0];
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() => timeLeft--);
      } else {
        timer.cancel();
        _timeOut();
      }
    });
  }

  void _timeOut() {
    setState(() {
      buttonsLocked = true;
      showResult = true;
      isCorrect = false;
      for (int i = 0; i < playerLocks.length; i++) {
        playerLocks[i] = true;
      }
    });
  }

  void _selectAnswer(int index, int playerId) {
    if (!buttonsLocked && !playerLocks[playerId]) {
      setState(() {
        selectedOption = currentQuestion['options'][index];
        buttonsLocked = true;
        for (int i = 0; i < playerLocks.length; i++) {
          playerLocks[i] = true;
        }
        playerLocks[playerId] = false;
        showResult = true;
        isCorrect = (index == (currentQuestion['correct'] as int));

        if (isCorrect) {
          playerScores[playerId] += 10;
        }

        timer?.cancel();
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('واجهة اللاعبين - السؤال ${currentQuestionIndex + 1}'),
        backgroundColor: Color(0xFFB3E5FC), // سماوي فاتح جداً
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE0F7FA), // سماوي فاتح جداً جداً
              Color(0xFFB3E5FC), // سماوي فاتح جداً
              Color(0xFF80DEEA), // سماوي فاتح
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              color: Color(0xFFB3E5FC).withOpacity(0.5), // سماوي فاتح جداً
              child: Column(
                children: [
                  Text(
                    'الوقت المتبقي',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF4DD0E1), // سماوي فاتح
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: timeLeft <= 5 ? Color(0xFFF8BBD0) : Color(0xFF80DEEA), // وردي فاتح : سماوي فاتح
                      border: Border.all(
                        color: timeLeft <= 5 ? Color(0xFFF48FB1) : Color(0xFF4DD0E1), // وردي فاتح : سماوي فاتح
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '$timeLeft',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: timeLeft <= 5 ? Color(0xFFF48FB1) : Color(0xFF4DD0E1), // وردي فاتح : سماوي فاتح
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFE0F7FA).withOpacity(0.9), // سماوي فاتح جداً جداً
                              Color(0xFFB3E5FC).withOpacity(0.9), // سماوي فاتح جداً
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Text(
                                'السؤال ${currentQuestionIndex + 1}:',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4DD0E1), // سماوي فاتح
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                currentQuestion['question'],
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4DD0E1), // سماوي فاتح
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 10),
                              Text(
                                'التصنيف: ${currentQuestion['category']}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF4DD0E1), // سماوي فاتح
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 2.0,
                      ),
                      itemCount: currentQuestion['options'].length,
                      itemBuilder: (context, index) {
                        bool isSelected = selectedOption == currentQuestion['options'][index];
                        return ElevatedButton(
                          onPressed: () => _selectAnswer(index, 0),
                          child: Text(
                            '${String.fromCharCode(65 + index)}) ${currentQuestion['options'][index]}',
                            style: TextStyle(fontSize: 18),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSelected
                                ? (isCorrect ? Color(0xFF81C784) : Color(0xFFF8BBD0)) // أخضر فاتح : وردي فاتح
                                : Color(0xFF80DEEA), // سماوي فاتح
                            foregroundColor: isSelected ? Colors.white : Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color: isSelected
                                    ? (isCorrect ? Color(0xFF4CAF50) : Color(0xFFF48FB1)) // أخضر فاتح : وردي فاتح
                                    : Color(0xFF4DD0E1), // سماوي فاتح
                                width: 2,
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20),

                    if (showResult)
                      Card(
                        color: isCorrect ? Color(0xFFE8F5E9) : Color(0xFFFCE4EC), // أخضر فاتح جداً : وردي فاتح جداً
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Column(
                            children: [
                              Icon(
                                isCorrect ? Icons.check_circle : Icons.cancel,
                                color: isCorrect ? Color(0xFF4CAF50) : Color(0xFFF48FB1), // أخضر فاتح : وردي فاتح
                                size: 50,
                              ),
                              SizedBox(height: 10),
                              Text(
                                isCorrect ? 'إجابة صحيحة!' : 'إجابة خاطئة',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: isCorrect ? Color(0xFF4CAF50) : Color(0xFFF48FB1), // أخضر فاتح : وردي فاتح
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                isCorrect
                                    ? '+10 نقاط'
                                    : 'لم تحصل على نقاط',
                                style: TextStyle(fontSize: 18),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'الإجابة الصحيحة: ${String.fromCharCode(65 + (currentQuestion['correct'] as int))}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4CAF50), // أخضر فاتح
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    SizedBox(height: 20),

                    Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFE0F7FA).withOpacity(0.9), // سماوي فاتح جداً جداً
                              Color(0xFFB3E5FC).withOpacity(0.9), // سماوي فاتح جداً
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'حالة اللاعبين',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4DD0E1), // سماوي فاتح
                                ),
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: List.generate(3, (index) {
                                  return Chip(
                                    label: Text(
                                      'لاعب ${index + 1}: ${playerScores[index]} نقطة',
                                      style: TextStyle(
                                        color: Color(0xFF4DD0E1), // سماوي فاتح
                                      ),
                                    ),
                                    backgroundColor: playerLocks[index]
                                        ? Color(0xFFE0E0E0) // رمادي فاتح
                                        : Color(0xFF80DEEA), // سماوي فاتح
                                    avatar: playerLocks[index]
                                        ? Icon(Icons.lock, size: 16, color: Color(0xFF4DD0E1))
                                        : Icon(Icons.lock_open, size: 16, color: Color(0xFF4DD0E1)),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              if (currentQuestionIndex < allQuestions.length - 1) {
                setState(() {
                  currentQuestionIndex++;
                  timeLeft = 20;
                  selectedOption = null;
                  buttonsLocked = false;
                  showResult = false;
                  for (int i = 0; i < playerLocks.length; i++) {
                    playerLocks[i] = false;
                  }
                });
                _startTimer();
              }
            },
            child: Icon(Icons.arrow_forward),
            backgroundColor: Color(0xFF80DEEA), // سماوي فاتح
            heroTag: 'next',
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () => Navigator.pop(context),
            child: Icon(Icons.home),
            backgroundColor: Color(0xFF80DEEA), // سماوي فاتح
            heroTag: 'home',
          ),
        ],
      ),
    );
  }
}

class ResultsPage extends StatefulWidget {
  @override
  _ResultsPageState createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  List<Map<String, dynamic>> results = [
    {'name': 'لاعب 1', 'score': 85},
    {'name': 'لاعب 2', 'score': 92},
    {'name': 'لاعب 3', 'score': 78},
  ];

  @override
  Widget build(BuildContext context) {
    results.sort((a, b) => b['score'].compareTo(a['score']));

    return Scaffold(
      appBar: AppBar(
        title: Text('نتائج المسابقة'),
        backgroundColor: Color(0xFF90EE90), // أخضر فاتح (كان أصفر فاتح)
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF0FFF0), // أخضر فاتح جداً جداً
              Color(0xFFE0F2E0), // أخضر فاتح جداً
              Color(0xFF90EE90), // أخضر فاتح
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF90EE90), // أخضر فاتح
                    Color(0xFF80E080), // أخضر فاتح أفتح
                  ],
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.emoji_events,
                    size: 60,
                    color: Color(0xFF70D070), // أخضر فاتح
                  ),
                  SizedBox(height: 10),
                  Text(
                    'الفائز الأول',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF60C060), // أخضر فاتح
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '${results[0]['name']}',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF60C060), // أخضر فاتح
                    ),
                  ),
                  Text(
                    '${results[0]['score']} نقطة',
                    style: TextStyle(
                      fontSize: 22,
                      color: Color(0xFF60C060), // أخضر فاتح
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(20),
                itemCount: results.length,
                itemBuilder: (context, index) {
                  var result = results[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xFFE0F2E0).withOpacity(0.9), // أخضر فاتح جداً
                            Color(0xFF90EE90).withOpacity(0.9), // أخضر فاتح
                          ],
                        ),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _getRankColor(index),
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          result['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xFF60C060), // أخضر فاتح
                          ),
                        ),
                        trailing: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF90EE90), // أخضر فاتح
                                Color(0xFF80E080), // أخضر فاتح أفتح
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${result['score']} نقطة',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE0F2E0).withOpacity(0.9), // أخضر فاتح جداً
                    Color(0xFF90EE90).withOpacity(0.9), // أخضر فاتح
                  ],
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        'أعلى درجة',
                        style: TextStyle(color: Color(0xFF60C060)), // أخضر فاتح
                      ),
                      Text(
                        '${results[0]['score']}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF60C060), // أخضر فاتح
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'متوسط الدرجات',
                        style: TextStyle(color: Color(0xFF60C060)), // أخضر فاتح
                      ),
                      Text(
                        '${_calculateAverage()}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF60C060), // أخضر فاتح
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        'عدد اللاعبين',
                        style: TextStyle(color: Color(0xFF60C060)), // أخضر فاتح
                      ),
                      Text(
                        '${results.length}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF60C060), // أخضر فاتح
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        child: Icon(Icons.home),
        backgroundColor: Color(0xFF90EE90), // أخضر فاتح
      ),
    );
  }

  Color _getRankColor(int index) {
    if (index == 0) return Color(0xFF70D070); // أخضر فاتح
    if (index == 1) return Color(0xFFE0E0E0); // رمادي فاتح
    if (index == 2) return Color(0xFFBCAAA4); // بني فاتح
    return Color(0xFF90EE90); // أخضر فاتح
  }

  Color _getScoreColor(int score) {
    if (score >= 90) return Color(0xFF70D070); // أخضر فاتح
    if (score >= 80) return Color(0xFF80E080); // أخضر فاتح جداً
    if (score >= 70) return Color(0xFFA0F0A0); // أخضر فاتح جداً جداً
    return Color(0xFFF8BBD0); // وردي فاتح
  }

  String _calculateAverage() {
    double sum = results.fold(0, (total, current) => total + current['score']);
    double average = sum / results.length;
    return average.toStringAsFixed(1);
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('عن المسابقة'),
        backgroundColor: Color(0xFFE1BEE7), // بنفسجي فاتح جداً
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF3E5F5), // بنفسجي فاتح جداً جداً
              Color(0xFFE1BEE7), // بنفسجي فاتح جداً
              Color(0xFFCE93D8), // بنفسجي فاتح
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.info,
                  size: 80,
                  color: Color(0xFFBA68C8), // بنفسجي فاتح
                ),
                SizedBox(height: 20),
                Text(
                  'عن مسابقة الضغطة الأولى',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFBA68C8), // بنفسجي فاتح
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFF3E5F5).withOpacity(0.9), // بنفسجي فاتح جداً جداً
                          Color(0xFFE1BEE7).withOpacity(0.9), // بنفسجي فاتح جداً
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'لعبة مسابقة سريعة بين 3 لاعبين\n\n'
                            'يظهر سؤال لكل الجولة ويمتلك كل لاعب زر للإجابة\n\n'
                            'أول لاعب يضغط على زر الإجابة يحق له الإجابة\n\n'
                            'إذا أجاب بشكل صحيح يحصل على نقاط\n\n'
                            'إذا انتهى الوقت دون إجابة، تعتبر الإجابة خاطئة\n\n'
                            'الفائز هو من يحصل على أعلى النقاط في نهاية المسابقة',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFBA68C8), // بنفسجي فاتح
                          height: 1.5,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'مميزات اللعبة:',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFBA68C8), // بنفسجي فاتح
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFF3E5F5).withOpacity(0.9), // بنفسجي فاتح جداً جداً
                          Color(0xFFE1BEE7).withOpacity(0.9), // بنفسجي فاتح جداً
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.group, color: Color(0xFFBA68C8)),
                            title: Text('3 لاعبين فقط', style: TextStyle(color: Color(0xFFBA68C8))),
                          ),
                          ListTile(
                            leading: Icon(Icons.timer, color: Color(0xFFBA68C8)),
                            title: Text('20 ثانية لكل سؤال', style: TextStyle(color: Color(0xFFBA68C8))),
                          ),
                          ListTile(
                            leading: Icon(Icons.question_answer, color: Color(0xFFBA68C8)),
                            title: Text('20 سؤال متنوع', style: TextStyle(color: Color(0xFFBA68C8))),
                          ),
                          ListTile(
                            leading: Icon(Icons.emoji_events, color: Color(0xFFBA68C8)),
                            title: Text('نظام نقاط واضح', style: TextStyle(color: Color(0xFFBA68C8))),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
        child: Icon(Icons.home),
        backgroundColor: Color(0xFFE1BEE7), // بنفسجي فاتح جداً
      ),
    );
  }
}