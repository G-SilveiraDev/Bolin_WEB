import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_bolin/core/formatters.dart';
import 'package:flutter_bolin/models/pool.dart';
import 'package:flutter_bolin/repositories/mock_data.dart';

void main() {
  final now = DateTime(2026, 11, 27, 20);

  test('Pool.fromJson/toJson preserva os dados', () {
    final pool = MockData.pools(now).first;
    final copy = Pool.fromJson(pool.toJson());

    expect(copy.id, pool.id);
    expect(copy.bets.length, pool.bets.length);
    expect(copy.totalPrize, 150);
    expect(copy.summary, 'Equipe Azul × Equipe Laranja');
    expect(MockData.pools(now)[1].summary,
        'Qual álbum vence a categoria principal?');
  });

  test('regras de prazo', () {
    final pools = MockData.pools(now);
    expect(pools[0].acceptsBets(now), isFalse);
    expect(pools[0].awaitingWinner(now), isTrue);
    expect(pools[1].acceptsBets(now), isTrue);
    expect(pools[3].isClosed, isTrue);
    expect(pools[3].winnerBet?.userName, 'Rafael Souza');
  });

  test('formatadores', () {
    expect(Formatters.currency(1500.5), 'R\$ 1.500,50');
    expect(Formatters.parseAmount('1.250,00'), 1250);
    expect(Formatters.parseAmount('50.5'), 50.5);
    expect(Formatters.initials('Rafael Souza'), 'RS');
  });
}
