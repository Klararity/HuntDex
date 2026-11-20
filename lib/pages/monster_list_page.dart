import 'package:flutter/material.dart';
import '../model/monster.dart';
import '../service/api_service.dart';
import 'monster_detail_page.dart';

class MonsterListPage extends StatefulWidget {
  const MonsterListPage({super.key});

  @override
  State<MonsterListPage> createState() => _MonsterListPageState();
}

class _MonsterListPageState extends State<MonsterListPage> {
  final ApiService apiService = ApiService();
  List<Monster> monsters = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDataMonster();
  }

  void fetchDataMonster() async {
    try {
      final dataAPI = await apiService.getMonsters();
      if (!mounted) return;
      setState(() {
        monsters = dataAPI;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error fetch monster: $e');
      if (!mounted) return;
      setState(() {
        monsters = dummyMonsters;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final imageWidth = screenWidth * 0.2;
    final imageHeight = screenWidth * 0.12;

    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.asset(
                'assets/images/icon/HuntDex.png',
                width: 24,
                height: 24,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'HuntDex',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            if (isPortrait) ...[
              const Text(
                'Monsters',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 1,
                color: Colors.white60,
              ),
            ],

            const SizedBox(height: 16),

            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.amber),
                    )
                  : isPortrait
                      ? ListView.builder(
                          itemCount: monsters.length,
                          itemBuilder: (context, index) => buildMonsterCard(
                            context,
                            monsters[index],
                            imageWidth,
                            imageHeight,
                          ),
                        )
                      : GridView.builder(
                          itemCount: monsters.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisExtent: imageHeight + 50,
                          ),
                          itemBuilder: (context, index) => buildMonsterCard(
                            context,
                            monsters[index],
                            imageWidth,
                            imageHeight,
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMonsterCard(
    BuildContext context,
    Monster monster,
    double imageWidth,
    double imageHeight,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MonsterDetailPage(monster: monster),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(padding: EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      monster.species,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: Colors.white54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      monster.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text(
                          'Element: ',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white54,
                          ),
                        ),
                        ...monster.elementsIcon.map(
                          (elementAsset) => Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: elementAsset.startsWith('http')
                                ? Image.network(
                                    elementAsset,
                                    width: 16,
                                    height: 16,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const SizedBox(),
                                  )
                                : Image.asset(
                                    elementAsset,
                                    width: 16,
                                    height: 16,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const SizedBox(),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.transparent,
                    child: monster.imagePathIcon.startsWith('http')
                        ? Image.network(
                            monster.imagePathIcon,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                              Icons.broken_image,
                              color: Colors.white24,
                              size: 32,
                            ),
                          )
                        : Image.asset(
                            monster.imagePathIcon,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                              Icons.broken_image,
                              color: Colors.white24,
                              size: 32,
                            ),
                          ),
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
