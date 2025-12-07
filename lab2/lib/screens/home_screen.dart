import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/mock_data.dart';
import '../widgets/doctor_card.dart';
import '../widgets/speciality_chip.dart';
import '../models/doctor.dart';
import 'doctor_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        backgroundColor: AppTheme.bg,
        title: Row(
          children: const [
            SizedBox(width: 12),
            CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/avatar_user.png'),
            ),
            SizedBox(width: 8),
            _UserNameAndLoc(),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.stroke),
            ),
            child: const Icon(Icons.notifications_none, size: 20),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SEARCH
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: const TextStyle(color: AppTheme.textLight),
                  prefixIcon:
                  const Icon(Icons.search, color: AppTheme.textLight),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppTheme.stroke),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppTheme.stroke),
                  ),
                  suffixIcon: Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.stroke),
                      ),
                      child: const Icon(Icons.tune,
                          size: 18, color: AppTheme.text),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // QUICK ACTIONS (2 mari + 3 mici)
              Row(
                children: const [
                  Expanded(
                    child: _LargeActionCard(
                      image: 'assets/images/book_appointment.png',
                      title: 'Book Appointment',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _LargeActionCard(
                      image: 'assets/images/video_consult.png',
                      title: 'Instant Video Consult',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(
                    child: _SmallActionCard(
                      image: 'assets/images/medicines.png',
                      title: 'Medicines',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _SmallActionCard(
                      image: 'assets/images/lab_tests.png',
                      title: 'Lab Tests',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _SmallActionCard(
                      image: 'assets/images/emergency.png',
                      title: 'Emergency',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // SPECIALITIES
              const Text(
                'Specialities most relevant to you',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),

// listă orizontală de buline + etichete
              SizedBox(
                height: 96, // 56 bulina + 8 spațiu + ~12 text + marjă
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: specialities.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (_, i) {
                    final s = specialities[i];
                    return SpecialityChip(
                      icon: s['icon'] as String,
                      label: s['label'] as String,
                    );
                  },
                ),
              ),


              // DOCTORS CARDS (orizontal)
              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: doctors.length,
                  itemBuilder: (context, i) {
                    final Doctor d = doctors[i];
                    return DoctorCard(
                      doctor: d,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoctorDetailsScreen(doctor: d),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserNameAndLoc extends StatelessWidget {
  const _UserNameAndLoc();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Tanvir Ahassan',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
        Text('Mirpur, Dhaka',
            style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
      ],
    );
  }
}

// ----------------- Private UI bits (exact ca în mock) -----------------

class _LargeActionCard extends StatelessWidget {
  final String image, title;
  const _LargeActionCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              image,
              height: 92,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          const SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              style:
              const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallActionCard extends StatelessWidget {
  final String image, title;
  const _SmallActionCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.stroke),
      ),
      child: Column(
        children: [
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              height: 64,
              width: 88,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
