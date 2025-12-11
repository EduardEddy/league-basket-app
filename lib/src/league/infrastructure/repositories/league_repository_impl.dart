import '../../domain/entities/league.dart';
import '../../domain/repositories/league_repository.dart';
import '../dto/league_dto.dart';
import '../datasources/league_remote_datasource.dart';
import '../datasources/league_local_datasource.dart';

class LeagueRepositoryImpl implements LeagueRepository {
  final LeagueRemoteDataSource remoteDataSource;
  final LeagueLocalDataSource localDataSource;

  LeagueRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<League>> getLeagues() async {
    try {
      // Intentar obtener datos del cache local primero
      final cachedLeagues = await localDataSource.getLeagues();
      if (cachedLeagues.isNotEmpty) {
        return cachedLeagues.map((dto) => dto.toDomain()).toList();
      }

      // Si no hay cache, obtener de la API
      final data = await remoteDataSource.getLeagues();
      final leagues =
          data.map((e) => LeagueDto.fromJson(e).toDomain()).toList();

      // Guardar en cache local
      final dtos = data.map((e) => LeagueDto.fromJson(e)).toList();
      await localDataSource.saveLeagues(dtos);

      return leagues;
    } catch (e) {
      // Si falla la API, intentar con cache local
      final cachedLeagues = await localDataSource.getLeagues();
      return cachedLeagues.map((dto) => dto.toDomain()).toList();
    }
  }

  @override
  Future<League> getLeagueById(String id) async {
    try {
      // Intentar obtener del cache local primero
      final cachedLeague = await localDataSource.getLeagueById(id);
      if (cachedLeague != null) {
        return cachedLeague.toDomain();
      }

      // Si no está en cache, obtener de la API
      final data = await remoteDataSource.getLeagueById(id);
      final leagueDto = LeagueDto.fromJson(data);
      final league = leagueDto.toDomain();

      // Guardar en cache local
      await localDataSource.saveLeague(leagueDto);

      return league;
    } catch (e) {
      // Si falla la API, intentar con cache local
      final cachedLeague = await localDataSource.getLeagueById(id);
      if (cachedLeague != null) {
        return cachedLeague.toDomain();
      }
      rethrow;
    }
  }
}
