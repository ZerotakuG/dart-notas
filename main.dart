import 'dart:io';

class Nota {
  static int _contador = 1;

  final int id;
  String titulo;
  String contenido;
  final DateTime fechaCreacion;

  Nota({required this.titulo, required this.contenido})
      : id = _contador++,
        fechaCreacion = DateTime.now();

  @override
  String toString() {
    final fecha = '${fechaCreacion.day}/${fechaCreacion.month}/${fechaCreacion.year}';
    return '[${id.toString().padLeft(3, '0')}] $titulo  ($fecha)';
  }
}

final List<Nota> notas = [];

void listar() {
  if (notas.isEmpty) {
    print('\nNo hay notas guardadas.');
    return;
  }
  print('\n--- Mis Notas ---');
  for (final n in notas) {
    print(n);
    print('    ${n.contenido}');
  }
}

void agregar() {
  stdout.write('Título    : ');
  final titulo = stdin.readLineSync() ?? '';
  stdout.write('Contenido : ');
  final contenido = stdin.readLineSync() ?? '';
  notas.add(Nota(titulo: titulo, contenido: contenido));
  print('✓ Nota guardada.');
}

void editar() {
  listar();
  if (notas.isEmpty) return;
  stdout.write('ID a editar: ');
  final id = int.tryParse(stdin.readLineSync() ?? '');
  if (id == null) { print('ID inválido.'); return; }
  final nota = notas.firstWhere((n) => n.id == id, orElse: () => throw Exception());
  try {
    stdout.write('Nuevo título    [${nota.titulo}]: ');
    final t = stdin.readLineSync() ?? '';
    stdout.write('Nuevo contenido [${nota.contenido}]: ');
    final c = stdin.readLineSync() ?? '';
    if (t.isNotEmpty) nota.titulo    = t;
    if (c.isNotEmpty) nota.contenido = c;
    print('✓ Nota actualizada.');
  } catch (_) {
    print('Nota no encontrada.');
  }
}

void eliminar() {
  listar();
  if (notas.isEmpty) return;
  stdout.write('ID a eliminar: ');
  final id = int.tryParse(stdin.readLineSync() ?? '');
  if (id == null) { print('ID inválido.'); return; }
  final antes = notas.length;
  notas.removeWhere((n) => n.id == id);
  print(notas.length < antes ? '✓ Nota eliminada.' : 'Nota no encontrada.');
}

void main() {
  final menu = {
    '1': listar,
    '2': agregar,
    '3': editar,
    '4': eliminar,
  };

  while (true) {
    print('\n=== BLOC DE NOTAS ===');
    print('1. Ver notas');
    print('2. Agregar nota');
    print('3. Editar nota');
    print('4. Eliminar nota');
    print('0. Salir');
    stdout.write('Opción: ');
    final op = stdin.readLineSync()?.trim() ?? '';
    if (op == '0') { print('¡Hasta luego!'); break; }
    final accion = menu[op];
    accion != null ? accion() : print('Opción no válida.');
  }
}
