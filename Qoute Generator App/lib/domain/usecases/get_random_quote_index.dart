import 'dart:math';

import 'package:flutter_application_1/domain/repositories/quote_repository.dart';

class GetRandomQuoteIndex {
  final QuoteRepository _repository;

  GetRandomQuoteIndex(this._repository);

  int call() {
    return Random().nextInt(_repository.quoteCount);
  }
}
