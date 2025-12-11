import '../../domain/entities/league.dart';
import '../../domain/repositories/league_repository.dart';

class GetLeagues {
  final LeagueRepository repository;

  GetLeagues(this.repository);

  Future<List<League>> call() async {
    return await repository.getLeagues();
  }
}
