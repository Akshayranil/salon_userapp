import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/bookings/presentation/bloc/booking_bloc.dart';
import 'package:salon_app/features/bookings/presentation/widgets/helper_widgets.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      context.read<BookingBloc>().add(
        GetUserBookingsEvent(user.uid),
      );
    }
  });
  

    return Scaffold(
      appBar: AppBar(title: Text("My bookings",style: TextStyle(color: AppColor.secondary),),centerTitle: true,backgroundColor: AppColor.primary,iconTheme: IconThemeData(color: AppColor.secondary)),
      body: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is BookingLoaded) {
            return ListView.builder(
              itemCount: state.bookings.length,
              itemBuilder: (context, index) {
                final b = state.bookings[index];
                final formattedDate = DateFormat('dd MMM yyyy')
      .format(DateTime.parse(b.date));
                return TweenAnimationBuilder(
  duration: Duration(milliseconds: 500 + (index * 100)),
  tween: Tween<double>(begin: 0, end: 1),
  curve: Curves.easeOutCubic,
  builder: (context, value, child) {
    return Opacity(
      opacity: value,
      child: Transform.translate(
        offset: Offset(0, 30 * (1 - value)), // slide up
        child: child,
      ),
    );
  },

  child: Container(
    margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    ),

    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.primary.withOpacity(0.95),
              AppColor.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 TOP ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    b.serviceName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                /// STATUS BADGE
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: getStatusColor(b.status),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    b.status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// 🔹 DETAILS
            Row(
              children: [
                Expanded(child: iconText(Icons.person, b.staffName)),
                Expanded(child: iconText(Icons.calendar_today, formattedDate)),
              ],
            ),

            const SizedBox(height: 6),

            iconText(Icons.access_time, b.time),

            const SizedBox(height: 14),

            /// 🔥 DIVIDER EFFECT
            Container(
              height: 1,
              color: Colors.white.withOpacity(0.2),
            ),

            const SizedBox(height: 12),

            /// 🔥 BOTTOM ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                /// 💰 PRICE
                Text(
                  "₹${b.amount}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                /// ACTION BUTTON (optional upgrade)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "View",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ),
);
              },
            );
          }

          return Center(child: Text("No bookings"));
        },
      ),
    );
  }
}