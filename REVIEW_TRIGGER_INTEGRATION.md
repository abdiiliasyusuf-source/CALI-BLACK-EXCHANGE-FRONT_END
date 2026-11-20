# Review Trigger Integration Guide

This guide shows how to integrate the `ReviewTriggerService` into your transaction screens to enable strategic in-app review prompts.

## Quick Integration

### 1. Import the Service

```dart
import '../services/review_trigger_service.dart';
```

### 2. Add Triggers to Transaction Completion

#### After Exchange Transaction (Exchange Screen)

```dart
// In ExchangeScreen, after successful exchange:
try {
  // ... perform exchange ...
  final success = await _performExchange();
  
  if (success) {
    // Notify review service of successful exchange
    ReviewTriggerService.notifyExchangeSuccess();
    
    // Show success message, navigate, etc.
    _showSuccessDialog();
  }
} catch (e) {
  // Handle error
}
```

#### After Deposit (Deposit Screen)

```dart
// In DepositScreen, after successful deposit:
try {
  // ... perform deposit ...
  final success = await _performDeposit();
  
  if (success) {
    // Notify review service of successful deposit
    ReviewTriggerService.notifyDepositSuccess();
    
    // Show confirmation, update UI, etc.
    _showDepositSuccess();
  }
} catch (e) {
  // Handle error
}
```

#### After Withdrawal (Withdrawal Screen)

```dart
// In WithdrawalScreen, after successful withdrawal:
try {
  // ... perform withdrawal ...
  final success = await _performWithdrawal();
  
  if (success) {
    // Notify review service
    ReviewTriggerService.notifyTransactionSuccess();
    
    // Show success message, etc.
    _showWithdrawalSuccess();
  }
} catch (e) {
  // Handle error
}
```

### 3. Reset Session on Logout

```dart
// In WalletState.logout() or DashboardScreen._performLogout():
try {
  // ... logout logic ...
  await performLogout();
  
  // Reset review session
  ReviewTriggerService.resetSession();
} catch (e) {
  // Handle error
}
```

## Trigger Behavior

### Transaction Thresholds

- **Regular transactions**: Triggers after 3 successful transactions
- **Exchanges**: Triggers after 2 successful exchanges (higher priority)
- **Deposits**: Same as regular transactions

### Probability Algorithm

Even when thresholds are met, the review only shows with 30% probability:

```
Transaction Count >= Threshold && Random() < 0.3 → Show Review
```

This prevents review fatigue and respects user experience.

### Session Management

- Counters reset when user logs out
- Only one review request per session
- Multiple dismissals are allowed (doesn't block functionality)

## Testing Review Triggers

### Manual Testing Steps

1. **Login to app**
2. **Complete first successful transaction** (deposit/exchange/withdraw)
   - No review prompt expected
3. **Complete second successful transaction**
   - No review prompt expected (usually)
4. **Complete third successful transaction**
   - Review prompt may appear (30% chance)
5. **For faster testing** (modify threshold temporarily):

```dart
// In review_trigger_service.dart (for testing only)
static const int _successfulTransactionsThreshold = 1; // Show faster
static const double _reviewProbability = 1.0; // Always show
```

### Debug Output

The service logs useful debug information:

```dart
// When you call notify methods, check logcat/console:
[ReviewTriggerService] Triggering review request
[ReviewTriggerService] Review already requested this session
[ReviewTriggerService] Session reset
```

### Monitor With Helper Methods

```dart
// In your debug screen or inspector:
print(ReviewTriggerService.getTransactionCount()); // Current count
print(ReviewTriggerService.hasReviewBeenRequested()); // Was review shown?
```

## Configuration Options

### Adjust Trigger Frequency

**More frequent reviews**:
```dart
// Make reviews appear after fewer transactions
static const int _successfulTransactionsThreshold = 1;
// Make reviews appear more often
static const double _reviewProbability = 0.6; // 60% chance
```

**Less frequent reviews**:
```dart
// Make reviews appear after more transactions
static const int _successfulTransactionsThreshold = 5;
// Make reviews appear less often
static const double _reviewProbability = 0.1; // 10% chance
```

### Remove a Trigger Type

If you don't want reviews after a specific action:

```dart
// Instead of:
ReviewTriggerService.notifyDepositSuccess();

// Use:
// (Just don't call notify method - review won't trigger for this action)
```

## Error Handling

The review service handles all errors gracefully:

```dart
// This won't throw or crash the app:
ReviewTriggerService.notifyExchangeSuccess();

// Even if:
// - Google Play services unavailable
// - Device doesn't support in-app review
// - Review API fails
```

No try-catch needed - errors are logged and silently ignored.

## Best Practices

✅ **DO**:
- Call notify methods only after confirmed success
- Reset session on logout
- Use high-priority methods for important transactions
- Let the probability system prevent review fatigue

❌ **DON'T**:
- Call multiple notify methods for same transaction
- Call notify methods on failure
- Manually show dialogs - let service handle it
- Modify session state directly

## Implementation Checklist

- [ ] Import `ReviewTriggerService` in transaction screens
- [ ] Add `notifyExchangeSuccess()` to exchange completion
- [ ] Add `notifyDepositSuccess()` to deposit completion
- [ ] Add `notifyTransactionSuccess()` to withdrawal completion
- [ ] Add `ReviewTriggerService.resetSession()` to logout
- [ ] Test with temporary low thresholds
- [ ] Verify debug logs appear
- [ ] Remove test configuration before production
- [ ] Verify app doesn't crash if review unavailable

## Troubleshooting

### Review Prompt Not Appearing

1. Check transaction count: `ReviewTriggerService.getTransactionCount()`
2. Verify notify method is called on success
3. Check if already requested: `ReviewTriggerService.hasReviewBeenRequested()`
4. Lower threshold temporarily to test

### App Crashes on Review

Review service handles all errors - if crashing, likely elsewhere:
1. Check try-catch blocks in transaction code
2. Verify imports are correct
3. Check error logs for other issues

### Review Appearing Too Often

Increase threshold or reduce probability:
```dart
static const int _successfulTransactionsThreshold = 5;
static const double _reviewProbability = 0.15; // 15%
```

## Production Deployment

Before releasing:

1. ✅ All notify calls added to transaction completions
2. ✅ Session reset on logout
3. ✅ Threshold and probability configured appropriately
4. ✅ Tested on physical device
5. ✅ App signed and uploaded to Play Store
6. ✅ No crashes related to review functionality
7. ✅ Debug logs removed or disabled

---

For more details, see [IMPLEMENTATION_GUIDE.md](./IMPLEMENTATION_GUIDE.md)
