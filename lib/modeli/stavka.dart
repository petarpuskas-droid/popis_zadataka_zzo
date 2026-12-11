
enum Kategorija {
  skola,
  slobodnoVrijeme,
  ostalo,
}

class Stavka {
  Stavka({
    required this.id,
    required this.naslov,
    required this.opis,
    required this.minute,
    required this.kategorija,
    required this.gotovo,
  });

  final int id;
  final String naslov;
  final String opis;
  final int minute;
  final Kategorija kategorija;
  final bool gotovo;
}
