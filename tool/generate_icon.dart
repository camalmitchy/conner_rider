// dart run tool/generate_icon.dart
import 'dart:io';
import 'dart:typed_data';
import 'dart:math' as math;

void main() async {
  const size = 1024;
  final pixels = Uint8List(size * size * 4);

  // Full coral-orange: #E8593C
  const bgR = 0xE8, bgG = 0x59, bgB = 0x3C;
  const wR = 0xFF, wG = 0xFF, wB = 0xFF;
  const dR = 0xCC, dG = 0x3A, dB = 0x1E; // darker orange for depth

  final cx = size / 2.0;
  final cy = size / 2.0;
  final r = size / 2.0;

  // Squircle background — full orange
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final dx = (x - cx) / r;
      final dy = (y - cy) / r;
      if (math.pow(dx.abs(), 4) + math.pow(dy.abs(), 4) <= 1.0) {
        _set(pixels, size, x, y, bgR, bgG, bgB, 255);
      }
    }
  }

  // Subtle depth circle
  _circle(
    pixels,
    size,
    cx.round(),
    cy.round(),
    (size * 0.38).round(),
    dR,
    dG,
    dB,
    70,
  );

  // White motorbike
  _bike(pixels, size, cx, cy);

  // White pill label at bottom
  _roundRect(
    pixels,
    size,
    (cx - size * 0.16).round(),
    (cy + size * 0.28).round(),
    (size * 0.32).round(),
    (size * 0.09).round(),
    12,
    wR,
    wG,
    wB,
    230,
  );

  final png = _png(pixels, size, size);
  await File('assets/icon/app_icon.png').writeAsBytes(png);
  print('Done: ${png.length} bytes');
}

void _bike(Uint8List p, int size, double cx, double cy) {
  const r = 0xFF, g = 0xFF, b = 0xFF;
  // Rear wheel
  _strokeCircle(
    p,
    size,
    (cx - size * 0.18).round(),
    (cy + size * 0.06).round(),
    (size * 0.13).round(),
    20,
    r,
    g,
    b,
    255,
  );
  // Front wheel
  _strokeCircle(
    p,
    size,
    (cx + size * 0.2).round(),
    (cy + size * 0.06).round(),
    (size * 0.13).round(),
    20,
    r,
    g,
    b,
    255,
  );
  // Seat tube
  _line(
    p,
    size,
    (cx - size * 0.04).round(),
    (cy - size * 0.08).round(),
    (cx - size * 0.18).round(),
    (cy + size * 0.06).round(),
    (size * 0.026).round(),
    r,
    g,
    b,
    255,
  );
  // Top tube
  _line(
    p,
    size,
    (cx - size * 0.04).round(),
    (cy - size * 0.08).round(),
    (cx + size * 0.08).round(),
    (cy - size * 0.12).round(),
    (size * 0.024).round(),
    r,
    g,
    b,
    255,
  );
  // Down tube
  _line(
    p,
    size,
    (cx - size * 0.04).round(),
    (cy - size * 0.08).round(),
    (cx + size * 0.2).round(),
    (cy + size * 0.06).round(),
    (size * 0.024).round(),
    r,
    g,
    b,
    255,
  );
  // Handlebar
  _line(
    p,
    size,
    (cx + size * 0.14).round(),
    (cy - size * 0.12).round(),
    (cx + size * 0.22).round(),
    (cy - size * 0.04).round(),
    (size * 0.022).round(),
    r,
    g,
    b,
    255,
  );
  // Seat
  _roundRect(
    p,
    size,
    (cx - size * 0.15).round(),
    (cy - size * 0.14).round(),
    (size * 0.16).round(),
    (size * 0.05).round(),
    6,
    r,
    g,
    b,
    255,
  );
  // Engine
  _roundRect(
    p,
    size,
    (cx - size * 0.02).round(),
    (cy - size * 0.04).round(),
    (size * 0.12).round(),
    (size * 0.1).round(),
    8,
    r,
    g,
    b,
    210,
  );
  // Exhaust
  _line(
    p,
    size,
    (cx - size * 0.02).round(),
    (cy + size * 0.05).round(),
    (cx - size * 0.2).round(),
    (cy + size * 0.05).round(),
    (size * 0.016).round(),
    r,
    g,
    b,
    180,
  );
}

void _set(Uint8List p, int sz, int x, int y, int r, int g, int b, int a) {
  if (x < 0 || x >= sz || y < 0 || y >= sz) return;
  final i = (y * sz + x) * 4;
  p[i] = r;
  p[i + 1] = g;
  p[i + 2] = b;
  p[i + 3] = a;
}

bool _has(Uint8List p, int sz, int x, int y) {
  if (x < 0 || x >= sz || y < 0 || y >= sz) return false;
  return p[(y * sz + x) * 4 + 3] > 0;
}

void _circle(
  Uint8List p,
  int sz,
  int cx,
  int cy,
  int r,
  int red,
  int g,
  int b,
  int a,
) {
  for (var y = cy - r; y <= cy + r; y++) {
    for (var x = cx - r; x <= cx + r; x++) {
      if ((x - cx) * (x - cx) + (y - cy) * (y - cy) <= r * r &&
          _has(p, sz, x, y)) {
        _set(p, sz, x, y, red, g, b, a);
      }
    }
  }
}

void _strokeCircle(
  Uint8List p,
  int sz,
  int cx,
  int cy,
  int r,
  int t,
  int red,
  int g,
  int b,
  int a,
) {
  for (var y = cy - r - t; y <= cy + r + t; y++) {
    for (var x = cx - r - t; x <= cx + r + t; x++) {
      final d = math.sqrt(
        ((x - cx) * (x - cx) + (y - cy) * (y - cy)).toDouble(),
      );
      if (d >= r - t / 2 && d <= r + t / 2 && _has(p, sz, x, y)) {
        _set(p, sz, x, y, red, g, b, a);
      }
    }
  }
}

void _line(
  Uint8List p,
  int sz,
  int x1,
  int y1,
  int x2,
  int y2,
  int t,
  int red,
  int g,
  int b,
  int a,
) {
  final dx = x2 - x1, dy = y2 - y1;
  final len = math.sqrt((dx * dx + dy * dy).toDouble());
  if (len == 0) return;
  final nx = -dy / len, ny = dx / len;
  final steps = (len * 2).ceil();
  for (var i = 0; i <= steps; i++) {
    final tt = i / steps;
    final px = x1 + dx * tt, py = y1 + dy * tt;
    for (var w = -t; w <= t; w++) {
      final wx = (px + nx * w).round(), wy = (py + ny * w).round();
      if (_has(p, sz, wx, wy)) _set(p, sz, wx, wy, red, g, b, a);
    }
  }
}

void _roundRect(
  Uint8List p,
  int sz,
  int x,
  int y,
  int w,
  int h,
  int rad,
  int red,
  int g,
  int b,
  int a,
) {
  for (var py = y; py < y + h; py++) {
    for (var px = x; px < x + w; px++) {
      final inH = px >= x + rad && px < x + w - rad;
      final inV = py >= y + rad && py < y + h - rad;
      bool corner = false;
      for (final ccx in [x + rad, x + w - rad - 1]) {
        for (final ccy in [y + rad, y + h - rad - 1]) {
          if ((px - ccx) * (px - ccx) + (py - ccy) * (py - ccy) <= rad * rad) {
            corner = true;
          }
        }
      }
      if ((inH || inV || corner) && _has(p, sz, px, py)) {
        _set(p, sz, px, py, red, g, b, a);
      }
    }
  }
}

Uint8List _png(Uint8List rgba, int w, int h) {
  final raw = <int>[];
  for (var y = 0; y < h; y++) {
    raw.add(0);
    for (var x = 0; x < w; x++) {
      final i = (y * w + x) * 4;
      raw.addAll([rgba[i], rgba[i + 1], rgba[i + 2], rgba[i + 3]]);
    }
  }
  final comp = _deflate(Uint8List.fromList(raw));
  final out = <int>[137, 80, 78, 71, 13, 10, 26, 10];
  _chunk(out, 'IHDR', [..._i32(w), ..._i32(h), 8, 6, 0, 0, 0]);
  _chunk(out, 'IDAT', comp);
  _chunk(out, 'IEND', []);
  return Uint8List.fromList(out);
}

void _chunk(List<int> o, String t, List<int> d) {
  o.addAll(_i32(d.length));
  final tb = t.codeUnits;
  o.addAll(tb);
  o.addAll(d);
  o.addAll(_i32(_crc([...tb, ...d])));
}

List<int> _i32(int v) => [
  (v >> 24) & 0xFF,
  (v >> 16) & 0xFF,
  (v >> 8) & 0xFF,
  v & 0xFF,
];

int _crc(List<int> d) {
  var c = 0xFFFFFFFF;
  for (final b in d) {
    c ^= b;
    for (var i = 0; i < 8; i++) {
      c = (c & 1) != 0 ? (c >> 1) ^ 0xEDB88320 : c >> 1;
    }
  }
  return c ^ 0xFFFFFFFF;
}

List<int> _deflate(Uint8List d) {
  final o = <int>[0x78, 0x01];
  var off = 0;
  while (off < d.length) {
    final end = math.min(off + 65535, d.length);
    final last = end == d.length;
    final len = end - off;
    o.add(last ? 1 : 0);
    o.addAll([
      len & 0xFF,
      (len >> 8) & 0xFF,
      (~len) & 0xFF,
      ((~len) >> 8) & 0xFF,
    ]);
    o.addAll(d.sublist(off, end));
    off = end;
  }
  var s1 = 1, s2 = 0;
  for (final b in d) {
    s1 = (s1 + b) % 65521;
    s2 = (s2 + s1) % 65521;
  }
  o.addAll(_i32((s2 << 16) | s1));
  return o;
}
