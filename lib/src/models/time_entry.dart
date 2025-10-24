class TimeEntry {
  final String uid;        // UID do usuário que registrou o ponto
  final DateTime timestamp; // Data e hora do registro
  final double lat;        // Latitude do local do ponto
  final double lng;        // Longitude do local do ponto

  TimeEntry({
    required this.uid,
    required this.timestamp,
    required this.lat,
    required this.lng,
  });

  // Converte para JSON para salvar no Firestore
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'timestamp': timestamp,
      'lat': lat,
      'lng': lng,
    };
  }

  // Cria um TimeEntry a partir de um documento do Firestore
  factory TimeEntry.fromJson(Map<String, dynamic> json) {
    return TimeEntry(
      uid: json['uid'] as String,
      timestamp: (json['timestamp'] as DateTime?) ?? DateTime.now(),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}
