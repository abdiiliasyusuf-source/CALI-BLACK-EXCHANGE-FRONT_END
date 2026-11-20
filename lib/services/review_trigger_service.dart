import 'package:flutter/material.dart';
import 'dart:math';

import 'in_app_review_service.dart';

/// Service for managing strategic in-app review triggers.
/// Implements neutral-timing strategies to request reviews after key user actions.
class ReviewTriggerService {
  static const int _successfulTransactionsThreshold = 3;
  static const double _reviewProbability = 0.3; // 30% chance to trigger

  /// Tracks the number of successful transactions in the current session
  static int _transactionCount = 0;

  /// Flag to prevent multiple review requests
  static bool _reviewRequestedThisSession = false;

  /// Call after a user successfully completes a transaction.
  /// This may trigger an in-app review based on strategic timing.
  static void notifyTransactionSuccess() {
    _transactionCount++;
    _checkAndRequestReview();
  }

  /// Call after a user successfully completes a currency exchange.
  /// Higher priority for requesting reviews due to transaction importance.
  static void notifyExchangeSuccess() {
    _transactionCount++;
    _checkAndRequestReview(highPriority: true);
  }

  /// Call after a successful deposit.
  /// Moderate priority for requesting reviews.
  static void notifyDepositSuccess() {
    _transactionCount++;
    _checkAndRequestReview(highPriority: false);
  }

  /// Check if conditions are met to request a review.
  static void _checkAndRequestReview({bool highPriority = false}) {
    if (_reviewRequestedThisSession) {
      debugPrint('[ReviewTriggerService] Review already requested this session');
      return;
    }

    // For high-priority actions (exchanges), use lower threshold
    final threshold =
        highPriority ? (_successfulTransactionsThreshold - 1) : _successfulTransactionsThreshold;

    if (_transactionCount >= threshold) {
      // Use probability to avoid being too aggressive
      final shouldTrigger = Random().nextDouble() < _reviewProbability;

      if (shouldTrigger) {
        debugPrint('[ReviewTriggerService] Triggering review request');
        _reviewRequestedThisSession = true;
        _requestReview();
      }
    }
  }

  /// Request the in-app review with error handling.
  static Future<void> _requestReview() async {
    try {
      await InAppReviewService.requestReview();
    } catch (e) {
      debugPrint('[ReviewTriggerService] Error requesting review: $e');
      // Silently fail - don't disrupt user experience
    }
  }

  /// Reset the session counters (call when user logs out or app resets).
  static void resetSession() {
    _transactionCount = 0;
    _reviewRequestedThisSession = false;
    debugPrint('[ReviewTriggerService] Session reset');
  }

  /// Get the current transaction count (useful for testing/debugging).
  static int getTransactionCount() => _transactionCount;

  /// Check if a review has already been requested in this session.
  static bool hasReviewBeenRequested() => _reviewRequestedThisSession;
}
