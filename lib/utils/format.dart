/// 1000000 -> "1.000.000"
String formatNumber(int n) => n
    .toString()
    .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');

/// Data API sering berisi "unknown" / "N/A" -> tampilkan teks yang ramah.
String orUnknown(String s) {
  final t = s.trim();
  final l = t.toLowerCase();
  return (t.isEmpty || l == 'unknown' || l == 'n/a') ? 'tidak diketahui' : t;
}

String formatGender(String g) {
  switch (g.trim().toLowerCase()) {
    case 'male':
      return 'Laki-laki';
    case 'female':
      return 'Perempuan';
    case 'hermaphrodite':
      return 'Hermafrodit';
    default:
      return 'tidak diketahui';
  }
}

/// "19BBY" -> "19 BBY" (BBY/ABY = sebelum/sesudah Pertempuran Yavin).
String formatBirthYear(String y) {
  final m = RegExp(r'^([\d.]+)(BBY|ABY)$').firstMatch(y.trim());
  if (m != null) return '${m[1]} ${m[2]}';
  return orUnknown(y);
}
