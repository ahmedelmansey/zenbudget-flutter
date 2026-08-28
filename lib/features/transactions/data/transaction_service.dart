import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/constants/api_constants.dart';
import 'transaction_model.dart';

class TransactionService {
  final Dio _dio = DioClient.createDio();

  /// Fetches the list of transactions from the backend server
  Future<List<TransactionModel>> getTransactions() async {
    try {
      final response = await _dio.get('${ApiConstants.baseUrl}/transactions');

      print('DEBUG - Request URL: ${ApiConstants.baseUrl}/transactions');
      print('DEBUG - Data Type Received: ${response.data.runtimeType}');
      print('DEBUG - Data Received: ${response.data}');

      List<dynamic> dataList = [];

      if (response.data is List) {
        dataList = response.data;
      } else if (response.data is Map<String, dynamic>) {
        final mapData = response.data as Map<String, dynamic>;

        if (mapData.containsKey('data') && mapData['data'] is List) {
          dataList = mapData['data'];
        } else if (mapData.containsKey('data') && mapData['data'] is Map<String, dynamic>) {
          final dataObj = mapData['data'] as Map<String, dynamic>;

          if (dataObj.containsKey('items') && dataObj['items'] is List) {
            dataList = dataObj['items'];
          } else if (dataObj.containsKey('\$values') && dataObj['\$values'] is List) {
            dataList = dataObj['\$values'];
          } else if (dataObj.containsKey('transactions') && dataObj['transactions'] is List) {
            dataList = dataObj['transactions'];
          } else {
            print('🔴 Unrecognized payload inside data object keys: ${dataObj.keys}');
            return [];
          }
        }
      }

      return dataList
          .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('🔴 ERROR FETCHING TRANSACTIONS: $e');
      throw Exception('Failed to load transactions');
    }
  }

  /// Sends a request to add a new transaction
  Future<bool> addTransaction(TransactionModel transaction) async {
    try {
      await _dio.post(
        '${ApiConstants.baseUrl}/transactions',
        data: transaction.toJson(),
      );
      return true;
    } catch (e) {
      print('🔴 ERROR ADDING TRANSACTION: $e');
      return false;
    }
  }

  /// Deletes a transaction by its ID
  Future<bool> deleteTransaction(String id) async {
    try {
      await _dio.delete('${ApiConstants.baseUrl}/transactions/$id');
      return true;
    } catch (e) {
      print('🔴 ERROR DELETING TRANSACTION: $e');
      return false;
    }
  }
}