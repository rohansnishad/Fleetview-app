import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/vehicle_model.dart';

/// Detailed daily telemetry view for a selected vehicle (Info, Today's km, OS/RA/RD/Stop/Start/ND).
class VehicleDetailScreen extends StatefulWidget {
  const VehicleDetailScreen({
    super.key,
    required this.vehicle,
  });

  final VehicleModel vehicle;

  @override
  State<VehicleDetailScreen> createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  late bool _geoFenceEnabled;

  @override
  void initState() {
    super.initState();
    _geoFenceEnabled = widget.vehicle.geoFenceEnabled;
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = widget.vehicle;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: AppColors.primaryText),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Vehicle Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
            ),
            Text(
              'TRIP FOR ${vehicle.vehicleNumber}',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: AppColors.border, height: 1),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _DetailSectionHeader(title: 'VEHICLE INFO'),
              const SizedBox(height: 8),
              _buildVehicleInfoCard(vehicle),
              const SizedBox(height: 20),
              const _DetailSectionHeader(title: "TODAY'S JOURNEY"),
              const SizedBox(height: 8),
              _buildRouteCard(vehicle),
              const SizedBox(height: 20),
              const _DetailSectionHeader(title: 'TELEMETRY & EVENTS'),
              const SizedBox(height: 8),
              _buildTelemetryLegendCard(vehicle),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleInfoCard(VehicleModel vehicle) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          _InfoTableRow(
            label: 'Veh Reg No',
            value: vehicle.vehicleNumber,
            valueColor: AppColors.primary,
            isBold: true,
          ),
          const Divider(),
          _InfoTableRow(
            label: 'Transporter',
            value: vehicle.transporter,
          ),
          const Divider(),
          _InfoTableRow(
            label: 'Distance Today',
            value: '${vehicle.todayDistanceKm.toStringAsFixed(2)} km',
            valueColor: AppColors.primaryText,
            isBold: true,
          ),
          const Divider(),
          _InfoTableRow(
            label: 'Status',
            value: vehicle.status.label,
            valueColor: switch (vehicle.status) {
              VehicleStatus.moving => AppColors.success,
              VehicleStatus.stopped => AppColors.secondary,
              VehicleStatus.offline => AppColors.secondaryText,
            },
            isBold: true,
          ),
          const Divider(),
          _InfoTableRow(
            label: 'Last Updated',
            value: vehicle.lastUpdated,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCard(VehicleModel vehicle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryText,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 2,
                    height: 28,
                    color: AppColors.border,
                  ),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Start Location',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      vehicle.startLocation,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Last Position',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      vehicle.lastLocation,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTelemetryLegendCard(VehicleModel vehicle) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.errorTint,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    CupertinoIcons.location_circle_fill,
                    size: 18,
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'GeoFence',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                ),
                CupertinoSwitch(
                  value: _geoFenceEnabled,
                  activeTrackColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() => _geoFenceEnabled = value);
                  },
                ),
              ],
            ),
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.placemark_fill,
            iconColor: AppColors.success,
            iconBackground: AppColors.successTint,
            label: 'Last Position',
            count: vehicle.lastPositionCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.play_circle_fill,
            iconColor: AppColors.primaryText,
            iconBackground: AppColors.divider,
            label: 'Start',
            count: vehicle.startCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.speedometer,
            iconColor: AppColors.error,
            iconBackground: AppColors.errorTint,
            label: 'OverSpeed (OS)',
            count: vehicle.overSpeedCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.arrow_up_right_circle_fill,
            iconColor: AppColors.primary,
            iconBackground: AppColors.primaryTint,
            label: 'Rapid Acceleration (RA)',
            count: vehicle.rapidAccelerationCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.arrow_down_right_circle_fill,
            iconColor: AppColors.warning,
            iconBackground: AppColors.warningTint,
            label: 'Rapid Deceleration (RD)',
            count: vehicle.rapidDecelerationCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.stop_circle,
            iconColor: AppColors.secondaryText,
            iconBackground: AppColors.divider,
            label: 'Stop',
            count: vehicle.stopCount,
          ),
          const Divider(indent: 62),
          _TelemetryEventRow(
            icon: CupertinoIcons.wifi_slash,
            iconColor: AppColors.secondaryText,
            iconBackground: AppColors.divider,
            label: 'Disconnection (ND)',
            count: vehicle.disconnectionCount,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

class _DetailSectionHeader extends StatelessWidget {
  const _DetailSectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: AppColors.secondaryText,
          letterSpacing: 0.7,
        ),
      ),
    );
  }
}

class _InfoTableRow extends StatelessWidget {
  const _InfoTableRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.primaryText,
    this.isBold = false,
    this.isLast = false,
  });

  final String label;
  final String value;
  final Color valueColor;
  final bool isBold;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 118,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.secondaryText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 14,
                color: valueColor,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TelemetryEventRow extends StatelessWidget {
  const _TelemetryEventRow({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.label,
    required this.count,
    this.isLast = false,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String label;
  final int count;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final hasEvents = count > 0;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 32),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: hasEvents ? AppColors.primary : AppColors.divider,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: hasEvents ? Colors.white : AppColors.secondaryText,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
