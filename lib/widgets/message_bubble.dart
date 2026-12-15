import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui/core/app_colors.dart';
import 'package:whatsapp_ui/models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isSender = message.isSender;
    final bool hasImage = message.imagePath != null;

    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.72,
        ),
        child: Container(
          padding: hasImage
              ? const EdgeInsets.all(14)
              : const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSender ? AppColors.gray : AppColors.green,
            borderRadius: BorderRadius.only(
              topLeft: isSender ? const Radius.circular(16) : Radius.zero,
              topRight: isSender ? Radius.zero : const Radius.circular(16),
              bottomLeft: const Radius.circular(16),
              bottomRight: const Radius.circular(16),
            ),
          ),
          child: _buildContent(hasImage),
        ),
      ),
    );
  }

  Widget _buildContent(bool hasImage) {
    if (hasImage) {
      return Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            message.imagePath!,
            fit: BoxFit.contain,
          ),
        ),
      );
    }

    return Text(
      message.text ?? '',
      style: const TextStyle(
        color: AppColors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.35,
      ),
    );
  }
}
