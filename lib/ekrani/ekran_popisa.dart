
import 'package:flutter/material.dart';

import '../modeli/stavka.dart';
import '../widgeti/prikaz_stavke.dart';
import 'ekran_obrasca.dart';

class EkranPopisa extends StatefulWidget {
  const EkranPopisa({super.key});

  @override
  State<EkranPopisa> createState() => _EkranPopisaState();
}

class _EkranPopisaState extends State<EkranPopisa> {
  final List<Stavka> _stavke = [
    Stavka(
      id: 1,
      naslov: "Napisati zadaću",
      opis: "Riješiti zadatke iz matematike",
      minute: 30,
      kategorija: Kategorija.skola,
      gotovo: false,
    ),
    Stavka(
      id: 2,
      naslov: "Pročitati knjigu",
      opis: "Pročitati jedno poglavlje",
      minute: 20,
      kategorija: Kategorija.slobodnoVrijeme,
      gotovo: true,
    ),
    Stavka(
      id: 3,
      naslov: "Naučiti Flutter",
      opis: "Ponoviti gradivo s nastave",
      minute: 60,
      kategorija: Kategorija.skola,
      gotovo: false,
    ),
  ];

  String _query = "";

  void _otvoriObrazac([Stavka? stavka]) async {
    final rezultat = await Navigator.push<Stavka>(
      context,
      MaterialPageRoute(
        builder: (context) => EkranObrasca(
          stavka: stavka,
        ),
      ),
    );

    if (rezultat != null) {
      setState(() {
        if (stavka == null) {
          _stavke.add(rezultat);
        } else {
          final index = _stavke.indexWhere(
            (element) => element.id == rezultat.id,
          );

          if (index != -1) {
            _stavke[index] = rezultat;
          }
        }
      });
    }
  }

  void _promijeniStanje(Stavka stavka) {
    setState(() {
      final index = _stavke.indexWhere(
        (element) => element.id == stavka.id,
      );

      if (index != -1) {
        _stavke[index] = Stavka(
          id: stavka.id,
          naslov: stavka.naslov,
          opis: stavka.opis,
          minute: stavka.minute,
          kategorija: stavka.kategorija,
          gotovo: !stavka.gotovo,
        );
      }
    });
  }

  void _obrisiStavku(Stavka stavka, int index) {
    setState(() {
      _stavke.remove(stavka);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Obrisano: ${stavka.naslov}"),
        action: SnackBarAction(
          label: "Poništi",
          onPressed: () {
            setState(() {
              _stavke.insert(
                index.clamp(0, _stavke.length).toInt(),
                stavka,
              );
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final found = _stavke
        .where(
          (stavka) => stavka.naslov
              .toLowerCase()
              .contains(_query.toLowerCase()),
        )
        .toList();

    final gotovo = _stavke
        .where((stavka) => stavka.gotovo)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Moj popis zadataka"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _otvoriObrazac(),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: "Traži zadatak",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),

          Text("Gotovo: $gotovo / ${_stavke.length}"),

          const SizedBox(height: 12),

          Expanded(
            child: ListView(
              children: [
                for (final stavka in found)
                  Dismissible(
                    key: ValueKey(stavka.id),
                    direction: DismissDirection.endToStart,

                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
                      ),
                    ),

                    onDismissed: (direction) {
                      final index = _stavke.indexOf(stavka);
                      _obrisiStavku(stavka, index);
                    },

                    child: PrikazStavke(
                      stavka: stavka,

                      onTap: () {
                        _promijeniStanje(stavka);
                      },

                      onLongPress: () {
                        _otvoriObrazac(stavka);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
