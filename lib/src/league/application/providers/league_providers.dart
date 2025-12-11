import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/league.dart';
import '../../infrastructure/repositories/league_repository_impl.dart';
import '../../infrastructure/datasources/league_remote_datasource.dart';
import '../../infrastructure/datasources/league_local_datasource.dart';
import '../usecases/get_leagues.dart';
import '../usecases/get_league_by_id.dart';

// Datasource Providers
final leagueRemoteDataSourceProvider = Provider<LeagueRemoteDataSource>((ref) {
  return LeagueRemoteDataSourceImpl();
});

final leagueLocalDataSourceProvider = Provider<LeagueLocalDataSource>((ref) {
  return LeagueLocalDataSourceImpl();
});

// Repositorio Provider
final leagueRepositoryProvider = Provider<LeagueRepositoryImpl>((ref) {
  final remoteDataSource = ref.read(leagueRemoteDataSourceProvider);
  final localDataSource = ref.read(leagueLocalDataSourceProvider);
  return LeagueRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
});

// UseCase Provider
final getLeaguesProvider = Provider<GetLeagues>((ref) {
  final repo = ref.read(leagueRepositoryProvider);
  return GetLeagues(repo);
});

// UseCase Provider para liga específica
final getLeagueByIdProvider = Provider<GetLeagueById>((ref) {
  final repo = ref.read(leagueRepositoryProvider);
  return GetLeagueById(repo);
});

// StateNotifier para controlar estado
final leaguesProvider = FutureProvider<List<League>>((ref) async {
  final getLeagues = ref.read(getLeaguesProvider);
  return await getLeagues();
});

// Provider para liga específica (Family Provider)
final leagueByIdProvider = FutureProvider.family<League, String>((
  ref,
  id,
) async {
  final getLeagueById = ref.read(getLeagueByIdProvider);
  return await getLeagueById(id);
});
