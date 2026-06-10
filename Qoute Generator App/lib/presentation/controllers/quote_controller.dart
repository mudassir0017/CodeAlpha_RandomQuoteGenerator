import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/domain/entities/quote.dart';
import 'package:flutter_application_1/domain/repositories/quote_repository.dart';
import 'package:flutter_application_1/domain/usecases/get_random_quote_index.dart';
import 'package:get/get.dart';

class QuoteController extends GetxController {
  final QuoteRepository _repository;
  final GetRandomQuoteIndex _getRandomQuoteIndex;

  QuoteController(this._repository, this._getRandomQuoteIndex);

  final RxInt index = 0.obs;
  final RxBool isGenerating = false.obs;

  List<Quote> get _quotes => _repository.getQuotes();

  String get currentQuote => _quotes[index.value].text;

  String get currentAuthor => _quotes[index.value].author;

  int get quoteCount => _repository.quoteCount;

  int get currentPosition => index.value + 1;

  Future<void> generateQoute() async {
    if (isGenerating.value) return;

    isGenerating.value = true;
    HapticFeedback.lightImpact();

    await Future<void>.delayed(const Duration(milliseconds: 200));

    index.value = _getRandomQuoteIndex();
    isGenerating.value = false;
  }

  Future<void> copyQuoteToClipboard() async {
    final text = '"$currentQuote"\n— $currentAuthor';
    await Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.mediumImpact();

    Get.snackbar(
      'Copied',
      'Quote copied to clipboard',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.check_circle_outline, color: Colors.white),
      backgroundColor: const Color(0xFF4A1FB8),
      colorText: Colors.white,
    );
  }
}
