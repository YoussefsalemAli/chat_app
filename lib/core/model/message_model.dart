class MessageModel {
  String? id;
  String text;
  String senderId;
  String reciverId;
  String timestamp;
  MessageModel({
     this.id,
    required this.text,
    required this.senderId,
    required this.reciverId,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'text': text,
      'senderId': senderId,
      'reciverId': reciverId,
      'timestamp': timestamp,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'] as String,
      text: map['text'] as String,
      senderId: map['senderId'] as String,
      reciverId: map['reciverId'] as String,
      timestamp: map['timestamp'] as String,
    );
  }

}
