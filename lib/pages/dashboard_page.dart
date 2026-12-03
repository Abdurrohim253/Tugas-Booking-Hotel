import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import 'account_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    final pages = [
      _DashboardTab(controller: controller),
      _ActivityTab(controller: controller),
      const AccountPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            const [
              'Dashboard',
              'Aktivitas',
              'Account',
            ][controller.selectedTabIndex.value],
          ),
        ),
      ),
      body: Obx(
        () => IndexedStack(
          index: controller.selectedTabIndex.value,
          children: pages,
        ),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.selectedTabIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedTabIndex.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_note_outlined),
              selectedIcon: Icon(Icons.event_note),
              label: 'Aktivitas',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({required this.controller});

  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                'Hai ${controller.username.value}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),
            _TotalTile(label: 'Total User', value: controller.totalUser),
            _TotalTile(label: 'Total Ruangan', value: controller.totalRuangan),
            _TotalTile(label: 'Total Booking', value: controller.totalBooking),
            _TotalTile(label: 'Tersedia', value: controller.tersedia),
            Obx(
              () => controller.errorMessage.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        controller.errorMessage.value,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.offAllNamed('/login'),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityTab extends StatelessWidget {
  const _ActivityTab({required this.controller});

  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Ringkasan aktivitas',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Obx(
          () => Card(
            child: ListTile(
              leading: const Icon(Icons.meeting_room_outlined),
              title: const Text('Total booking'),
              trailing: Text(
                '${controller.totalBooking.value}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
        ),
        Obx(
          () => Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: const Text('Ruangan tersedia'),
              trailing: Text(
                '${controller.tersedia.value}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TotalTile extends StatelessWidget {
  const _TotalTile({required this.label, required this.value});

  final String label;
  final RxInt value;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(
          '$label ${value.value}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
