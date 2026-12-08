import 'thing.dart';

/// Classe mère de toutes les erreurs du MUD.
abstract class MudException implements Exception {
  final String message;

  MudException(this.message);

  @override
  String toString() => message;
}

/// Levée quand on retire une chose absente de la boite.
class ThingNotFoundException extends MudException {
  ThingNotFoundException(Thing thing) : super("$thing n'est pas dans la boite");
}

/// Levée quand on agit sur une boite fermée.
class BoxClosedException extends MudException {
  BoxClosedException() : super('la boite est fermee');
}

/// Levée quand une chose ne rentre pas dans la boite.
class NoRoomException extends MudException {
  NoRoomException(Thing thing) : super('pas assez de place pour ${thing.name}');
}
