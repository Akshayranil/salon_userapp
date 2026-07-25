import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:salon_app/features/auth/presentation/ui/screen_login.dart';
import 'package:salon_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:salon_app/features/profile/presentation/ui/profile_setupscreen.dart';
import 'package:salon_app/features/profile/presentation/widgets/helper_profile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if(state is AuthInitial){
          Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
        (route) => false,
      );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Profile", style: TextStyle(color: AppColor.secondary)),
          centerTitle: true,
          backgroundColor: AppColor.primary,
          iconTheme: IconThemeData(color: AppColor.secondary),
        ),

        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            // 🔄 LOADING
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // ❌ ERROR
            if (state is ProfileFailure) {
              return Center(child: Text(state.error));
            }

            // ✅ SUCCESS
            if (state is ProfileLoaded) {
              final name = state.name;
              final phone = state.phone;
              final place = state.place;
              final imageUrl = state.image;

              return SingleChildScrollView(
  child: Column(
    children: [

      /// 🔥 TOP HEADER (PREMIUM LOOK)
      Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 40, bottom: 30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
  colors: [
    AppColor.primary.withOpacity(0.85),
    AppColor.primary.withOpacity(0.4),
    Colors.transparent,
  ],
  begin: Alignment.bottomCenter,
  end: Alignment.topCenter,
),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),

        child: Column(
          children: [

            /// PROFILE IMAGE WITH RING
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                  )
                ],
              ),
              child: GestureDetector(
  onTap: () {
    if (imageUrl.isNotEmpty) {
      showDialog(
        context: context,
        barrierColor: Colors.black.withOpacity(0.9),
        builder: (_) => GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Center(
            child: InteractiveViewer(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(imageUrl),
              ),
            ),
          ),
        ),
      );
    }
  },
  child: CircleAvatar(
    radius: 55,
    backgroundImage:
        imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,
    child: imageUrl.isEmpty
        ? const Icon(Icons.person, size: 60)
        : null,
  ),
),
            ),

            const SizedBox(height: 12),

            /// NAME
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              phone,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 20),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [

            /// 🔹 INFO CARD
            infoCard(Icons.location_on, "Place", place),

            const SizedBox(height: 16),

            /// 🔹 ACTION CARD GROUP
            menuCard(context),

            const SizedBox(height: 16),

            /// 🔴 LOGOUT BUTTON
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  context.read<AuthBloc>().add(AuthLogout());
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    ],
  ),
);
            }

            return const Center(child: Text("No data"));
          },
        ),
      ),
    );
  }
}
