class ProfanityChecker {
  static final List<String> _abusiveWords = [
    'badword1', // Examples - Replace with actual words if needed or use a library
    'badword2',
    'hate',
    'stupid',
    'idiot',
    'abuse',
    'asshole',
    'bastard',
    'bitch',
    'bloody',
    'bullshit',
    'damn',
    'dick',
    'fucker',
    'fucking',
    'hell',
    'piss',
    'shit',
    'slut',
    'whore',
    // You can add more inappropriate words here
  ];

  static bool containsAbuse(String text) {
    final lowerText = text.toLowerCase();
    for (var word in _abusiveWords) {
      if (lowerText.contains(word.toLowerCase())) {
        return true;
      }
    }
    return false;
  }
}
