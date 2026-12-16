import 'package:flutter/material.dart';
import '../core/constants/burundi_locations.dart';
import 'dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  final bool isKirundi;
  const RegisterScreen({super.key, required this.isKirundi});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedProvince = 'Bujumbura Mairie';
  String _selectedCommune = 'Mukaza';
  bool _isAvailable = true;
  bool _consentGiven = false;

  @override
  Widget build(BuildContext context) {
    final communes = burundiProvinces[_selectedProvince] ?? [];
    if (!communes.contains(_selectedCommune) && communes.isNotEmpty) {
      _selectedCommune = communes.first;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isKirundi ? 'Kwiyandikisha (O−)' : 'Inscription Donneur O−'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                widget.isKirundi
                    ? 'Iyi porogaramu igenewe gusa abafise umurwi w’amaraso O− (Rhésus négatif).'
                    : 'Ce réseau est exclusivement réservé aux donneurs volontaires de groupe sanguin O−.',
                style: const TextStyle(color: Color(0xFFC62828), fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Amazina yose' : 'Nom et Prénom',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.person),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? (widget.isKirundi ? 'Shiramwo amazina yawe' : 'Veuillez saisir votre nom')
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Inomero ya terefone (+257...)' : 'Téléphone (+257...)',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.phone),
              ),
              validator: (v) => (v == null || v.trim().length < 8)
                  ? (widget.isKirundi ? 'Inomero ntishitse' : 'Numéro invalide')
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _selectedProvince,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Intara (Province)' : 'Province',
                border: const OutlineInputBorder(),
              ),
              items: burundiProvinces.keys
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedProvince = val;
                    _selectedCommune = burundiProvinces[val]!.first;
                  });
                }
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _selectedCommune,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Komine (Commune)' : 'Commune',
                border: const OutlineInputBorder(),
              ),
              items: communes
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedCommune = val);
              },
            ),
            const SizedBox(height: 14),
            SwitchListTile(
              title: Text(widget.isKirundi ? 'Ndaboneka ubu' : 'Je suis actuellement disponible'),
              subtitle: Text(widget.isKirundi
                  ? 'Nshobora kuronswa akamo kihutirwa'
                  : 'Je peux recevoir les alertes de mon secteur'),
              value: _isAvailable,
              activeColor: const Color(0xFFC62828),
              onChanged: (val) => setState(() => _isAvailable = val),
            ),
            CheckboxListTile(
              value: _consentGiven,
              activeColor: const Color(0xFFC62828),
              onChanged: (val) => setState(() => _consentGiven = val ?? false),
              title: Text(
                widget.isKirundi
                    ? 'Nemeye ku bushake bwanje ko amakuru yanje akoreshwa mu gufasha abarwayi bakeneye amaraso O−.'
                    : 'J’accepte volontairement que mes informations soient utilisées pour la coordination des dons de sang O−.',
                style: const TextStyle(fontSize: 13),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC62828),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                if (!_consentGiven) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(widget.isKirundi
                          ? 'Banza wemeze ko uvyemeye ku bushake'
                          : 'Veuillez cocher la case de consentement'),
                    ),
                  );
                  return;
                }
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DashboardScreen(
                      donorName: _nameController.text.trim(),
                      province: _selectedProvince,
                      commune: _selectedCommune,
                      isAvailable: _isAvailable,
                      isKirundi: widget.isKirundi,
                    ),
                  ),
                  (route) => false,
                );
              },
              child: Text(
                widget.isKirundi ? 'Emeza kwiyandikisha' : 'Valider mon inscription',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
