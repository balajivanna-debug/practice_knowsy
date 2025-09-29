
class TopicsData {

  // This is the public, static field that holds the single instance.
  static final TopicsData instance = TopicsData._internal();

  // This private constructor prevents creating new instances from other files.
  TopicsData._internal();

  // Your data properties
  String? currentTopic;
  List<String>? currentOptions;

  // Your method to set the data
  void setTopic(String title, List<String> options) {
    currentTopic = title;
    currentOptions = List.from(options);
  }

  // Optional: clear current topic
  void clear() {
    currentTopic = null;
    currentOptions = null;
  }

}
