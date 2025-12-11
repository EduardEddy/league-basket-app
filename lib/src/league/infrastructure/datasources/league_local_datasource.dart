import '../dto/league_dto.dart';

abstract class LeagueLocalDataSource {
  Future<List<LeagueDto>> getLeagues();
  Future<LeagueDto?> getLeagueById(String id);
  Future<void> saveLeagues(List<LeagueDto> leagues);
  Future<void> saveLeague(LeagueDto league);
}

class LeagueLocalDataSourceImpl implements LeagueLocalDataSource {
  // Aquí usarías SharedPreferences, Hive, SQLite, etc.

  @override
  Future<List<LeagueDto>> getLeagues() async {
    // Implementar lógica de cache local
    return [];
  }

  @override
  Future<LeagueDto?> getLeagueById(String id) async {
    // Implementar lógica de cache local
    return null;
  }

  @override
  Future<void> saveLeagues(List<LeagueDto> leagues) async {
    // Implementar lógica de cache local
  }

  @override
  Future<void> saveLeague(LeagueDto league) async {
    // Implementar lógica de cache local
  }
}
