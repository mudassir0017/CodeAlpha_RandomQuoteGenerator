import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/presentation/controllers/quote_controller.dart';
import 'package:flutter_application_1/presentation/widgets/quote_card.dart';
import 'package:get/get.dart';

class HomePage extends GetView<QuoteController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 24),
                _buildHeader(context),
                const Spacer(),
                Obx(
                  () => QuoteCard(
                    quote: controller.currentQuote,
                    author: controller.currentAuthor,
                    quoteKey: controller.index.value,
                    isLoading: controller.isGenerating.value,
                  ),
                ),
                const SizedBox(height: 20),
                Obx(() => _buildQuoteIndicator(context)),
                const Spacer(flex: 2),
                _buildActions(context),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Quote Generator',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Discover inspiration, one quote at a time',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
              ),
        ),
      ],
    );
  }

  Widget _buildQuoteIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        'Quote ${controller.currentPosition} of ${controller.quoteCount}',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: Obx(
            () => ElevatedButton.icon(
              onPressed: controller.isGenerating.value
                  ? null
                  : controller.generateQoute,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppTheme.primary,
                disabledBackgroundColor: Colors.white.withValues(alpha: 0.5),
              ),
              icon: controller.isGenerating.value
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppTheme.primary.withValues(alpha: 0.6),
                      ),
                    )
                  : const Icon(Icons.refresh_rounded),
              label: Text(
                controller.isGenerating.value ? 'Loading...' : 'New Quote',
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: controller.copyQuoteToClipboard,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(
                color: Colors.white.withValues(alpha: 0.6),
                width: 1.5,
              ),
            ),
            icon: const Icon(Icons.copy_rounded, size: 20),
            label: const Text('Copy Quote'),
          ),
        ),
      ],
    );
  }
}
