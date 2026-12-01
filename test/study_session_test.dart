import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focus_quest/models/user_model.dart';
import 'package:focus_quest/providers/user_provider.dart';
import 'package:focus_quest/services/database_helper.dart';
import 'package:sqflite/sqflite.dart';

void main() {
  testWidgets(
    'a session saves XP after each tick and stops saving when ended',
    (tester) async {
      final database = _InMemoryDatabase();
      final container = _createContainer(database);
      try {
        await container.read(userProvider.future);
        final session = container.read(userProvider.notifier);
        session.startAutoXp(true, false);

        expect(session.isSessionActive, isTrue);
        await tester.pump(const Duration(seconds: 9));
        expect(database.writes, isEmpty);

        await tester.pump(const Duration(seconds: 1));
        expect(database.writes, [(level: 1, xp: 10)]);
        expect(container.read(userProvider).requireValue.currentXp, 10);

        session.updateFaceDownStatus(true);
        await tester.pump(const Duration(seconds: 10));
        expect(database.writes, [(level: 1, xp: 10), (level: 1, xp: 35)]);
        expect(container.read(userProvider).requireValue.currentXp, 35);

        session.stopAutoXp();
        expect(session.isSessionActive, isFalse);
        await tester.pump(const Duration(seconds: 20));
        expect(database.writes, hasLength(2));
      } finally {
        container.dispose();
      }

      final reloaded = _createContainer(database);
      try {
        final user = await reloaded.read(userProvider.future);
        expect(user.currentXp, 35);
      } finally {
        reloaded.dispose();
      }
    },
  );

  testWidgets('a session outside the approved location earns no XP', (
    tester,
  ) async {
    final database = _InMemoryDatabase();
    final container = _createContainer(database);
    try {
      await container.read(userProvider.future);
      container.read(userProvider.notifier).startAutoXp(false, true);

      await tester.pump(const Duration(seconds: 20));

      expect(database.writes, isEmpty);
      expect(container.read(userProvider).requireValue.currentXp, 0);
    } finally {
      container.dispose();
    }
  });

  testWidgets('disposing the provider cancels the session timer', (
    tester,
  ) async {
    final database = _InMemoryDatabase();
    final container = _createContainer(database);
    try {
      await container.read(userProvider.future);
      container.read(userProvider.notifier).startAutoXp(true, false);
    } finally {
      container.dispose();
    }

    await tester.pump(const Duration(seconds: 20));

    expect(database.writes, isEmpty);
  });
}

ProviderContainer _createContainer(_InMemoryDatabase database) {
  return ProviderContainer(
    overrides: [databaseHelperProvider.overrideWithValue(database)],
  );
}

class _InMemoryDatabase implements DatabaseHelper {
  final writes = <({int level, int xp})>[];
  UserModel _user = UserModel(name: 'Studente', level: 1, currentXp: 0);

  @override
  Future<Map<String, dynamic>?> getUserData() async => _user.toMap();

  @override
  Future<int> updateUser(int newLevel, int newXp) async {
    _user = _user.copyWith(level: newLevel, currentXp: newXp);
    writes.add((level: newLevel, xp: newXp));
    return 1;
  }

  @override
  Future<Database> get database => throw UnimplementedError();

  @override
  Future<int> updateGoalStatus(String goalColumn, bool isReached) =>
      throw UnimplementedError();
}
