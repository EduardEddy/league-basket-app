import '../entities/league.dart';

abstract class LeagueRepository {
  Future<List<League>> getLeagues();
  Future<League> getLeagueById(String id);
}
