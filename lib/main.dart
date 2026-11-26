import 'package:flutter/material.dart';

void main() {
  runApp(const LibyaSnap());
}

const Color purple = Color(0xFF8B3DFF);
const Color darkPurple = Color(0xFF5420A8);

class LibyaSnap extends StatelessWidget {
  const LibyaSnap({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LIBYA SNAP',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          primary: purple,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 2;

  final List<String> names = [
    'قصتي',
    'أحمد',
    'محمد',
    'سارة',
    'ليلى',
    'علي',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F7FC),

        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Row(
            children: [
              Icon(Icons.camera_alt, color: purple, size: 28),
              SizedBox(width: 9),
              Text(
                'LIBYA SNAP',
                style: TextStyle(
                  color: purple,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.search,
                color: Colors.black87,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.person_add_alt_1,
                color: purple,
              ),
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'أهلاً بك في ليبيا سناب 💜',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  'شارك لحظاتك مع أصدقائك',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  'القصص',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 112,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: names.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 67,
                            height: 67,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: purple,
                                width: 3,
                              ),
                            ),
                            child: CircleAvatar(
                              backgroundColor:
                                  purple.withOpacity(0.12),
                              child: Icon(
                                index == 0
                                    ? Icons.add
                                    : Icons.person,
                                color: purple,
                                size: 30,
                              ),
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            names[index],
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [purple, darkPurple],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: purple.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 55,
                      ),
                      SizedBox(height: 14),
                      Text(
                        'التقط لحظتك!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'لحظاتك أجمل عندما تشاركها',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'اكتشف الأصدقاء',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Column(
                    children: [
                      Icon(
                        Icons.people_alt_outlined,
                        size: 55,
                        color: purple,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'عالمك الاجتماعي يبدأ هنا 💜',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
          elevation: 12,
          child: SizedBox(
            height: 65,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                navItem(Icons.people_alt, 'الأصدقاء', 0),
                navItem(Icons.chat_bubble_outline, 'الدردشة', 1),

                GestureDetector(
                  onTap: () {
                    setState(() => selectedIndex = 2);
                  },
                  child: Container(
                    width: 55,
                    height: 48,
                    decoration: BoxDecoration(
                      color: purple,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 29,
                    ),
                  ),
                ),

                navItem(Icons.auto_awesome, 'القصص', 3),
                navItem(Icons.person_outline, 'حسابي', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    final active = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedIndex = index);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: active ? purple : Colors.grey,
            size: 23,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: active ? purple : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}