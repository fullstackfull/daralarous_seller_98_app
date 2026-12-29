import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The light of the garden: what is a gradient, a glow or an edge and never a word.
///
/// [AuraPalette] holds the plain colours. The two lights hold the same parts, so that a widget asks
/// for the part and never for the hour.
@immutable
class AuraLight {
  const AuraLight._({
    required this.ground,
    required this.fieldAbove,
    required this.fieldBelow,
    required this.pane,
    required this.paper,
    required this.paneShadow,
    required this.paneLamp,
    required this.edgeLamp,
    required this.edgeAbove,
    required this.edgeBelow,
    required this.stage,
    required this.stageAbove,
    required this.stageBelow,
    required this.flash,
    required this.lamp,
    required this.onLamp,
    required this.lampEdge,
    required this.lampShadow,
    required this.sheet,
    required this.glass,
    required this.glassEdge,
    required this.veil,
    required this.bar,
    required this.chosenBar,
    required this.liquid,
    required this.goal,
  });

  static const AuraLight night = AuraLight._(
    ground: <Color>[Color(0xFF2B081A), Color(0xFF1E0513), Color(0xFF2F0B1C)],
    fieldAbove: Color(0x1CF8BA2A),
    fieldBelow: Color(0x38DF4F93),
    pane: <Color>[Color(0x5C901D57), Color(0x754D172E), Color(0x8F3A0F24)],
    paper: <Color>[Color(0xFF490E2A), Color(0xFF360E21), Color(0xFF300B1D)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DF4C665),
    edgeLamp: Color(0xB3FCE2B1),
    edgeAbove: Color(0x2BF9D9E8),
    edgeBelow: Color(0x0DF9D9E8),
    stage: <Color>[Color(0x5C901D57), Color(0x754D172E), Color(0x8F3A0F24)],
    stageAbove: Color(0x0FF4C665),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BFEDB93),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80EFEAE5),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73F8BA2A),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF6D2243), Color(0xFF5A1C38)],
    glass: Color(0x9E511A32),
    glassEdge: Color(0x33FEE2EE),
    veil: Color(0x9E130209),
    bar: <Color>[Color(0xFFFC8EC4), Color(0xFFA52966)],
    chosenBar: <Color>[Color(0xFFEFE9E5), Color(0xFFF0C061), Color(0xFFF6C667)],
    liquid: <Color>[Color(0xFFFEE2EC), Color(0xFFFC8EC4), Color(0xFF8E1E55)],
    goal: <Color>[Color(0xFFB53071), Color(0xFFFC8EC4)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFFCF3F9), Color(0xFFF7E5EE), Color(0xFFF7D8E9)],
    fieldAbove: Color(0xB3F9E3B0),
    fieldBelow: Color(0xB8EDB7D3),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1FEF2F7), Color(0xC7FCF4F8)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFFEF2F8), Color(0xFFFDF2F9)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x40711B46),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D701C46), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33EFE8E3),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A701C46),
    stage: <Color>[Color(0xFF5C1937), Color(0xFF4A0F2D), Color(0xFF390C22)],
    stageAbove: Color(0x1FF4C665),
    stageBelow: Color(0x57DF4F93),
    flash: Color(0x57F7C566),
    lamp: <Color>[Color(0xFFB52570), Color(0xFF8F1D55), Color(0xFFD40E73)],
    onLamp: Color(0xFFFDF5F8),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x99D40E73),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFFFFBFD)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x614A0D2A),
    bar: <Color>[Color(0xFFD8528E), Color(0xFFF4B3D1)],
    chosenBar: <Color>[Color(0xFF9A7016), Color(0xFFC28E1D), Color(0xFFE0A51A)],
    liquid: <Color>[Color(0xFFDA3F8A), Color(0xFFC32D77), Color(0xFF7F1D4C)],
    goal: <Color>[Color(0xFF95205A), Color(0xFFD8528E)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFEFE9E5),
    Color(0xFFF0C061),
    Color(0xFFF6C667),
  ];
  static const Color onSandLamp = Color(0xFF490D2B);

  static AuraLight of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraLight inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? night : day;

  final List<Color> ground;
  final Color fieldAbove;
  final Color fieldBelow;

  final List<Color> pane;

  /// [pane] where nothing may shine through: under a row that is pushed aside, behind a bar.
  final List<Color> paper;
  final List<BoxShadow> paneShadow;

  /// The light of the lamp in the ceiling on the face of a pane and on its upper edge.
  final Color paneLamp;
  final Color edgeLamp;
  final Color edgeAbove;
  final Color edgeBelow;

  /// The pane that leads a page: a piece of the night, by day as well.
  final List<Color> stage;
  final Color stageAbove;
  final Color stageBelow;

  /// What crosses a pane whose figures have changed.
  final Color flash;

  /// The main button and what is chosen.
  final List<Color> lamp;
  final Color onLamp;
  final Color lampEdge;
  final List<BoxShadow> lampShadow;

  final List<Color> sheet;
  final Color glass;
  final Color glassEdge;
  final Color veil;

  final List<Color> bar;
  final List<Color> chosenBar;

  /// The three depths of a liquid in a bottle, from its surface down.
  final List<Color> liquid;
  final List<Color> goal;

  LinearGradient get lampGradient => lampOf(lamp);

  LinearGradient get paneGradient => _downwards(pane);

  LinearGradient get paperGradient => _downwards(paper);

  static LinearGradient _downwards(List<Color> colors) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .44, 1],
      colors: colors);

  LinearGradient get sheetGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .22],
      colors: sheet);

  LinearGradient get barGradient => LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bar);

  LinearGradient get chosenBarGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .46, 1],
      colors: chosenBar);

  /// Lamplight falls from the upper left in every language: it is a lamp in the room, not a word.
  static LinearGradient lampOf(List<Color> colors) => LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const <double>[0, .46, 1],
      transform: const _Slanting(),
      colors: colors);
}

/// Lays a gradient that runs from left to right at a slope of sixty degrees and lets it reach both
/// corners exactly, whatever the box: on a disc as on a button as wide as the page.
class _Slanting extends GradientTransform {
  const _Slanting();

  static const double _slope = math.pi / 3;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final double reach =
        (bounds.width * math.cos(_slope) + bounds.height * math.sin(_slope)) /
            math.max(bounds.width, 1e-3);
    final Offset middle = bounds.center;

    return Matrix4.translationValues(middle.dx, middle.dy, 0)
      ..rotateZ(_slope)
      ..scaleByDouble(reach, reach, 1, 1)
      ..translateByDouble(-middle.dx, -middle.dy, 0, 1);
  }
}
