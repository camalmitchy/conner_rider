import 'package:flutter/foundation.dart';
import '../mock_data.dart';

enum DeliveryStep { pickUp, dropOff }

class ActiveOrderNotifier extends ChangeNotifier {
  IncomingOrder? _order;
  DeliveryStep _step = DeliveryStep.pickUp;

  IncomingOrder? get order => _order;
  DeliveryStep get step => _step;
  bool get hasOrder => _order != null;

  void setOrder(IncomingOrder order) {
    _order = order;
    _step = DeliveryStep.pickUp;
    notifyListeners();
  }

  void advanceToDropOff() {
    _step = DeliveryStep.dropOff;
    notifyListeners();
  }

  void completeOrder() {
    _order = null;
    _step = DeliveryStep.pickUp;
    notifyListeners();
  }
}
