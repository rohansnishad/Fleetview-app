import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/app_dialogs.dart';

/// Settings tab featuring native iOS grouped sections, switches, and logout option.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailAlerts = true;
  bool _biometricLogin = false;
  bool _autoRefresh = true;

  void _showPrivacyDialog() {
    showCupertinoDialog<void>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: const Text('Privacy & Data'),
        content: const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(
            'FleetView is running in offline UI prototype mode. No personal data is transmitted or stored externally.',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 18),
            const _SettingsSectionLabel(title: 'Preferences'),
            const SizedBox(height: 8),
            _SettingsCard(
              children: [
                _SwitchTile(
                  icon: CupertinoIcons.bell_fill,
                  title: 'Push Notifications',
                  subtitle: 'Alerts for pending fleet tasks',
                  value: _pushNotifications,
                  onChanged: (value) {
                    setState(() => _pushNotifications = value);
                  },
                ),
                const Divider(indent: 52),
                _SwitchTile(
                  icon: CupertinoIcons.envelope_fill,
                  title: 'Email Digests',
                  subtitle: 'Daily operational summary',
                  value: _emailAlerts,
                  onChanged: (value) {
                    setState(() => _emailAlerts = value);
                  },
                ),
                const Divider(indent: 52),
                _SwitchTile(
                  icon: CupertinoIcons.arrow_2_circlepath,
                  title: 'Auto-Refresh Dashboard',
                  subtitle: 'Keep KPI counters updated',
                  value: _autoRefresh,
                  onChanged: (value) {
                    setState(() => _autoRefresh = value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SettingsSectionLabel(title: 'Security & Display'),
            const SizedBox(height: 8),
            _SettingsCard(
              children: [
                _SwitchTile(
                  icon: CupertinoIcons.lock_shield_fill,
                  title: 'Face ID Sign-In',
                  subtitle: 'Require biometrics on launch',
                  value: _biometricLogin,
                  onChanged: (value) {
                    setState(() => _biometricLogin = value);
                  },
                ),
                const Divider(indent: 52),
                const _NavigationTile(
                  icon: CupertinoIcons.sun_max_fill,
                  title: 'Appearance',
                  trailingText: 'Light',
                ),
                const Divider(indent: 52),
                const _NavigationTile(
                  icon: CupertinoIcons.globe,
                  title: 'Language',
                  trailingText: 'English',
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SettingsSectionLabel(title: 'Support & About'),
            const SizedBox(height: 8),
            _SettingsCard(
              children: [
                _NavigationTile(
                  icon: CupertinoIcons.question_circle_fill,
                  title: 'Help & Support',
                  showChevron: true,
                  onTap: () => AppDialogs.showHelpSupportSheet(context),
                ),
                const Divider(indent: 52),
                _NavigationTile(
                  icon: CupertinoIcons.doc_text_fill,
                  title: 'Privacy Policy',
                  showChevron: true,
                  onTap: _showPrivacyDialog,
                ),
                const Divider(indent: 52),
                const _NavigationTile(
                  icon: CupertinoIcons.info_circle_fill,
                  title: 'Version',
                  trailingText: '1.0.0 (1)',
                ),
              ],
            ),
            const SizedBox(height: 24),
            _SettingsCard(
              children: [
                Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => AppDialogs.showLogoutConfirmation(context),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.square_arrow_right,
                            size: 19,
                            color: AppColors.error,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Sign Out',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSectionLabel extends StatelessWidget {
  const _SettingsSectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: AppColors.secondaryText,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.primaryTint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _NavigationTile extends StatelessWidget {
  const _NavigationTile({
    required this.icon,
    required this.title,
    this.trailingText,
    this.showChevron = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? trailingText;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.primaryTint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
              if (trailingText != null)
                Text(
                  trailingText!,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.secondaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              if (showChevron) ...[
                const SizedBox(width: 6),
                const Icon(
                  CupertinoIcons.chevron_forward,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
