class ChatResponse {
  final String id;
  final String message;
  final String sender;
  final DateTime timestamp;
  final bool isUser;
  final List<String>? attachments;

  ChatResponse({
    required this.id,
    required this.message,
    required this.sender,
    required this.timestamp,
    required this.isUser,
    this.attachments,
  });
}

class SampleResponses {
  static List<ChatResponse> getSampleChatResponses() {
    return [
      ChatResponse(
        id: '1',
        message: 'Hello! I\'m your personal fitness and nutrition coach. How can I help you achieve your health goals today?',
        sender: 'AI Assistant',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isUser: false,
      ),
      ChatResponse(
        id: '2',
        message: 'I want to lose weight and build muscle',
        sender: 'You',
        timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
        isUser: true,
      ),
      ChatResponse(
        id: '3',
        message: 'Excellent goal! To help you create the perfect plan, I need to know a few things:\n\n• What\'s your current weight and height?\n• How active are you currently?\n• Do you have any dietary restrictions?\n• What\'s your target timeline?\n• Do you prefer home workouts or gym training?\n\nThis will help me design a personalized diet and fitness plan that works for you!',
        sender: 'AI Assistant',
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
        isUser: false,
      ),
      ChatResponse(
        id: '4',
        message: 'I\'m 70kg, 170cm, mostly sedentary, no restrictions, want to see results in 3 months, and prefer home workouts',
        sender: 'You',
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
        isUser: true,
      ),
      ChatResponse(
        id: '5',
        message: 'Perfect! Based on your profile, here\'s your personalized plan:\n\n**🏃‍♂️ Fitness Plan (3x/week):**\n• Day 1: Upper body (push-ups, dips, rows)\n• Day 2: Lower body (squats, lunges, calf raises)\n• Day 3: Full body (burpees, mountain climbers, planks)\n\n**🥗 Nutrition Plan:**\n• Calorie deficit: 1800 calories/day\n• Protein: 140g (for muscle building)\n• Carbs: 180g (for energy)\n• Fats: 60g (for hormones)\n\n**📊 Weekly Goals:**\n• 0.5kg weight loss\n• 3 strength training sessions\n• 10,000 steps daily\n\nReady to start? I\'ll track your progress!',
        sender: 'AI Assistant',
        timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
        isUser: false,
      ),
      ChatResponse(
        id: '6',
        message: 'Can you give me a sample meal plan for one day?',
        sender: 'You',
        timestamp: DateTime.now(),
        isUser: true,
      ),
    ];
  }

  static List<ChatResponse> getQuickResponses() {
    return [
      ChatResponse(
        id: 'qr1',
        message: 'Create a meal plan for weight loss',
        sender: 'Quick Response',
        timestamp: DateTime.now(),
        isUser: true,
      ),
      ChatResponse(
        id: 'qr2',
        message: 'What\'s the best workout for beginners?',
        sender: 'Quick Response',
        timestamp: DateTime.now(),
        isUser: true,
      ),
      ChatResponse(
        id: 'qr3',
        message: 'How many calories should I eat?',
        sender: 'Quick Response',
        timestamp: DateTime.now(),
        isUser: true,
      ),
      ChatResponse(
        id: 'qr4',
        message: 'Track my progress this week',
        sender: 'Quick Response',
        timestamp: DateTime.now(),
        isUser: true,
      ),
    ];
  }
}
