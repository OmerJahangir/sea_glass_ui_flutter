// A self-running showcase for screen recordings.
//
// Run with: flutter run -t lib/showcase.dart
//
// The light sweeps around every piece and the pigments drift on their own, so
// the screen can be recorded without touching it.

import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:sea_glass_ui_flutter/sea_glass_ui_flutter.dart';

void main() => runApp(const ShowcaseApp());

class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B8DB8)),
        scaffoldBackgroundColor: const Color(0xFFF2F2EE),
      ),
      home: const ShowcasePage(),
    );
  }
}

class ShowcasePage extends StatefulWidget {
  const ShowcasePage({super.key});

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage>
    with SingleTickerProviderStateMixin {
  static const _moods = [
    ('Lagoon', SeaGlassPalette.lagoon),
    ('Lilac', SeaGlassPalette.lilac),
    ('Rose', SeaGlassPalette.rose),
    ('Amber', SeaGlassPalette.amber),
    ('Mint', SeaGlassPalette.mint),
  ];

  late final AnimationController _light = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  Timer? _drift;
  int _mood = 0;
  int _seed = 7;
  bool _playing = true;
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    _drift = Timer.periodic(const Duration(milliseconds: 2400), (_) {
      setState(() {
        _mood = (_mood + 1) % _moods.length;
        _seed += 31;
      });
    });
  }

  @override
  void dispose() {
    _drift?.cancel();
    _light.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = _moods[_mood].$2;
    return AnimatedBuilder(
      animation: _light,
      builder: (context, _) {
        final style = SeaGlassStyle.tumbled.copyWith(
          lightDegrees: _light.value * 360,
        );
        return SeaGlassTheme(
          style: style,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'TIDE  /  NOW PLAYING',
                      style: text.labelSmall?.copyWith(letterSpacing: 1.4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Low tide, high light',
                      style: text.headlineMedium?.copyWith(fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: SizedBox.square(
                        dimension: 210,
                        child: SeaGlass(
                          style: style.copyWith(seed: _seed, thickness: 12),
                          palette: palette,
                          shape: SeaGlassShape.disc,
                          child: Icon(
                            Icons.waves_rounded,
                            size: 84,
                            color: palette.ink,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Glass Shore',
                      textAlign: TextAlign.center,
                      style: text.titleLarge,
                    ),
                    Text(
                      'The Tumblers · ${_moods[_mood].$1} mix',
                      textAlign: TextAlign.center,
                      style: text.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    _Progress(value: (_light.value * 0.9) + 0.05),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _RoundButton(
                          icon: Icons.skip_previous_rounded,
                          palette: SeaGlassPalette.lilac,
                          size: 64,
                          onPressed: () {},
                        ),
                        _RoundButton(
                          icon: _playing
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          palette: palette,
                          size: 96,
                          onPressed: () => setState(() => _playing = !_playing),
                        ),
                        _RoundButton(
                          icon: Icons.skip_next_rounded,
                          palette: SeaGlassPalette.mint,
                          size: 64,
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (var i = 0; i < _moods.length; i++)
                          SeaGlassButton(
                            onPressed: () => setState(() => _mood = i),
                            palette: _moods[i].$2,
                            shape: SeaGlassShape.capsule,
                            style: style.copyWith(
                              seed: 11 + i * 37,
                              elevation: i == _mood ? 10 : 4,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            child: Text(_moods[i].$1),
                          ),
                      ],
                    ),
                    const Spacer(),
                    SeaGlassSurface(
                      palette: SeaGlassPalette.lagoon,
                      shape: SeaGlassShape.capsule,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          for (final (i, icon) in const [
                            Icons.home_rounded,
                            Icons.search_rounded,
                            Icons.library_music_rounded,
                            Icons.person_rounded,
                          ].indexed)
                            IconButton(
                              onPressed: () => setState(() => _tab = i),
                              icon: Icon(icon),
                              color: i == _tab
                                  ? SeaGlassPalette.lagoon.ink
                                  : SeaGlassPalette.lagoon.ink.withValues(
                                      alpha: 0.45,
                                    ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.palette,
    required this.size,
    required this.onPressed,
  });

  final IconData icon;
  final SeaGlassPalette palette;
  final double size;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: SeaGlassButton(
        onPressed: onPressed,
        palette: palette,
        shape: SeaGlassShape.disc,
        padding: EdgeInsets.zero,
        minSize: Size.square(size),
        child: Icon(icon, size: size * 0.42),
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final ink = SeaGlassPalette.lagoon.ink;
    return Column(
      children: [
        SizedBox(
          height: 14,
          width: double.infinity,
          child: SeaGlass(
            palette: SeaGlassPalette.lagoon,
            shape: SeaGlassShape.capsule,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: value,
              child: Container(
                margin: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: ink.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _time(value * 214),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text('3:34', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ],
    );
  }

  static String _time(double seconds) {
    final s = seconds.floor();
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }
}
