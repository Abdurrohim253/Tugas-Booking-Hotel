import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/account_controller.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AccountController());

    return Obx(() {
      if (controller.isLoading.value && controller.profile.value == null) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMessage.value.isNotEmpty &&
          controller.profile.value == null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 44, color: Colors.red),
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage.value,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: controller.fetchProfile,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba lagi'),
                ),
              ],
            ),
          ),
        );
      }

      final profile = controller.profile.value ?? {};
      final visibleEntries = profile.entries.where((entry) {
        final key = entry.key.toLowerCase();
        return !key.contains('password') &&
            !key.contains('token') &&
            !key.contains('secret') &&
            !key.contains('remember') &&
            entry.value != null &&
            (entry.value is String ||
                entry.value is num ||
                entry.value is bool);
      }).toList();
      final name = (profile['name'] ?? profile['nama'] ?? 'Pengguna')
          .toString();
      final email = (profile['email'] ?? '').toString();

      return RefreshIndicator(
        onRefresh: controller.fetchProfile,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            CircleAvatar(
              radius: 42,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Icon(
                Icons.person,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (email.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(email, textAlign: TextAlign.center),
            ],
            const SizedBox(height: 24),
            Text(
              'Informasi akun',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...visibleEntries.map(
              (entry) => Card(
                child: ListTile(
                  title: Text(_formatLabel(entry.key)),
                  subtitle: Text(entry.value.toString()),
                  leading: const Icon(Icons.badge_outlined),
                ),
              ),
            ),
            if (controller.isLoading.value)
              const Padding(
                padding: EdgeInsets.all(12),
                child: Center(child: CircularProgressIndicator()),
              ),
            if (controller.errorMessage.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  controller.errorMessage.value,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      );
    });
  }

  String _formatLabel(String value) {
    return value
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }
}
