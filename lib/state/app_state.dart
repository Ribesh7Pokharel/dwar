import 'package:flutter/foundation.dart';

/// ---- Models -------------------------------------------------------

class VisitorRequest {
  final String id;
  final String name;
  final String purpose;
  final String unit;
  String status; // pending | approved | denied
  final DateTime createdAt;

  VisitorRequest({
    required this.id,
    required this.name,
    required this.purpose,
    required this.unit,
    this.status = 'pending',
    required this.createdAt,
  });
}

class GuestBooking {
  final String id;
  final String guestName;
  final String unit;
  final String hostName;
  final DateTime checkIn;
  final DateTime checkOut;
  bool idVerified;
  bool checkedIn;

  GuestBooking({
    required this.id,
    required this.guestName,
    required this.unit,
    required this.hostName,
    required this.checkIn,
    required this.checkOut,
    this.idVerified = false,
    this.checkedIn = false,
  });
}

class LogEntry {
  final String label;
  final String detail;
  final DateTime time;
  final String kind; // visitor | guest

  LogEntry(
      {required this.label,
      required this.detail,
      required this.time,
      required this.kind});
}

/// ---- State ----------------------------------------------------------
/// Single in-memory store for the whole demo. No backend, no persistence —
/// resets every time the app restarts. Good enough for "play with it live"
/// in a meeting; not meant to survive a phone reboot.

class AppState extends ChangeNotifier {
  int _counter = 0;
  String _nextId() => 'id_${_counter++}';

  final List<VisitorRequest> visitorRequests = [];
  final List<GuestBooking> bookings = [];
  final List<LogEntry> logs = [];

  static const units = ['4B', '2A', '6C', '7A', '1F'];
  static const purposes = [
    'Delivery',
    'Guest',
    'Cab / Ride',
    'Maintenance',
    'Other'
  ];

  AppState() {
    _seed();
  }

  void _seed() {
    visitorRequests.add(VisitorRequest(
      id: _nextId(),
      name: 'Maya Gurung',
      purpose: 'Guest',
      unit: '2A',
      status: 'approved',
      createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
    ));
    logs.add(LogEntry(
      label: 'Maya Gurung → 2A',
      detail: 'Approved by resident',
      time: DateTime.now().subtract(const Duration(minutes: 24)),
      kind: 'visitor',
    ));
    bookings.add(GuestBooking(
      id: _nextId(),
      guestName: 'Marco Lin',
      unit: '7A',
      hostName: 'Bikash Thapa',
      checkIn: DateTime.now().subtract(const Duration(days: 1)),
      checkOut: DateTime.now().add(const Duration(days: 2)),
      idVerified: true,
      checkedIn: true,
    ));
    logs.add(LogEntry(
      label: 'Marco Lin → 7A',
      detail: 'Guest checked in, ID verified',
      time: DateTime.now().subtract(const Duration(days: 1)),
      kind: 'guest',
    ));
  }

  // ---- visitor / guard flow ----

  void addVisitorRequest(
      {required String name, required String purpose, required String unit}) {
    visitorRequests.insert(
      0,
      VisitorRequest(
          id: _nextId(),
          name: name,
          purpose: purpose,
          unit: unit,
          createdAt: DateTime.now()),
    );
    notifyListeners();
  }

  void decideVisitor(String id, bool approve) {
    final req = visitorRequests.firstWhere((v) => v.id == id);
    req.status = approve ? 'approved' : 'denied';
    logs.insert(
      0,
      LogEntry(
        label: '${req.name} → ${req.unit}',
        detail: approve ? 'Approved by resident' : 'Denied by resident',
        time: DateTime.now(),
        kind: 'visitor',
      ),
    );
    notifyListeners();
  }

  // ---- guest / airbnb flow ----

  void addBooking({
    required String guestName,
    required String unit,
    required String hostName,
    required DateTime checkIn,
    required DateTime checkOut,
  }) {
    bookings.insert(
      0,
      GuestBooking(
        id: _nextId(),
        guestName: guestName,
        unit: unit,
        hostName: hostName,
        checkIn: checkIn,
        checkOut: checkOut,
      ),
    );
    notifyListeners();
  }

  void verifyGuest(String id) {
    final b = bookings.firstWhere((b) => b.id == id);
    b.idVerified = true;
    notifyListeners();
  }

  void checkInGuest(String id) {
    final b = bookings.firstWhere((b) => b.id == id);
    b.checkedIn = true;
    logs.insert(
      0,
      LogEntry(
        label: '${b.guestName} → ${b.unit}',
        detail: 'Guest checked in, ID verified',
        time: DateTime.now(),
        kind: 'guest',
      ),
    );
    notifyListeners();
  }
}

/// Single shared instance for the whole app — simplest possible state
/// sharing for a demo. Swap for Provider/BLoC if this grows past a pitch.
final appState = AppState();
