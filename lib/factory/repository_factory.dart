import '../repositories/auth_repository.dart';
import '../repositories/mock_data.dart';
import '../repositories/pool_repository.dart';

/// Cria e mantém as instâncias dos repositórios do aplicativo.
class RepositoryFactory {
  final AuthRepository auth;
  final PoolRepository pools;

  const RepositoryFactory._({required this.auth, required this.pools});

  /// Repositórios em memória com os dados dos wireframes.
  factory RepositoryFactory.inMemory({
    Duration latency = const Duration(milliseconds: 600),
    DateTime Function()? clock,
  }) {
    final now = (clock ?? DateTime.now)();
    return RepositoryFactory._(
      auth: InMemoryAuthRepository(
        latency: latency,
        users: MockData.users,
      ),
      pools: InMemoryPoolRepository(
        latency: latency,
        seed: MockData.pools(now),
        clock: clock,
      ),
    );
  }

  /// Permite injetar implementações próprias (API real, testes).
  factory RepositoryFactory.custom({
    required AuthRepository auth,
    required PoolRepository pools,
  }) {
    return RepositoryFactory._(auth: auth, pools: pools);
  }
}
