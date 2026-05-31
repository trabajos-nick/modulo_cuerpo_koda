import 'package:flutter/material.dart';

// ══════════════════════════════════════════════════════════════════════════════
// ARCHIVO: lib/controllers/muscle_map_controller.dart
//
// UBICACIÓN: lib/controllers/muscle_map_controller.dart
//
// Este archivo contiene SOLO la lógica de estado del mapa muscular.
// El widget de UI importa este controller y lo usa para saber qué
// músculos están activos y cuáles no.
// ══════════════════════════════════════════════════════════════════════════════

class MuscleMapController extends ChangeNotifier {
  // Conjuntos de IDs de músculos activos
  final Set<String> _activeFrontMuscles = {};
  final Set<String> _activeBackMuscles  = {};

  // Getters de solo lectura
  Set<String> get activeFrontMuscles => Set.unmodifiable(_activeFrontMuscles);
  Set<String> get activeBackMuscles  => Set.unmodifiable(_activeBackMuscles);

  // ── Activar un músculo específico (sin toggle, solo encender) ─────────────
  void activateMuscle(String id, {required bool isFront}) {
    if (isFront) {
      _activeFrontMuscles.add(id);
    } else {
      _activeBackMuscles.add(id);
    }
    notifyListeners();
  }

  // ── Desactivar un músculo específico ──────────────────────────────────────
  void deactivateMuscle(String id, {required bool isFront}) {
    if (isFront) {
      _activeFrontMuscles.remove(id);
    } else {
      _activeBackMuscles.remove(id);
    }
    notifyListeners();
  }

  // ── Toggle: si está activo lo apaga, si está inactivo lo enciende ─────────
  // Esta es la función que llama el botón al hacer tap
  void toggleMuscle(String id, {required bool isFront}) {
    if (isFront) {
      if (_activeFrontMuscles.contains(id)) {
        _activeFrontMuscles.remove(id);
      } else {
        _activeFrontMuscles.add(id);
      }
    } else {
      if (_activeBackMuscles.contains(id)) {
        _activeBackMuscles.remove(id);
      } else {
        _activeBackMuscles.add(id);
      }
    }
    notifyListeners();
  }

  // ── Activar varios músculos a la vez (útil desde historial de entrenos) ───
  void activateMultiple(List<String> ids, {required bool isFront}) {
    if (isFront) {
      _activeFrontMuscles.addAll(ids);
    } else {
      _activeBackMuscles.addAll(ids);
    }
    notifyListeners();
  }

  // ── Limpiar toda la selección ─────────────────────────────────────────────
  void clearAll() {
    _activeFrontMuscles.clear();
    _activeBackMuscles.clear();
    notifyListeners();
  }

  // ── Verificar si un músculo está activo ───────────────────────────────────
  bool isActive(String id, {required bool isFront}) {
    return isFront
        ? _activeFrontMuscles.contains(id)
        : _activeBackMuscles.contains(id);
  }

  // ── Total de músculos activos ──────────────────────────────────────────────
  int get totalActive =>
      _activeFrontMuscles.length + _activeBackMuscles.length;
}