import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_golge_perdesi/oyun_golge_perdesi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(golgePerdesiConfig.title.length, 33);
    expect(golgePerdesiConfig.tagline.length, 33);
    for (final s in golgePerdesiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(golgePerdesiConfig.gameId, golgePerdesiId);
    expect(golgePerdesiRules.gameId, golgePerdesiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(golgePerdesiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: golgePerdesiId, optionalMechanics: golgePerdesiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(golgePerdesiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
