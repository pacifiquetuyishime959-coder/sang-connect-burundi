import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  final String donorName;
  final String province;
  final String commune;
  final bool isAvailable;
  final bool isKirundi;

  const DashboardScreen({
    super.key,
    required this.donorName,
    required this.province,
    required this.commune,
    required this.isAvailable,
    required this.isKirundi,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late bool _available;

  @override
  void initState() {
    super.initState();
    _available = widget.isAvailable;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SANG' CONNECT"),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFFFFEBEE),
                    child: const Text(
                      'O−',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFC62828)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.isKirundi ? 'Murakaza neza, ${widget.donorName}' : 'Bienvenue, ${widget.donorName}',
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text('${widget.province} · ${widget.commune}', style: const TextStyle(color: Colors.black54)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            widget.isKirundi ? 'Profil irindiriye kwemezwa' : 'Profil enregistré · En attente de vérification',
                            style: TextStyle(fontSize: 11, color: Colors.amber.shade900, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: SwitchListTile(
              title: Text(
                _available
                    ? (widget.isKirundi ? 'Ndaboneka (Disponible)' : 'Statut : Disponible')
                    : (widget.isKirundi ? 'Sindaboneka ubu' : 'Statut : Temporairement indisponible'),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(widget.isKirundi
                  ? 'Hindura hano igihe utashobora gutanga amaraso'
                  : 'Désactivez temporairement si vous avez donné récemment'),
              value: _available,
              activeColor: Colors.green,
              onChanged: (val) => setState(() => _available = val),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.isKirundi ? 'Akamo kihutirwa (Alertes en cours)' : 'Appels aux donneurs O− en cours',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            color: const Color(0xFFFFF8F8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFC62828), width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.campaign, color: Color(0xFFC62828)),
                      const SizedBox(width: 8),
                      Text(
                        'APPEL O− · ${widget.province.toUpperCase()}',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFC62828)),
                      ),
                      const Spacer(),
                      const Chip(
                        label: Text('Démo', style: TextStyle(fontSize: 11)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Une structure de santé autorisée recherche des donneurs volontaires de groupe O−.',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Zone : ${widget.province} · ${widget.commune}\nCentre : CNTS / Hôpital autorisé',
                    style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Je suis disponible'),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Merci pour votre solidarité'),
                                content: const Text(
                                  'Veuillez vous présenter au centre de collecte indiqué muni de votre pièce d’identité. Un professionnel de santé effectuera le contrôle médical préalable.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Compris'),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () {},
                        child: const Text('Pas disponible'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
