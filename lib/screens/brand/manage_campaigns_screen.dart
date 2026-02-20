import 'package:flutter/material.dart';
import '../../common/app_colors.dart';

class ManageCampaignsScreen extends StatelessWidget {
  const ManageCampaignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Date de test (Mock data)
    final campaigns = [
      {
        "title": "Promovare Colecție Vară",
        "status": "Activă",
        "budget": "1500 RON",
      },
      {
        "title": "Review Căști Wireless",
        "status": "În așteptare",
        "budget": "800 RON",
      },
      {
        "title": "Unboxing Set SkinCare",
        "status": "Finalizată",
        "budget": "500 RON",
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.mintOffWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        // BUTONUL DE BACK CĂTRE PAGINA DE START
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textBlack),
          onPressed: () => Navigator.pop(context),
        ),

        title: const Text(
          "Campaniile Mele",
          style: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: campaigns.length,
        itemBuilder: (context, index) {
          final camp = campaigns[index];
          return _buildManageCard(
            context,
            camp["title"]!,
            camp["status"]!,
            camp["budget"]!,
          );
        },
      ),
    );
  }

  Widget _buildManageCard(
    BuildContext context,
    String title,
    String status,
    String budget,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.mintDark.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.mintLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.campaign, color: AppColors.mintDark),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  "$status • $budget",
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.visibility,
                  color: Colors.blueAccent,
                  size: 22,
                ),
                tooltip: "Vezi Aplicanți",
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Afișează aplicanții...")),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.orange, size: 22),
                tooltip: "Editează",
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.redAccent,
                  size: 22,
                ),
                tooltip: "Șterge",
                onPressed: () => _showDeleteDialog(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Șterge Campania",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          "Ești sigur că vrei să ștergi această campanie? Toate datele vor fi pierdute.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              "Anulează",
              style: TextStyle(color: Colors.black54),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Campanie ștearsă cu succes!")),
              );
            },
            child: const Text(
              "Șterge",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
