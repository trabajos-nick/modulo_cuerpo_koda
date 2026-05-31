import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF25050)),
        useMaterial3: true,
      ),
      home: const MuscleMapScreen(),
    );
  }
}

class MuscleGroup {
  final String id;
  final String displayName;
  final String assetPath;
  final bool isFront;

  const MuscleGroup({
    required this.id,
    required this.displayName,
    required this.assetPath,
    required this.isFront,
  });
}

const _kFrontMuscles = [
  MuscleGroup(
    id: 'abdomen',
    displayName: 'Abdomen',
    assetPath: 'assets/images/partes_cuerpo/musculos/front_muscles/abdomen.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'aductores',
    displayName: 'aductores',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/aductores.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'antebrazo',
    displayName: 'Antebrazo',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/antebrazo.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'biceps',
    displayName: 'Bíceps',
    assetPath: 'assets/images/partes_cuerpo/musculos/front_muscles/biceps.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'cuadriceps',
    displayName: 'Cuádriceps',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/cuadriceps.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'hombros',
    displayName: 'Hombros',
    assetPath: 'assets/images/partes_cuerpo/musculos/front_muscles/hombros.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'oblicuos',
    displayName: 'Oblicuos',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/oblicuos.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'pectorales',
    displayName: 'Pectorales',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/pectorales.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'serratos',
    displayName: 'Serratos',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/serratos.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'soleo',
    displayName: 'Sóleo',
    assetPath: 'assets/images/partes_cuerpo/musculos/front_muscles/soleo.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'tibial_ant',
    displayName: 'Tibial Ant.',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/tibial_ant.svg',
    isFront: true,
  ),
  MuscleGroup(
    id: 'trapecio_front',
    displayName: 'Trapecio',
    assetPath:
        'assets/images/partes_cuerpo/musculos/front_muscles/trapecio.svg',
    isFront: true,
  ),
];

const _kBackMuscles = [
  MuscleGroup(
    id: 'dorsales',
    displayName: 'Dorsales',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/dorsales.svg',
    isFront: false,
  ),
  MuscleGroup(
    id: 'femorales',
    displayName: 'Femorales',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/femorales.svg',
    isFront: false,
  ),
  MuscleGroup(
    id: 'gemelos',
    displayName: 'Gemelos',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/gemelos.svg',
    isFront: false,
  ),
  MuscleGroup(
    id: 'gluteos',
    displayName: 'Glúteos',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/gluteos.svg',
    isFront: false,
  ),
  MuscleGroup(
    id: 'trapecio_back',
    displayName: 'Trapecio',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/trapecio.svg',
    isFront: false,
  ),
  MuscleGroup(
    id: 'triceps',
    displayName: 'Tríceps',
    assetPath: 'assets/images/partes_cuerpo/musculos/back_mucles/triceps.svg',
    isFront: false,
  ),
];

class MuscleMapController extends ChangeNotifier {
  final Set<String> _activeFrontMuscles = {};
  final Set<String> _activeBackMuscles = {};

  Set<String> get activeFrontMuscles => Set.unmodifiable(_activeFrontMuscles);
  Set<String> get activeBackMuscles => Set.unmodifiable(_activeBackMuscles);

  void toggleMuscle(String id, {required bool isFront}) {
    final target = isFront ? _activeFrontMuscles : _activeBackMuscles;
    target.contains(id) ? target.remove(id) : target.add(id);
    notifyListeners();
  }

  void clearAll() {
    _activeFrontMuscles.clear();
    _activeBackMuscles.clear();
    notifyListeners();
  }
}

class MuscleMapScreen extends StatefulWidget {
  const MuscleMapScreen({super.key});
  @override
  State<MuscleMapScreen> createState() => _MuscleMapScreenState();
}

class _MuscleMapScreenState extends State<MuscleMapScreen> {
  final MuscleMapController _controller = MuscleMapController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Mapa Muscular Interactivo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFFF5F7FA),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Limpiar selección',
            onPressed: _controller.clearAll,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: MuscleMapWidget(
                  activeFrontMuscles: _controller.activeFrontMuscles,
                  activeBackMuscles: _controller.activeBackMuscles,
                ),
              ),
              const SizedBox(height: 20),
              _buildMuscleSection(
                title: '🔵 Vista Frontal',
                muscles: _kFrontMuscles,
                activeSet: _controller.activeFrontMuscles,
                onToggle: (id) => _controller.toggleMuscle(id, isFront: true),
              ),
              const SizedBox(height: 16),
              _buildMuscleSection(
                title: '🔴 Vista Posterior',
                muscles: _kBackMuscles,
                activeSet: _controller.activeBackMuscles,
                onToggle: (id) => _controller.toggleMuscle(id, isFront: false),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMuscleSection({
    required String title,
    required List<MuscleGroup> muscles,
    required Set<String> activeSet,
    required void Function(String id) onToggle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: activeSet.isNotEmpty
                      ? const Color(0xFFF25050).withValues(alpha: 0.12)
                      : Colors.grey.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${activeSet.length} activo${activeSet.length != 1 ? 's' : ''}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: activeSet.isNotEmpty
                        ? const Color(0xFFF25050)
                        : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: muscles.map((muscle) {
              final isActive = activeSet.contains(muscle.id);
              return GestureDetector(
                onTap: () => onToggle(muscle.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFFF25050).withValues(alpha: 0.12)
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isActive
                          ? const Color(0xFFF25050)
                          : Colors.grey.shade300,
                      width: 1.5,
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: const Color(
                                0xFFF25050,
                              ).withValues(alpha: 0.25),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: isActive
                              ? const Color(0xFFF25050)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isActive
                                ? const Color(0xFFF25050)
                                : Colors.grey.shade400,
                            width: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        muscle.displayName,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isActive
                              ? const Color(0xFFF25050)
                              : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// Widget visual — Stack de SVGs con proporciones correctas por viewBox
// ══════════════════════════════════════════════════════════════════════════════
class MuscleMapWidget extends StatelessWidget {
  final Set<String> activeFrontMuscles;
  final Set<String> activeBackMuscles;

  const MuscleMapWidget({
    super.key,
    required this.activeFrontMuscles,
    required this.activeBackMuscles,
  });

  static const double _frontRatio = 1280 / 920;
  static const double _backRatio = 1248 / 902;

  // ── Offsets RELATIVOS (0.0 a 1.0) — se escalan con el contenedor ──
  // top:  porcentaje del frontH  (positivo = baja, negativo = sube)
  // left: porcentaje del viewW   (positivo = derecha, negativo = izquierda)
  // Fórmula para convertir píxeles: top_rel = px / frontH, left_rel = px / viewW
  static const Map<String, _MuscleOffset> _frontOffsets = {
    'abdomen': _MuscleOffset(top: -0.42, left: -0.34),
    'aductores': _MuscleOffset(top: 0.01, left: 0.02),
    'antebrazo': _MuscleOffset(top: -0.30, left: -0.078),
    'biceps': _MuscleOffset(top: -0.24, left: -0.154),
    'cuadriceps': _MuscleOffset(top: 0.03, left: 0.02),
    'hombros': _MuscleOffset(top: -0.184, left: -0.205),
    'oblicuos': _MuscleOffset(top: -0.36, left: -0.31),
    'pectorales': _MuscleOffset(top: -0.19, left: -0.27),
    'serratos': _MuscleOffset(top: -0.274, left: -0.274),
    'soleo': _MuscleOffset(top: 0.0, left: 0.015),
    'tibial_ant': _MuscleOffset(top: -0.01, left: 0.02),
    'trapecio_front': _MuscleOffset(top: -0.12, left: -0.284),
  };

  static const Map<String, _MuscleOffset> _backOffsets = {
    'dorsales': _MuscleOffset(top: -0.196, left: -0.248),
    'femorales': _MuscleOffset(top: 0.03, left: 0.087),
    'gemelos': _MuscleOffset(top: 0.03, left: 0.088),
    'gluteos': _MuscleOffset(top: -0.39, left: -0.26),
    'trapecio_back': _MuscleOffset(top: -0.075, left: -0.25),
    'triceps': _MuscleOffset(top: -0.24, left: -0.14),
  };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalW = constraints.maxWidth;
        final double viewW = (totalW - 1) / 2;

        final double frontH = viewW * _frontRatio;
        final double backH = viewW * _backRatio;
        final double rowH = frontH > backH ? frontH : backH;

        // top base en relativo para que también escale
        final double baseTop =
            -10 / frontH * frontH; // mantiene -10 como referencia fija

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                SizedBox(
                  width: viewW,
                  child: const Text(
                    'Vista frontal',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
                const SizedBox(width: 1),
                SizedBox(
                  width: viewW,
                  child: const Text(
                    'Vista posterior',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: rowH,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── FRONTAL ──────────────────────────────────────────────
                  SizedBox(
                    width: viewW,
                    height: frontH * 1.15,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Base — sin cambios
                        Positioned(
                          top: -10,
                          left: 0,
                          width: viewW,
                          height: frontH,
                          child: SvgPicture.asset(
                            'assets/images/partes_cuerpo/cuerpo_base/front_desac.svg',
                            fit: BoxFit.contain,
                            alignment: Alignment.topCenter,
                          ),
                        ),
                        // Músculos — offset relativo × dimensión real
                        for (final muscle in _kFrontMuscles)
                          if (activeFrontMuscles.contains(muscle.id))
                            Builder(
                              builder: (context) {
                                final offset =
                                    _frontOffsets[muscle.id] ??
                                    const _MuscleOffset();
                                return Positioned(
                                  top:
                                      -10 +
                                      (offset.top * frontH), // relativo al alto
                                  left:
                                      offset.left * viewW, // relativo al ancho
                                  width: viewW,
                                  height: frontH,
                                  child: SvgPicture.asset(
                                    muscle.assetPath,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.topCenter,
                                  ),
                                );
                              },
                            ),
                      ],
                    ),
                  ),

                  // Separador
                  Container(
                    width: 1,
                    height: rowH,
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),

                  // ── POSTERIOR ─────────────────────────────────────────────
                  SizedBox(
                    width: viewW,
                    height: backH,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: SvgPicture.asset(
                            'assets/images/partes_cuerpo/cuerpo_base/back_desac.svg',
                            fit: BoxFit.contain,
                            alignment: Alignment.topCenter,
                          ),
                        ),
                        for (final muscle in _kBackMuscles)
                          if (activeBackMuscles.contains(muscle.id))
                            Builder(
                              builder: (context) {
                                final offset =
                                    _backOffsets[muscle.id] ??
                                    const _MuscleOffset();
                                return Positioned(
                                  top: offset.top * backH, // relativo al alto
                                  left:
                                      offset.left * viewW, // relativo al ancho
                                  width: viewW,
                                  height: backH,
                                  child: SvgPicture.asset(
                                    muscle.assetPath,
                                    fit: BoxFit.contain,
                                    alignment: Alignment.topCenter,
                                  ),
                                );
                              },
                            ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// Modelo de offset relativo por músculo
class _MuscleOffset {
  final double top; // fracción del alto  total (frontH o backH)
  final double left; // fracción del ancho total (viewW)
  const _MuscleOffset({this.top = 0.0, this.left = 0.0});
}
