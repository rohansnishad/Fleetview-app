import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../models/vehicle_model.dart';
import '../home/vehicle_detail_screen.dart';

enum _MisSortColumn {
  serialNumber,
  assetId,
  osToday,
  raToday,
  rdToday,
  distanceToday,
}

/// MIS Report tab presenting daily OS, RA, RD, and Distance metrics for all 15 vehicles.
class MisScreen extends StatefulWidget {
  const MisScreen({super.key});

  @override
  State<MisScreen> createState() => _MisScreenState();
}

class _MisScreenState extends State<MisScreen> {
  _MisSortColumn _sortColumn = _MisSortColumn.serialNumber;
  bool _ascending = true;

  List<VehicleModel> get _sortedVehicles {
    final list = List<VehicleModel>.from(DummyData.vehicles);
    list.sort((a, b) {
      final result = switch (_sortColumn) {
        _MisSortColumn.serialNumber => a.serialNumber.compareTo(b.serialNumber),
        _MisSortColumn.assetId => a.vehicleNumber.compareTo(b.vehicleNumber),
        _MisSortColumn.osToday => a.overSpeedCount.compareTo(b.overSpeedCount),
        _MisSortColumn.raToday =>
          a.rapidAccelerationCount.compareTo(b.rapidAccelerationCount),
        _MisSortColumn.rdToday =>
          a.rapidDecelerationCount.compareTo(b.rapidDecelerationCount),
        _MisSortColumn.distanceToday =>
          a.todayDistanceKm.compareTo(b.todayDistanceKm),
      };
      return _ascending ? result : -result;
    });
    return list;
  }

  void _onSort(_MisSortColumn column) {
    setState(() {
      if (_sortColumn == column) {
        _ascending = !_ascending;
      } else {
        _sortColumn = column;
        _ascending = true;
      }
    });
  }

  Color _rowMetricTint(VehicleModel vehicle) {
    return switch (vehicle.status) {
      VehicleStatus.moving when vehicle.overSpeedCount == 0 =>
        const Color(0xFFD1FAE5),
      VehicleStatus.moving => const Color(0xFFFFF8EC),
      VehicleStatus.stopped => const Color(0xFFFFEDD5),
      VehicleStatus.offline => const Color(0xFFF1F5F9),
    };
  }

  void _openVehicleDetails(VehicleModel vehicle) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => VehicleDetailScreen(vehicle: vehicle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = _sortedVehicles;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'MIS Report',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryText,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTint,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${vehicles.length} Vehicles',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border, width: 1),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 16,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      const minTableWidth = 360.0;
                      final tableWidth = constraints.maxWidth > minTableWidth
                          ? constraints.maxWidth
                          : minTableWidth;

                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: tableWidth,
                          child: Column(
                            children: [
                              _buildHeaderRow(),
                              const Divider(
                                height: 1,
                                color: AppColors.border,
                              ),
                              Expanded(
                                child: ListView.separated(
                                  physics: const BouncingScrollPhysics(
                                    parent: AlwaysScrollableScrollPhysics(),
                                  ),
                                  itemCount: vehicles.length,
                                  separatorBuilder: (_, __) => const Divider(
                                    height: 1,
                                    color: AppColors.divider,
                                  ),
                                  itemBuilder: (context, index) {
                                    final vehicle = vehicles[index];
                                    return _buildDataRow(vehicle);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          _HeaderCell(
            width: 38,
            label: 'Sr\nNo',
            isActive: _sortColumn == _MisSortColumn.serialNumber,
            ascending: _ascending,
            onTap: () => _onSort(_MisSortColumn.serialNumber),
          ),
          _HeaderCell(
            width: 108,
            label: 'Asset Id',
            alignment: Alignment.centerLeft,
            isActive: _sortColumn == _MisSortColumn.assetId,
            ascending: _ascending,
            onTap: () => _onSort(_MisSortColumn.assetId),
          ),
          Container(width: 1, height: 28, color: AppColors.border),
          Expanded(
            child: _HeaderCell(
              label: 'Os',
              isActive: _sortColumn == _MisSortColumn.osToday,
              ascending: _ascending,
              onTap: () => _onSort(_MisSortColumn.osToday),
            ),
          ),
          Expanded(
            child: _HeaderCell(
              label: 'Ra',
              isActive: _sortColumn == _MisSortColumn.raToday,
              ascending: _ascending,
              onTap: () => _onSort(_MisSortColumn.raToday),
            ),
          ),
          Expanded(
            child: _HeaderCell(
              label: 'Rd',
              isActive: _sortColumn == _MisSortColumn.rdToday,
              ascending: _ascending,
              onTap: () => _onSort(_MisSortColumn.rdToday),
            ),
          ),
          Expanded(
            flex: 2,
            child: _HeaderCell(
              label: 'Distance',
              isActive: _sortColumn == _MisSortColumn.distanceToday,
              ascending: _ascending,
              onTap: () => _onSort(_MisSortColumn.distanceToday),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataRow(VehicleModel vehicle) {
    final metricTint = _rowMetricTint(vehicle);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openVehicleDetails(vehicle),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 38,
                color: AppColors.cardBackground,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  '${vehicle.serialNumber}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryText,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              Container(
                width: 108,
                color: AppColors.cardBackground,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        vehicle.vehicleNumber,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      CupertinoIcons.chevron_down,
                      size: 11,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
              Container(width: 1, color: AppColors.border),
              Expanded(
                child: Container(
                  color: metricTint,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    '${vehicle.overSpeedCount}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryText,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: metricTint,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    '${vehicle.rapidAccelerationCount}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryText,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: metricTint,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    '${vehicle.rapidDecelerationCount}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryText,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  color: metricTint,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 14,
                  ),
                  child: Text(
                    '${vehicle.todayDistanceKm.round()} km',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryText,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell({
    this.width,
    required this.label,
    required this.isActive,
    required this.ascending,
    required this.onTap,
    this.alignment = Alignment.center,
  });

  final double? width;
  final String label;
  final bool isActive;
  final bool ascending;
  final VoidCallback onTap;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final content = InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Align(
          alignment: alignment,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  textAlign: alignment == Alignment.centerLeft
                      ? TextAlign.left
                      : TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                    color: isActive ? AppColors.primary : AppColors.secondaryText,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                isActive
                    ? (ascending
                        ? CupertinoIcons.chevron_up
                        : CupertinoIcons.chevron_down)
                    : CupertinoIcons.chevron_up_chevron_down,
                size: 10,
                color: isActive ? AppColors.primary : AppColors.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );

    if (width != null) {
      return SizedBox(width: width, child: content);
    }
    return content;
  }
}
