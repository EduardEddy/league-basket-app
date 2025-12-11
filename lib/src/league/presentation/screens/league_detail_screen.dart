import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/providers/league_providers.dart';

class LeagueDetailScreen extends ConsumerWidget {
  final String leagueId;

  const LeagueDetailScreen({super.key, required this.leagueId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leagueAsync = ref.watch(leagueByIdProvider(leagueId));

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Liga')),
      body: leagueAsync.when(
        data: (league) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (league.logoUrl != null)
                  Center(
                    child: Image.network(
                      league.logoUrl!,
                      height: 100,
                      width: 100,
                    ),
                  ),
                const SizedBox(height: 16),
                Text(
                  league.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                if (league.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    league.description!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
                if (league.country != null) ...[
                  const SizedBox(height: 8),
                  Text('País: ${league.country}'),
                ],
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
