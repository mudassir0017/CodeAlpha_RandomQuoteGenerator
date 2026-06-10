import 'package:flutter_application_1/data/datasources/quote_local_data_source.dart';
import 'package:flutter_application_1/domain/entities/quote.dart';
import 'package:flutter_application_1/domain/repositories/quote_repository.dart';

class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteLocalDataSource _dataSource;

  QuoteRepositoryImpl(this._dataSource);

  @override
  List<Quote> getQuotes() {
    return _dataSource.getQuotes().map((model) => model.toEntity()).toList();
  }

  @override
  int get quoteCount => _dataSource.getQuotes().length;
}
