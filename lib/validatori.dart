
String? provjeriNaslov(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Unesite naslov zadatka.";
  }

  if (value.trim().length < 3) {
    return "Naslov mora imati barem 3 znaka.";
  }

  return null;
}

String? provjeriOpis(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Unesite opis zadatka.";
  }

  return null;
}

String? provjeriMinute(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Unesite trajanje zadatka.";
  }

  final minute = int.tryParse(value);

  if (minute == null) {
    return "Unesite broj.";
  }

  if (minute < 1 || minute > 600) {
    return "Trajanje mora biti od 1 do 600 minuta.";
  }

  return null;
}
