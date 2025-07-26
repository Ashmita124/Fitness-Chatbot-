import 'dart:io';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart' as path;

// Constants for Hive box names
class Constants {
  static const String chatHistoryBox = 'chat_history';
  static const String chatMessagesBox = 'chat_messages_';
  static const String geminiDB = 'gemini.db';
}

void main() async {
  try {
    print('🚀 Initializing Hive...');
    
    // Initialize Hive
    final dir = await path.getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    await Hive.initFlutter(Constants.geminiDB);
    
    print('📂 Opening chat history box...');
    
    // Open the chat history box
    final chatHistoryBox = await Hive.openBox(Constants.chatHistoryBox);
    
    print('🗑️  Clearing chat history...');
    
    // Get all chat IDs before clearing
    final chatIds = chatHistoryBox.keys.toList();
    print('Found ${chatIds.length} chat(s) to clear');
    
    // Clear the chat history box
    await chatHistoryBox.clear();
    
    // Clear all individual chat message boxes
    for (String chatId in chatIds) {
      final messageBoxName = '${Constants.chatMessagesBox}$chatId';
      print('Clearing messages for chat: $chatId');
      
      if (Hive.isBoxOpen(messageBoxName)) {
        await Hive.box(messageBoxName).clear();
        await Hive.box(messageBoxName).close();
      } else {
        // Open, clear, and close the box
        final box = await Hive.openBox(messageBoxName);
        await box.clear();
        await box.close();
      }
    }
    
    // Close the chat history box
    await chatHistoryBox.close();
    
    print('✅ All chat history cleared successfully!');
    print('📊 Summary:');
    print('   - Cleared ${chatIds.length} chat(s)');
    print('   - Cleared ${chatIds.length} message box(es)');
    print('   - Cleared main chat history box');
    
  } catch (e) {
    print('❌ Error clearing chat history: $e');
    exit(1);
  }
}
