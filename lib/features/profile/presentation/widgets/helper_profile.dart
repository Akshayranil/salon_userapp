import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/profile/presentation/ui/profile_setupscreen.dart';

Widget infoCard(IconData icon, String title, String value) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
        )
      ],
    ),
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: AppColor.primary.withOpacity(0.1),
          child: Icon(icon, color: AppColor.primary),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 12, color: Colors.grey)),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ],
        )
      ],
    ),
  );
}

Widget menuCard(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
        )
      ],
    ),
    child: Column(
      children: [

        menuTile(
          icon: Icons.edit,
          title: "Edit Profile",
          onTap: () {
            final uid = FirebaseAuth.instance.currentUser!.uid;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileSetupScreen(uid: uid),
              ),
            );
          },
        ),

        const Divider(height: 1),

        menuTile(
          icon: Icons.privacy_tip_outlined,
          title: "Privacy Policy",
          onTap: () {},
        ),

        const Divider(height: 1),

        menuTile(
          icon: Icons.article_outlined,
          title: "Terms & Conditions",
          onTap: () {},
        ),

        const Divider(height: 1),

        menuTile(
          icon: Icons.help_outline,
          title: "Help & Support",
          onTap: () {},
        ),
      ],
    ),
  );
}

Widget menuTile({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return ListTile(
    leading: CircleAvatar(
      backgroundColor: AppColor.primary.withOpacity(0.1),
      child: Icon(icon, color: AppColor.primary),
    ),
    title: Text(title,
        style: const TextStyle(fontWeight: FontWeight.w500)),
    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    onTap: onTap,
  );
}