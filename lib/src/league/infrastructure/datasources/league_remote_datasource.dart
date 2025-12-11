import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../dto/league_dto.dart';

abstract class LeagueRemoteDataSource {
  Future<List<Map<String, dynamic>>> getLeagues();
  Future<Map<String, dynamic>> getLeagueById(String id);
}

class LeagueRemoteDataSourceImpl implements LeagueRemoteDataSource {
  final Dio _dio = DioClient.createDio();

  @override
  Future<List<Map<String, dynamic>>> getLeagues() async {
    final response = await _dio.get('/leagues');
    return List<Map<String, dynamic>>.from(response.data);
  }

  @override
  Future<Map<String, dynamic>> getLeagueById(String id) async {
    final response = await _dio.get('/leagues/$id');
    return Map<String, dynamic>.from(response.data);
  }
}
