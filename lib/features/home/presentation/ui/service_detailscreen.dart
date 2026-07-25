import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/home/domain/entity/service_entity.dart';
import 'package:salon_app/features/home/presentation/bloc/service_user_bloc.dart';
import 'package:salon_app/features/home/presentation/ui/booking_confirmationscreen.dart';

class ServiceDetailScreen extends StatefulWidget {
  final ServiceEntity service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  int? selectedIndex;

  @override
  void initState() {
    super.initState();

    /// 🔥 LOAD STAFF
    context.read<ServiceUserBloc>().add(
          LoadStaffByServiceEvent(widget.service.id),
        );
  }

  @override
 @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey[100],

    appBar: AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      title: Text(
        "Service ",
        style: const TextStyle(color: Colors.black),
      ),
      iconTheme: const IconThemeData(color: Colors.black),
    ),

    body: Column(
  children: [
    const SizedBox(height: 12),

    /// 🔥 PREMIUM SERVICE HEADER (Hero Card)
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black,
              Colors.grey.shade800,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 12,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// SERVICE INFO
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.service.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Premium Salon Service",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            /// PRICE BADGE
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "₹${widget.service.price}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            )
          ],
        ),
      ),
    ),

    const SizedBox(height: 20),

    /// 🔥 STAFF SECTION (SOFT PANEL)
    Expanded(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: Column(
          children: [
            /// TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Select Your Specialist",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// 🔥 STAFF LIST
            Expanded(
              child: BlocBuilder<ServiceUserBloc, ServiceUserState>(
                builder: (context, state) {
                  if (state is ServiceLoading) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  if (state is StaffLoaded) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.staff.length,
                      itemBuilder: (context, index) {
                        final staff = state.staff[index];
                        final isSelected =
                            selectedIndex == index;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: AnimatedContainer(
                            duration:
                                const Duration(milliseconds: 250),
                            margin:
                                const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius:
                                  BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.black
                                    : Colors.transparent,
                                width: 1.4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: isSelected
                                      ? Colors.black
                                          .withOpacity(0.12)
                                      : Colors.grey.shade200,
                                  blurRadius: isSelected ? 10 : 5,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Row(
                              children: [
                                /// IMAGE
                                GestureDetector(
                                  onTap: (){
                                    showDialog(
        context: context,
        barrierColor: Colors.black.withOpacity(0.9),
        builder: (_) => GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Center(
            child: InteractiveViewer(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(staff.image),
              ),
            ),
          ),
        ),
      );
                                  },
                                  child: CircleAvatar(
                                    radius: 28,
                                    backgroundImage:
                                        NetworkImage(staff.image),
                                  ),
                                ),

                                const SizedBox(width: 14),

                                /// NAME + SUBTEXT
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        staff.name,
                                        style:
                                            const TextStyle(
                                          fontSize: 16,
                                          fontWeight:
                                              FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Expert Stylist",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                /// SELECT INDICATOR
                                AnimatedContainer(
                                  duration: const Duration(
                                      milliseconds: 200),
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.transparent,
                                    border: Border.all(
                                        color: Colors.black),
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    size: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    ),

    /// 🔥 BUTTON (UNCHANGED LOGIC, BETTER UI)
    BlocBuilder<ServiceUserBloc, ServiceUserState>(
      builder: (context, state) {
        if (state is! StaffLoaded) return const SizedBox();

        return Container(
          padding:
              const EdgeInsets.fromLTRB(16, 10, 16, 18),
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: selectedIndex == null
                  ? null
                  : () {
                      final staff =
                          state.staff[selectedIndex!];

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BookingConfirmScreen(
                            service: widget.service,
                            staff: staff,
                          ),
                        ),
                      );
                    },
              child: const Text(
                "Continue",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    ),
  ],
),
  );
}
}