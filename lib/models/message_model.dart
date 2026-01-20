class MsgUser{
  String name,id;

  MsgUser({required this.name, required this.id});

  factory MsgUser.fromJson(Map<String, dynamic> json) {
    return MsgUser(
      name: json['name'],
      id: json['_id'],
    );
  }
}

class Message {
  MsgUser from,to;
  String type,msg;
  DateTime created;

  Message({
    required this.from,
    required this.to,
    required this.type,
    required this.msg,
    required this.created,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      from: MsgUser.fromJson(json['from']),
      to: MsgUser.fromJson(json['to']),
      type: json['type'],
      msg: json['msg'].replaceAll('127.0.0.1', '10.0.2.2'),
      created: DateTime.parse(json['created']),
    );
  }
}

