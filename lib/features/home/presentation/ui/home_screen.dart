// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:salon_app/core/constant_colors.dart';
// import 'package:salon_app/features/home/presentation/bloc/service_user_bloc.dart';
// import 'package:salon_app/features/home/presentation/ui/service_detailscreen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     context.read<ServiceUserBloc>().add(LoadServicesEvent());
//     return Scaffold(
//       appBar: AppBar(title: Text("Services",style: TextStyle(color: AppColor.secondary),),centerTitle: true,backgroundColor: AppColor.primary,iconTheme: IconThemeData(color: AppColor.secondary)),

//       body: BlocBuilder<ServiceUserBloc, ServiceUserState>(
//         builder: (context, state) {
//           if (state is ServiceLoading) {
//             return Center(child: CircularProgressIndicator());
//           }
//           if (state is ServiceError) {
//             return Center(child: Text(state.message));
//           }
//           if (state is ServicesLoaded) {
//             return GridView.builder(
//               padding: EdgeInsets.all(10),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 10,
//                 childAspectRatio: 0.75
//               ),
//               itemCount: state.services.length,
//               itemBuilder: (context, index) {
//   final service = state.services[index];

//   return GestureDetector(
//     onTap: () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => ServiceDetailScreen(service: service),
//         ),
//       );
//     },
//     child: Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 6,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 🔹 Image Section
//           ClipRRect(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//             child: SizedBox(
//               height: 120,
//               width: double.infinity,
//               child:   Container(
//                       color: Colors.grey[300],
//                       child: Icon(Icons.image, size: 40),
//                     ),
//             ),
//           ),

//           // 🔹 Text Section
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   service.name,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 5),

//                 // If you have price
               
//                   Text(
//                     "₹${service.price}",
//                     style: TextStyle(
//                       color: AppColor.primary,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
//             );
//           }

//           return SizedBox();
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/beauty_assistance/presentation/ui/beauty_assistant_screen.dart';
import 'package:salon_app/features/favorite/presentation/bloc/favorites_bloc.dart';
import 'package:salon_app/features/home/domain/entity/service_entity.dart';
import 'package:salon_app/features/home/presentation/bloc/service_user_bloc.dart';
import 'package:salon_app/features/home/presentation/ui/service_detailscreen.dart';
import 'package:salon_app/features/home/presentation/widgets/live_time.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    /// ✅ FIX: avoid calling in build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceUserBloc>().add(LoadServicesEvent());
      context.read<FavoritesBloc>().add(LoadFavoritesEvent());
    });

    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton.extended(
  backgroundColor: const Color(0xFF9B5270),
  foregroundColor: Colors.white,
  elevation: 5,
  icon: const Icon(Icons.auto_awesome),
  label: const Text(
    'Ask Glamora AI',
    style: TextStyle(fontWeight: FontWeight.w600),
  ),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const BeautyAssistantPage(),
      ),
    );
  },
),
      appBar: AppBar(
        title: Text(
          "Services",
          style: TextStyle(color: AppColor.secondary),
        ),
        centerTitle: true,
        backgroundColor: AppColor.primary,
        iconTheme: IconThemeData(color: AppColor.secondary),
      ),

      body: BlocBuilder<ServiceUserBloc, ServiceUserState>(
        builder: (context, state) {

          if (state is ServiceLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ServiceError) {
            return Center(child: Text(state.message));
          }

          if (state is ServicesLoaded) {

           return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    SizedBox(height: 10,),
    /// 👋 HEADER (IMPROVED)
Padding(
  padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
  child: Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColor.primary.withOpacity(0.9),
          AppColor.primary,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: AppColor.primary.withOpacity(0.25),
          blurRadius: 12,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
           "${getGreeting()} ",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColor.secondary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "What service do you need today?",
          style: TextStyle(
            fontSize: 14,
            color: AppColor.secondary.withOpacity(0.9),
          ),
        ),
      ],
    ),
  ),
),
SizedBox(height: 30,),
    /// 🔥 OPTIONAL: SECTION TITLE
    /// 🔥 SECTION TITLE (IMPROVED)
Padding(
  padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
  child: Text(
        "Popular Services",
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
      
    
  
),


    const SizedBox(height: 10),

    /// 🧾 GRID (IMPORTANT: wrap with Expanded)
    Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: state.services.length,
        itemBuilder: (context, index) {
          final service = state.services[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ServiceDetailScreen(service: service),
                ),
              );
            },
            child: _serviceCard(context, service),
          );
        },
      ),
    ),
  ],
);
          }

          return const SizedBox();
        },
      ),
    );
  }

  /// 🌟 MODERN SERVICE CARD
/// 🌟 PROFESSIONAL SERVICE CARD
  Widget _serviceCard(BuildContext context, ServiceEntity service) {
    final isFav = context
        .watch<FavoritesBloc>()
        .favorites
        .any((e) => e.id == service.id);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🖼 IMAGE SECTION WITH FLOATING BADGES
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Hero(
                      tag: service.id,
                      child: Image.network(
                        service.image,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            color: Colors.grey.shade100,
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColor.primary,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (_, __, ___) => Container(
                          color: Colors.grey[100],
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 36,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// ❤️ FAVORITE BUTTON
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          context.read<FavoritesBloc>().add(
                                ToggleFavoriteEvent(service),
                              );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.grey[700],
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// 🏷️ PRICE BADGE
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "₹${service.price}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// 🧾 CONTENT SECTION
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    service.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 8),

                  /// ACTION ROW
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Salon Service",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "Book",
                          style: TextStyle(
                            color: AppColor.primary,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}