import 'package:flutter_test/flutter_test.dart';
import '../data/repositories/songs/song_repository_mock.dart';
import '../model/songs/song.dart';

void main() {
  // Single instance to persist the counter (1, 2, 3, 4)
  final repository = SongRepositoryMock();

  // Test 1a: SUCCESS (call #1, odd)
  test('Test 1a: then/catchError - expected success', () async {
    bool caughtError = false;
    int? count;

    await repository.fetchSongs().then((List<Song> songs) {
      count = songs.length;
    }).catchError((Object error) {
      caughtError = true;
      return <Song>[]; // Explicitly typed List<Song>
    });

    expect(caughtError, isFalse);
    expect(count, equals(5));
  });

  // Test 1b: ERROR (call #2, even)
  test('Test 1b: then/catchError - expected error', () async {
    bool caughtError = false;

    await repository.fetchSongs().then((List<Song> songs) {
      caughtError = false;
    }).catchError((Object error) {
      caughtError = true;
      return <Song>[]; // Explicitly typed List<Song>
    });

    expect(caughtError, isTrue);
  });

  // Test 2a: SUCCESS (call #3, odd)
  test('Test 2a: async/await + try/catch - expected success', () async {
    try {
      final songs = await repository.fetchSongs();
      expect(songs.length, equals(5));
    } catch (error) {
      fail('Should have succeeded on call #3');
    }
  });

  // Test 2b: ERROR (call #4, even)
  test('Test 2b: async/await + try/catch - expected error', () async {
    bool hitCatch = false;
    try {
      await repository.fetchSongs();
    } catch (error) {
      hitCatch = true;
    }
    expect(hitCatch, isTrue);
  });
}