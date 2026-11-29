import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:faddompet/shared/helpers/category_icon_mapper.dart';

void main() {
  test('icon choices have no duplicates', () {
    expect(categoryIconChoices.toSet().length, categoryIconChoices.length);
  });

  test('every icon choice is mapped to an icon', () {
    for (final key in categoryIconChoices) {
      // Nama yang tidak dikenal memaksa pencarian lewat kunci saja. Jika kunci
      // tidak dipetakan, hasilnya jatuh ke ikon kategori umum.
      final icon = categoryIconFromKey(key, name: 'zzz-tidak-dikenal');

      if (key == 'generic') {
        expect(icon, Icons.category_rounded);
      } else {
        expect(icon, isNot(Icons.category_rounded), reason: key);
      }
    }
  });

  test('the automatic key falls back to the name', () {
    expect(
      categoryIconFromKey('category', name: 'Makanan'),
      categoryIconFromKey('food'),
    );
  });
}
