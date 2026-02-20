import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import '../../widgets/campaign_card_grid.dart';
import 'campaign_details_screen.dart'; // Ecranul nou

class CreatorMarketplace extends StatefulWidget {
  const CreatorMarketplace({super.key});

  @override
  State<CreatorMarketplace> createState() => _CreatorMarketplaceState();
}

class _CreatorMarketplaceState extends State<CreatorMarketplace> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mintOffWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Explorează",
          style: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.w900,
            fontSize: 24,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: AppColors.mintLight,
              child: const Icon(Icons.person, color: AppColors.mintDark),
            ),
          ),
        ],
      ),
      // Meniul de navigație jos
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.mintDark,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: "Explorează",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: "Aplicații",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "Profil",
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? _buildExploreTab()
          : const Center(child: Text("În curând...")),
    );
  }

  Widget _buildExploreTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        _buildCategories(),
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "Oferte Recomandate",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: 6,
            itemBuilder: (context, index) => GestureDetector(
              // Navighează către detaliile campaniei când apasă pe card
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CampaignDetailsScreen(),
                ),
              ),
              child: const CampaignCardGrid(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 35,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        children: ["Toate", "Fashion", "Tech", "Food", "Beauty"]
            .map(
              (cat) => Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: cat == "Toate" ? AppColors.mintDark : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.mintLight),
                ),
                child: Text(
                  cat,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: cat == "Toate" ? Colors.white : AppColors.textBlack,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
