enum Quadrant {
  PentingMendesak,
  PentingTdkMendesak,
  TdkPentingMendesak,
  TdkPentingTdkMendesak
}

class Task {
  String id;
  String title;
  String category;
  DateTime dueDate;
  bool isDone;
  bool isImportant;
  bool isUrgent;

  Task({
    required this.id,
    required this.title,
    this.category = 'Pribadi',
    required this.dueDate,
    this.isDone = false,
    required this.isImportant,
    required this.isUrgent,
  });

  Quadrant get quadrant {
    if (isImportant && isUrgent) {
      return Quadrant.PentingMendesak;
    } else if (isImportant && !isUrgent) {
      return Quadrant.PentingTdkMendesak;
    } else if (!isImportant && isUrgent) {
      return Quadrant.TdkPentingMendesak;
    } else {
      return Quadrant.TdkPentingTdkMendesak;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'dueDate': dueDate.millisecondsSinceEpoch, 
      'isDone': isDone ? 1 : 0,
      'isImportant': isImportant ? 1 : 0,
      'isUrgent': isUrgent ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      category: map['category'],
      dueDate: DateTime.fromMillisecondsSinceEpoch(map['dueDate']),
      isDone: map['isDone'] == 1,
      isImportant: map['isImportant'] == 1,
      isUrgent: map['isUrgent'] == 1,
    );
  }
}