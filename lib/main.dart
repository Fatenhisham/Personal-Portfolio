// import 'package:flutter/material.dart';

// void main() {
//   runApp(Card_app());
// }

// class Card_app extends StatelessWidget {
//   Card_app();

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//        debugShowCheckedModeBanner: false ,
//       home: Scaffold(
//         backgroundColor: Color(0xff9A392C),
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             //Image(image: AssetImage('images/me.jpeg'),width: 200,) ,
//             CircleAvatar(
//               radius: 122,
//               backgroundColor: Colors.white,
//               child: CircleAvatar(
//                 radius: 120,
//                 backgroundImage: AssetImage('images/me.jpeg'),
//               ),
//             ),
//             Text(
//               "Faten Hesham",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 32,
//                 fontFamily: 'Pacifico',
//               ),
//             ),
//             Text(
//               "FLUTTER DEVELOPER",
//               style: TextStyle(
//                 color: Color.fromARGB(255, 234, 125, 111),
//                 fontSize: 15,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Divider(
//               color: Color.fromARGB(255, 234, 125, 111),
//               thickness: 1,
//               indent: 60,
//               endIndent: 60,
//               height: 10,
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: Container(
//                 height: 65,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   color: Colors.white,
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 16),
//                       child: Icon(
//                         Icons.phone,
//                         size: 35,
//                         color: Color(0xff9A392C),
//                       ),
//                     ),

//                     Padding(
//                       padding: const EdgeInsets.only(left: 25),
//                       child: Text(
//                         "(+20) 1094100419",
//                         style: TextStyle(fontSize: 22),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: Container(
//                 height: 65,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   color: Colors.white,
//                 ),
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 16),
//                       child: Icon(
//                         Icons.mail,
//                         size: 35,
//                         color: Color(0xff9A392C),
//                       ),
//                     ),

//                     Padding(
//                       padding: const EdgeInsets.only(left: 25),
//                       child: Text(
//                         "fh1316@fayoum.edu.eg",
//                         style: TextStyle(fontSize: 22),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Portfolio",
      theme: ThemeData(
        primaryColor: const Color(0xff9A392C),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    FadeInPage(child: HomePage()),
    FadeInPage(child: AboutMePage()),
    FadeInPage(child: ProjectsPage()),
    FadeInPage(child: SkillsPage()),
    FadeInPage(child: ContactPage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.white,
        backgroundColor: const Color(0xff9A392C),
        unselectedItemColor: Colors.grey[300],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 28),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 28),
            label: "About Me",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work, size: 28),
            label: "Projects",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star, size: 28),
            label: "Skills",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail, size: 28),
            label: "Contact",
          ),
        ],
      ),
    );
  }
}

// ===== Fade In Animation Wrapper =====
class FadeInPage extends StatefulWidget {
  final Widget child;
  const FadeInPage({super.key, required this.child});

  @override
  State<FadeInPage> createState() => _FadeInPageState();
}

class _FadeInPageState extends State<FadeInPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// ================= Helper Function =================
Widget _buildPage({required String title, required List<Widget> children}) {
  return Scaffold(
    backgroundColor: const Color(0xff9A392C),
    appBar: AppBar(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      backgroundColor: const Color(0xff9A392C),
      elevation: 0,
    ),
    body: ListView(padding: const EdgeInsets.all(16), children: children),
  );
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 5),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

class SectionText extends StatelessWidget {
  final String text;
  const SectionText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, height: 1.4, color: Colors.white),
    );
  }
}

// ===== Project Card =====
class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final String imagePath2;
  final String imagePath3;
  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    this.imagePath2 = '',
    this.imagePath3 = '',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white10,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 5),
            Text(description, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            Image.asset(imagePath, height: 300, fit: BoxFit.cover),
            // Conditionally display the second image if provided
            if (imagePath2.isNotEmpty) ...[
              const SizedBox(height: 10),
              Image.asset(imagePath2, height: 300, fit: BoxFit.cover),
            ],
            // Conditionally display the third image if provided
            if (imagePath3.isNotEmpty) ...[
              const SizedBox(height: 10),
              Image.asset(imagePath3, height: 300, fit: BoxFit.cover),
            ],
          ],
        ),
      ),
    );
  }
}

class ContactTile extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContactTile({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}

// ================= Pages =================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff9A392C),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 122,
              backgroundColor: Colors.white,
              child: const CircleAvatar(
                radius: 120,
                backgroundImage: AssetImage('images/me.jpeg'),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Faten Hesham",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontFamily: 'Pacifico',
              ),
            ),
            const Text(
              "FLUTTER DEVELOPER",
              style: TextStyle(
                color: Color.fromARGB(255, 234, 125, 111),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AboutMePage extends StatelessWidget {
  const AboutMePage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildPage(
      title: "About Me",
      children: const [
        SectionTitle("Career Objective"),
        SectionText(
          "Passionate and motivated Computer Science student entering her final year at the Faculty of Computers and Artificial Intelligence. Looking for opportunities as a Flutter Developer, where I can apply my frontend and mobile development skills, expand my experience, and contribute to impactful projects.",
        ),
        SectionTitle("Education"),
        SectionText(
          "Bachelor's Degree in Computer Science\nFaculty of Computers and Artificial Intelligence, Fayoum University.\nYears: 2021 – Present (Entering 4th year)\nGPA: Very Good (High)",
        ),
        SectionTitle("Experience & Activities"),
        SectionText(
          "• Flutter Developer – Rowad Masr (2025 – Present)\n• Flutter Track Trainee – ITI (2025 – Present)\n• Frontend Developer – Enactus Team (2023 – 2024)\n• Problem Solving Trainee – ICPC Student Club (2022 – 2023)",
        ),
      ],
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildPage(
      title: "Projects",
      children: const [
        ProjectCard(
          title: "Counter App",
          description:
              "A counter app for two teams that increases and decreases points.",
          imagePath: "images/counter.png",
        ),
        ProjectCard(
          title: "Auth App",
          description: "Login, Sign Up, and OTP verification screens.",
          imagePath: "images/login_auth.png",
          imagePath2: 'images/sign_up.png',
          imagePath3: 'images/otp.png',
        ),
        ProjectCard(
          title: "Simple UI Design",
          description: "A simple but visually appealing UI layout.",
          imagePath: "images/semple.png",
        ),
      ],
    );
  }
}

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildPage(
      title: "Skills",
      children: const [
        SectionTitle("Technical Skills"),
        SectionText(
          "• Mobile Development: Flutter, Dart\n• Frontend: HTML, CSS\n• Version Control: Git, GitHub\n• Tools: VS Code, Android Studio",
        ),
        SectionTitle("Soft Skills"),
        SectionText(
          "• Teamwork & Collaboration\n• Problem Solving\n• Self-learning\n• Time Management",
        ),
      ],
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildPage(
      title: "Contact",
      children: const [
        ContactTile(icon: Icons.email, text: "fh1316@fayoum.edu.eg"),
        ContactTile(icon: Icons.phone, text: "01094100419"),
        ContactTile(icon: Icons.code, text: "GitHub: Fatenhisham"),
        ContactTile(icon: Icons.business, text: "LinkedIn: Faten Hesham"),
      ],
    );
  }
}
