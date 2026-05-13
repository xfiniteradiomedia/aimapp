import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import 'premium_provider.dart';
import 'weather_data.dart';
import 'weather_models.dart';

class SatelliteWeatherApp extends StatelessWidget {
  const SatelliteWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF1363DF));
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SkyPulse Radar',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFF0B1020),
      ),
      home: const WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    const pages = [_RadarScreen(), _AlertsScreen(), _AccountScreen()];
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (v) => setState(() => _index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.radar), label: 'Radar'),
          NavigationDestination(icon: Icon(Icons.warning_amber), label: 'Alerts'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}

class _RadarScreen extends StatefulWidget {
  const _RadarScreen();

  @override
  State<_RadarScreen> createState() => _RadarScreenState();
}

class _RadarScreenState extends State<_RadarScreen> {
  int _frame = 0;
  LatLng _center = const LatLng(32.7767, -96.7970);

  List<int> get _rainViewerFrames {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return List.generate(10, (i) => now - ((9 - i) * 600));
  }

  String _radarTileUrl(int unix) =>
      'https://tilecache.rainviewer.com/v2/radar/$unix/512/{z}/{x}/{y}/6/1_1.png';

  @override
  Widget build(BuildContext context) {
    final premium = context.watch<PremiumProvider>();
    final frames = _rainViewerFrames;
    final frameTs = frames[_frame.clamp(0, frames.length - 1)];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'SkyPulse Radar',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              Chip(label: Text(premium.isPremium ? premium.planName : 'Free')),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Real map tiles + live radar overlay for a MyRadar-like experience.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 280,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: _center,
                  initialZoom: 6.6,
                  interactionOptions: const InteractionOptions(
                    flags: InteractiveFlag.pinchZoom |
                        InteractiveFlag.drag |
                        InteractiveFlag.doubleTapZoom,
                  ),
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.aim2025',
                  ),
                  TileLayer(
                    urlTemplate: _radarTileUrl(frameTs),
                    userAgentPackageName: 'com.example.aim2025',
                    tileDisplay: const TileDisplay.fadeIn(),
                  ),
                  RichAttributionWidget(
                    attributions: [
                      TextSourceAttribution('OpenStreetMap contributors'),
                      TextSourceAttribution('RainViewer radar data'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Radar frame: ${DateTime.fromMillisecondsSinceEpoch(frameTs * 1000).toLocal()}',
            style: const TextStyle(color: Colors.white70),
          ),
          Slider(
            value: _frame.toDouble(),
            min: 0,
            max: (frames.length - 1).toDouble(),
            divisions: frames.length - 1,
            onChanged: (v) => setState(() => _frame = v.round()),
          ),
          const SizedBox(height: 10),
          ...radarLayers.map((layer) => _RadarLayerTile(layer: layer)),
        ],
      ),
    );
  }
}

class _RadarLayerTile extends StatelessWidget {
  const _RadarLayerTile({required this.layer});
  final RadarLayer layer;

  @override
  Widget build(BuildContext context) {
    final premium = context.watch<PremiumProvider>();
    final locked = layer.isPremium && !premium.isPremium;
    return Card(
      color: const Color(0xFF141B2D),
      child: ListTile(
        leading: Icon(locked ? Icons.lock : Icons.layers,
            color: locked ? Colors.amber : Colors.lightBlueAccent),
        title: Text(layer.name, style: const TextStyle(color: Colors.white)),
        subtitle: Text(layer.description, style: const TextStyle(color: Colors.white70)),
        trailing: locked ? const Chip(label: Text('Premium')) : const Icon(Icons.check, color: Colors.greenAccent),
      ),
    );
  }
}

class _AlertsScreen extends StatelessWidget {
  const _AlertsScreen();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Active Alerts', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...stormAlerts.map((a) => Card(
                color: const Color(0xFF141B2D),
                child: ListTile(
                  title: Text(a.title, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(a.detail, style: const TextStyle(color: Colors.white70)),
                  trailing: Text(a.severity, style: const TextStyle(color: Colors.orangeAccent)),
                ),
              )),
        ],
      ),
    );
  }
}

class _AccountScreen extends StatelessWidget {
  const _AccountScreen();

  @override
  Widget build(BuildContext context) {
    final premium = context.watch<PremiumProvider>();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Account & Premium', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFF141B2D),
            child: ListTile(
              title: Text('Current plan: ${premium.planName}', style: const TextStyle(color: Colors.white)),
              subtitle: const Text('Sign in and subscribe to unlock advanced weather layers.', style: TextStyle(color: Colors.white70)),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: premium.isPremium ? null : () => premium.upgradeToPremium('Premium Annual'),
            icon: const Icon(Icons.workspace_premium),
            label: Text(premium.isPremium ? 'Premium Active' : 'Start Premium Trial'),
          ),
        ],
      ),
    );
  }
}
