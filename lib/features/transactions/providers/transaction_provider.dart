import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/transaction_model.dart';
import '../data/transaction_service.dart';

/// Provider for accessing the transaction service instance.
final transactionServiceProvider = Provider((ref) => TransactionService());

/// State notifier responsible for fetching, adding, and deleting transactions.
class TransactionNotifier extends AsyncNotifier<List<TransactionModel>> {
  @override
  Future<List<TransactionModel>> build() async {
    return ref.read(transactionServiceProvider).getTransactions();
  }

  /// Adds a new transaction and refreshes the list upon success.
  Future<void> addTransaction(TransactionModel transaction) async {
    final success = await ref.read(transactionServiceProvider).addTransaction(transaction);
    if (success) {
      ref.invalidateSelf();
    }
  }

  /// Deletes a transaction by its ID and refreshes the list upon success.
  Future<void> deleteTransaction(String id) async {
    final success = await ref.read(transactionServiceProvider).deleteTransaction(id);
    if (success) {
      ref.invalidateSelf();
    }
  }
}

/// Global provider exposing the transaction list state.
final transactionsProvider = AsyncNotifierProvider<TransactionNotifier, List<TransactionModel>>(() {
  return TransactionNotifier();
});