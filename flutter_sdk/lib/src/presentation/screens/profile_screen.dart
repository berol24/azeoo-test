import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
  final int userId;

  const ProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(profileProvider.notifier).loadProfile(userId);

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Consumer(
        builder: (context, ref, child) {
          final profileAsync = ref.watch(profileProvider);
          
          return profileAsync.when(
            data: (profile) => profile == null
                ? const Center(child: Text('Aucun profil'))
                : _buildProfile(profile),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Erreur: $error'),
                  ElevatedButton(
                    onPressed: () => ref.read(profileProvider.notifier).loadProfile(userId),
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfile(UserProfile profile) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: CachedNetworkImageProvider(profile.avatarUrl),
          ),
          const SizedBox(height: 24),
          Text(
            '${profile.firstName} ${profile.lastName}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}
