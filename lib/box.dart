import 'exceptions.dart';
import 'thing.dart';

/// Une boite qui peut contenir des choses.
class Box {
  final List<Thing> _contents = [];
  bool _open;

  /// Capacité de la boite : `null` signifie « capacité illimitée ».
  int? capacity;

  Box({bool open = true, this.capacity}) : _open = open;

  /// Reconstruit une boite et son contenu à partir de son JSON.
  /// Clés absentes : ouverte, capacité illimitée, vide.
  /// Lève une [FormatException] si une valeur n'a pas le bon type.
  factory Box.fromJson(Map<String, dynamic> json) {
    final open = json['open'] ?? true;
    final capacity = json['capacity'];
    final contents = json['contents'] ?? [];
    if (open is! bool || (capacity != null && capacity is! int) || contents is! List) {
      throw FormatException('boite incorrecte : $json');
    }
    final box = Box(open: open, capacity: capacity as int?);
    for (final item in contents) {
      if (item is! Map<String, dynamic>) {
        throw FormatException('chose incorrecte : $item');
      }
      box.add(Thing.fromJson(item));
    }
    return box;
  }

  void add(Thing thing) => _contents.add(thing);

  bool contains(Thing thing) => _contents.contains(thing);

  /// Retire [thing] de la boite.
  /// Lève une [ThingNotFoundException] si elle n'y était pas.
  void remove(Thing thing) {
    if (!_contents.remove(thing)) {
      throw ThingNotFoundException(thing);
    }
  }

  bool get isOpen => _open;

  void open() => _open = true;

  void close() => _open = false;

  String actionLook() {
    if (!isOpen) return 'la boite est fermee';
    final names = _contents.map((t) => t.name).join(', ');
    return 'la boite contient: $names';
  }

  /// Volume total occupé par les choses de la boite.
  int get usedVolume => _contents.fold(0, (sum, t) => sum + t.volume);

  bool hasRoomFor(Thing thing) {
    final cap = capacity;
    if (cap == null) return true;
    return usedVolume + thing.volume <= cap;
  }

  /// Ajoute [thing] dans la boite.
  /// Lève une [BoxClosedException] si la boite est fermée,
  /// et une [NoRoomException] s'il n'y a pas assez de place.
  void actionAdd(Thing thing) {
    if (!isOpen) throw BoxClosedException();
    if (!hasRoomFor(thing)) throw NoRoomException(thing);
    add(thing);
  }

  /// Cherche une chose par son nom. Renvoie `null` si rien ne porte ce nom.
  /// Lève une [BoxClosedException] si la boite est fermée.
  Thing? find(String name) {
    if (!isOpen) throw BoxClosedException();
    return _contents.where((t) => t.hasName(name)).firstOrNull;
  }

  Map<String, dynamic> toJson() => {
        'open': _open,
        'capacity': capacity,
        'contents': _contents.map((t) => t.toJson()).toList(),
      };
}
