import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/levelservice.dart';
import 'GameScreen.dart';

class LevelScreen extends StatelessWidget {
  final levelService = Get.find<LevelService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: Text("Select Level - you're at ${levelService.getCompletedLevel() + 1}"),
        backgroundColor: Colors.blueGrey[800],
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // 1. Determine columns based on width (Responsive)
              int crossAxisCount = constraints.maxWidth > 900 ? 4 : (constraints.maxWidth > 600 ? 3 : 2);
              
              // 2. Center the grid on wide screens
              double padding = constraints.maxWidth > 1200 ? (constraints.maxWidth - 1000) / 2 : 16.0;

              return GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: padding, vertical: 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: levelService.totalLevels,
                itemBuilder: (context, index) {
                  final isUnlocked = levelService.isLevelUnlocked(index);
                  return LevelCard(
                    levelIndex: index,
                    isUnlocked: isUnlocked,
                    onPressed: isUnlocked ? () {
                      levelService.currentLevel.value = index;
                      Get.to(() => GameScreen());
                    } : null,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class LevelCard extends StatelessWidget {
  final int levelIndex;
  final bool isUnlocked;
  final VoidCallback? onPressed;

  const LevelCard({
    required this.levelIndex, 
    required this.isUnlocked,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: isUnlocked ? SystemMouseCursors.click : SystemMouseCursors.forbidden, 
      child: GestureDetector(
        onTap: isUnlocked ? onPressed : null,
        child: Container(
          decoration: BoxDecoration(
            color: isUnlocked ? Colors.blueGrey[700] : Colors.blueGrey[900],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isUnlocked ? Colors.blueGrey[600]! : Colors.blueGrey[800]!,
              width: 2
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isUnlocked ? Icons.grid_view_rounded : Icons.lock,
                size: 40,
                color: isUnlocked ? Colors.tealAccent : Colors.blueGrey[600],
              ),
              SizedBox(height: 10),
              Text(
                "Level ${levelIndex + 1}",
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.bold, 
                  color: isUnlocked ? Colors.white : Colors.blueGrey[600]
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}