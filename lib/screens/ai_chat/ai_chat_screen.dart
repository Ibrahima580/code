import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/language_provider.dart';
import '../../generated/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/database/database_helper.dart';
import 'widgets/chat_message.dart';
import 'widgets/chat_input.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final List<Map<String, dynamic>> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadChatHistory();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadChatHistory() async {
    try {
      final messages = await DatabaseHelper.instance.getChatHistory();
      setState(() {
        _messages.addAll(messages);
      });
      _scrollToBottom();
    } catch (e) {
      // Handle error
    }
  }

  void _addWelcomeMessage() {
    if (_messages.isEmpty) {
      final welcomeMessage = {
        'id': 0,
        'message': S.of(context).aiWelcomeMessage,
        'is_user': 0,
        'timestamp': DateTime.now().toIso8601String(),
      };
      setState(() {
        _messages.add(welcomeMessage);
      });
    }
  }

  Future<void> _sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    final userMessage = {
      'message': message,
      'is_user': 1,
      'timestamp': DateTime.now().toIso8601String(),
    };

    setState(() {
      _messages.add(userMessage);
      _isLoading = true;
    });

    await DatabaseHelper.instance.insertChatMessage(userMessage);
    _scrollToBottom();

    // Simulate AI response
    await Future.delayed(const Duration(seconds: 2));

    final aiResponse = {
      'message': _generateAiResponse(message),
      'is_user': 0,
      'timestamp': DateTime.now().toIso8601String(),
    };

    setState(() {
      _messages.add(aiResponse);
      _isLoading = false;
    });

    await DatabaseHelper.instance.insertChatMessage(aiResponse);
    _scrollToBottom();
  }

  String _generateAiResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();
    
    if (lowerMessage.contains('restaurant') || lowerMessage.contains('food')) {
      return S.of(context).aiRestaurantResponse;
    } else if (lowerMessage.contains('transport') || lowerMessage.contains('metro')) {
      return S.of(context).aiTransportResponse;
    } else if (lowerMessage.contains('olympic') || lowerMessage.contains('games')) {
      return S.of(context).aiOlympicResponse;
    } else if (lowerMessage.contains('weather')) {
      return S.of(context).aiWeatherResponse;
    } else if (lowerMessage.contains('hotel') || lowerMessage.contains('accommodation')) {
      return S.of(context).aiAccommodationResponse;
    } else {
      return S.of(context).aiDefaultResponse;
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.accentColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.smart_toy,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(S.of(context).aiDiscovery),
          ],
        ),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _messages.clear();
              });
              _addWelcomeMessage();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isLoading) {
                  return const ChatMessage(
                    message: '...',
                    isUser: false,
                    timestamp: '',
                    isLoading: true,
                  );
                }
                
                final message = _messages[index];
                return ChatMessage(
                  message: message['message'],
                  isUser: message['is_user'] == 1,
                  timestamp: message['timestamp'],
                );
              },
            ),
          ),
          ChatInput(onSendMessage: _sendMessage),
        ],
      ),
    );
  }
}
