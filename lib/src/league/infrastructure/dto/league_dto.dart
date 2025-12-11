import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/league.dart';

part 'league_dto.freezed.dart';
part 'league_dto.g.dart';

@freezed
class LeagueDto with _$LeagueDto {
  const factory LeagueDto({
    required String id,
    required String name,
    String? description,
    String? logoUrl,
    String? country,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _LeagueDto;

  factory LeagueDto.fromJson(Map<String, dynamic> json) =>
      _$LeagueDtoFromJson(json);

  factory LeagueDto.fromDomain(League league) => LeagueDto(
    id: league.id,
    name: league.name,
    description: league.description,
    logoUrl: league.logoUrl,
    country: league.country,
    createdAt: league.createdAt,
    updatedAt: league.updatedAt,
  );
}

extension LeagueDtoX on LeagueDto {
  League toDomain() {
    return League(
      id: id,
      name: name,
      description: description,
      logoUrl: logoUrl,
      country: country,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
