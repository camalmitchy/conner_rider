import 'package:flutter/foundation.dart';

class RiderStatusNotifier extends ChangeNotifier {
  bool _isOnline = false;
  bool _incomingOrderPending = false;

  bool get isOnline => _isOnline;
  bool get incomingOrderPending => _incomingOrderPending;

  void toggle(void Function() onIncomingOrder) {
    _isOnline = !_isOnline;
    _incomingOrderPending = false;
    notifyListeners();

    if (_isOnline) {
      // Simulate incoming order after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (_isOnline) {
          _incomingOrderPending = true;
          notifyListeners();
          onIncomingOrder();
        }
      });
    }
  }

  void goOnline() {
    _isOnline = true;
    notifyListeners();
    Future.delayed(const Duration(seconds: 3), () {
      if (_isOnline) {
        _incomingOrderPending = true;
        notifyListeners();
      }
    });
  }

  void clearIncoming() {
    _incomingOrderPending = false;
    notifyListeners();
  }
}
