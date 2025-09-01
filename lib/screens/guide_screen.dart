import 'package:flutter/material.dart';

class GuideSection {
  final String id;
  final String title;
  final String duration;
  final String image;
  final String content;
  final bool audioAvailable;

  GuideSection({
    required this.id,
    required this.title,
    required this.duration,
    required this.image,
    required this.content,
    required this.audioAvailable,
  });
}

class GuideScreen extends StatefulWidget {
  const GuideScreen({Key? key}) : super(key: key);

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final List<GuideSection> guideSections = [
    GuideSection(
      id: '1',
      title: 'Histoire de la Grande Mosquée',
      duration: '5 min',
      image:
          'https://images.pexels.com/photos/1162361/pexels-photo-1162361.jpeg',
      content:
          'Découvrez les origines de cette merveille architecturale construite au cœur de Tivaoune, ville sainte du Sénégal.',
      audioAvailable: true,
    ),
    GuideSection(
      id: '2',
      title: 'Architecture et Symbolisme',
      duration: '8 min',
      image:
          'https://images.pexels.com/photos/1624496/pexels-photo-1624496.jpeg',
      content:
          'Explorez la signification spirituelle de chaque élément architectural de la mosquée.',
      audioAvailable: true,
    ),
    GuideSection(
      id: '3',
      title: 'Rituels et Pratiques',
      duration: '6 min',
      image:
          'https://images.pexels.com/photos/1507626/pexels-photo-1507626.jpeg',
      content:
          'Comprenez les différents rituels qui se déroulent dans les espaces sacrés.',
      audioAvailable: false,
    ),
    GuideSection(
      id: '4',
      title: 'Tivaoune et la Tijâniyya',
      duration: '10 min',
      image:
          'https://images.pexels.com/photos/1583581/pexels-photo-1583581.jpeg',
      content:
          'L\'importance de Tivaoune dans la confrérie soufie Tijâniyya au Sénégal.',
      audioAvailable: true,
    ),
  ];

  void _playAudio(GuideSection section) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Lecture audio: ${section.title}'),
        backgroundColor: const Color(0xFF059669),
      ),
    );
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
                      'Guide Spirituel',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Approfondissez votre connaissance',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Contenu
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Introduction
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: const [
                            Icon(
                              Icons.book,
                              size: 24,
                              color: Color(0xFF059669),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Bienvenue dans votre guide',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Découvrez l\'histoire, la spiritualité et l\'architecture de la Grande Mosquée de Tivaoune à travers notre guide interactif.',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF374151),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Sections du guide
                  const Text(
                    'Chapitres Disponibles',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 20),

                  ...guideSections.asMap().entries.map((entry) {
                    int index = entry.key;
                    GuideSection section = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Image.network(
                              section.image,
                              width: double.infinity,
                              height: 140,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Contenu
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Chapitre ${index + 1}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF059669),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF3F4F6),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.access_time,
                                            size: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            section.duration,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Color(0xFF6B7280),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                // Titre
                                Text(
                                  section.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // Description
                                Text(
                                  section.content,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF6B7280),
                                    height: 1.4,
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // Actions
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    if (section.audioAvailable)
                                      GestureDetector(
                                        onTap: () => _playAudio(section),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFECFDF5),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: const [
                                              Icon(
                                                Icons.volume_up,
                                                size: 16,
                                                color: Color(0xFF059669),
                                              ),
                                              SizedBox(width: 6),
                                              Text(
                                                'Audio',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF059669),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Icon(
                                          Icons.play_arrow,
                                          size: 14,
                                          color: Color(0xFF059669),
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'Lire',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF059669),
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Icon(
                                          Icons.chevron_right,
                                          size: 16,
                                          color: Color(0xFF059669),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  // Horaires des prières
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: const [
                            Icon(
                              Icons.star,
                              size: 24,
                              color: Color(0xFFD97706),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Horaires des Prières',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        ...[
                              {'name': 'Fajr', 'time': '06:15'},
                              {'name': 'Dhuhr', 'time': '13:30'},
                              {'name': 'Asr', 'time': '16:45'},
                              {'name': 'Maghrib', 'time': '19:20'},
                              {'name': 'Isha', 'time': '20:45'},
                            ]
                            .map(
                              (prayer) => Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xFFF3F4F6),
                                      width: 1,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      prayer['name']!,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF374151),
                                      ),
                                    ),
                                    Text(
                                      prayer['time']!,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFD97706),
                                        fontFamily: 'monospace',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Citation spirituelle
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(16),
                      border: const Border(
                        left: BorderSide(color: Color(0xFFD97706), width: 4),
                      ),
                    ),
                    child: Column(
                      children: const [
                        Icon(
                          Icons.favorite,
                          size: 20,
                          color: Color(0xFFD97706),
                        ),
                        SizedBox(height: 16),
                        Text(
                          '"La mosquée est le cœur de la communauté musulmane, un lieu de paix, d\'apprentissage et de spiritualité."',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF92400E),
                            height: 1.5,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16),
                        Text(
                          '- Sagesse Islamique',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFFB45309),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
