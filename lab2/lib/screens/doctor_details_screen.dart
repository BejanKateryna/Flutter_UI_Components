import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Doctor doctor;
  const DoctorDetailsScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final parts = doctor.speciality.split(',');
    final String speciality = parts.isNotEmpty ? parts.first.trim() : doctor.speciality;
    final String degree = parts.length > 1 ? parts.sublist(1).join(',').trim() : 'MBBS';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardiologist'),
        actions: const [
          Icon(Icons.share_outlined), SizedBox(width: 8),
          Icon(Icons.star_border), SizedBox(width: 8),
          Icon(Icons.more_horiz), SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ---------------- HEADER: avatar stânga + text dreapta ----------------
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundImage: AssetImage(doctor.avatar),
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctor.name,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(speciality,
                          style: const TextStyle(color: AppTheme.primary, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(degree,
                          style: const TextStyle(color: AppTheme.textLight, fontSize: 13)),
                    ],
                  ),
                ),
                const Icon(Icons.bookmark_border),
              ],
            ),
            const SizedBox(height: 14),

            // ---------------- CELULE: rating / years / patients ----------------
            Row(
              children: [
                _InfoCell(
                  icon: Icons.star,
                  iconColor: Colors.orange,
                  value: '${doctor.rating}',
                  label: 'Rating & Review',
                ),
                _InfoCell(
                  icon: Icons.work_history,
                  value: '${doctor.years}',
                  label: 'Years of work',
                ),
                _InfoCell(
                  icon: Icons.people,
                  value: '${doctor.patients}',
                  label: 'No. of patients',
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ---------------- TAB-URI ----------------
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.all(6),
              child: Row(
                children: const [
                  Expanded(child: _TabPill('Info', selected: true)),
                  Expanded(child: _TabPill('History')),
                  Expanded(child: _TabPill('Review')),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ---------------- IN-CLINIC APPOINTMENT ----------------
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // bandă top
                  Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(.15),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('In-Clinic Appointment',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        Text('৳1,000',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Evercare Hospital Ltd.',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Bashundhara, Dhaka',
                        style: TextStyle(color: AppTheme.textLight)),
                  ),
                  const SizedBox(height: 8),

                  // Zilele
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: const [
                        _UnderlineTab('Today', selected: true, note: 'No Slot'),
                        SizedBox(width: 14),
                        _UnderlineTab('Tomorrow', note: '20 Slot'),
                        SizedBox(width: 14),
                        _UnderlineTab('17 Oct', note: '1'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // sloturi
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: const [
                        _SlotChip('06:00 - 06:30', selected: true),
                        _SlotChip('06:30 - 07:00'),
                        _SlotChip('07:00 - 07:30'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ---------------- TIMING ----------------
            const Text('Timing', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            SizedBox(
              height: 88,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _TimingCard(day: 'Monday',    hours: '09:00 AM - 05:00 PM'),
                  _TimingCard(day: 'Tuesday',   hours: '09:00 AM - 05:00 PM'),
                  _TimingCard(day: 'Wednesday', hours: '09:00 AM - 05:00 PM'),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ---------------- LOCATION ----------------
            const Text('Location', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            SizedBox(
              height: 84,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _LocationCard(title: 'Shahbag',     subtitle: 'BSSMU - Bangabandhu'),
                  _LocationCard(title: 'Bashundhara', subtitle: 'Evercare Hospital Ltd'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= UI Helpers =================

class _InfoCell extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color? iconColor;
  const _InfoCell({
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.stroke),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: iconColor ?? AppTheme.primary),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
          ],
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  final String text;
  final bool selected;
  const _TabPill(this.text, {this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppTheme.primary.withOpacity(.15) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: selected
            ? [BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 4)]
            : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: selected ? AppTheme.primary : AppTheme.text,
        ),
      ),
    );
  }
}

class _UnderlineTab extends StatelessWidget {
  final String text;
  final String? note;
  final bool selected;
  const _UnderlineTab(this.text, {this.note, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
          if (note != null) ...[
            const SizedBox(width: 6),
            Text('($note)',
                style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
          ],
        ]),
        const SizedBox(height: 4),
        Container(
          width: 70,
          height: 3,
          decoration: BoxDecoration(
            color: selected ? AppTheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _SlotChip extends StatelessWidget {
  final String text;
  final bool selected;
  const _SlotChip(this.text, {this.selected = false});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppTheme.chip : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: selected ? Colors.transparent : AppTheme.stroke),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: selected ? AppTheme.primary : AppTheme.text,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _TimingCard extends StatelessWidget {
  final String day, hours;
  const _TimingCard({required this.day, required this.hours});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(day, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(hours, style: const TextStyle(color: AppTheme.textLight)),
        ],
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final String title, subtitle;
  const _LocationCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: AppTheme.textLight)),
        ],
      ),
    );
  }
}
