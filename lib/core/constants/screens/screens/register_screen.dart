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
  final _phoneController = TextEditingController(text: '+257 ');
  final _collineController = TextEditingController();

  String? _selectedProvince;
  String? _selectedCommune;
  bool _isAvailable = true;
  bool _consentAccepted = false;

  @override
  Widget build(BuildContext context) {
    final provinces = BurundiLocations.provincesAndCommunes.keys.toList();
    final communes = _selectedProvince != null
        ? BurundiLocations.provincesAndCommunes[_selectedProvince]!
        : <String>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isKirundi ? 'Kwiyandikisha (O−)' : 'Créer mon compte donneur'),
        backgroundColor: const Color(0xFFC62828),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.bloodtype, color: Color(0xFFC62828), size: 30),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.isKirundi
                          ? 'Umurwi w’amaraso wemejwe : O Rhésus négatif (O−)'
                          : 'Groupe sanguin ciblé : O Rhésus négatif (O−)',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFC62828)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Izina n’iritazirano' : 'Nom et prénom',
                hintText: 'Ex. : Iradukunda Olivier',
                border: const OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Champ obligatoire' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Inomero ya terefone' : 'Numéro de téléphone',
                border: const OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.length < 12) ? 'Numéro burundais invalide' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedProvince,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Intara (Province)' : 'Province',
                border: const OutlineInputBorder(),
              ),
              items: provinces.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (val) => setState(() {
                _selectedProvince = val;
                _selectedCommune = null;
              }),
              validator: (v) => v == null ? 'Sélectionnez une province' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCommune,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Komine (Commune)' : 'Commune',
                border: const OutlineInputBorder(),
              ),
              items: communes.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (val) => setState(() => _selectedCommune = val),
              validator: (v) => v == null ? 'Sélectionnez une commune' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _collineController,
              decoration: InputDecoration(
                labelText: widget.isKirundi ? 'Umusozi canke karitiye' : 'Colline ou quartier',
                border: const OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Champ obligatoire' : null,
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: Text(widget.isKirundi
                  ? 'Ndashobora guhamagarwa mu gihe bikenewe'
                  : 'Je souhaite être contacté en cas de besoin'),
              value: _isAvailable,
              activeColor: const Color(0xFFC62828),
              onChanged: (val) => setState(() => _isAvailable = val),
            ),
            CheckboxListTile(
              value: _consentAccepted,
              activeColor: const Color(0xFFC62828),
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                widget.isKirundi
                    ? 'Nemeye ko amakuru yanje akoreshwa mu rutonde rw’abatangamaraso no kumenyeshwa igihe hari ukeneye amaraso.'
                    : 'J’accepte que mes informations soient utilisées pour la gestion du registre de donneurs et les alertes de mobilisation.',
                style: const TextStyle(fontSize: 13),
              ),
              onChanged: (val) => setState(() => _consentAccepted = val ?? false),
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
                if (_formKey.currentState!.validate() && _consentAccepted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DashboardScreen(
                        donorName: _nameController.text.trim(),
                        province: _selectedProvince!,
                        commune: _selectedCommune!,
                        isAvailable: _isAvailable,
                        isKirundi: widget.isKirundi,
                      ),
                    ),
                  );
                } else if (!_consentAccepted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Veuillez accepter le consentement pour continuer.')),
                  );
                }
              },
              child: Text(
                widget.isKirundi ? 'Kwemeza iyandikwa' : 'Créer mon compte donneur',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
