import 'package:flutter/material.dart';
import '../../common/app_colors.dart';
import 'create_campaign_screen.dart';
import 'manage_campaigns_screen.dart';

class BrandDashboard extends StatefulWidget {
  const BrandDashboard({super.key});

  @override
  State<BrandDashboard> createState() => _BrandDashboardState();
}

class _BrandDashboardState extends State<BrandDashboard> {
  // Ține minte tab-ul selectat (0 = Dashboard, 1 = Campanii, 2 = Profil)
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mintOffWhite,

      // Butonul "Campanie Nouă" apare doar pe primele două tab-uri
      floatingActionButton: (_selectedIndex == 0 || _selectedIndex == 1)
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.mintDark,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateCampaignScreen()),
              ),
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                "Campanie Nouă",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,

      // Meniul de navigare din partea de jos
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.mintDark,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.campaign),
            label: "Campanii",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Profil"),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isDesktop = constraints.maxWidth > 800;
          return Row(
            children: [
              if (isDesktop) _buildSidebar(),
              // Conținutul se schimbă în funcție de tab-ul selectat
              Expanded(child: _buildCurrentTab(isDesktop)),
            ],
          );
        },
      ),
    );
  }

  // Alege ce ecran să afișeze pe baza meniului de jos
  Widget _buildCurrentTab(bool isDesktop) {
    if (_selectedIndex == 0) {
      return _buildDashboardContent(isDesktop);
    } else if (_selectedIndex == 1) {
      return const ManageCampaignsScreen();
    } else {
      return const Center(
        child: Text(
          "Setări Profil Brand\n(În curând)",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.mintDark,
          ),
        ),
      );
    }
  }

  // Conținutul pentru Tab-ul 0 (Dashboard / Statistici)
  Widget _buildDashboardContent(bool isDesktop) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppColors.mintOffWhite,
          pinned: true,
          expandedHeight: 80,

          // BUTONUL DE BACK CĂTRE PAGINA DE START
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textBlack),
            onPressed: () => Navigator.pop(context),
          ),

          flexibleSpace: const FlexibleSpaceBar(
            titlePadding: EdgeInsets.only(left: 72, bottom: 16),
            title: Text(
              "Panou Brand",
              style: TextStyle(
                color: AppColors.textBlack,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(24),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isDesktop ? 3 : 1,
              childAspectRatio: isDesktop ? 2.0 : 2.5,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
            ),
            delegate: SliverChildListDelegate([
              _buildStatCard(
                "Campanii Active",
                "3",
                AppColors.mintMedium,
                Icons.campaign,
              ),
              _buildStatCard(
                "Aplicații Noi",
                "12",
                AppColors.white,
                Icons.people,
              ),
              _buildStatCard(
                "Buget Cheltuit",
                "2.500 RON",
                AppColors.mintDark,
                Icons.account_balance_wallet,
                isDark: true,
              ),
            ]),
          ),
        ),
      ],
    );
  }

  // Meniul lateral pentru varianta Desktop/Web
  Widget _buildSidebar() {
    return Container(
      width: 250,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            "BRANDVIBE",
            style: TextStyle(
              color: AppColors.mintDark,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 40),
          ListTile(
            leading: Icon(
              Icons.dashboard,
              color: _selectedIndex == 0 ? AppColors.mintDark : Colors.grey,
            ),
            title: Text(
              "Dashboard",
              style: TextStyle(
                color: _selectedIndex == 0 ? AppColors.textBlack : Colors.grey,
                fontWeight: _selectedIndex == 0
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            onTap: () => setState(() => _selectedIndex = 0),
          ),
          ListTile(
            leading: Icon(
              Icons.campaign,
              color: _selectedIndex == 1 ? AppColors.mintDark : Colors.grey,
            ),
            title: Text(
              "Campanii",
              style: TextStyle(
                color: _selectedIndex == 1 ? AppColors.textBlack : Colors.grey,
                fontWeight: _selectedIndex == 1
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            onTap: () => setState(() => _selectedIndex = 1),
          ),
          ListTile(
            leading: Icon(
              Icons.store,
              color: _selectedIndex == 2 ? AppColors.mintDark : Colors.grey,
            ),
            title: Text(
              "Profil",
              style: TextStyle(
                color: _selectedIndex == 2 ? AppColors.textBlack : Colors.grey,
                fontWeight: _selectedIndex == 2
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
            onTap: () => setState(() => _selectedIndex = 2),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String val,
    Color bg,
    IconData icon, {
    bool isDark = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.mintDark.withOpacity(0.05),
            blurRadius: 15,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.2)
                  : AppColors.mintLight,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isDark ? Colors.white : AppColors.mintDark,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                  fontSize: 13,
                ),
              ),
              Text(
                val,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.textBlack,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
