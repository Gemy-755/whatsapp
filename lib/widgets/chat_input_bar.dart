import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui/core/app_colors.dart';

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder normalBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(39),
      borderSide: const BorderSide(color: AppColors.green, width: 1),
    );

    final OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(39),
      borderSide: const BorderSide(color: AppColors.green, width: 1.5),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              onFieldSubmitted: (_) => onSend(),
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 14,
              ),
              cursorColor: AppColors.green,
              decoration: InputDecoration(
                hintText: 'Type a Message ...',
                hintStyle: const TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                prefixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.white,
                    size: 22,
                  ),
                ),
                suffixIcon: IconButton(
                  onPressed: onSend,
                  icon: Transform.rotate(
                    angle: -0.45,
                    child: const Icon(
                      Icons.send_outlined,
                      color: AppColors.white,
                      size: 22,
                    ),
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 12,
                ),
                enabledBorder: normalBorder,
                focusedBorder: focusedBorder,
                border: normalBorder,
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: AppColors.white,
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(14),
              minimumSize: const Size(48, 48),
              elevation: 0,
            ),
            child: const Icon(
              Icons.mic_none_outlined,
              color: AppColors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
