import 'package:flutter/material.dart';
import '../models/person.dart';
import '../models/planet.dart';
import '../services/person_service.dart';
import '../utils/format.dart';

class ResidentPage extends StatefulWidget {
  final Planet planet;
  const ResidentPage({super.key, required this.planet});

  @override
  State<ResidentPage> createState() => _ResidentPageState();
}

class _ResidentPageState extends State<ResidentPage> {
  late Future<List<Person>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = PersonService().fetchResidents(widget.planet.residentUrls);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Penduduk ${widget.planet.name}')),
      body: FutureBuilder<List<Person>>(
        future: _future,
        builder: (context, snap) {
          // Kondisi 1: Loading
          if (snap.connectionState != ConnectionState.done) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Memuat data tokoh...'),
                ],
              ),
            );
          }
          // Kondisi 2: Error
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48),
                    const SizedBox(height: 12),
                    Text('Gagal memuat data tokoh.\n${snap.error}',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(_load),
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }
          // Kondisi 3: Success
          return _ResidentList(people: snap.data!);
        },
      ),
    );
  }
}

class _ResidentList extends StatelessWidget {
  final List<Person> people;
  const _ResidentList({required this.people});

  Person? _top(int? Function(Person) key) {
    final valid = people.where((p) => key(p) != null).toList();
    if (valid.isEmpty) return null;
    valid.sort((a, b) => key(b)!.compareTo(key(a)!));
    return valid.first;
  }

  String _cm(int? v) => v == null ? 'tidak diketahui' : '$v cm';
  String _kg(int? v) => v == null ? 'tidak diketahui' : '$v kg';

  @override
  Widget build(BuildContext context) {
    final tallest = _top((p) => p.height);
    final heaviest = _top((p) => p.mass);
    final heights =
        people.where((p) => p.height != null).map((p) => p.height!).toList();
    final avg = heights.isEmpty
        ? null
        : (heights.reduce((a, b) => a + b) / heights.length).round();

    final tallestText =
        tallest == null ? '-' : '${tallest.name} (${tallest.height} cm)';
    final heaviestText =
        heaviest == null ? '-' : '${heaviest.name} (${heaviest.mass} kg)';
    final avgText = avg == null ? '-' : '$avg cm';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ringkasan',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('Jumlah tokoh: ${people.length}'),
                Text('Tertinggi: $tallestText'),
                Text('Terberat: $heaviestText'),
                Text('Rata-rata tinggi: $avgText'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...people.map(_tile),
      ],
    );
  }

  Widget _tile(Person p) {
    return Card(
      child: ExpansionTile(
        leading: CircleAvatar(child: Text(p.name.isEmpty ? '?' : p.name[0])),
        title: Text(p.name),
        subtitle: Text('Tinggi: ${_cm(p.height)} • Massa: ${_kg(p.mass)}'),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        expandedAlignment: Alignment.centerLeft,
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Jenis kelamin: ${formatGender(p.gender)}'),
          Text('Tahun lahir: ${formatBirthYear(p.birthYear)}'),
          Text('Warna rambut: ${orUnknown(p.hairColor)}'),
          Text('Warna kulit: ${orUnknown(p.skinColor)}'),
          Text('Warna mata: ${orUnknown(p.eyeColor)}'),
          Text('Muncul di ${p.filmCount} film'),
          Text('Pesawat: ${p.starshipCount} • Kendaraan: ${p.vehicleCount}'),
        ],
      ),
    );
  }
}
