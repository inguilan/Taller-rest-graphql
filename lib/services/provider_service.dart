import 'dart:math';

import '../models/provider.dart';

class ProviderService {
  final Random _rng = Random();

  Future<List<ProviderModel>> fetchAll() async {
    await Future.delayed(const Duration(milliseconds: 400));
    final List<ProviderModel> list = List.generate(6, (i) {
      final id = i + 1;
      return ProviderModel(
        id: id,
        name: 'Proveedor #$id',
        category: [
          'Plomería',
          'Electricidad',
          'Limpieza',
          'Jardinería',
        ][id % 4],
        bio:
            'Profesional con experiencia en servicios locales. Disponible según agenda.',
        avatarUrl: 'https://randomuser.me/api/portraits/men/${20 + id}.jpg',
        rating: 3.5 + _rng.nextDouble() * 1.5,
      );
    });
    return list;
  }

  Future<ProviderModel?> getById(int id) async {
    final all = await fetchAll();
    try {
      return all.firstWhere((p) => p.id == id);
    } catch (_) {
      return all.isNotEmpty ? all[0] : null;
    }
  }
}
