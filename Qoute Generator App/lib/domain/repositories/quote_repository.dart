import 'package:flutter_application_1/domain/entities/quote.dart';

abstract class QuoteRepository {
  List<Quote> getQuotes();

  int get quoteCount;
}
