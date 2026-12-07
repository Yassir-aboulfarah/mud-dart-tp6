import 'thing.dart';

abstract class MudException implements Exception {

final String message;
MudException(this.message);

@override
String toString() => message;

}

class ThingNotFoundException extends MudException {
  
ThingNotFoundException(Thing thing)
: super("$thing n'est pas dans la boite");

}

class BoxClosedException extends MudException {

  BoxClosedException(Thing thing)
  :super("$thing la boite est fermer" );
}

class NoRoomException extends MudException {
  NoRoomException(Thing thing)
  :super("$thing il y a plus d'espace dans la boites" );
}