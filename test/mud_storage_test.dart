import 'dart:io';

import 'package:mud/box.dart';
import 'package:mud/mud_storage.dart';
import 'package:mud/thing.dart';
import 'package:test/test.dart';

void main() {
  late Directory dossier;
  late String chemin;

  setUp(() {
    dossier = Directory.systemTemp.createTempSync('mud_test_');
    chemin = '${dossier.path}/mud.json';
  });

  tearDown(() {
    dossier.deleteSync(recursive: true);
  });

  test('save crée le fichier', () {
    MudStorage(chemin).save([Box()]);
    expect(File(chemin).existsSync(), isTrue);
  });

  test('save puis load redonnent les mêmes boites', () {
    final coffre = Box(capacity: 5);
    coffre.add(Thing('épée', volume: 3));
    final sac = Box(open: false);
    sac.add(Thing('carte au trésor'));
    final boxes = [coffre, sac];

    final storage = MudStorage(chemin);
    storage.save(boxes);
    final relues = storage.load();

    expect(
      relues.map((b) => b.toJson()).toList(),
      equals(boxes.map((b) => b.toJson()).toList()),
    );
  });

  test("load renvoie une liste vide si le fichier n'existe pas", () {
    expect(MudStorage(chemin).load(), isEmpty);
  });

  test('load lève une FormatException si le JSON est mal formé', () {
    File(chemin).writeAsStringSync('[ { "open": true, ');
    expect(() => MudStorage(chemin).load(), throwsFormatException);
  });

  test("load lève une FormatException si le JSON n'est pas une liste", () {
    File(chemin).writeAsStringSync('{"open": true}');
    expect(() => MudStorage(chemin).load(), throwsFormatException);
  });

  test("load lève une FormatException si la liste ne contient pas des boites",
      () {
    File(chemin).writeAsStringSync('[1, 2, 3]');
    expect(() => MudStorage(chemin).load(), throwsFormatException);
  });
}
