import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileNotifier extends StateNotifier<AsyncValue<UserProfile?>> {
  final ProfileRepository repository;
  ProfileNotifier({required this.repository}) : super(const AsyncValue.loading());

  Future<void> loadProfile(int userId) async {
    state = const AsyncValue.loading();
    try {
      final profile = await repository.getUserProfile(userId);
      state = AsyncValue.data(profile);
      
      // Cache simple
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('cached_user_id', userId);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, AsyncValue<UserProfile?>>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repository: repository);
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(remoteDataSource: ProfileRemoteDataSource());
});
