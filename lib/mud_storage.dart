import 'dart:convert';
import 'dart:io';

import 'box.dart';

/// Sauvegarde et chargement des boites dans un fichier JSON.
class MudStorage {
  final String path;

  MudStorage(this.path);

  /// Écrit les boites dans le fichier, en JSON lisible par un humain.
  void save(List<Box> boxes) {
    final data = boxes.map((b) => b.toJson()).toList();
    File(path).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data));
  }

  /// Relit les boites enregistrées dans le fichier.
  /// Renvoie une liste vide si le fichier n'existe pas encore.
  /// Lève une [FormatException] si le fichier n'est pas une liste de boites.
  List<Box> load() {
    final file = File(path);
    if (!file.existsSync()) return [];

    final data = jsonDecode(file.readAsStringSync());
    if (data is! List) {
      throw FormatException('la sauvegarde doit être une liste de boites');
    }

    final boxes = <Box>[];
    for (final item in data) {
      if (item is! Map<String, dynamic>) {
        throw FormatException('boite incorrecte : $item');
      }
      boxes.add(Box.fromJson(item));
    }
    return boxes;
  }
}
