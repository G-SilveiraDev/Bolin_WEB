import '../models/app_user.dart';
import '../models/bet.dart';
import '../models/pool.dart';

/// Dados de demonstração baseados nos wireframes.
/// Login: rafael@bolao.com / 123456
class MockData {
  MockData._();

  static const rafael = AppUser(
    id: 'u1',
    name: 'Rafael Souza',
    email: 'rafael@bolao.com',
  );
  static const marina = AppUser(
    id: 'u2',
    name: 'Marina Costa',
    email: 'marina@bolao.com',
  );
  static const lucas = AppUser(
    id: 'u3',
    name: 'Lucas Almeida',
    email: 'lucas@bolao.com',
  );
  static const beatriz = AppUser(
    id: 'u4',
    name: 'Beatriz Lima',
    email: 'beatriz@bolao.com',
  );
  static const pedro = AppUser(
    id: 'u5',
    name: 'Pedro Rocha',
    email: 'pedro@bolao.com',
  );
  static const ana = AppUser(
    id: 'u6',
    name: 'Ana Martins',
    email: 'ana@bolao.com',
  );
  static const carla = AppUser(
    id: 'u7',
    name: 'Carla Dias',
    email: 'carla@bolao.com',
  );
  static const joao = AppUser(
    id: 'u8',
    name: 'João Pereira',
    email: 'joao@bolao.com',
  );

  static const List<AppUser> users = [
    rafael, marina, lucas, beatriz, pedro, ana, carla, joao,
  ];

  static List<Pool> pools(DateTime now) {
    DateTime at(int days, int hour) {
      final d = now.add(Duration(days: days));
      return DateTime(d.year, d.month, d.day, hour);
    }

    List<Bet> bets(String poolId, List<(AppUser, String, double)> data) {
      return [
        for (var i = 0; i < data.length; i++)
          Bet(
            id: '$poolId-b$i',
            poolId: poolId,
            userId: data[i].$1.id,
            userName: data[i].$1.name,
            prediction: data[i].$2,
            amount: data[i].$3,
            createdAt: now.subtract(Duration(days: 3, hours: i)),
          ),
      ];
    }

    return [
      // Prazo encerrado, Rafael é o organizador: fluxo "Encerrar Bolão".
      Pool(
        id: 'p1',
        title: 'Final do Campeonato',
        description: 'Palmeiras × Santos. Acerte o placar exato no tempo '
            'regulamentar. O organizador confirma o vencedor após o '
            'apito final.',
        deadline: now.subtract(const Duration(hours: 2)),
        organizerId: rafael.id,
        organizerName: rafael.name,
        createdAt: now.subtract(const Duration(days: 7)),
        bets: bets('p1', [
          (marina, 'Palmeiras 2 × 1 Santos', 50.0),
          (lucas, 'Palmeiras 1 × 0 Santos', 40.0),
          (beatriz, 'Palmeiras 0 × 1 Santos', 35.0),
          (rafael, 'Palmeiras 2 × 0 Santos', 25.0),
        ]),
      ),
      // Aberto, Rafael ainda não apostou: fluxo "Fazer aposta".
      Pool(
        id: 'p2',
        title: 'Clássico de domingo',
        description: 'Flamengo × Fluminense. Acerte o placar exato em '
            '90 minutos.',
        deadline: at(2, 18),
        organizerId: marina.id,
        organizerName: marina.name,
        createdAt: now.subtract(const Duration(days: 4)),
        bets: bets('p2', [
          (marina, 'Flamengo 2 × 1 Fluminense', 50.0),
          (lucas, 'Flamengo 1 × 1 Fluminense', 45.0),
          (beatriz, 'Flamengo 0 × 2 Fluminense', 40.0),
          (pedro, 'Flamengo 3 × 1 Fluminense', 40.0),
          (ana, 'Flamengo 1 × 0 Fluminense', 35.0),
          (carla, 'Flamengo 2 × 2 Fluminense', 30.0),
        ]),
      ),
      // Aberto, Rafael organiza e já apostou: edição de aposta.
      Pool(
        id: 'p3',
        title: 'Grande Prêmio do Brasil',
        description: 'Quem cruza a linha primeiro? Aposte na equipe '
            'vencedora da corrida.',
        deadline: at(9, 14),
        organizerId: rafael.id,
        organizerName: rafael.name,
        createdAt: now.subtract(const Duration(days: 2)),
        bets: bets('p3', [
          (rafael, 'Equipe Vermelha', 40.0),
          (marina, 'Equipe Prata', 40.0),
          (lucas, 'Equipe Laranja', 40.0),
          (beatriz, 'Equipe Vermelha', 40.0),
          (pedro, 'Equipe Azul', 40.0),
          (ana, 'Equipe Prata', 40.0),
          (carla, 'Equipe Verde', 40.0),
          (joao, 'Equipe Laranja', 40.0),
        ]),
      ),
      // Encerrado.
      Pool(
        id: 'p4',
        title: 'Final da Copa Regional',
        description: 'Corinthians × São Paulo. Placar exato no tempo '
            'regulamentar.',
        deadline: now.subtract(const Duration(days: 12)),
        organizerId: lucas.id,
        organizerName: lucas.name,
        createdAt: now.subtract(const Duration(days: 20)),
        status: PoolStatus.closed,
        winnerBetId: 'p4-b1',
        bets: bets('p4', [
          (lucas, 'Corinthians 1 × 0 São Paulo', 30.0),
          (rafael, 'Corinthians 2 × 1 São Paulo', 30.0),
          (joao, 'Corinthians 0 × 0 São Paulo', 30.0),
        ]),
      ),
    ];
  }
}
