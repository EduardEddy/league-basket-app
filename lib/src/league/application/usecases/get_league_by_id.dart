import '../../domain/entities/league.dart';
import '../../domain/repositories/league_repository.dart';

class GetLeagueById {
  final LeagueRepository repository;

  GetLeagueById(this.repository);

  Future<League> call(String id) async {
    return await repository.getLeagueById(id);
  }
}
