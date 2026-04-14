class RiderProfile {
  final String name;
  final String phone;
  final String initials;
  final double rating;
  final int totalTrips;
  final String memberSince;
  final String vehicle;
  final String plate;

  const RiderProfile({
    required this.name,
    required this.phone,
    required this.initials,
    required this.rating,
    required this.totalTrips,
    required this.memberSince,
    required this.vehicle,
    required this.plate,
  });
}

class OrderItem {
  final String name;
  final int qty;
  const OrderItem(this.name, this.qty);
}

class IncomingOrder {
  final String id;
  final String restaurant;
  final String restaurantArea;
  final double pickupDistance;
  final int pickupMinutes;
  final String customerName;
  final String deliveryArea;
  final double deliveryDistance;
  final int deliveryMinutes;
  final List<OrderItem> items;
  final int orderTotal;
  final int riderEarnings;

  const IncomingOrder({
    required this.id,
    required this.restaurant,
    required this.restaurantArea,
    required this.pickupDistance,
    required this.pickupMinutes,
    required this.customerName,
    required this.deliveryArea,
    required this.deliveryDistance,
    required this.deliveryMinutes,
    required this.items,
    required this.orderTotal,
    required this.riderEarnings,
  });
}

class TripRecord {
  final String id;
  final String date;
  final String time;
  final String fromArea;
  final String toArea;
  final double distanceKm;
  final int durationMin;
  final int earnings;
  final String customerName;
  final String status;

  const TripRecord({
    required this.id,
    required this.date,
    required this.time,
    required this.fromArea,
    required this.toArea,
    required this.distanceKm,
    required this.durationMin,
    required this.earnings,
    required this.customerName,
    required this.status,
  });
}

class DayEarnings {
  final String day;
  final int amount;
  final int trips;
  const DayEarnings(this.day, this.amount, this.trips);
}

// Monthly earnings — 4 weeks
const mockMonthEarnings = [
  DayEarnings('Wk 1', 3200, 28),
  DayEarnings('Wk 2', 4100, 36),
  DayEarnings('Wk 3', 3850, 33),
  DayEarnings('Wk 4', 4850, 42),
];

// Daily earnings — 24 hours (grouped by 3h slots)
const mockDailyEarnings = [
  DayEarnings('6AM', 0, 0),
  DayEarnings('9AM', 180, 2),
  DayEarnings('12PM', 320, 3),
  DayEarnings('3PM', 260, 2),
  DayEarnings('6PM', 160, 1),
  DayEarnings('9PM', 0, 0),
];

class RiderNotification {
  final String title;
  final String subtitle;
  final String time;
  final String type; // 'order' | 'earnings' | 'rating' | 'alert'
  final bool isRead;
  const RiderNotification({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

// ── Mock data ────────────────────────────────────────────────────────────────

const mockRider = RiderProfile(
  name: 'James Mwangi',
  phone: '+254 712 345 678',
  initials: 'JM',
  rating: 4.8,
  totalTrips: 42,
  memberSince: 'Jan 2025',
  vehicle: 'Bajaj Boxer 150',
  plate: 'KDA 123X',
);

const mockIncomingOrder = IncomingOrder(
  id: 'CS-00421',
  restaurant: 'Corner Spot Outlet',
  restaurantArea: 'Westlands',
  pickupDistance: 0.8,
  pickupMinutes: 5,
  customerName: 'Brian Ochieng',
  deliveryArea: 'Kilimani',
  deliveryDistance: 3.2,
  deliveryMinutes: 18,
  items: [
    OrderItem('Chicken Fries', 2),
    OrderItem('Smokie Meal', 1),
    OrderItem('Soda', 2),
  ],
  orderTotal: 950,
  riderEarnings: 120,
);

const mockTripHistory = [
  TripRecord(
    id: 'CS-00421',
    date: 'Today',
    time: '2:45 PM',
    fromArea: 'Westlands',
    toArea: 'Kilimani',
    distanceKm: 3.2,
    durationMin: 22,
    earnings: 120,
    customerName: 'Brian Ochieng',
    status: 'Completed',
  ),
  TripRecord(
    id: 'CS-00418',
    date: 'Today',
    time: '11:20 AM',
    fromArea: 'Westlands',
    toArea: 'Lavington',
    distanceKm: 2.8,
    durationMin: 18,
    earnings: 105,
    customerName: 'Amina Hassan',
    status: 'Completed',
  ),
  TripRecord(
    id: 'CS-00415',
    date: 'Yesterday',
    time: '6:10 PM',
    fromArea: 'Westlands',
    toArea: 'Parklands',
    distanceKm: 1.9,
    durationMin: 14,
    earnings: 90,
    customerName: 'Peter Kamau',
    status: 'Completed',
  ),
  TripRecord(
    id: 'CS-00410',
    date: 'Yesterday',
    time: '1:35 PM',
    fromArea: 'Westlands',
    toArea: 'Upperhill',
    distanceKm: 4.1,
    durationMin: 28,
    earnings: 140,
    customerName: 'Grace Njeri',
    status: 'Completed',
  ),
  TripRecord(
    id: 'CS-00405',
    date: '7 Apr',
    time: '9:50 AM',
    fromArea: 'Westlands',
    toArea: 'South B',
    distanceKm: 5.6,
    durationMin: 35,
    earnings: 165,
    customerName: 'David Otieno',
    status: 'Completed',
  ),
];

const mockWeekEarnings = [
  DayEarnings('Mon', 620, 6),
  DayEarnings('Tue', 480, 4),
  DayEarnings('Wed', 750, 7),
  DayEarnings('Thu', 920, 8),
  DayEarnings('Fri', 680, 6),
  DayEarnings('Sat', 850, 7),
  DayEarnings('Sun', 550, 4),
];

const mockNotifications = [
  RiderNotification(
    title: 'New order assigned',
    subtitle: 'Order #CS-00421 — Westlands to Kilimani',
    time: '2 min ago',
    type: 'order',
    isRead: false,
  ),
  RiderNotification(
    title: 'Earnings deposited',
    subtitle: 'KES 1,200 has been sent to your M-Pesa',
    time: 'Yesterday',
    type: 'earnings',
    isRead: false,
  ),
  RiderNotification(
    title: 'Your rating improved to 4.8 ★',
    subtitle: 'Keep up the great work!',
    time: '2 days ago',
    type: 'rating',
    isRead: true,
  ),
  RiderNotification(
    title: 'Complete your document verification',
    subtitle: 'Your ID verification is still pending',
    time: '3 days ago',
    type: 'alert',
    isRead: true,
  ),
];
