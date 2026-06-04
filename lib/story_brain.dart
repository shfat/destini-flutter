import 'story.dart';

// StoryBrain handles all story logic and navigation.
// It decides which story is shown based on user choices.
class StoryBrain {

  // Internal story database
  final List<Story> _storyData = [
    Story(
      storyTitle:
      'Your car has blown a tire on a winding road in the middle of nowhere with no cell phone reception. You decide to hitchhike...',
      choice1: 'I\'ll hop in. Thanks for the help!',
      choice2: 'Better ask him if he\'s a murderer first.',
    ),
    Story(
      storyTitle: 'He nods slowly, unphased by the question.',
      choice1: 'At least he\'s honest. I\'ll climb in.',
      choice2: 'Wait, I know how to change a tire.',
    ),
    Story(
      storyTitle:
      'As you begin to drive, the stranger starts talking about his relationship with his mother...',
      choice1: 'I love Elton John! Hand him the cassette tape.',
      choice2: 'It\'s him or me! You take the knife and stab him.',
    ),
    Story(
      storyTitle:
      'What? Such a cop out! Did you know traffic accidents are the second leading cause of accidental death...',
      choice1: 'Restart',
      choice2: '',
    ),
    Story(
      storyTitle:
      'As you smash through the guardrail and careen towards the jagged rocks below...',
      choice1: 'Restart',
      choice2: '',
    ),
    Story(
      storyTitle:
      'You bond with the murderer while crooning verses of "Can you feel the love tonight"...',
      choice1: 'Restart',
      choice2: '',
    ),
  ];

  int _storyNumber = 0;

  // Returns current story text
  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }

  // Returns first choice text
  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }

  // Returns second choice text
  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }

  // Handles story navigation based on user choice
  void nextStory(int choiceNumber) {

    if (choiceNumber == 1 && _storyNumber == 0) {
      _storyNumber = 2;
    } else if (choiceNumber == 2 && _storyNumber == 0) {
      _storyNumber = 1;
    } else if (choiceNumber == 1 && _storyNumber == 1) {
      _storyNumber = 2;
    } else if (choiceNumber == 2 && _storyNumber == 1) {
      _storyNumber = 3;
    } else if (choiceNumber == 1 && _storyNumber == 2) {
      _storyNumber = 5;
    } else if (choiceNumber == 2 && _storyNumber == 2) {
      _storyNumber = 4;
    } else if (_storyNumber == 3 || _storyNumber == 4 || _storyNumber == 5) {
      restart();
    }
  }

  // Restarts story from beginning
  void restart() {
    _storyNumber = 0;
  }

  // Controls visibility of second choice button
  bool buttonShouldBeVisible() {
    return _storyNumber == 0 || _storyNumber == 1 || _storyNumber == 2;
  }
}

