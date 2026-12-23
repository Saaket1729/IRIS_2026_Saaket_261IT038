class CachedGame {
  CachedGame({required this.id, required this.username, required this.white,
      required this.black, required this.winner, required this.createdAt,
      required this.pgn});

  final String id, username, white, black, winner, pgn;
  final int createdAt;

  factory CachedGame.fromJson(Map<String, dynamic> json, String username) {
    String name(String side) =>
        json['players']?[side]?['user']?['name'] as String? ?? 'Anonymous';
    return CachedGame(
      id: json['id'] as String,
      username: username,
      white: name('white'),
      black: name('black'),
      winner: json['winner'] as String? ?? 'none',
      createdAt: json['createdAt'] as int? ?? 0,
      pgn: json['pgn'] as String? ?? '',
    );
  }
}