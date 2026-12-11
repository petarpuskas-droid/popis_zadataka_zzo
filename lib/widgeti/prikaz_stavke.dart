
import 'package:flutter/material.dart';

import '../modeli/stavka.dart';

class PrikazStavke extends StatelessWidget {
  const PrikazStavke({
    super.key,
    required this.stavka,
    required this.onTap,
    required this.onLongPress,
  });

  final Stavka stavka;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        stavka.gotovo
            ? Icons.check_circle
            : Icons.circle_outlined,
        color: stavka.gotovo
            ? Colors.green
            : Colors.grey,
      ),

      title: Text(
        stavka.naslov,
        style: TextStyle(
          decoration: stavka.gotovo
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),

      subtitle: Text(
        "${stavka.opis}\n"
        "${stavka.minute} min | ${stavka.kategorija.name}",
      ),

      isThreeLine: true,

      trailing: const Icon(Icons.edit),

      onTap: onTap,
      onLongPress: onLongPress,
    );
  }
}
