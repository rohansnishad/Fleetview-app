import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../models/vehicle_model.dart';
import '../../widgets/fleetview_logo.dart';
import '../../widgets/vehicle_list_tile.dart';
import 'vehicle_detail_screen.dart';

/// Home screen displaying the top-left logo, fleet status summary strip, and vehicle list.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onSelectTab,
  });

  final ValueChanged<int> onSelectTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  VehicleStatus? _selectedStatus;

  List<VehicleModel> get _filteredVehicles {
    if (_selectedStatus == null) {
      return DummyData.vehicles;
    }
    return DummyData.vehicles
        .where((vehicle) => vehicle.status == _selectedStatus)
        .toList();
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
    const allVehicles = DummyData.vehicles;
    final movingCount =
        allVehicles.where((v) => v.status == VehicleStatus.moving).length;
    final stoppedCount =
        allVehicles.where((v) => v.status == VehicleStatus.stopped).length;
    final offlineCount =
        allVehicles.where((v) => v.status == VehicleStatus.offline).length;

    final visibleVehicles = _filteredVehicles;

    final statusPills = [
      _StatusPillData(
        label: 'TOTAL VEHICLES',
        count: allVehicles.length,
        icon: CupertinoIcons.car_detailed,
        accentColor: AppColors.primary,
        filter: null,
      ),
      _StatusPillData(
        label: 'MOVING',
        count: movingCount,
        icon: CupertinoIcons.waveform_path,
        accentColor: AppColors.success,
        filter: VehicleStatus.moving,
      ),
      _StatusPillData(
        label: 'STOPPED',
        count: stoppedCount,
        icon: CupertinoIcons.bolt_fill,
        accentColor: AppColors.secondary,
        filter: VehicleStatus.stopped,
      ),
      _StatusPillData(
        label: 'OFFLINE',
        count: offlineCount,
        icon: CupertinoIcons.exclamationmark_triangle_fill,
        accentColor: AppColors.secondaryText,
        filter: VehicleStatus.offline,
      ),
    ];

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border, width: 1),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.shadow,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const FleetViewLogo(height: 26),
                      ),
                    ),
                    const SizedBox(width: 12),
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
                        '${allVehicles.length} Vehicles',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: statusPills.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    mainAxisExtent: 46,
                  ),
                  itemBuilder: (context, index) {
                    final pill = statusPills[index];
                    final isSelected = _selectedStatus == pill.filter;
                    return _VehicleStatusPill(
                      data: pill,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() => _selectedStatus = pill.filter);
                      },
                    );
                  },
                ),
                const SizedBox(height: 18),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Vehicles',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryText,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Updated Date & Time',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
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
                    child: Column(
                      children: List.generate(visibleVehicles.length, (index) {
                        final vehicle = visibleVehicles[index];
                        return VehicleListTile(
                          vehicle: vehicle,
                          isLast: index == visibleVehicles.length - 1,
                          onTap: () => _openVehicleDetails(vehicle),
                        );
                      }),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPillData {
  const _StatusPillData({
    required this.label,
    required this.count,
    required this.icon,
    required this.accentColor,
    required this.filter,
  });

  final String label;
  final int count;
  final IconData icon;
  final Color accentColor;
  final VehicleStatus? filter;
}

class _VehicleStatusPill extends StatelessWidget {
  const _VehicleStatusPill({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final _StatusPillData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isSelected ? data.accentColor : AppColors.border,
          width: isSelected ? 1.5 : 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 5, 12, 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: data.accentColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    data.icon,
                    color: Colors.white,
                    size: 13.5,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondaryText,
                          letterSpacing: 0.25,
                        ),
                      ),
                      Text(
                        '${data.count}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryText,
                          height: 1.1,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
