
import 'package:flutter/material.dart';

import '../modeli/stavka.dart';
import '../validatori.dart';

class EkranObrasca extends StatefulWidget {
  const EkranObrasca({super.key, this.stavka});

  final Stavka? stavka;

  @override
  State<EkranObrasca> createState() => _EkranObrascaState();
}

class _EkranObrascaState extends State<EkranObrasca> {
  final _formKey = GlobalKey<FormState>();

  final _naslovController = TextEditingController();
  final _opisController = TextEditingController();
  final _minuteController = TextEditingController();

  Kategorija _kategorija = Kategorija.skola;
  bool _gotovo = false;

  @override
  void initState() {
    super.initState();

    if (widget.stavka != null) {
      _naslovController.text = widget.stavka!.naslov;
      _opisController.text = widget.stavka!.opis;
      _minuteController.text =
          widget.stavka!.minute.toString();
      _kategorija = widget.stavka!.kategorija;
      _gotovo = widget.stavka!.gotovo;
    }
  }

  @override
  void dispose() {
    _naslovController.dispose();
    _opisController.dispose();
    _minuteController.dispose();
    super.dispose();
  }

  void _spremi() {
    if (_formKey.currentState!.validate()) {
      final novaStavka = Stavka(
        id: widget.stavka?.id ??
            DateTime.now().millisecondsSinceEpoch,
        naslov: _naslovController.text.trim(),
        opis: _opisController.text.trim(),
        minute: int.parse(_minuteController.text),
        kategorija: _kategorija,
        gotovo: _gotovo,
      );

      Navigator.pop(context, novaStavka);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.stavka == null
              ? "Novi zadatak"
              : "Uredi zadatak",
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _naslovController,
              decoration: const InputDecoration(
                labelText: "Naslov zadatka",
                border: OutlineInputBorder(),
              ),
              validator: provjeriNaslov,
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: _opisController,
              decoration: const InputDecoration(
                labelText: "Opis zadatka",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: provjeriOpis,
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: _minuteController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Trajanje u minutama",
                border: OutlineInputBorder(),
              ),
              validator: provjeriMinute,
            ),

            const SizedBox(height: 12),

            const Text("Kategorija"),

            DropdownButtonFormField<Kategorija>(
              initialValue: _kategorija,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: Kategorija.skola,
                  child: Text("Škola"),
                ),
                DropdownMenuItem(
                  value: Kategorija.slobodnoVrijeme,
                  child: Text("Slobodno vrijeme"),
                ),
                DropdownMenuItem(
                  value: Kategorija.ostalo,
                  child: Text("Ostalo"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  if (value != null) {
                    _kategorija = value;
                  }
                });
              },
            ),

            const SizedBox(height: 12),

            CheckboxListTile(
              title: const Text("Zadatak je gotov"),
              value: _gotovo,
              onChanged: (value) {
                setState(() {
                  _gotovo = value ?? false;
                });
              },
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    _naslovController.clear();
                    _opisController.clear();
                    _minuteController.clear();
                  },
                  icon: const Icon(Icons.clear),
                  label: const Text("Očisti"),
                ),

                const SizedBox(width: 12),

                FilledButton(
                  onPressed: _spremi,
                  child: const Text("Spremi"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
