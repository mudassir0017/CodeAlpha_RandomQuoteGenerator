import 'package:flutter_application_1/data/models/quote_model.dart';

abstract class QuoteLocalDataSource {
  List<QuoteModel> getQuotes();
}

class QuoteLocalDataSourceImpl implements QuoteLocalDataSource {
  static const List<QuoteModel> _quotes = [
    QuoteModel(
      quote: 'Stay hungry, stay foolish.',
      author: 'Steve Jobs',
    ),
    QuoteModel(
      quote: 'Dream big and dare to fail.',
      author: 'Norman Vaughan',
    ),
    QuoteModel(
      quote: 'Success is not final.',
      author: 'Winston Churchill',
    ),
    QuoteModel(
      quote: 'The future depends on what you do today.',
      author: 'Mahatma Gandhi',
    ),
  ];

  @override
  List<QuoteModel> getQuotes() => _quotes;
}
