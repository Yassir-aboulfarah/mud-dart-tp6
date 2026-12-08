/// Une chose que l'on peut ranger dans une boite.
class Thing {
  String name;
  final int volume;

  Thing(this.name, {this.volume = 0});

  /// Reconstruit une chose à partir de son JSON.
  /// Le volume est facultatif (0 par défaut).
  /// Lève une [FormatException] si le nom ou le volume sont incorrects.
  factory Thing.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    if (name is! String) {
      throw FormatException('chose sans nom : $json');
    }
    final volume = json['volume'] ?? 0;
    if (volume is! int) {
      throw FormatException('volume incorrect : $json');
    }
    return Thing(name, volume: volume);
  }

  bool hasName(String name) => this.name == name;

  Map<String, dynamic> toJson() => {'name': name, 'volume': volume};

  @override
  String toString() => name;
}
