/// Live connectivity and movement state of a fleet vehicle.
enum VehicleStatus {
  moving('Moving'),
  stopped('Stopped'),
  offline('Offline');

  const VehicleStatus(this.label);
  final String label;
}

/// Model representing a tracked fleet vehicle and its daily telemetry counts.
class VehicleModel {
  const VehicleModel({
    required this.serialNumber,
    required this.vehicleNumber,
    required this.transporter,
    required this.todayDistanceKm,
    required this.status,
    required this.geoFenceEnabled,
    required this.lastPositionCount,
    required this.startCount,
    required this.overSpeedCount,
    required this.rapidAccelerationCount,
    required this.rapidDecelerationCount,
    required this.stopCount,
    required this.disconnectionCount,
    required this.startLocation,
    required this.lastLocation,
    required this.lastUpdated,
  });

  final int serialNumber;
  final String vehicleNumber;
  final String transporter;
  final double todayDistanceKm;
  final VehicleStatus status;
  final bool geoFenceEnabled;
  final int lastPositionCount;
  final int startCount;
  final int overSpeedCount;
  final int rapidAccelerationCount;
  final int rapidDecelerationCount;
  final int stopCount;
  final int disconnectionCount;
  final String startLocation;
  final String lastLocation;
  final String lastUpdated;
}
