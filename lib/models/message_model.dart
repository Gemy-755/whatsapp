class MessageModel {
  final String? text;
  final String? imagePath;
  final bool isSender;

  const MessageModel({
    this.text,
    this.imagePath,
    required this.isSender,
  });
}
