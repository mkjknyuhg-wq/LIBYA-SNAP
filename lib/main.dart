import 'package:flutter/material.dart';

void main() {
  runApp(const LibyaSnap());
}

const purple = Color(0xFF873BFF);
const darkPurple = Color(0xFF5420A8);
const background = Color(0xFFF8F7FC);

class LibyaSnap extends StatelessWidget {
  const LibyaSnap({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LIBYA SNAP',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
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
  int selectedIndex = 0;

  final names = [
    'قصتي',
    'أحمد',
    'محمد',
    'سارة',
    'ليلى',
    'علي',
  ];

  final colors = [
    Colors.purple,
    Colors.blue,
    Colors.orange,
    Colors.pink,
    Colors.teal,
    Colors.indigo,
  ];

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Row(
            children: [
              Icon(
                Icons.camera_alt_rounded,
                color: purple,
                size: 30,
              ),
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
              onPressed: () => message('البحث قريباً'),
              icon: const Icon(Icons.search),
            ),
            IconButton(
              onPressed: () => message('الإشعارات قريباً'),
              icon: const Icon(
                Icons.notifications_none,
                color: purple,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),

        body: IndexedStack(
          index: selectedIndex,
          children: [
            homePage(),
            simplePage(
              Icons.people_alt_outlined,
              'الأصدقاء',
              'اكتشف أصدقاء جدد من ليبيا',
            ),
            simplePage(
              Icons.camera_alt_outlined,
              'التقط لحظتك',
              'شارك أجمل لحظاتك مع أصدقائك',
            ),
            simplePage(
              Icons.chat_bubble_outline,
              'الدردشة',
              'تواصل مع أصدقائك',
            ),
            simplePage(
              Icons.person_outline,
              'حسابي',
              'ملفك الشخصي',
            ),
          ],
        ),

        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.white,
          selectedIndex: selectedIndex,
          indicatorColor: purple.withOpacity(0.12),
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: purple),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people, color: purple),
              label: 'الأصدقاء',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_a_photo_outlined),
              selectedIcon: Icon(Icons.camera_alt, color: purple),
              label: 'نشر',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_outlined),
              selectedIcon: Icon(Icons.chat, color: purple),
              label: 'الدردشة',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: purple),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }

  Widget homePage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(18, 22, 18, 5),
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
              'عالمك، أصدقاؤك، لحظاتك.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'القصص اليومية',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 112,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: names.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => message(
                    index == 0
                        ? 'أضف قصتك قريباً'
                        : 'قصة ${names[index]}',
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 69,
                          height: 69,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [
                                purple,
                                Color(0xFFFF65BC),
                              ],
                            ),
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 29,
                              backgroundColor:
                                  colors[index].withOpacity(0.12),
                              child: Icon(
                                index == 0
                                    ? Icons.add
                                    : Icons.person,
                                color: colors[index],
                                size: 29,
                              ),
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
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    purple,
                    darkPurple,
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: purple.withOpacity(0.22),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.camera_enhance_rounded,
                    color: Colors.white,
                    size: 55,
                  ),
                  const SizedBox(height: 13),
                  const Text(
                    'لحظتك تستحق المشاركة!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'كن جزءاً من مجتمع ليبيا سناب',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        selectedIndex = 2;
                      });
                    },
                    icon: const Icon(Icons.add_a_photo),
                    label: const Text('ابدأ المشاركة'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: darkPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 12,
            ),
            child: Text(
              'اكتشف المجتمع 💜',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          postCard(
            'محمد',
            'طرابلس',
            'أجمل الأوقات مع الأصدقاء 💜',
            Colors.deepPurple,
          ),

          postCard(
            'سارة',
            'بنغازي',
            'صباح الخير يا أجمل مجتمع ☀️',
            Colors.pink,
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget postCard(
    String name,
    String location,
    String content,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 9,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.12),
                child: Icon(
                  Icons.person,
                  color: color,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    location,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(
                Icons.more_horiz,
                color: Colors.grey,
              ),
            ],
          ),

          const SizedBox(height: 17),

          Container(
            width: double.infinity,
            height: 145,
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.image_outlined,
              color: color,
              size: 55,
            ),
          ),

          const SizedBox(height: 13),

          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              IconButton(
                onPressed: () => message('الإعجاب قريباً'),
                icon: const Icon(
                  Icons.favorite_border,
                  color: Colors.pink,
                ),
              ),
              IconButton(
                onPressed: () => message('التعليقات قريباً'),
                icon: const Icon(
                  Icons.chat_bubble_outline,
                  color: Colors.grey,
                ),
              ),
              IconButton(
                onPressed: () => message('المشاركة قريباً'),
                icon: const Icon(
                  Icons.share_outlined,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget simplePage(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: purple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(
              icon,
              color: purple,
              size: 50,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}