import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class AvatarSelector extends StatelessWidget {
  final String? avatarPath;
  final Function(String?) onAvatarSelected;

  const AvatarSelector({
    super.key,
    this.avatarPath,
    required this.onAvatarSelected,
  });

  Future<void> _selectAvatar(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context)!.selectAvatar,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildAvatarOption(
                    context,
                    Icons.camera_alt,
                    AppLocalizations.of(context)!.camera,
                    () async {
                      Navigator.pop(context);
                      final XFile? image = await picker.pickImage(
                        source: ImageSource.camera,
                        maxWidth: 300,
                        maxHeight: 300,
                        imageQuality: 80,
                      );
                      if (image != null) {
                        onAvatarSelected(image.path);
                      }
                    },
                  ),
                  _buildAvatarOption(
                    context,
                    Icons.photo_library,
                    AppLocalizations.of(context)!.gallery,
                    () async {
                      Navigator.pop(context);
                      final XFile? image = await picker.pickImage(
                        source: ImageSource.gallery,
                        maxWidth: 300,
                        maxHeight: 300,
                        imageQuality: 80,
                      );
                      if (image != null) {
                        onAvatarSelected(image.path);
                      }
                    },
                  ),
                  _buildAvatarOption(
                    context,
                    Icons.person,
                    AppLocalizations.of(context)!.defaultAvatar,
                    () {
                      Navigator.pop(context);
                      onAvatarSelected(null);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAvatarOption(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(
              icon,
              color: AppTheme.primaryColor,
              size: 30,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => _selectAvatar(context),
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(60),
            border: Border.all(
              color: AppTheme.primaryColor,
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: avatarPath != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(57),
                  child: Image.file(
                    File(avatarPath!),
                    fit: BoxFit.cover,
                  ),
                )
              : const Icon(
                  Icons.add_a_photo,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
        ),
      ),
    );
  }
}
