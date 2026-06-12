import 'package:equatable/equatable.dart';

class FavoriteEntity extends Equatable {
  final String id;
  final String productId;
  final String userId;
  final DateTime savedAt;

  const FavoriteEntity({
    required this.id,
    required this.productId,
    required this.userId,
    required this.savedAt,
  });

  @override
  List<Object?> get props => [id, productId, userId, savedAt];
}