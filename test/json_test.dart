import 'package:mud/box.dart';
import 'package:mud/thing.dart';
import 'package:test/test.dart';

void main() {
  group('Thing : JSON', () {
    test('Thing.toJson', () {
      final t = Thing('épée', volume: 3);
      expect(t.toJson(), equals({'name': 'épée', 'volume': 3}));
    });

    test('Thing.fromJson', () {
      final t = Thing.fromJson({'name': 'épée', 'volume': 3});
      expect(t.name, equals('épée'));
      expect(t.volume, equals(3));
    });

    test('le volume est facultatif (0 par défaut)', () {
      expect(Thing.fromJson({'name': 'épée'}).volume, equals(0));
    });

    test('FormatException si le nom manque', () {
      expect(() => Thing.fromJson({'volume': 3}), throwsFormatException);
    });

    test("FormatException si le nom n'est pas une chaîne", () {
      expect(() => Thing.fromJson({'name': 42}), throwsFormatException);
    });

    test("FormatException si le volume n'est pas un entier", () {
      expect(
        () => Thing.fromJson({'name': 'épée', 'volume': 'trois'}),
        throwsFormatException,
      );
    });
  });

  group('Box : JSON', () {
    test('Box.toJson avec son contenu', () {
      final b = Box(capacity: 5);
      b.add(Thing('épée', volume: 3));
      expect(
        b.toJson(),
        equals({
          'open': true,
          'capacity': 5,
          'contents': [
            {'name': 'épée', 'volume': 3},
          ],
        }),
      );
    });

    test('une boite illimitée a "capacity": null', () {
      expect(Box().toJson()['capacity'], isNull);
    });

    test('Box.fromJson reconstruit la boite et son contenu', () {
      final b = Box.fromJson({
        'open': false,
        'capacity': 5,
        'contents': [
          {'name': 'épée', 'volume': 3},
        ],
      });
      expect(b.isOpen, isFalse);
      expect(b.capacity, equals(5));
      expect(b.usedVolume, equals(3));
    });

    test('clés absentes : ouverte, capacité illimitée, vide', () {
      final b = Box.fromJson({});
      expect(b.isOpen, isTrue);
      expect(b.capacity, isNull);
      expect(b.actionLook(), equals('la boite contient: '));
    });

    test('FormatException si open n\'est pas un booléen', () {
      expect(() => Box.fromJson({'open': 'oui'}), throwsFormatException);
    });

    test("FormatException si capacity n'est pas un entier", () {
      expect(() => Box.fromJson({'capacity': '5'}), throwsFormatException);
    });

    test("FormatException si contents n'est pas une liste", () {
      expect(() => Box.fromJson({'contents': 'épée'}), throwsFormatException);
    });

    test('FormatException si une chose du contenu est incorrecte', () {
      expect(
        () => Box.fromJson({
          'contents': [
            {'volume': 3},
          ],
        }),
        throwsFormatException,
      );
    });

    test('aller-retour toJson / fromJson', () {
      final b = Box(open: false, capacity: 10);
      b.add(Thing('épée', volume: 3));
      b.add(Thing('potion', volume: 1));
      final copie = Box.fromJson(b.toJson());
      expect(copie.toJson(), equals(b.toJson()));
    });
  });
}
