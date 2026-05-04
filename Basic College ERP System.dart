import 'package:flutter/material.dart';

void main() {
  runApp(const CollegeERPApp());
}

class CollegeERPApp extends StatelessWidget {
  const CollegeERPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'College ERP System',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: const SplashScreen(),
    );
  }
}

// ================= SPLASH SCREEN =================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF2563EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.school, size: 55, color: Color(0xFF1E3A8A)),
            ),
            SizedBox(height: 20),
            Text(
              "College ERP System",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Smart Student Management App",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= LOGIN PAGE =================
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController(text: "student@erp.com");
    final passwordController = TextEditingController(text: "123456");

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF1E3A8A),
                  Color(0xFF3B82F6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.all(22),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 38,
                      backgroundColor: Color(0xFFE0ECFF),
                      child: Icon(
                        Icons.person,
                        size: 42,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Student Login",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Welcome back to your ERP portal",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined),
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: const Icon(Icons.lock_outline),
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E3A8A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const HomePage()),
                          );
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= HOME PAGE =================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    StudentInfoPage(),
    TimetablePage(),
    AttendancePage(),
    QuizPage(),
    NoticesPage(),
    FeesPage(),
    ReceiptPage(),
  ];

  final List<String> titles = [
    "Dashboard",
    "Student Information",
    "Time Table",
    "Attendance",
    "Quiz",
    "Notices",
    "Fees",
    "Fee Receipt",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 55, bottom: 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF1E3A8A)],
                ),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 45,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Parth Prajapati",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Enrollment: 2401442047",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            drawerItem(Icons.dashboard, "Dashboard", 0),
            drawerItem(Icons.person, "Student Information", 1),
            drawerItem(Icons.calendar_month, "Time Table", 2),
            drawerItem(Icons.check_circle, "Attendance", 3),
            drawerItem(Icons.quiz, "Quiz", 4),
            drawerItem(Icons.notifications, "Notices", 5),
            drawerItem(Icons.currency_rupee, "Fees", 6),
            drawerItem(Icons.receipt_long, "Fee Receipt", 7),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        title: Text(titles[selectedIndex]),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex > 3 ? 0 : selectedIndex,
        selectedItemColor: const Color(0xFF1E3A8A),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            if (index == 0) {
              selectedIndex = 0;
            } else if (index == 1) {
              selectedIndex = 1;
            } else if (index == 2) {
              selectedIndex = 3;
            } else if (index == 3) {
              selectedIndex = 6;
            }
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: "Attend",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_rupee),
            label: "Fees",
          ),
        ],
      ),
    );
  }

  Widget drawerItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1E3A8A)),
      title: Text(title),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
        Navigator.pop(context);
      },
    );
  }
}

// ================= DASHBOARD =================
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      {"title": "Attendance", "value": "85%", "icon": Icons.check_circle},
      {"title": "Pending Quiz", "value": "4", "icon": Icons.quiz},
      {"title": "Fees Due", "value": "₹15,000", "icon": Icons.currency_rupee},
      {"title": "Notices", "value": "4", "icon": Icons.notifications},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF1E3A8A),
                  Color(0xFF2563EB),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome Back 👋",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  "Parth Prajapati",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "B.Tech | Roll No: 1051",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              return dashboardCard(
                stats[index]["title"] as String,
                stats[index]["value"] as String,
                stats[index]["icon"] as IconData,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget dashboardCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 42, color: const Color(0xFF1E3A8A)),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

// ================= STUDENT INFO =================
class StudentInfoPage extends StatelessWidget {
  const StudentInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: const [
              CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFE0ECFF),
                child: Icon(Icons.person, size: 55, color: Color(0xFF1E3A8A)),
              ),
              SizedBox(height: 16),
              InfoTile("Name", "Parth Prajapati"),
              InfoTile("Roll Number", "1051"),
              InfoTile("Branch", "B.Tech"),
              InfoTile("Enrollment", "2401442047"),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String title, value;
  const InfoTile(this.title, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.arrow_right, color: Color(0xFF1E3A8A)),
      title: Text(title),
      subtitle: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ================= TIMETABLE =================
class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    final timetable = [
      {"subject": "C++", "time": "10:00 AM - 11:00 AM"},
      {"subject": "Python", "time": "11:15 AM - 12:15 PM"},
      {"subject": "UI / UX", "time": "1:00 PM - 2:00 PM"},
      {"subject": "TOC", "time": "2:15 PM - 3:15 PM"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: timetable.length,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFE0ECFF),
              child: Icon(Icons.book, color: Color(0xFF1E3A8A)),
            ),
            title: Text(timetable[index]["subject"]!),
            subtitle: Text(timetable[index]["time"]!),
          ),
        );
      },
    );
  }
}

// ================= ATTENDANCE =================
class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    final attendance = [
      {"subject": "C++", "percent": 0.88},
      {"subject": "Python", "percent": 0.92},
      {"subject": "UI / UX", "percent": 0.81},
      {"subject": "TOC", "percent": 0.84},
      {"subject": "DBMS", "percent": 0.79},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: attendance.length,
      itemBuilder: (context, index) {
        final item = attendance[index];
        final percent = ((item["percent"] as double) * 100).toInt();

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item["subject"].toString(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("$percent%"),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: item["percent"] as double,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(12),
                  backgroundColor: Colors.grey.shade300,
                  color: const Color(0xFF1E3A8A),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ================= QUIZ =================
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  String? selectedSubject;
  int currentQuestion = 0;
  int score = 0;
  bool quizFinished = false;

  final Map<String, List<Map<String, dynamic>>> quizData = {
    "C++": [
      {
        "question": "Who developed C++?",
        "options": [
          "Dennis Ritchie",
          "Bjarne Stroustrup",
          "James Gosling",
          "Guido van Rossum",
        ],
        "answer": "Bjarne Stroustrup",
      },
      {
        "question": "C++ is which type of language?",
        "options": ["Procedural only", "Object-Oriented", "Markup", "Assembly"],
        "answer": "Object-Oriented",
      },
      {
        "question": "Which symbol is used for scope resolution in C++?",
        "options": [".", "->", "::", ":"],
        "answer": "::",
      },
      {
        "question": "Which of these is a loop in C++?",
        "options": ["for", "repeat", "iterate", "next"],
        "answer": "for",
      },
      {
        "question": "Which keyword is used to inherit a class?",
        "options": ["extends", "inherits", ":", "public"],
        "answer": ":",
      },
      {
        "question": "Which function is entry point of C++ program?",
        "options": ["start()", "run()", "main()", "init()"],
        "answer": "main()",
      },
      {
        "question": "Which operator is used for dynamic memory allocation?",
        "options": ["malloc", "new", "create", "alloc"],
        "answer": "new",
      },
      {
        "question": "Which header is used for input/output?",
        "options": ["stdio.h", "iostream", "math.h", "string"],
        "answer": "iostream",
      },
      {
        "question":
            "Which concept allows same function name with different parameters?",
        "options": [
          "Inheritance",
          "Polymorphism",
          "Overloading",
          "Encapsulation",
        ],
        "answer": "Overloading",
      },
      {
        "question": "Which data type stores decimal values?",
        "options": ["int", "char", "float", "bool"],
        "answer": "float",
      },
    ],
    "Python": [
      {
        "question": "Python is a _____ language.",
        "options": ["Compiled", "Interpreted", "Assembly", "Machine"],
        "answer": "Interpreted",
      },
      {
        "question": "Who developed Python?",
        "options": [
          "Guido van Rossum",
          "Dennis Ritchie",
          "James Gosling",
          "Bjarne Stroustrup",
        ],
        "answer": "Guido van Rossum",
      },
      {
        "question": "Which symbol is used for comments in Python?",
        "options": ["//", "#", "/*", "--"],
        "answer": "#",
      },
      {
        "question": "Which data type is mutable?",
        "options": ["tuple", "string", "list", "int"],
        "answer": "list",
      },
      {
        "question": "Which function is used to display output?",
        "options": ["echo()", "display()", "print()", "show()"],
        "answer": "print()",
      },
      {
        "question": "Which keyword is used to define a function?",
        "options": ["func", "define", "def", "function"],
        "answer": "def",
      },
      {
        "question": "Which collection stores key-value pairs?",
        "options": ["list", "tuple", "set", "dictionary"],
        "answer": "dictionary",
      },
      {
        "question": "Which loop is used in Python?",
        "options": ["for", "repeat", "do while", "foreach only"],
        "answer": "for",
      },
      {
        "question": "Which operator is used for exponent?",
        "options": ["^", "**", "%", "//"],
        "answer": "**",
      },
      {
        "question": "Which keyword is used for conditional checking?",
        "options": ["if", "check", "when", "case"],
        "answer": "if",
      },
    ],
    "UI / UX": [
      {
        "question": "UI stands for?",
        "options": [
          "User Input",
          "User Interface",
          "Universal Interface",
          "User Integration",
        ],
        "answer": "User Interface",
      },
      {
        "question": "UX stands for?",
        "options": [
          "User Xperience",
          "User Experience",
          "User Execute",
          "User Example",
        ],
        "answer": "User Experience",
      },
      {
        "question": "Which is related to look and feel?",
        "options": ["UI", "UX", "Backend", "Database"],
        "answer": "UI",
      },
      {
        "question": "Which is related to user journey?",
        "options": ["UI", "UX", "Coding", "Testing"],
        "answer": "UX",
      },
      {
        "question": "Which tool is used for UI/UX design?",
        "options": ["Figma", "VS Code", "MySQL", "Python"],
        "answer": "Figma",
      },
      {
        "question": "Wireframe is used for?",
        "options": ["Coding", "Basic layout", "Testing", "Deployment"],
        "answer": "Basic layout",
      },
      {
        "question": "Prototype is used for?",
        "options": ["Database", "Interaction preview", "Hosting", "Debugging"],
        "answer": "Interaction preview",
      },
      {
        "question": "Good UX mainly improves?",
        "options": ["Confusion", "User satisfaction", "Errors", "Code size"],
        "answer": "User satisfaction",
      },
      {
        "question": "Which is important in UI design?",
        "options": ["Consistency", "Random colors", "No spacing", "Complexity"],
        "answer": "Consistency",
      },
      {
        "question": "Color contrast helps in?",
        "options": ["Accessibility", "Confusion", "Debugging", "Storage"],
        "answer": "Accessibility",
      },
    ],
    "TOC": [
      {
        "question": "TOC stands for?",
        "options": [
          "Theory of Coding",
          "Theory of Computation",
          "Table of Contents",
          "Type of Compiler",
        ],
        "answer": "Theory of Computation",
      },
      {
        "question": "Which machine recognizes regular languages?",
        "options": [
          "Turing Machine",
          "Finite Automata",
          "Compiler",
          "Assembler",
        ],
        "answer": "Finite Automata",
      },
      {
        "question": "Which grammar generates regular language?",
        "options": ["Type 0", "Type 1", "Type 2", "Type 3"],
        "answer": "Type 3",
      },
      {
        "question": "DFA stands for?",
        "options": [
          "Deterministic Finite Automata",
          "Dynamic Finite Algorithm",
          "Data Flow Automata",
          "Defined Function Automata",
        ],
        "answer": "Deterministic Finite Automata",
      },
      {
        "question": "NFA stands for?",
        "options": [
          "Non-deterministic Finite Automata",
          "New Finite Automata",
          "Normal Form Algorithm",
          "Node Finite Automata",
        ],
        "answer": "Non-deterministic Finite Automata",
      },
      {
        "question": "Which machine is most powerful?",
        "options": ["DFA", "NFA", "Pushdown Automata", "Turing Machine"],
        "answer": "Turing Machine",
      },
      {
        "question": "CFG stands for?",
        "options": [
          "Context Free Grammar",
          "Code Flow Graph",
          "Control Form Grammar",
          "Context Formal Graph",
        ],
        "answer": "Context Free Grammar",
      },
      {
        "question": "Pushdown Automata is used for?",
        "options": [
          "Regular Language",
          "Context Free Language",
          "Assembly",
          "Machine Code",
        ],
        "answer": "Context Free Language",
      },
      {
        "question": "Which language is accepted by PDA?",
        "options": ["Regular", "Context Free", "Recursive only", "Binary only"],
        "answer": "Context Free",
      },
      {
        "question": "Which is not part of TOC?",
        "options": [
          "Automata",
          "Compiler basics",
          "Database indexing",
          "Turing Machine",
        ],
        "answer": "Database indexing",
      },
    ],
  };

  void selectSubject(String subject) {
    setState(() {
      selectedSubject = subject;
      currentQuestion = 0;
      score = 0;
      quizFinished = false;
    });
  }

  void checkAnswer(String selected) {
    if (selected == quizData[selectedSubject]![currentQuestion]["answer"]) {
      score++;
    }

    if (currentQuestion < quizData[selectedSubject]!.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      setState(() {
        quizFinished = true;
      });
    }
  }

  void resetQuiz() {
    setState(() {
      selectedSubject = null;
      currentQuestion = 0;
      score = 0;
      quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (selectedSubject == null) {
      return Padding(
        padding: const EdgeInsets.all(18),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          children: quizData.keys.map((subject) {
            return GestureDetector(
              onTap: () => selectSubject(subject),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF0F172A),
                      Color(0xFF1E3A8A),
                      Color(0xFF2563EB),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    subject,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );
    }

    if (quizFinished) {
      return Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.emoji_events, size: 70, color: Colors.amber),
                const SizedBox(height: 16),
                Text(
                  "$selectedSubject Quiz Completed!",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "Your Score: $score / ${quizData[selectedSubject]!.length}",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: resetQuiz,
                  child: const Text("Back to Subjects"),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = quizData[selectedSubject]![currentQuestion];

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$selectedSubject Quiz",
                  style: const TextStyle(
                    color: Color(0xFF1E3A8A),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Question ${currentQuestion + 1}/${quizData[selectedSubject]!.length}",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 14),
                Text(
                  q["question"],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ...(q["options"] as List<String>).map((option) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () => checkAnswer(option),
                      child: Text(
                        option,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= NOTICES =================
class NoticesPage extends StatelessWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notices = [
      "Fees Pending: ₹15,000",
      "Python Quiz Pending",
      "Internal Exam starts from 15th March",
      "Submit UI/UX assignment before Friday",
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: notices.length,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: ListTile(
            leading: const Icon(Icons.notifications, color: Colors.redAccent),
            title: Text(notices[index]),
          ),
        );
      },
    );
  }
}

// ================= FEES =================
class FeesPage extends StatelessWidget {
  const FeesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fees = [
      {"title": "Tuition Fees", "amount": "₹45,000"},
      {"title": "Exam Fees", "amount": "₹5,000"},
      {"title": "Library Fees", "amount": "₹2,000"},
      {"title": "Total Paid", "amount": "₹37,000"},
      {"title": "Pending Amount", "amount": "₹15,000"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: fees.length,
      itemBuilder: (context, index) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: ListTile(
            leading: const Icon(Icons.currency_rupee, color: Color(0xFF1E3A8A)),
            title: Text(fees[index]["title"]!),
            trailing: Text(
              fees[index]["amount"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}

// ================= RECEIPT =================
class ReceiptPage extends StatelessWidget {
  const ReceiptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "FEE RECEIPT",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text("Student Name: Parth Prajapati"),
                Text("Enrollment No: 2401442047"),
                Text("Roll Number: 1051"),
                Divider(height: 30),
                Text("Tuition Fees Paid: ₹30,000"),
                Text("Exam Fees Paid: ₹5,000"),
                Text("Library Fees Paid: ₹2,000"),
                Divider(height: 30),
                Text(
                  "Total Paid: ₹37,000",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text("Status: Paid"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.download),
              label: const Text("Download Receipt"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E3A8A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Receipt Downloaded Successfully!"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
