import 'package:flutter_application_1/data/datasources/quote_local_data_source.dart';
import 'package:flutter_application_1/data/repositories/quote_repository_impl.dart';
import 'package:flutter_application_1/domain/repositories/quote_repository.dart';
import 'package:flutter_application_1/domain/usecases/get_random_quote_index.dart';
import 'package:flutter_application_1/presentation/controllers/quote_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuoteLocalDataSource>(QuoteLocalDataSourceImpl.new);
    Get.lazyPut<QuoteRepository>(
      () => QuoteRepositoryImpl(Get.find<QuoteLocalDataSource>()),
    );
    Get.lazyPut<GetRandomQuoteIndex>(
      () => GetRandomQuoteIndex(Get.find<QuoteRepository>()),
    );
    Get.lazyPut<QuoteController>(
      () => QuoteController(
        Get.find<QuoteRepository>(),
        Get.find<GetRandomQuoteIndex>(),
      ),
    );
  }
}
