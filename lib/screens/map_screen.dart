import 'package:flutter/material.dart';

class Location {
  final double latitude;
  final double longitude;
  final String name;
  final String description;

  Location({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.description,
  });
}

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Location? currentLocation;
  Location? selectedLocation;
  String mapMode = 'standard';

  final List<Location> mosqueLocations = [
    Location(
      latitude: 14.8973,
      longitude: -16.3219,
      name: 'Entrée Principale',
      description: 'Point d\'accès principal de la mosquée',
    ),
    Location(
      latitude: 14.8975,
      longitude: -16.3221,
      name: 'Salle de Prière',
      description: 'Espace principal de culte',
    ),
    Location(
      latitude: 14.8971,
      longitude: -16.3217,
      name: 'Minaret',
      description: 'Tour d\'appel à la prière',
    ),
    Location(
      latitude: 14.8976,
      longitude: -16.3223,
      name: 'Bibliothèque',
      description: 'Centre d\'apprentissage',
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulation de géolocalisation
    currentLocation = Location(
      latitude: 14.8973,
      longitude: -16.3219,
      name: 'Position actuelle',
      description: 'Votre position dans la mosquée',
    );
  }

  void _getCurrentLocation() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Votre position actuelle est mise à jour en temps réel'),
        backgroundColor: Color(0xFF059669),
      ),
    );
  }

  void _toggleMapMode() {
    setState(() {
      mapMode = mapMode == 'standard' ? 'satellite' : 'standard';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF059669), Color(0xFF065F46)],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: const [
                    Text(
                      'Carte Interactive',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Naviguez dans la mosquée en temps réel',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Zone de carte
          Expanded(
            child: Stack(
              children: [
                // Carte simulée
                Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
                        ),
                      ),
                      child: Stack(
                        children: [
                          // Contenu de la carte
                          const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 48,
                                  color: Color(0xFF059669),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Vue Interactive de la Mosquée',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF059669),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Points d'intérêt
                          ...mosqueLocations.asMap().entries.map((entry) {
                            int index = entry.key;
                            Location location = entry.value;
                            return Positioned(
                              left: 50 + (index * 60) % 200,
                              top: 80 + (index ~/ 3) * 80,
                              child: GestureDetector(
                                onTap:
                                    () => setState(
                                      () => selectedLocation = location,
                                    ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF059669),
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.white,
                                            blurRadius: 0,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.location_on,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        location.name,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1F2937),
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                ),

                // Contrôles de carte
                Positioned(
                  top: 40,
                  right: 40,
                  child: Column(
                    children: [
                      _buildControlButton(
                        Icons.my_location,
                        _getCurrentLocation,
                      ),
                      const SizedBox(height: 12),
                      _buildControlButton(Icons.layers, _toggleMapMode),
                      const SizedBox(height: 12),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Stack(
                          children: [
                            Center(
                              child: Icon(
                                Icons.navigation,
                                size: 20,
                                color: Color(0xFF059669),
                              ),
                            ),
                            Positioned(
                              top: 6,
                              left: 0,
                              right: 0,
                              child: Text(
                                'N',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF059669),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Informations de localisation
          if (currentLocation != null)
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.navigation,
                        size: 20,
                        color: Color(0xFF059669),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Position Actuelle',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Lat: ${currentLocation!.latitude.toStringAsFixed(6)}°',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      fontFamily: 'monospace',
                    ),
                  ),
                  Text(
                    'Long: ${currentLocation!.longitude.toStringAsFixed(6)}°',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),

          // Détails du lieu sélectionné
          if (selectedLocation != null)
            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedLocation!.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    selectedLocation!.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => setState(() => selectedLocation = null),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.navigation, size: 16, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            'Navigation',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: const Color(0xFF059669)),
      ),
    );
  }
}
