import 'package:material_ui/material_ui.dart';
import 'package:whatsapp_ui/core/app_assets.dart';
import 'package:whatsapp_ui/core/app_colors.dart';
import 'package:whatsapp_ui/models/message_model.dart';
import 'package:whatsapp_ui/widgets/chat_app_bar.dart';
import 'package:whatsapp_ui/widgets/chat_input_bar.dart';
import 'package:whatsapp_ui/widgets/message_bubble.dart';

class WhatsAppChatScreen extends StatefulWidget {
  static const String routeName = '/whatsapp_chat';

  const WhatsAppChatScreen({super.key});

  @override
  State<WhatsAppChatScreen> createState() => _WhatsAppChatScreenState();
}

class _WhatsAppChatScreenState extends State<WhatsAppChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<MessageModel> _messages = [
    const MessageModel(
      text: 'Hello !',
      isSender: false,
    ),
    const MessageModel(
      text: 'Hello !',
      isSender: true,
    ),
    const MessageModel(
      text:
          "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
      isSender: false,
    ),
    const MessageModel(
      imagePath: AppAssets.routeLogo,
      isSender: false,
    ),
    const MessageModel(
      text: 'what a Great Content To learn Flutter',
      isSender: true,
    ),
  ];

  void _sendMessage() {
    final String text = _messageController.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(
        MessageModel(
          text: text,
          isSender: true,
        ),
      );
      _messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: const ChatAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.black,
          image: DecorationImage(
            image: AssetImage(AppAssets.chatBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    itemCount: _messages.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return MessageBubble(message: _messages[index]);
                    },
                  ),
                ),
                ChatInputBar(
                  controller: _messageController,
                  onSend: _sendMessage,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
