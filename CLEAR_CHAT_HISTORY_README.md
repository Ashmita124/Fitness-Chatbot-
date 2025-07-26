# Clear Chat History Guide

This guide explains how to clear all chat history from the Flutter chatbot app.

## 🗑️ Methods to Clear Chat History

### Method 1: Using the App UI (Recommended)

1. **Open the app** and navigate to the **Chat History** screen
2. **Tap the trash icon** (🗑️) in the top-right corner of the app bar
3. **Confirm the action** in the dialog that appears
4. **Wait for confirmation** - you'll see a green success message

### Method 2: Using the Command Line Script

If you prefer to clear chat history programmatically:

1. **Navigate to the project directory**
2. **Run the script**:
   ```bash
   dart clear_chat_history.dart
   ```
3. **Check the output** for confirmation

### Method 3: Manual Database Clear

If you need to clear the database manually:

1. **Stop the app** if it's running
2. **Navigate to the app's data directory**:
   - **Android**: `/data/data/com.your.package/app_flutter/`
   - **iOS**: Use Xcode to access the app's documents directory
3. **Delete the Hive database files**:
   - `gemini.db` (main database)
   - `gemini.db.lock` (lock file)
4. **Restart the app**

## 📊 What Gets Cleared

When you clear chat history, the following data is removed:

- ✅ **Chat History Box** - All chat summaries and metadata
- ✅ **Individual Message Boxes** - All message content for each chat
- ✅ **Current Chat State** - Any active chat session
- ✅ **UI State** - Chat history screen will show empty state

## 🔒 Data Safety

- **Backup**: Consider backing up important conversations before clearing
- **Irreversible**: This action cannot be undone
- **Complete**: All chat data is permanently deleted

## 🛠️ Technical Details

The chat history is stored in Hive database with the following structure:

```
gemini.db
├── chat_history (Box)
│   ├── chatId1 → ChatHistory object
│   ├── chatId2 → ChatHistory object
│   └── ...
└── chat_messages_[chatId] (Boxes)
    ├── chat_messages_chatId1
    ├── chat_messages_chatId2
    └── ...
```

## 🐛 Troubleshooting

### If the clear button doesn't work:
1. Check if the app has proper permissions
2. Restart the app and try again
3. Use the command-line script as an alternative

### If you get an error:
1. Check the console/logs for specific error messages
2. Ensure the app is not actively using the database
3. Try clearing individual chats instead

## 📱 App Features

After clearing chat history:
- The **Chat History** screen will show the empty state
- You can start new conversations immediately
- The **Fitness Coach** screen will still have sample data
- All app settings and user preferences remain intact

---

**Note**: This feature is designed to help users manage their privacy and storage space. Use it responsibly!
