import 'package:flutter_application_1/domain/entities/quote.dart';

class QuoteModel {
  final String quote;
  final String author;

  const QuoteModel({
    required this.quote,
    required this.author,
  });

  Quote toEntity() {
    return Quote(text: quote, author: author);
  }
}
